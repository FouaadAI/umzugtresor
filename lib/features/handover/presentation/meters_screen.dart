/// Zählerstände einer Übergabe. Plausibilitätsregel: neuer Stand kleiner
/// als alter Stand -> harte Warnung, Speichern nur nach ausdrücklicher
/// Bestätigung; die bestätigte Warnung erscheint später im PDF.
library;

import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/validation.dart';
import '../../../l10n/generated/app_localizations.dart';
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

/// Lokalisierte Anzeige eines Zählertyps (die gespeicherten Typ-Schlüssel
/// und das deutsche `meterTypeLabel` der Dokument-/Service-Schicht
/// bleiben unverändert).
String meterTypeLabelLocalized(AppLocalizations l10n, String type) {
  switch (type) {
    case 'electricity':
      return l10n.metersTypeElectricity;
    case 'gas':
      return l10n.metersTypeGas;
    case 'water_cold':
      return l10n.metersTypeWaterCold;
    case 'water_warm':
      return l10n.metersTypeWaterWarm;
    case 'heating':
      return l10n.metersTypeHeating;
    case 'other':
      return l10n.metersTypeOther;
    default:
      return type;
  }
}

class MetersScreen extends ConsumerWidget {
  const MetersScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final meters = ref.watch(metersProvider(handoverId));
    final handover = ref.watch(handoverDetailProvider(handoverId));
    final locked = handover.valueOrNull?.signedAt != null;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.metersTitle)),
      floatingActionButton: locked
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _showMeterDialog(context, ref),
              icon: const Icon(Icons.add),
              label: Text(l10n.metersAdd),
            ),
      body: AsyncValueView<List<MeterReadingRow>>(
        value: meters,
        emptyText: l10n.metersEmpty,
        onRetry: () => ref.invalidate(metersProvider(handoverId)),
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final m = items[index];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.speed_outlined),
                title: Text(
                  '${meterTypeLabelLocalized(l10n, m.type)}'
                  '${m.meterNumber.isNotEmpty ? ' · ${l10n.metersNumberSuffix(m.meterNumber)}' : ''}',
                ),
                subtitle: Text(
                  '${l10n.metersOldNewLine(canonicalNumber(m.currentValue), m.previousValue != null ? canonicalNumber(m.previousValue!) : '—', m.unit)}'
                  '${m.warningAcknowledged ? '\n${l10n.metersWarningLine}' : ''}',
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
                              title: l10n.metersDeleteTitle,
                              message: l10n.metersDeleteMessage(
                                  meterTypeLabelLocalized(l10n, m.type)),
                            );
                            if (confirmed) {
                              await ref
                                  .read(handoverDaoProvider)
                                  .deleteMeter(m.id);
                            }
                          }
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(
                              value: 'edit', child: Text(context.l10n.edit)),
                          PopupMenuItem(
                              value: 'delete',
                              child: Text(context.l10n.delete)),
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
              ? context.l10n.metersAddTitle
              : context.l10n.metersEditTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: type,
                  decoration:
                      InputDecoration(labelText: context.l10n.metersTypeLabel),
                  items: [
                    for (final t in meterTypes)
                      DropdownMenuItem(
                          value: t,
                          child:
                              Text(meterTypeLabelLocalized(context.l10n, t))),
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
                  decoration: InputDecoration(
                      labelText: context.l10n.metersNumberLabel),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: previousController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: context.l10n.metersPreviousLabel,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: currentController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                      labelText: context.l10n.metersCurrentLabel),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: unitController,
                  decoration:
                      InputDecoration(labelText: context.l10n.metersUnitLabel),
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
                          ? context.l10n.metersPhotoPresent
                          : context.l10n.metersNoPhoto),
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
                      child: Text(context.l10n.metersPhotoButton),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.l10n.save),
            ),
          ],
        ),
      ),
    );
    if (confirmed != true) return;
    final current = parseMeterValue(currentController.text);
    if (current == null) {
      if (context.mounted) {
        showMessage(context, context.l10n.metersInvalidReading);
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
          title: Text(context.l10n.metersCheckTitle),
          content: Text(
            context.l10n.metersDecreasedMessage(
              canonicalNumber(current),
              canonicalNumber(previous!),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.l10n.metersConfirmValue),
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
