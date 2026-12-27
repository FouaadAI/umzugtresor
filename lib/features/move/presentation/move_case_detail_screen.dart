/// Detail einer Retouren-/Schadensakte (Paket 3): Status pflegen,
/// Fotos hinzufügen/ansehen (Import wie bei den DefectPhotos über
/// PhotoImportService/MediaStore), Kaufbeleg aus dem Tresor verknüpfen
/// (VaultDao wird nur lesend genutzt).
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/money.dart';
import '../../../core/utils/user_error.dart';
import 'move_cases_screen.dart';

final moveCasePhotosProvider =
    StreamProvider.family<List<MoveCasePhotoRow>, String>((ref, caseId) {
      return ref.watch(moveDaoProvider).watchCasePhotos(caseId);
    });

final vaultDocumentsProvider = StreamProvider<List<VaultDocumentRow>>((ref) {
  return ref.watch(vaultDaoProvider).watchDocuments();
});

class MoveCaseDetailScreen extends ConsumerStatefulWidget {
  const MoveCaseDetailScreen({
    super.key,
    required this.moveId,
    required this.caseId,
  });

  final String moveId;
  final String caseId;

  @override
  ConsumerState<MoveCaseDetailScreen> createState() =>
      _MoveCaseDetailScreenState();
}

class _MoveCaseDetailScreenState extends ConsumerState<MoveCaseDetailScreen> {
  MoveCaseRow? _moveCase;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final c = await ref.read(moveDaoProvider).getCase(widget.caseId);
    if (!mounted) return;
    setState(() {
      _moveCase = c;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final moveCase = _moveCase;
    final photos = ref.watch(moveCasePhotosProvider(widget.caseId));
    final mediaStore = ref.watch(mediaStoreProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(moveCase?.title ?? 'Vorgang'),
        actions: [
          if (moveCase != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Vorgang löschen',
              onPressed: () async {
                final confirmed = await showConfirmDialog(
                  context,
                  title: 'Vorgang löschen?',
                  message:
                      'Der Vorgang „${moveCase.title}“ wird mit '
                      'seinen Foto-Einträgen endgültig gelöscht.',
                );
                if (!confirmed) return;
                await ref.read(moveDaoProvider).deleteCase(moveCase.id);
                if (context.mounted) Navigator.of(context).pop();
              },
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : moveCase == null
          ? const Center(child: Text('Vorgang nicht gefunden.'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    moveCase.type == 'damage'
                        ? Icons.broken_image_outlined
                        : Icons.assignment_return_outlined,
                  ),
                  title: Text(
                    '${moveCaseTypeLabel(moveCase.type)} · '
                    '${moveCaseStatusLabel(moveCase.status)}',
                  ),
                  subtitle: Text(
                    '${moveCase.description}'
                    '${moveCase.amountCents != null ? '\nBetrag: ${formatCentsDeWithCurrency(moveCase.amountCents!)}' : ''}',
                  ),
                ),
                const SectionHeader('Status'),
                SegmentedButton<String>(
                  segments: [
                    for (final s in moveCaseStatusValues)
                      ButtonSegment(
                        value: s,
                        label: Text(moveCaseStatusLabel(s)),
                      ),
                  ],
                  selected: {moveCase.status},
                  onSelectionChanged: (s) async {
                    await ref
                        .read(moveDaoProvider)
                        .setCaseStatus(moveCase.id, s.first);
                    await _reload();
                  },
                ),
                const SectionHeader('Kaufbeleg aus dem Tresor'),
                _LinkedDocumentTile(moveCase: moveCase, onChanged: _reload),
                const SectionHeader('Fotos'),
                photos.when(
                  data: (list) => Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final photo in list)
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(
                                File(
                                  mediaStore.resolve(
                                    photo.photoPath.replaceFirst(
                                      'media/',
                                      'media/thumbs/',
                                    ),
                                  ),
                                ),
                                width: 96,
                                height: 96,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 96,
                                  height: 96,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.surfaceContainerHighest,
                                  child: const Icon(
                                    Icons.image_not_supported_outlined,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              right: 0,
                              top: 0,
                              child: IconButton(
                                icon: const Icon(Icons.close, size: 18),
                                tooltip: 'Foto entfernen',
                                onPressed: () async {
                                  await ref
                                      .read(moveDaoProvider)
                                      .deleteCasePhoto(photo.id);
                                },
                              ),
                            ),
                          ],
                        ),
                      InkWell(
                        onTap: () => _addPhoto(context),
                        child: Container(
                          width: 96,
                          height: 96,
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
                  error: (e, _) => Text(
                    errorWithDetail(e, 'Fotos konnten nicht geladen werden'),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
    );
  }

  Future<void> _addPhoto(BuildContext context) async {
    final stripExif = ref.read(stripExifSettingProvider).valueOrNull ?? true;
    try {
      final imported = await ref
          .read(photoImportServiceProvider)
          .importFromPicker(stripExif: stripExif);
      if (imported == null) return;
      await ref
          .read(moveDaoProvider)
          .addCasePhoto(
            caseId: widget.caseId,
            photoPath: imported.relativePath,
            photoSha256: imported.sha256,
          );
    } catch (e) {
      if (context.mounted) {
        showMessage(
          context,
          errorWithDetail(e, 'Foto konnte nicht importiert werden'),
        );
      }
    }
  }
}

class _LinkedDocumentTile extends ConsumerWidget {
  const _LinkedDocumentTile({required this.moveCase, required this.onChanged});

  final MoveCaseRow moveCase;
  final Future<void> Function() onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docs = ref.watch(vaultDocumentsProvider);
    return docs.when(
      data: (list) {
        final linked = list
            .where((d) => d.id == moveCase.linkedDocumentId)
            .firstOrNull;
        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.receipt_long_outlined),
          title: Text(linked?.title ?? 'Kein Beleg verknüpft'),
          subtitle: Text(
            linked != null
                ? 'Kaufbeleg aus dem Tresor'
                : 'Optional: Rechnung/Kaufbeleg verknüpfen',
          ),
          trailing: TextButton(
            onPressed: () async {
              final picked = await showDialog<String?>(
                context: context,
                builder: (context) => SimpleDialog(
                  title: const Text('Beleg wählen'),
                  children: [
                    SimpleDialogOption(
                      onPressed: () => Navigator.of(context).pop(''),
                      child: const Text('Keine Verknüpfung'),
                    ),
                    for (final d in list)
                      SimpleDialogOption(
                        onPressed: () => Navigator.of(context).pop(d.id),
                        child: Text(d.title),
                      ),
                  ],
                ),
              );
              if (picked == null) return;
              await ref
                  .read(moveDaoProvider)
                  .setCaseLinkedDocument(
                    moveCase.id,
                    picked.isEmpty ? null : picked,
                  );
              await onChanged();
            },
            child: const Text('Ändern'),
          ),
        );
      },
      loading: () => const ListTile(title: Text('Tresor wird geladen …')),
      error: (e, _) =>
          const ListTile(title: Text('Tresor konnte nicht geladen werden.')),
    );
  }
}
