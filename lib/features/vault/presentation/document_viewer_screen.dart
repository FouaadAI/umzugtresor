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

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/contracts/editor/editor_ports.dart';
import '../../../core/contracts/editor/rich_document.dart';
import '../../../core/database/database.dart';
import '../../../core/docs/docx_text.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_raster_tools.dart';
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
      setState(() {
        _doc = doc;
        _kind = kind;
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
          setState(() => _text = utf8.decode(bytes));
        case DocumentKind.docx:
          final bytes = await service.readBytes(doc);
          setState(() => _paragraphs = extractDocxParagraphs(bytes));
        case DocumentKind.utdoc:
          final rich = await ref.read(utdocStoreProvider).load(widget.id);
          if (rich == null) {
            setState(
              () => _error =
                  'Das Rich-Text-Dokument konnte nicht gelesen werden.',
            );
          } else {
            setState(() => _richDocument = rich);
          }
        case DocumentKind.other:
          break;
      }
    } on FormatException {
      setState(
        () => _error =
            'Die Datei ist keine gültige UTF-8-Textdatei und kann nicht '
            'angezeigt werden.',
      );
    } catch (e) {
      setState(() => _error = errorWithDetail(e, 'Dokument konnte nicht geladen werden'));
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
      setState(() => _error = errorWithDetail(e, 'Seite konnte nicht gerendert werden'));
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
      if (mounted) showMessage(context, operationFailedText(e, 'Teilen'));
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
        showMessage(
          context,
          switch (outcome) {
            ExportOutcome.saved => 'Export gespeichert: $fileName',
            ExportOutcome.shared => 'Export wird geteilt: $fileName',
            ExportOutcome.cancelled => 'Export abgebrochen.',
          },
        );
      }
    } catch (e) {
      if (mounted) showMessage(context, operationFailedText(e, 'Export'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final doc = _doc;
    return Scaffold(
      appBar: AppBar(
        title: Text(doc?.title ?? 'Dokument'),
        actions: [
          if (doc?.filePath != null)
            IconButton(
              icon: const Icon(Icons.share_outlined),
              tooltip: 'Teilen',
              onPressed: _share,
            ),
          if (doc != null && isEditableText(doc))
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: 'Text bearbeiten',
              onPressed: () => context.go('/vault/doc/${doc.id}/edit'),
            ),
          if (doc != null && isEditableText(doc))
            IconButton(
              icon: const Icon(Icons.edit_note_outlined),
              tooltip: 'Im Rich-Text-Editor öffnen',
              onPressed: () =>
                  context.go('/vault/doc/${doc.id}/rich-convert'),
            ),
          if (doc != null && isRichDocument(doc))
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: 'Im Editor bearbeiten',
              onPressed: () => context.go('/vault/doc/${doc.id}/rich-edit'),
            ),
          if (doc != null && isRichDocument(doc))
            PopupMenuButton<DocumentExportFormat>(
              icon: const Icon(Icons.ios_share_outlined),
              tooltip: 'Exportieren',
              onSelected: _exportRich,
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: DocumentExportFormat.pdf,
                  child: Text('Als PDF exportieren'),
                ),
                PopupMenuItem(
                  value: DocumentExportFormat.docx,
                  child: Text('Als DOCX exportieren'),
                ),
                PopupMenuItem(
                  value: DocumentExportFormat.markdown,
                  child: Text('Als Markdown exportieren'),
                ),
              ],
            ),
          if (doc != null && _kind == DocumentKind.docx)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: 'Text bearbeiten',
              onPressed: () => context.go('/vault/doc/${doc.id}/docx-edit'),
            ),
          if (doc != null && isEditableImage(doc))
            IconButton(
              icon: const Icon(Icons.image_outlined),
              tooltip: 'Bild bearbeiten',
              onPressed: () => context.go('/vault/doc/${doc.id}/image-edit'),
            ),
          if (doc != null)
            IconButton(
              icon: const Icon(Icons.account_tree_outlined),
              tooltip: 'Vertrags-Stammbaum (Verknüpfungen)',
              onPressed: () => context.go('/vault/doc/${doc.id}/links'),
            ),
          if (doc != null)
            IconButton(
              icon: const Icon(Icons.mark_email_read_outlined),
              tooltip: 'Kündigungs-Paket',
              onPressed: () =>
                  context.go('/vault/doc/${doc.id}/cancel-package'),
            ),
          if (doc != null)
            IconButton(
              icon: const Icon(Icons.tune_outlined),
              tooltip: 'Metadaten bearbeiten',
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
                child: const Text('Erneut versuchen'),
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
                tooltip: 'Vorherige Seite',
                onPressed: _pageBusy || _page <= 1
                    ? null
                    : () => _renderPage(_page - 1),
              ),
              Text('Seite $_page von $_pageCount'),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                tooltip: 'Nächste Seite',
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
    final text = _text;
    if (text == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('Rohtext')),
              ButtonSegment(value: true, label: Text('Vorschau')),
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
                    showMessage(
                      context,
                      'Links werden nicht geöffnet — die App arbeitet '
                      'vollständig offline.',
                    );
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
        title: Text(alt == null || alt.isEmpty ? 'Bild' : alt),
        subtitle: const Text(
          'Dieses Bild wird nicht geladen (keine Netz-Bilder in der App).',
        ),
      ),
    );
  }

  Widget _buildDocx() {
    final paragraphs = _paragraphs;
    if (paragraphs == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Card(
          child: ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Textansicht des Word-Dokuments'),
            subtitle: Text(
              'Gezeigt werden die Absätze des Dokuments. Über „Text '
              'bearbeiten" (Stift-Symbol oben) lassen sich die Absatztexte '
              'ändern; Tabellen und Bilder bleiben unverändert erhalten, '
              'sind aber nicht editierbar.',
            ),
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
    final doc = _doc!;
    final created = DateTime.fromMillisecondsSinceEpoch(doc.createdAt);
    final updated = DateTime.fromMillisecondsSinceEpoch(doc.updatedAt);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Card(
          child: ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Für diesen Dateityp gibt es keine Vorschau'),
            subtitle: Text(
              'Die Datei ist im Tresor gespeichert (mit Hash und Größe) '
              'und kann geteilt bzw. über das Teilen-Menü in einer '
              'anderen App geöffnet werden.',
            ),
          ),
        ),
        ListTile(title: const Text('Titel'), subtitle: Text(doc.title)),
        ListTile(
          title: const Text('Kategorie'),
          subtitle: Text(documentCategoryLabel(doc.category)),
        ),
        ListTile(
          title: const Text('Dateityp'),
          subtitle: Text(doc.mimeType.isEmpty ? 'unbekannt' : doc.mimeType),
        ),
        ListTile(
          title: const Text('Größe'),
          subtitle: Text(
            doc.fileSizeBytes > 0
                ? '${(doc.fileSizeBytes / 1024).toStringAsFixed(1)} KB'
                : '—',
          ),
        ),
        ListTile(
          title: const Text('SHA-256'),
          subtitle: Text(doc.fileSha256 ?? '—'),
        ),
        if (doc.warrantyUntil != null)
          ListTile(
            title: const Text('Garantie endet am'),
            subtitle: Text(formatDateLabel(
                DateTime.fromMillisecondsSinceEpoch(doc.warrantyUntil!))),
          ),
        if (doc.guaranteeUntil != null)
          ListTile(
            title: const Text('Gewährleistung endet am (eigene Angabe)'),
            subtitle: Text(formatDateLabel(
                DateTime.fromMillisecondsSinceEpoch(doc.guaranteeUntil!))),
          ),
        ListTile(
          title: const Text('Hinzugefügt'),
          subtitle: Text(formatDateLabel(created)),
        ),
        ListTile(
          title: const Text('Zuletzt geändert'),
          subtitle: Text(formatDateLabel(updated)),
        ),
        if (doc.notes.isNotEmpty)
          ListTile(title: const Text('Notizen'), subtitle: Text(doc.notes)),
        const SizedBox(height: 16),
        if (doc.filePath != null)
          FilledButton.icon(
            onPressed: _share,
            icon: const Icon(Icons.share_outlined),
            label: const Text('Teilen / in anderer App öffnen'),
          ),
      ],
    );
  }
}
