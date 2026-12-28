/// Raum-Detail: Zustand setzen, Notizen, Mängel mit Fotos erfassen.
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:drift/drift.dart' show Value;

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/money.dart';
import 'handover_detail_screen.dart';
import 'rooms_screen.dart';
import '../../../core/utils/user_error.dart';

final roomDefectsProvider =
    StreamProvider.family<List<HandoverDefectRow>, String>((ref, roomId) {
  return ref.watch(handoverDaoProvider).watchDefects(roomId);
});

final defectPhotosProvider =
    StreamProvider.family<List<DefectPhotoRow>, String>((ref, defectId) {
  return ref.watch(handoverDaoProvider).watchPhotos(defectId);
});

class RoomDetailScreen extends ConsumerWidget {
  const RoomDetailScreen({
    super.key,
    required this.handoverId,
    required this.roomId,
  });

  final String handoverId;
  final String roomId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final rooms = ref.watch(roomsProvider(handoverId));
    final room = rooms.valueOrNull?.where((r) => r.id == roomId).firstOrNull;
    final handover = ref.watch(handoverDetailProvider(handoverId));
    final locked = handover.valueOrNull?.signedAt != null;
    final defects = ref.watch(roomDefectsProvider(roomId));
    return Scaffold(
      appBar: AppBar(title: Text(room?.name ?? l10n.roomsRoom)),
      body: room == null
          ? Center(child: Text(l10n.roomsNotFound))
          : ListView(
              children: [
                SectionHeader(l10n.roomsConditionHeader),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SegmentedButton<String>(
                    segments: [
                      ButtonSegment(
                        value: 'uninspected',
                        label: Text(l10n.roomsConditionOpen),
                        icon: const Icon(Icons.help_outline),
                      ),
                      ButtonSegment(
                        value: 'ok',
                        label: Text(l10n.roomsConditionOk),
                        icon: const Icon(Icons.check_circle_outline),
                      ),
                      ButtonSegment(
                        value: 'defect',
                        label: Text(l10n.roomsConditionDefect),
                        icon: const Icon(Icons.warning_amber_outlined),
                      ),
                    ],
                    selected: {room.condition},
                    onSelectionChanged: locked
                        ? null
                        : (selection) async {
                            await ref
                                .read(handoverDaoProvider)
                                .updateRoom(room.copyWith(
                                  condition: selection.first,
                                ));
                          },
                  ),
                ),
                SectionHeader(l10n.roomsDefectsHeader),
                AsyncValueView<List<HandoverDefectRow>>(
                  value: defects,
                  emptyText: l10n.roomsNoDefects,
                  data: (items) => Column(
                    children: [
                      for (final defect in items)
                        _DefectCard(
                          defect: defect,
                          handoverId: handoverId,
                          locked: locked,
                          onEdit: locked
                              ? null
                              : () => _editDefect(context, ref,
                                  existing: defect),
                        ),
                    ],
                  ),
                ),
                if (!locked)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: FilledButton.icon(
                      onPressed: () => _addDefect(context, ref),
                      icon: const Icon(Icons.add),
                      label: Text(l10n.roomsAddDefect),
                    ),
                  ),
                if (!locked)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final confirmed = await showConfirmDialog(
                          context,
                          title: context.l10n.roomsDeleteRoomTitle,
                          message:
                              context.l10n.roomsDeleteRoomMessage(room.name),
                        );
                        if (!confirmed) return;
                        await ref
                            .read(handoverDaoProvider)
                            .deleteRoom(roomId);
                        if (context.mounted) Navigator.of(context).pop();
                      },
                      icon: const Icon(Icons.delete_outline),
                      label: Text(context.l10n.roomsDeleteRoom),
                    ),
                  ),
                const SizedBox(height: 24),
              ],
            ),
    );
  }

  Future<void> _addDefect(BuildContext context, WidgetRef ref) =>
      _editDefect(context, ref);

  /// Mangel anlegen oder bearbeiten — inkl. optionaler Reparaturkosten
  /// für die Kautionsabrechnung (Paket D2, §10.1). Leeres Kostenfeld =
  /// „nicht beziffert", kein stiller 0-€-Wert.
  Future<void> _editDefect(
    BuildContext context,
    WidgetRef ref, {
    HandoverDefectRow? existing,
  }) async {
    final titleController =
        TextEditingController(text: existing?.title ?? '');
    final descController =
        TextEditingController(text: existing?.description ?? '');
    final costController = TextEditingController(
      text: existing?.repairCostCents != null
          ? moneyControllerText(existing!.repairCostCents)
          : '',
    );
    var severity = existing?.severity ?? 'minor';
    String? costError;
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(existing == null
              ? context.l10n.roomsAddDefect
              : context.l10n.roomsDefectEditTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  autofocus: true,
                  decoration: InputDecoration(
                      labelText: context.l10n.roomsDefectTitleLabel),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descController,
                  maxLines: 3,
                  decoration: InputDecoration(
                      labelText: context.l10n.roomsDefectDescLabel),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: costController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: context.l10n.roomsDefectCostLabel,
                    suffixText: '€',
                    helperText: context.l10n.roomsDefectCostHelper,
                    errorText: costError,
                  ),
                ),
                const SizedBox(height: 12),
                SegmentedButton<String>(
                  segments: [
                    ButtonSegment(
                        value: 'minor',
                        label: Text(context.l10n.defectsSeverityMinor)),
                    ButtonSegment(
                        value: 'major',
                        label: Text(context.l10n.defectsSeverityMajor)),
                  ],
                  selected: {severity},
                  onSelectionChanged: (s) =>
                      setState(() => severity = s.first),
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
              onPressed: () {
                final costText = costController.text.trim();
                if (costText.isNotEmpty &&
                    parseGermanAmountToCents(costText) == null) {
                  setState(() => costError =
                      context.l10n.roomsDefectCostInvalid);
                  return;
                }
                Navigator.of(context).pop(true);
              },
              child: Text(existing == null
                  ? context.l10n.add
                  : context.l10n.save),
            ),
          ],
        ),
      ),
    );
    if (saved != true || titleController.text.trim().isEmpty) return;
    final costText = costController.text.trim();
    final costCents =
        costText.isEmpty ? null : parseGermanAmountToCents(costText);
    final dao = ref.read(handoverDaoProvider);
    if (existing == null) {
      await dao.addDefect(
        roomId: roomId,
        title: titleController.text.trim(),
        description: descController.text.trim(),
        severity: severity,
        repairCostCents: costCents,
      );
    } else {
      await dao.updateDefect(existing.copyWith(
        title: titleController.text.trim(),
        description: descController.text.trim(),
        severity: severity,
        repairCostCents: Value(costCents),
      ));
    }
  }
}

class _DefectCard extends ConsumerWidget {
  const _DefectCard({
    required this.defect,
    required this.handoverId,
    required this.locked,
    this.onEdit,
  });

  final HandoverDefectRow defect;
  final String handoverId;
  final bool locked;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final photos = ref.watch(defectPhotosProvider(defect.id));
    final mediaStore = ref.watch(mediaStoreProvider);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  defect.severity == 'major'
                      ? Icons.warning_amber
                      : Icons.info_outline,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    defect.title,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Text(
                  defect.severity == 'major'
                      ? l10n.defectsSeverityMajor
                      : l10n.defectsSeverityMinor,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (!locked && onEdit != null)
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    tooltip: l10n.roomsDefectEditTitle,
                    onPressed: onEdit,
                  ),
                if (!locked)
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: l10n.roomsDefectDeleteTooltip,
                    onPressed: () async {
                      final confirmed = await showConfirmDialog(
                        context,
                        title: l10n.roomsDefectDeleteTitle,
                        message: l10n.roomsDefectDeleteMessage(defect.title),
                      );
                      if (!confirmed) return;
                      await ref
                          .read(handoverDaoProvider)
                          .deleteDefect(defect.id);
                    },
                  ),
              ],
            ),
            if (defect.description.isNotEmpty)
              Text(defect.description),
            Text(
              defect.repairCostCents != null
                  ? l10n.roomsRepairCostLine(formatMoneyCents(
                      defect.repairCostCents!, l10n.localeName))
                  : l10n.roomsRepairCostUnknown,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            photos.when(
              data: (items) => Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final photo in items)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        File(mediaStore.resolve(photo.photoPath
                            .replaceFirst('media/', 'media/thumbs/'))),
                        width: 72,
                        height: 72,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Image.file(
                          File(mediaStore.resolve(photo.photoPath)),
                          width: 72,
                          height: 72,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  if (!locked)
                    InkWell(
                      onTap: () => _addPhoto(context, ref),
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Theme.of(context).colorScheme.outline,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.add_a_photo_outlined),
                      ),
                    ),
                ],
              ),
              loading: () => const CircularProgressIndicator(),
              error: (e, _) => Text(errorWithDetail(
                  e, l10n.roomsPhotosLoadFailed,
                  l10n: l10n)),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addPhoto(BuildContext context, WidgetRef ref) async {
    final stripExif = ref.read(stripExifSettingProvider).valueOrNull ?? true;
    try {
      final imported = await ref
          .read(photoImportServiceProvider)
          .importFromPicker(stripExif: stripExif);
      if (imported == null) return;
      await ref.read(handoverDaoProvider).addPhoto(
            defectId: defect.id,
            photoPath: imported.relativePath,
            photoSha256: imported.sha256,
          );
    } catch (e) {
      if (context.mounted) {
        showMessage(
          context,
          errorWithDetail(e, context.l10n.roomsPhotoImportFailed,
              l10n: context.l10n),
        );
      }
    }
  }
}
