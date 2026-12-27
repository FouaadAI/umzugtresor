/// Wohnungs-Presets (Paket 3): wiederverwendbare Raumlisten und
/// Standard-Zähler verwalten, Presets aus bestehenden Übergaben
/// erstellen und im Übergabe-Formular zum Vorbefüllen nutzen.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../application/handover_service.dart' show meterTypeLabel;
import '../domain/preset_data.dart';

final handoverPresetsProvider = StreamProvider<List<HandoverPresetRow>>((ref) {
  return ref.watch(handoverDaoProvider).watchPresets();
});

class HandoverPresetsScreen extends ConsumerWidget {
  const HandoverPresetsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final presets = ref.watch(handoverPresetsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Wohnungs-Presets')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateMenu(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Preset'),
      ),
      body: AsyncValueView<List<HandoverPresetRow>>(
        value: presets,
        emptyText: 'Noch keine Presets.\n'
            'Lege ein Preset an oder erstelle eines aus einer '
            'bestehenden Übergabe — neue Übergaben werden damit '
            'mit einem Tipp vorbefüllt.',
        onRetry: () => ref.invalidate(handoverPresetsProvider),
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final preset = items[index];
            final rooms = decodePresetRooms(preset.roomsJson);
            final meters = decodePresetMeters(preset.metersJson);
            return Card(
              child: ListTile(
                leading: const Icon(Icons.home_work_outlined),
                title: Text(preset.name),
                subtitle: Text(
                  '${rooms.length} Räume: ${rooms.join(', ')}'
                  '${meters.isNotEmpty ? '\n${meters.length} Zähler: ${meters.map((m) => meterTypeLabel(m.type)).join(', ')}' : ''}',
                ),
                isThreeLine: meters.isNotEmpty,
                trailing: PopupMenuButton<String>(
                  onSelected: (action) async {
                    if (action == 'edit') {
                      await _showEditDialog(context, ref, preset);
                    } else if (action == 'delete') {
                      final confirmed = await showConfirmDialog(
                        context,
                        title: 'Preset löschen?',
                        message:
                            'Das Preset „${preset.name}“ wird gelöscht. '
                            'Bereits erstellte Übergaben bleiben unverändert.',
                      );
                      if (confirmed) {
                        await ref
                            .read(handoverDaoProvider)
                            .deletePreset(preset.id);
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

  Future<void> _showCreateMenu(BuildContext context, WidgetRef ref) async {
    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Manuell anlegen'),
              subtitle: const Text('Name und Räume eingeben'),
              onTap: () => Navigator.of(context).pop('manual'),
            ),
            ListTile(
              leading: const Icon(Icons.copy_outlined),
              title: const Text('Aus Übergabe erstellen'),
              subtitle: const Text('Räume und Zähler einer Übergabe übernehmen'),
              onTap: () => Navigator.of(context).pop('from_handover'),
            ),
          ],
        ),
      ),
    );
    if (!context.mounted) return;
    if (choice == 'manual') {
      await _showEditDialog(context, ref, null);
    } else if (choice == 'from_handover') {
      await _createFromHandover(context, ref);
    }
  }

  Future<void> _createFromHandover(BuildContext context, WidgetRef ref) async {
    final dao = ref.read(handoverDaoProvider);
    final handovers = await dao.watchHandovers().first;
    if (!context.mounted) return;
    if (handovers.isEmpty) {
      showMessage(context, 'Noch keine Übergabe vorhanden.');
      return;
    }
    final picked = await showDialog<HandoverRow>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Übergabe wählen'),
        children: [
          for (final h in handovers)
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(h),
              child: Text(
                '${h.propertyAddress.isEmpty ? '(ohne Adresse)' : h.propertyAddress} · '
                '${h.type == 'move_in' ? 'Einzug' : 'Auszug'} · '
                '${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(h.handoverDate))}',
              ),
            ),
        ],
      ),
    );
    if (picked == null || !context.mounted) return;
    final nameController = TextEditingController(
      text: picked.propertyAddress.isEmpty
          ? 'Preset'
          : 'Preset: ${picked.propertyAddress}',
    );
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Preset benennen'),
        content: TextField(
          controller: nameController,
          decoration: const InputDecoration(labelText: 'Name des Presets'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Abbrechen'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Erstellen'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final name = nameController.text.trim();
    if (name.isEmpty) return;
    await dao.createPresetFromHandover(handoverId: picked.id, name: name);
    if (context.mounted) showMessage(context, 'Preset „$name“ erstellt.');
  }

  /// Anlegen (preset == null) oder Bearbeiten von Name + Raumliste.
  /// Zähler eines bestehenden Presets bleiben beim Bearbeiten erhalten.
  Future<void> _showEditDialog(
    BuildContext context,
    WidgetRef ref,
    HandoverPresetRow? preset,
  ) async {
    final nameController = TextEditingController(text: preset?.name ?? '');
    final roomsController = TextEditingController(
      text: preset == null
          ? ''
          : decodePresetRooms(preset.roomsJson).join('\n'),
    );
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(preset == null ? 'Preset anlegen' : 'Preset bearbeiten'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name *'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: roomsController,
                maxLines: 6,
                decoration: const InputDecoration(
                  labelText: 'Räume (einer pro Zeile)',
                  hintText: 'Küche\nBad\nFlur',
                ),
              ),
              if (preset != null)
                const Padding(
                  padding: EdgeInsets.only(top: 12),
                  child: Text(
                    'Zähler des Presets bleiben erhalten. Zähler '
                    'änderst du am einfachsten über „Aus Übergabe '
                    'erstellen“.',
                  ),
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
    );
    if (saved != true) return;
    final name = nameController.text.trim();
    if (name.isEmpty) {
      if (context.mounted) showMessage(context, 'Bitte einen Namen eingeben.');
      return;
    }
    final rooms = roomsController.text
        .split('\n')
        .map((r) => r.trim())
        .where((r) => r.isNotEmpty)
        .toList();
    final dao = ref.read(handoverDaoProvider);
    if (preset == null) {
      await dao.createPreset(
        name: name,
        roomsJson: encodePresetRooms(rooms),
        metersJson: encodePresetMeters(const []),
      );
    } else {
      await dao.updatePreset(preset.copyWith(
        name: name,
        roomsJson: encodePresetRooms(rooms),
      ));
    }
  }
}
