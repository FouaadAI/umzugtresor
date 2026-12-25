/// Raum-Detail: Zustand setzen, Notizen, Mängel mit Fotos erfassen.
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import 'handover_detail_screen.dart';
import 'rooms_screen.dart';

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
    final rooms = ref.watch(roomsProvider(handoverId));
    final room = rooms.valueOrNull?.where((r) => r.id == roomId).firstOrNull;
    final handover = ref.watch(handoverDetailProvider(handoverId));
    final locked = handover.valueOrNull?.signedAt != null;
    final defects = ref.watch(roomDefectsProvider(roomId));
    return Scaffold(
      appBar: AppBar(title: Text(room?.name ?? 'Raum')),
      body: room == null
          ? const Center(child: Text('Raum nicht gefunden.'))
          : ListView(
              children: [
                const SectionHeader('Zustand'),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(
                        value: 'uninspected',
                        label: Text('offen'),
                        icon: Icon(Icons.help_outline),
                      ),
                      ButtonSegment(
                        value: 'ok',
                        label: Text('in Ordnung'),
                        icon: Icon(Icons.check_circle_outline),
                      ),
                      ButtonSegment(
                        value: 'defect',
                        label: Text('Mängel'),
                        icon: Icon(Icons.warning_amber_outlined),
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
                const SectionHeader('Mängel'),
                AsyncValueView<List<HandoverDefectRow>>(
                  value: defects,
                  emptyText: 'Keine Mängel in diesem Raum.',
                  data: (items) => Column(
                    children: [
                      for (final defect in items)
                        _DefectCard(
                          defect: defect,
                          handoverId: handoverId,
                          locked: locked,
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
                      label: const Text('Mangel hinzufügen'),
                    ),
                  ),
                if (!locked)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final confirmed = await showConfirmDialog(
                          context,
                          title: 'Raum löschen?',
                          message:
                              'Der Raum „${room.name}“ wird mit allen Mängeln '
                              'und Fotos gelöscht.',
                        );
                        if (!confirmed) return;
                        await ref
                            .read(handoverDaoProvider)
                            .deleteRoom(roomId);
                        if (context.mounted) Navigator.of(context).pop();
                      },
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Raum löschen'),
                    ),
                  ),
                const SizedBox(height: 24),
              ],
            ),
    );
  }

  Future<void> _addDefect(BuildContext context, WidgetRef ref) async {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    var severity = 'minor';
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Mangel hinzufügen'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  autofocus: true,
                  decoration:
                      const InputDecoration(labelText: 'Bezeichnung *'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descController,
                  maxLines: 3,
                  decoration:
                      const InputDecoration(labelText: 'Beschreibung'),
                ),
                const SizedBox(height: 12),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'minor', label: Text('gering')),
                    ButtonSegment(value: 'major', label: Text('erheblich')),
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
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Hinzufügen'),
            ),
          ],
        ),
      ),
    );
    if (saved != true || titleController.text.trim().isEmpty) return;
    await ref.read(handoverDaoProvider).addDefect(
          roomId: roomId,
          title: titleController.text.trim(),
          description: descController.text.trim(),
          severity: severity,
        );
  }
}

class _DefectCard extends ConsumerWidget {
  const _DefectCard({
    required this.defect,
    required this.handoverId,
    required this.locked,
  });

  final HandoverDefectRow defect;
  final String handoverId;
  final bool locked;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                  defect.severity == 'major' ? 'erheblich' : 'gering',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (!locked)
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: 'Mangel löschen',
                    onPressed: () async {
                      final confirmed = await showConfirmDialog(
                        context,
                        title: 'Mangel löschen?',
                        message:
                            'Der Mangel „${defect.title}“ wird mit allen '
                            'Fotos gelöscht.',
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
              error: (e, _) => Text('Fotos konnten nicht geladen werden: $e'),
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
        showMessage(context, 'Foto konnte nicht importiert werden: $e');
      }
    }
  }
}
