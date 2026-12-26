/// Zählerstände einer Übergabe. Plausibilitätsregel: neuer Stand kleiner
/// als alter Stand -> harte Warnung, Speichern nur nach ausdrücklicher
/// Bestätigung; die bestätigte Warnung erscheint später im PDF.
library;

import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/validation.dart';
import '../application/handover_service.dart';
import 'handover_detail_screen.dart';

final metersProvider =
    StreamProvider.family<List<MeterReadingRow>, String>((ref, handoverId) {
  return ref.watch(handoverDaoProvider).watchMeters(handoverId);
});

const meterTypes = [
  'electricity',
  'gas',
  'water_cold',
  'water_warm',
  'heating',
  'other'
];

class MetersScreen extends ConsumerWidget {
  const MetersScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meters = ref.watch(metersProvider(handoverId));
    final handover = ref.watch(handoverDetailProvider(handoverId));
    final locked = handover.valueOrNull?.signedAt != null;
    return Scaffold(
      appBar: AppBar(title: const Text('Zählerstände')),
      floatingActionButton: locked
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _showMeterDialog(context, ref),
              icon: const Icon(Icons.add),
              label: const Text('Zähler'),
            ),
      body: AsyncValueView<List<MeterReadingRow>>(
        value: meters,
        emptyText: 'Noch keine Zählerstände erfasst.',
        onRetry: () => ref.invalidate(metersProvider(handoverId)),
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final m = items[index];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.speed_outlined),
                title: Text(
                  '${meterTypeLabel(m.type)}'
                  '${m.meterNumber.isNotEmpty ? ' · Nr. ${m.meterNumber}' : ''}',
                ),
                subtitle: Text(
                  'Alt: ${m.previousValue != null ? canonicalNumber(m.previousValue!) : '—'} · '
                  'Neu: ${canonicalNumber(m.currentValue)} ${m.unit}'
                  '${m.warningAcknowledged ? '\n⚠ Warnung wurde bestätigt' : ''}',
                ),
                isThreeLine: m.warningAcknowledged,
                trailing: locked
                    ? null
                    : PopupMenuButton<String>(
                        onSelected: (action) async {
                          if (action == 'edit') {
                            unawaited(
                                _showMeterDialog(context, ref, existing: m));
                          } else if (action == 'delete') {
                            final confirmed = await showConfirmDialog(
                              context,
                              title: 'Zählerstand löschen?',
                              message:
                                  'Der Zählerstand für ${meterTypeLabel(m.type)} '
                                  'wird gelöscht.',
                            );
                            if (confirmed) {
                              await ref
                                  .read(handoverDaoProvider)
                                  .deleteMeter(m.id);
                            }
                          }
                        },
                        itemBuilder: (context) => const [
                          PopupMenuItem(value: 'edit', child: Text('Bearbeiten')),
                          PopupMenuItem(value: 'delete', child: Text('Löschen')),
                        ],
                      ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _showMeterDialog(
    BuildContext context,
    WidgetRef ref, {
    MeterReadingRow? existing,
  }) async {
    var type = existing?.type ?? 'electricity';
    final numberController =
        TextEditingController(text: existing?.meterNumber ?? '');
    final previousController = TextEditingController(
      text: existing?.previousValue != null
          ? canonicalNumber(existing!.previousValue!)
          : '',
    );
    final currentController = TextEditingController(
      text: existing != null ? canonicalNumber(existing.currentValue) : '',
    );
    final unitController =
        TextEditingController(text: existing?.unit ?? meterDefaultUnit(type));
    String? photoPath = existing?.photoPath;
    String? photoSha = existing?.photoSha256;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(existing == null
              ? 'Zählerstand hinzufügen'
              : 'Zählerstand bearbeiten'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: type,
                  decoration: const InputDecoration(labelText: 'Zählerart'),
                  items: [
                    for (final t in meterTypes)
                      DropdownMenuItem(value: t, child: Text(meterTypeLabel(t))),
                  ],
                  onChanged: (v) {
                    if (v == null) return;
                    setState(() {
                      type = v;
                      if (existing == null) {
                        unitController.text = meterDefaultUnit(v);
                      }
                    });
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: numberController,
                  decoration:
                      const InputDecoration(labelText: 'Zählernummer'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: previousController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Alter Stand (optional)',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: currentController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration:
                      const InputDecoration(labelText: 'Neuer Stand *'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: unitController,
                  decoration: const InputDecoration(labelText: 'Einheit'),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      photoPath != null
                          ? Icons.check_circle_outline
                          : Icons.photo_camera_outlined,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(photoPath != null
                          ? 'Foto vorhanden'
                          : 'Kein Foto'),
                    ),
                    TextButton(
                      onPressed: () async {
                        final stripExif = ref
                                .read(stripExifSettingProvider)
                                .valueOrNull ??
                            true;
                        final imported = await ref
                            .read(photoImportServiceProvider)
                            .importFromPicker(stripExif: stripExif);
                        if (imported != null) {
                          setState(() {
                            photoPath = imported.relativePath;
                            photoSha = imported.sha256;
                          });
                        }
                      },
                      child: const Text('Foto'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Speichern'),
            ),
          ],
        ),
      ),
    );
    if (confirmed != true) return;
    final current = parseMeterValue(currentController.text);
    if (current == null) {
      if (context.mounted) {
        showMessage(context, 'Bitte einen gültigen neuen Zählerstand eingeben.');
      }
      return;
    }
    final previous = previousController.text.trim().isEmpty
        ? null
        : parseMeterValue(previousController.text);
    var warningAcknowledged = existing?.warningAcknowledged ?? false;
    if (checkMeterReading(previousValue: previous, currentValue: current) ==
        MeterCheckResult.decreasedNeedsConfirmation) {
      if (!context.mounted) return;
      final ack = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          icon: const Icon(Icons.warning_amber, size: 40),
          title: const Text('Zählerstand prüfen'),
          content: Text(
            'Der neue Stand (${canonicalNumber(current)}) ist NIEDRIGER als '
            'der alte Stand (${canonicalNumber(previous!)}). Das ist ungewöhnlich '
            'und kann auf einen Ablese- oder Eingabefehler hindeuten.\n\n'
            'Nur speichern, wenn der Wert wirklich stimmt (z. B. Zählertausch). '
            'Die bestätigte Warnung wird im Protokoll ausgewiesen.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Wert stimmt — speichern'),
            ),
          ],
        ),
      );
      if (ack != true) return;
      warningAcknowledged = true;
    }
    final dao = ref.read(handoverDaoProvider);
    if (existing == null) {
      await dao.addMeter(
        handoverId: handoverId,
        type: type,
        currentValue: current,
        meterNumber: numberController.text.trim(),
        previousValue: previous,
        unit: unitController.text.trim().isEmpty
            ? meterDefaultUnit(type)
            : unitController.text.trim(),
        photoPath: photoPath,
        photoSha256: photoSha,
        warningAcknowledged: warningAcknowledged,
      );
    } else {
      await dao.updateMeter(existing.copyWith(
        type: type,
        meterNumber: numberController.text.trim(),
        previousValue: Value(previous),
        currentValue: current,
        unit: unitController.text.trim(),
        photoPath: Value(photoPath),
        photoSha256: Value(photoSha),
        warningAcknowledged: warningAcknowledged,
      ));
    }
  }
}
