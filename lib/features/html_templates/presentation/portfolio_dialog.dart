/// Dialog „Bewerbungsmappe bauen" (Paket 2, Spezifikation §10.12):
/// Aus einem Lebenslauf-Entwurf, optional einem Deckblatt- und einem
/// Anschreiben-Entwurf sowie ausgewählten Tresor-Dokumenten
/// (Zeugnisse als PDF oder Bild) entsteht eine kombinierte PDF, die
/// im Tresor abgelegt wird. Ehrliche Grenze: Andere Dateiformate
/// (z. B. DOCX) lassen sich nicht einbetten und stehen deshalb nicht
/// zur Auswahl; nicht lesbare Anhänge werden im Ergebnis mit Grund
/// genannt statt still ausgelassen.
library;

import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/templates/block_model.dart';
import '../../../core/templates/template_engine.dart';
import '../../../core/templates/template_pdf.dart';
import '../application/application_portfolio.dart';
import '../application/html_template_service.dart';
import '../../../core/utils/user_error.dart';

/// Paket-IDs, deren Entwürfe als Anschreiben-Teil wählbar sind.
const Set<String> portfolioCoverLetterPackages = {
  'anschreiben_job',
  'initiativbewerbung',
};

/// Paket-ID des Deckblatt-Teils.
const String portfolioCoverSheetPackage = 'deckblatt_bewerbungsmappe';

Future<void> showPortfolioDialog({
  required BuildContext context,
  required HtmlTemplateDraft cvDraft,
  required TemplatePackage cvPackage,
  required Future<Uint8List> Function() buildCvPdf,
}) {
  return showDialog<void>(
    context: context,
    builder: (context) => _PortfolioDialog(
      cvDraft: cvDraft,
      cvPackage: cvPackage,
      buildCvPdf: buildCvPdf,
    ),
  );
}

class _PortfolioDialog extends ConsumerStatefulWidget {
  const _PortfolioDialog({
    required this.cvDraft,
    required this.cvPackage,
    required this.buildCvPdf,
  });

  final HtmlTemplateDraft cvDraft;
  final TemplatePackage cvPackage;
  final Future<Uint8List> Function() buildCvPdf;

  @override
  ConsumerState<_PortfolioDialog> createState() => _PortfolioDialogState();
}

class _PortfolioDialogState extends ConsumerState<_PortfolioDialog> {
  final _renderer = const PwTemplatePdfRenderer();

  bool _loading = true;
  bool _building = false;
  String? _error;
  List<HtmlTemplateDraft> _coverSheets = const [];
  List<HtmlTemplateDraft> _coverLetters = const [];
  List<VaultDocumentRow> _vaultDocs = const [];
  String? _coverSheetId;
  String? _coverLetterId;
  final Set<String> _selectedDocs = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final rows = await ref.read(templateDaoProvider).allDocuments();
      final drafts = <HtmlTemplateDraft>[];
      for (final row in rows) {
        final draft = HtmlTemplateDraft.fromRow(row);
        if (draft != null && draft.docId != widget.cvDraft.docId) {
          drafts.add(draft);
        }
      }
      final docs =
          await ref.read(vaultDaoProvider).watchDocuments().first;
      if (!mounted) return;
      setState(() {
        _coverSheets = drafts
            .where((d) => d.packageId == portfolioCoverSheetPackage)
            .toList();
        _coverLetters = drafts
            .where((d) => portfolioCoverLetterPackages.contains(d.packageId))
            .toList();
        _vaultDocs = docs
            .where((d) =>
                d.filePath != null &&
                (d.mimeType == 'application/pdf' ||
                    d.mimeType.startsWith('image/')))
            .toList();
        _loading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = userErrorText(e);
          _loading = false;
        });
      }
    }
  }

  /// Rendert einen anderen Engine-Entwurf zu PDF-Bytes (Blöcke aus dem
  /// Snapshot oder frisch aus den Werten; Signaturbilder wie im Editor).
  Future<Uint8List> _renderDraft(HtmlTemplateDraft draft) async {
    final service = ref.read(htmlTemplateServiceProvider);
    final package = await service.loadPackage(draft.packageId);
    if (package == null) {
      throw StateError('Die Vorlage "${draft.packageId}" fehlt.');
    }
    final blocks =
        draft.blocks ?? renderTemplate(package, draft.values).blocks;
    final images = <String, Uint8List>{};
    final mediaStore = ref.read(mediaStoreProvider);
    for (final block in blocks) {
      if (block is! SignatureBlock) continue;
      final signatureId = draft.values[block.fieldKey]?.toString() ?? '';
      if (signatureId.isEmpty) continue;
      final signature =
          await ref.read(signatureDaoProvider).getSignature(signatureId);
      if (signature == null) continue;
      try {
        images[block.fieldKey] =
            Uint8List.fromList(await mediaStore.readBytes(signature.pngPath));
      } catch (_) {
        // Fehlende Signaturdatei: Linie statt Bild.
      }
    }
    return _renderer.render(
      blocks: blocks,
      options: TemplateRenderOptions(
        blackAndWhite: draft.blackAndWhite,
        pageMarginPt: package.stylesheet.pageMarginPt ?? 42,
      ),
      signatureImages: images,
    );
  }

  Future<void> _build() async {
    setState(() => _building = true);
    try {
      HtmlTemplateDraft? byId(List<HtmlTemplateDraft> list, String? id) {
        for (final d in list) {
          if (d.docId == id) return d;
        }
        return null;
      }

      final coverSheet = byId(_coverSheets, _coverSheetId);
      final coverLetter = byId(_coverLetters, _coverLetterId);
      final attachments = <PortfolioAttachment>[];
      final fileService = ref.read(documentFileServiceProvider);
      for (final doc in _vaultDocs) {
        if (!_selectedDocs.contains(doc.id)) continue;
        attachments.add(PortfolioAttachment(
          title: doc.title,
          kind: doc.mimeType == 'application/pdf'
              ? PortfolioAttachmentKind.pdf
              : PortfolioAttachmentKind.image,
          bytes: await fileService.readBytes(doc),
        ));
      }
      final result = await buildApplicationPortfolio(
        coverSheetPdf:
            coverSheet == null ? null : await _renderDraft(coverSheet),
        coverLetterPdf:
            coverLetter == null ? null : await _renderDraft(coverLetter),
        cvPdf: await widget.buildCvPdf(),
        attachments: attachments,
      );
      final mediaStore = ref.read(mediaStoreProvider);
      final id = 'mappe-${DateTime.now().millisecondsSinceEpoch}';
      final relPath = mediaStore.mediaRelativePath(id, 'pdf');
      await mediaStore.writeAtomic(relPath, result.bytes);
      final vaultDoc = await ref.read(vaultDaoProvider).addDocument(
            title: 'Bewerbungsmappe — ${widget.cvDraft.title}',
            category: 'other',
            filePath: relPath,
            fileSha256: sha256.convert(result.bytes).toString(),
            mimeType: 'application/pdf',
            fileSizeBytes: result.bytes.length,
          );
      if (!mounted) return;
      Navigator.pop(context);
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Bewerbungsmappe erstellt'),
          content: SingleChildScrollView(
            child: Text(
              'Die Mappe liegt im Tresor (${result.totalPages} Seiten):\n\n'
              '${result.parts.map((p) => '• ${p.label} — ${p.pageCount} Seite(n)').join('\n')}'
              '${result.skipped.isEmpty ? '' : '\n\nNicht übernommen:\n${result.skipped.map((s) => '• ${s.title}: ${s.reason}').join('\n')}'}',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Hier bleiben'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                context.go('/vault/doc/${vaultDoc.id}/view');
              },
              child: const Text('Im Tresor ansehen'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (mounted) showMessage(context, operationFailedText(e, 'Erstellen'));
    } finally {
      if (mounted) setState(() => _building = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Bewerbungsmappe bauen'),
      content: SizedBox(
        width: 420,
        child: _loading
            ? const SizedBox(
                height: 120,
                child: Center(child: CircularProgressIndicator()))
            : _error != null
                ? Text('Die Auswahl konnte nicht geladen werden.\n$_error')
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Reihenfolge: Deckblatt, Anschreiben, dieser '
                          'Lebenslauf, dann die Zeugnisse. Zeugnisse '
                          'werden als PDF-Seiten (Text bleibt erhalten) '
                          'oder als Bildseiten übernommen — andere '
                          'Formate (z. B. DOCX) lassen sich nicht '
                          'einbetten und stehen nicht zur Auswahl.',
                        ),
                        const SizedBox(height: 16),
                        _draftDropdown(
                          label: 'Deckblatt (Entwurf)',
                          drafts: _coverSheets,
                          value: _coverSheetId,
                          onChanged: (v) => setState(() => _coverSheetId = v),
                        ),
                        _draftDropdown(
                          label: 'Anschreiben (Entwurf)',
                          drafts: _coverLetters,
                          value: _coverLetterId,
                          onChanged: (v) =>
                              setState(() => _coverLetterId = v),
                        ),
                        const SizedBox(height: 8),
                        Text('Zeugnisse aus dem Tresor',
                            style: Theme.of(context).textTheme.titleSmall),
                        if (_vaultDocs.isEmpty)
                          const Text(
                              'Keine PDF- oder Bild-Dokumente im Tresor.')
                        else
                          for (final doc in _vaultDocs)
                            CheckboxListTile(
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              title: Text(doc.title),
                              subtitle: Text(doc.mimeType == 'application/pdf'
                                  ? 'PDF'
                                  : 'Bild'),
                              value: _selectedDocs.contains(doc.id),
                              onChanged: (v) => setState(() {
                                if (v == true) {
                                  _selectedDocs.add(doc.id);
                                } else {
                                  _selectedDocs.remove(doc.id);
                                }
                              }),
                            ),
                      ],
                    ),
                  ),
      ),
      actions: [
        TextButton(
          onPressed: _building ? null : () => Navigator.pop(context),
          child: const Text('Abbrechen'),
        ),
        FilledButton(
          onPressed: _building || _loading || _error != null ? null : _build,
          child: Text(_building ? 'Wird erstellt …' : 'Mappe erstellen'),
        ),
      ],
    );
  }

  Widget _draftDropdown({
    required String label,
    required List<HtmlTemplateDraft> drafts,
    required String? value,
    required ValueChanged<String?> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String?>(
        initialValue: value,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        items: [
          const DropdownMenuItem<String?>(
              value: null, child: Text('— keins —')),
          for (final d in drafts)
            DropdownMenuItem<String?>(value: d.docId, child: Text(d.title)),
        ],
        onChanged: onChanged,
      ),
    );
  }
}
