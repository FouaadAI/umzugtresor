/// Wohnungs-Presets (Paket 3): wiederverwendbare Raumlisten und
/// Standard-Zähler verwalten, Presets aus bestehenden Übergaben
/// erstellen und im Übergabe-Formular zum Vorbefüllen nutzen.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../domain/preset_data.dart';
import 'meters_screen.dart' show meterTypeLabelLocalized;

final handoverPresetsProvider = StreamProvider<List<HandoverPresetRow>>((ref) {
  return ref.watch(handoverDaoProvider).watchPresets();
});

class HandoverPresetsScreen extends ConsumerWidget {
  const HandoverPresetsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final presets = ref.watch(handoverPresetsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.handoverPresetsTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateMenu(context, ref),
        icon: const Icon(Icons.add),
        label: Text(l10n.handoverPresetAdd),
      ),
      body: AsyncValueView<List<HandoverPresetRow>>(
        value: presets,
        emptyText: l10n.handoverPresetsEmpty,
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
                  '${l10n.handoverPresetRoomsLine(rooms.length, rooms.join(', '))}'
                  '${meters.isNotEmpty ? '\n${l10n.handoverPresetMetersLine(meters.length, meters.map((m) => meterTypeLabelLocalized(l10n, m.type)).join(', '))}' : ''}',
                ),
                isThreeLine: meters.isNotEmpty,
                trailing: PopupMenuButton<String>(
                  onSelected: (action) async {
                    if (action == 'edit') {
                      await _showEditDialog(context, ref, preset);
                    } else if (action == 'delete') {
                      final confirmed = await showConfirmDialog(
                        context,
                        title: context.l10n.handoverPresetDeleteTitle,
                        message: context.l10n
                            .handoverPresetDeleteMessage(preset.name),
                      );
                      if (confirmed) {
                        await ref
                            .read(handoverDaoProvider)
                            .deletePreset(preset.id);
                      }
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                        value: 'edit', child: Text(context.l10n.edit)),
                    PopupMenuItem(
                        value: 'delete', child: Text(context.l10n.delete)),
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
              title: Text(context.l10n.handoverPresetManual),
              subtitle: Text(context.l10n.handoverPresetManualSubtitle),
              onTap: () => Navigator.of(context).pop('manual'),
            ),
            ListTile(
              leading: const Icon(Icons.copy_outlined),
              title: Text(context.l10n.handoverPresetFromHandover),
              subtitle: Text(context.l10n.handoverPresetFromSubtitle),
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
      showMessage(context, context.l10n.handoverNoHandoverYet);
      return;
    }
    final picked = await showDialog<HandoverRow>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(context.l10n.handoverPresetChooseHandover),
        children: [
          for (final h in handovers)
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(h),
              child: Text(
                '${h.propertyAddress.isEmpty ? context.l10n.handoverNoAddress : h.propertyAddress} · '
                '${h.type == 'move_in' ? context.l10n.handoverMoveIn : context.l10n.handoverMoveOut} · '
                '${formatDate(DateTime.fromMillisecondsSinceEpoch(h.handoverDate), context.l10n.localeName)}',
              ),
            ),
        ],
      ),
    );
    if (picked == null || !context.mounted) return;
    final nameController = TextEditingController(
      text: picked.propertyAddress.isEmpty
          ? context.l10n.handoverPresetDefaultName
          : context.l10n.handoverPresetNameFrom(picked.propertyAddress),
    );
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.handoverPresetNameTitle),
        content: TextField(
          controller: nameController,
          decoration:
              InputDecoration(labelText: context.l10n.handoverPresetNameLabel),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.handoverPresetCreate),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final name = nameController.text.trim();
    if (name.isEmpty) return;
    await dao.createPresetFromHandover(handoverId: picked.id, name: name);
    if (context.mounted) {
      showMessage(context, context.l10n.handoverPresetCreated(name));
    }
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
        title: Text(preset == null
            ? context.l10n.handoverPresetCreateTitle
            : context.l10n.handoverPresetEditTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                    labelText: context.l10n.handoverPresetNameStarLabel),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: roomsController,
                maxLines: 6,
                decoration: InputDecoration(
                  labelText: context.l10n.handoverPresetRoomsLabel,
                  hintText: context.l10n.handoverPresetRoomsHint,
                ),
              ),
              if (preset != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(context.l10n.handoverPresetMetersKept),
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
    );
    if (saved != true) return;
    final name = nameController.text.trim();
    if (name.isEmpty) {
      if (context.mounted) {
        showMessage(context, context.l10n.handoverPresetNameRequired);
      }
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
