/// Dokument-Viewer (v1.2, Spezifikation §10.8): zeigt die gespeicherte
/// Datei je Typ — PDF-Seiten blättern/zoomen, Bild mit Zoom, Text/
/// Markdown als Rohtext oder gerenderte Vorschau, DOCX als Textansicht,
/// sonstige Dateien als Metadaten mit Teilen-Button.
///
/// Die Markdown-Vorschau lädt nichts aus dem Netz: Bilder aus Netz-URLs
/// werden nicht geladen und Links werden nicht geöffnet (die einzige
/// Netzfunktion der App ist die Update-Prüfung, §13) — nur lokale
/// Bilddateien neben dem Dokument werden angezeigt.
library;

import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/contracts/editor/editor_ports.dart';
import '../../../core/contracts/editor/rich_document.dart';
import '../../../core/database/database.dart';
import '../../../core/docs/csv_document.dart';
import '../../../core/docs/docx_text.dart';
import '../../../core/docs/text_codec.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_raster_tools.dart';
import '../../../core/utils/dates.dart';
import '../application/pdf_tools_service.dart';
import 'document_kind.dart';
import 'rich_document_view.dart';
import 'vault_home_screen.dart';
import '../../../core/utils/user_error.dart';

class DocumentViewerScreen extends ConsumerStatefulWidget {
  const DocumentViewerScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<DocumentViewerScreen> createState() =>
      _DocumentViewerScreenState();
}

class _DocumentViewerScreenState extends ConsumerState<DocumentViewerScreen> {
  VaultDocumentRow? _doc;
  DocumentKind _kind = DocumentKind.other;
  String? _error;
  bool _loading = true;

  // PDF-Zustand
  int _pageCount = 0;
  int _page = 1;
  RenderedPage? _rendered;
  bool _pageBusy = false;

  // Bild-/Text-/DOCX-Zustand
  Uint8List? _bytes;
  String? _text;
  List<String>? _paragraphs;
  bool _showPreview = false;

  // CSV-/Herkunfts-Zustand (§10.21)
  CsvTable? _csvTable;
  ExternalDocumentRow? _external;

  // Rich-Text-Zustand (Paket F)
  RichDocument? _richDocument;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final service = ref.read(documentFileServiceProvider);
      final doc = await service.loadDocument(widget.id);
      final kind = documentKindOf(doc);
      final external =
          await ref.read(externalDocumentDaoProvider).byDocumentId(doc.id);
      setState(() {
        _doc = doc;
        _kind = kind;
        _external = external;
      });
      switch (kind) {
        case DocumentKind.pdf:
          final absPath = ref.read(mediaStoreProvider).resolve(doc.filePath!);
          final count = await ref
              .read(pdfToolsServiceProvider)
              .pageCount(absPath);
          setState(() => _pageCount = count);
          await _renderPage(1);
        case DocumentKind.image:
          final bytes = await service.readBytes(doc);
          setState(() => _bytes = bytes);
        case DocumentKind.markdown || DocumentKind.text:
          final bytes = await service.readBytes(doc);
          // Kodierungs-bewusst (§10.21): UTF-16/Latin-1-Dateien werden
          // lesbar statt als Fehler abgelehnt; UTF-8-Verhalten gleich.
          setState(() => _text = TextCodec.decode(bytes).text);
        case DocumentKind.csv:
          final bytes = await service.readBytes(doc);
          setState(() => _csvTable = parseCsvBytes(bytes));
        case DocumentKind.docx:
          final bytes = await service.readBytes(doc);
          setState(() => _paragraphs = extractDocxParagraphs(bytes));
        case DocumentKind.utdoc:
          final rich = await ref.read(utdocStoreProvider).load(widget.id);
          if (rich == null) {
            setState(
              () => _error = context.l10n.docRichReadError,
            );
          } else {
            setState(() => _richDocument = rich);
          }
        case DocumentKind.other:
          break;
      }
    } on FormatException {
      setState(
        () => _error = context.l10n.docInvalidUtf8View,
      );
    } on TextCodecException {
      setState(
        () => _error = context.l10n.docInvalidUtf8View,
      );
    } catch (e) {
      setState(() => _error = errorWithDetail(
          e, context.l10n.docLoadFailed,
          l10n: context.l10n));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _renderPage(int page) async {
    final doc = _doc;
    if (doc?.filePath == null) return;
    setState(() => _pageBusy = true);
    try {
      final absPath = ref.read(mediaStoreProvider).resolve(doc!.filePath!);
      final rendered = await ref
          .read(pdfToolsServiceProvider)
          .renderPage(absPath, page, dpi: mergeDpi);
      setState(() {
        _page = page;
        _rendered = rendered;
      });
    } catch (e) {
      setState(() => _error = errorWithDetail(
          e, context.l10n.docPageRenderFailed,
          l10n: context.l10n));
    } finally {
      if (mounted) setState(() => _pageBusy = false);
    }
  }

  Future<void> _share() async {
    final doc = _doc;
    if (doc?.filePath == null) return;
    try {
      await shareFile(
        ref.read(mediaStoreProvider).resolve(doc!.filePath!),
        subject: doc.title,
      );
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, context.l10n.vaultShare,
              l10n: context.l10n),
        );
      }
    }
  }

  /// Export eines Rich-Text-Dokuments (Paket F) über die Export-Ports
  /// und das bestehende SAF-/Share-Muster.
  Future<void> _exportRich(DocumentExportFormat format) async {
    final document = _richDocument;
    if (document == null) return;
    final port = ref
        .read(utdocExportPortsProvider)
        .firstWhere((p) => p.format == format);
    try {
      final bytes = await port.export(document);
      final fileName =
          '${port.suggestedBaseName(document)}.${format.fileExtension}';
      final fallback = await ref
          .read(mediaStoreProvider)
          .writeAtomic('exports/$fileName', bytes);
      final outcome = await exportBytesViaSaf(
        fileName: fileName,
        bytes: bytes,
        fallbackSharePath: fallback.path,
      );
      if (mounted) {
        final l10n = context.l10n;
        showMessage(
          context,
          switch (outcome) {
            ExportOutcome.saved => l10n.docExportSaved(fileName),
            ExportOutcome.shared => l10n.docExportShared(fileName),
            ExportOutcome.cancelled => l10n.docExportCancelled,
          },
        );
      }
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, context.l10n.docExportOperation,
              l10n: context.l10n),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final doc = _doc;
    return Scaffold(
      appBar: AppBar(
        title: Text(doc?.title ?? l10n.docFallbackTitle),
        actions: [
          if (doc?.filePath != null)
            IconButton(
              icon: const Icon(Icons.share_outlined),
              tooltip: l10n.vaultShare,
              onPressed: _share,
            ),
          if (doc != null && isEditableText(doc))
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: l10n.docEditText,
              onPressed: () => context.go('/vault/doc/${doc.id}/edit'),
            ),
          if (doc != null && isEditableText(doc))
            IconButton(
              icon: const Icon(Icons.article_outlined),
              tooltip: l10n.extDocOpenEditor,
              onPressed: () => context.go('/vault/doc/${doc.id}/text-edit'),
            ),
          if (doc != null && isCsvDocument(doc))
            IconButton(
              icon: const Icon(Icons.grid_on_outlined),
              tooltip: l10n.csvEditorTitle,
              onPressed: () => context.go('/vault/doc/${doc.id}/csv-edit'),
            ),
          if (doc != null && _kind == DocumentKind.docx)
            IconButton(
              icon: const Icon(Icons.view_list_outlined),
              tooltip: l10n.docxStructTitle,
              onPressed: () => context.go('/vault/doc/${doc.id}/struct-edit'),
            ),
          if (doc != null && isEditableText(doc))
            IconButton(
              icon: const Icon(Icons.edit_note_outlined),
              tooltip: l10n.docOpenInRichEditorTooltip,
              onPressed: () =>
                  context.go('/vault/doc/${doc.id}/rich-convert'),
            ),
          if (doc != null && isRichDocument(doc))
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: l10n.docEditInEditorTooltip,
              onPressed: () => context.go('/vault/doc/${doc.id}/rich-edit'),
            ),
          if (doc != null && isRichDocument(doc))
            PopupMenuButton<DocumentExportFormat>(
              icon: const Icon(Icons.ios_share_outlined),
              tooltip: l10n.docExportTooltip,
              onSelected: _exportRich,
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: DocumentExportFormat.pdf,
                  child: Text(l10n.docExportAsPdf),
                ),
                PopupMenuItem(
                  value: DocumentExportFormat.docx,
                  child: Text(l10n.docExportAsDocx),
                ),
                PopupMenuItem(
                  value: DocumentExportFormat.markdown,
                  child: Text(l10n.docExportAsMarkdown),
                ),
              ],
            ),
          if (doc != null && _kind == DocumentKind.docx)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: l10n.docEditText,
              onPressed: () => context.go('/vault/doc/${doc.id}/docx-edit'),
            ),
          if (doc != null && isEditableImage(doc))
            IconButton(
              icon: const Icon(Icons.image_outlined),
              tooltip: l10n.docEditImage,
              onPressed: () => context.go('/vault/doc/${doc.id}/image-edit'),
            ),
          if (doc != null)
            IconButton(
              icon: const Icon(Icons.account_tree_outlined),
              tooltip: l10n.docLinksTooltip,
              onPressed: () => context.go('/vault/doc/${doc.id}/links'),
            ),
          if (doc != null)
            IconButton(
              icon: const Icon(Icons.mark_email_read_outlined),
              tooltip: l10n.cancelPkgTitle,
              onPressed: () =>
                  context.go('/vault/doc/${doc.id}/cancel-package'),
            ),
          if (doc != null)
            IconButton(
              icon: const Icon(Icons.tune_outlined),
              tooltip: l10n.docEditMetadataTooltip,
              onPressed: () => context.go('/vault/doc/${doc.id}'),
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 40),
              const SizedBox(height: 12),
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () async {
                  setState(() {
                    _loading = true;
                    _error = null;
                  });
                  await _load();
                },
                child: Text(context.l10n.commonRetry),
              ),
            ],
          ),
        ),
      );
    }
    return switch (_kind) {
      DocumentKind.pdf => _buildPdf(),
      DocumentKind.image => _buildImage(),
      DocumentKind.markdown || DocumentKind.text => _buildText(),
      DocumentKind.csv => _buildCsv(),
      DocumentKind.docx => _buildDocx(),
      DocumentKind.utdoc => _buildRich(),
      DocumentKind.other => _buildMetadata(),
    };
  }

  Widget _buildRich() {
    final document = _richDocument;
    if (document == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final mediaStore = ref.read(mediaStoreProvider);
    return RichDocumentView(
      document: document,
      resolveImagePath: (relPath) => mediaStore.resolve(relPath),
    );
  }

  Widget _buildPdf() {
    final l10n = context.l10n;
    final rendered = _rendered;
    return Column(
      children: [
        Expanded(
          child: rendered == null
              ? const Center(child: CircularProgressIndicator())
              : InteractiveViewer(
                  maxScale: 5,
                  child: Center(child: Image.memory(rendered.pngBytes)),
                ),
        ),
        SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                tooltip: l10n.docPrevPage,
                onPressed: _pageBusy || _page <= 1
                    ? null
                    : () => _renderPage(_page - 1),
              ),
              Text(l10n.docPageOf(_page, _pageCount)),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                tooltip: l10n.docNextPage,
                onPressed: _pageBusy || _page >= _pageCount
                    ? null
                    : () => _renderPage(_page + 1),
              ),
              if (_pageBusy) const CircularProgressIndicator(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImage() {
    final bytes = _bytes;
    if (bytes == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return InteractiveViewer(
      maxScale: 6,
      child: Center(child: Image.memory(bytes)),
    );
  }

  Widget _buildText() {
    final l10n = context.l10n;
    final text = _text;
    if (text == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: false, label: Text(l10n.docRawText)),
              ButtonSegment(value: true, label: Text(l10n.docPreview)),
            ],
            selected: {_showPreview},
            onSelectionChanged: (s) => setState(() => _showPreview = s.first),
          ),
        ),
        Expanded(
          child: _showPreview
              ? Markdown(
                  data: text,
                  onTapLink: (linkText, href, title) {
                    showMessage(context, l10n.docLinksNotOpened);
                  },
                  imageBuilder: (uri, title, alt) => _markdownImage(uri, alt),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: SelectableText(
                    text,
                    style: const TextStyle(fontFamily: 'monospace'),
                  ),
                ),
        ),
      ],
    );
  }

  /// Markdown-Bilder: nur lokale Dateien neben dem Dokument werden
  /// geladen; Netz-URLs bekommen einen Hinweis statt eines Requests.
  Widget _markdownImage(Uri uri, String? alt) {
    final l10n = context.l10n;
    final doc = _doc;
    if ((uri.scheme.isEmpty || uri.scheme == 'file') && doc?.filePath != null) {
      final baseDir = p.dirname(
        ref.read(mediaStoreProvider).resolve(doc!.filePath!),
      );
      final candidate = uri.scheme == 'file'
          ? File.fromUri(uri)
          : File(p.normalize(p.join(baseDir, uri.path)));
      if (candidate.existsSync()) {
        return Image.file(candidate);
      }
    }
    return Card(
      child: ListTile(
        leading: const Icon(Icons.image_not_supported_outlined),
        title: Text(alt == null || alt.isEmpty ? l10n.docImageFallbackTitle : alt),
        subtitle: Text(l10n.docImageNotLoaded),
      ),
    );
  }

  /// CSV-Vorschau (§10.21): erste Zeilen als Tabelle; die Bearbeitung
  /// läuft im Grid-Editor (eigene Route).
  Widget _buildCsv() {
    final l10n = context.l10n;
    final table = _csvTable;
    final doc = _doc;
    if (table == null || doc == null) {
      return const Center(child: CircularProgressIndicator());
    }
    const maxPreviewRows = 100;
    final rows = table.rows.take(maxPreviewRows).toList();
    final columns = table.columnCount;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  l10n.csvMetaInfo(
                    table.delimiter == '\t' ? 'Tab' : table.delimiter,
                    TextCodec.encodingLabel(table.encoding),
                    table.rows.length,
                    columns,
                  ),
                ),
              ),
              FilledButton.icon(
                onPressed: () => context.go('/vault/doc/${doc.id}/csv-edit'),
                icon: const Icon(Icons.grid_on_outlined),
                label: Text(l10n.csvEditorTitle),
              ),
            ],
          ),
        ),
        if (table.rows.length > maxPreviewRows)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                l10n.csvPreviewTruncated(maxPreviewRows),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              child: DataTable(
                columns: [
                  for (var c = 0; c < columns; c++)
                    DataColumn(label: Text('${c + 1}')),
                ],
                rows: [
                  for (final row in rows)
                    DataRow(
                      cells: [
                        for (var c = 0; c < columns; c++)
                          DataCell(
                            Text(c < row.length ? row[c] : ''),
                          ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDocx() {
    final l10n = context.l10n;
    final paragraphs = _paragraphs;
    if (paragraphs == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(l10n.docDocxViewTitle),
            subtitle: Text(l10n.docDocxViewSubtitle),
          ),
        ),
        const SizedBox(height: 12),
        for (final paragraph in paragraphs)
          if (paragraph.trim().isEmpty)
            const SizedBox(height: 12)
          else
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SelectableText(paragraph),
            ),
      ],
    );
  }

  Widget _buildMetadata() {
    final l10n = context.l10n;
    final doc = _doc!;
    final created = DateTime.fromMillisecondsSinceEpoch(doc.createdAt);
    final updated = DateTime.fromMillisecondsSinceEpoch(doc.updatedAt);
    final ext = documentExtension(doc);
    final isLegacy = ext == 'doc' || ext == 'odt';
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (isLegacy)
          Card(
            child: ListTile(
              leading: const Icon(Icons.warning_amber_outlined),
              title: Text(l10n.extDocLegacyTitle),
              subtitle: Text(l10n.extDocLegacyFormat),
            ),
          ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(l10n.docNoPreviewTitle),
            subtitle: Text(l10n.docNoPreviewSubtitle),
          ),
        ),
        if (_external != null) ...[
          ListTile(
            title: Text(l10n.extDocProvenanceTitle),
            subtitle: Text(
              _external!.displayName.isNotEmpty
                  ? _external!.displayName
                  : l10n.docUnknown,
            ),
          ),
          ListTile(
            title: Text(l10n.extDocVersionLabel),
            subtitle: Text('${_external!.currentVersion}'),
          ),
          ListTile(
            title: Text(l10n.extDocImportedLabel),
            subtitle: Text(formatDate(
              DateTime.fromMillisecondsSinceEpoch(_external!.importedAt),
              l10n.localeName,
            )),
          ),
        ],
        ListTile(title: Text(l10n.docTitlePlain), subtitle: Text(doc.title)),
        ListTile(
          title: Text(l10n.docCategory),
          subtitle: Text(documentCategoryLabel(l10n, doc.category)),
        ),
        ListTile(
          title: Text(l10n.docMimeTypeLabel),
          subtitle: Text(doc.mimeType.isEmpty ? l10n.docUnknown : doc.mimeType),
        ),
        ListTile(
          title: Text(l10n.docSizeLabel),
          subtitle: Text(
            doc.fileSizeBytes > 0
                ? l10n.docSizeKb((doc.fileSizeBytes / 1024).toStringAsFixed(1))
                : '—',
          ),
        ),
        ListTile(
          title: const Text('SHA-256'),
          subtitle: Text(doc.fileSha256 ?? '—'),
        ),
        if (doc.warrantyUntil != null)
          ListTile(
            title: Text(l10n.docWarrantyUntilLabel),
            subtitle: Text(formatDate(
                DateTime.fromMillisecondsSinceEpoch(doc.warrantyUntil!),
                l10n.localeName)),
          ),
        if (doc.guaranteeUntil != null)
          ListTile(
            title: Text(l10n.docGuaranteeUntilLabel),
            subtitle: Text(formatDate(
                DateTime.fromMillisecondsSinceEpoch(doc.guaranteeUntil!),
                l10n.localeName)),
          ),
        ListTile(
          title: Text(l10n.docAddedLabel),
          subtitle: Text(formatDate(created, l10n.localeName)),
        ),
        ListTile(
          title: Text(l10n.docModifiedLabel),
          subtitle: Text(formatDate(updated, l10n.localeName)),
        ),
        if (doc.notes.isNotEmpty)
          ListTile(title: Text(l10n.vaultNotes), subtitle: Text(doc.notes)),
        const SizedBox(height: 16),
        if (doc.filePath != null)
          FilledButton.icon(
            onPressed: _share,
            icon: const Icon(Icons.share_outlined),
            label: Text(l10n.docShareOpenOtherApp),
          ),
      ],
    );
  }
}
