/// Detail einer Retouren-/Schadensakte (Paket 3): Status pflegen,
/// Fotos hinzufügen/ansehen (Import wie bei den DefectPhotos über
/// PhotoImportService/MediaStore), Kaufbeleg aus dem Tresor verknüpfen
/// (VaultDao wird nur lesend genutzt).
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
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
    final l10n = context.l10n;
    final moveCase = _moveCase;
    final photos = ref.watch(moveCasePhotosProvider(widget.caseId));
    final mediaStore = ref.watch(mediaStoreProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(moveCase?.title ?? l10n.moveCaseFallbackTitle),
        actions: [
          if (moveCase != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: l10n.moveCaseDeleteTooltip,
              onPressed: () async {
                final confirmed = await showConfirmDialog(
                  context,
                  title: l10n.moveCaseDeleteTitle,
                  message: l10n.moveCaseDeleteMessage(moveCase.title),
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
          ? Center(child: Text(l10n.moveCaseNotFound))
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
                    '${moveCaseTypeLabel(l10n, moveCase.type)} · '
                    '${moveCaseStatusLabel(l10n, moveCase.status)}',
                  ),
                  subtitle: Text(
                    '${moveCase.description}'
                    '${moveCase.amountCents != null ? l10n.moveCaseAmountLine(formatMoneyCents(moveCase.amountCents!, l10n.localeName)) : ''}',
                  ),
                ),
                SectionHeader(l10n.moveSectionStatus),
                SegmentedButton<String>(
                  segments: [
                    for (final s in moveCaseStatusValues)
                      ButtonSegment(
                        value: s,
                        label: Text(moveCaseStatusLabel(l10n, s)),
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
                SectionHeader(l10n.moveCaseSectionReceipt),
                _LinkedDocumentTile(moveCase: moveCase, onChanged: _reload),
                SectionHeader(l10n.moveCaseSectionPhotos),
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
                                tooltip: l10n.moveCasePhotoRemoveTooltip,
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
                    errorWithDetail(
                      e,
                      l10n.moveCasePhotosLoadFailed,
                      l10n: l10n,
                    ),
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
          errorWithDetail(
            e,
            context.l10n.moveCasePhotoImportFailed,
            l10n: context.l10n,
          ),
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
    final l10n = context.l10n;
    final docs = ref.watch(vaultDocumentsProvider);
    return docs.when(
      data: (list) {
        final linked = list
            .where((d) => d.id == moveCase.linkedDocumentId)
            .firstOrNull;
        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.receipt_long_outlined),
          title: Text(linked?.title ?? l10n.moveCaseNoReceiptLinked),
          subtitle: Text(
            linked != null
                ? l10n.moveCaseSectionReceipt
                : l10n.moveCaseLinkReceiptHint,
          ),
          trailing: TextButton(
            onPressed: () async {
              final picked = await showDialog<String?>(
                context: context,
                builder: (context) => SimpleDialog(
                  title: Text(l10n.moveCasePickReceiptTitle),
                  children: [
                    SimpleDialogOption(
                      onPressed: () => Navigator.of(context).pop(''),
                      child: Text(l10n.moveCaseNoLink),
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
            child: Text(l10n.moveCaseChangeButton),
          ),
        );
      },
      loading: () => ListTile(title: Text(l10n.moveCaseVaultLoading)),
      error: (e, _) => ListTile(title: Text(l10n.moveCaseVaultError)),
    );
  }
}
