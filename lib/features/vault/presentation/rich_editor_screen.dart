/// Rich-Text-Editor (Paket F, §10.19): Word-artiges Bearbeiten von
/// `.utdoc`-Dokumenten im Tresor. Dies ist — neben dem Delta-Adapter
/// in `lib/core/editor/quill_adapter.dart` — die einzige Stelle der
/// App, die flutter_quill direkt anspricht; gespeichert und gelesen
/// wird ausschließlich über die Editor-Ports ([UtdocStore],
/// [DocumentExportPort]) und das [RichDocument]-Modell.
///
/// Werkzeugleiste: Schriftfamilie (Serif/Festbreite neben Standard),
/// Schriftgrößen-Stufen, fett/kursiv/unterstrichen/durchgestrichen,
/// Hoch-/Tiefstellung, Inline-Code, Text- und Hintergrundfarbe,
/// Überschriften, Listen (Aufzählung, Nummerierung, Checkbox),
/// Zitat, Code-Block, Einrückung, Ausrichtung, Schreibrichtung
/// (RTL/LTR), Link, Formatierung löschen, Rückgängig/Wiederholen —
/// dazu eigene Aktionen für Bild einfügen (Datei wird in den
/// MediaStore kopiert) und Tabelle einfügen (eigener [TableBlock],
/// im Dokument als Raster mit Bearbeiten-Knopf dargestellt).
///
/// Modi: neu (ohne ID), bearbeiten (`id` eines `.utdoc`), umwandeln
/// (`convertFromId` eines TXT-/MD-Dokuments — der Text wird verlust-
/// frei übernommen und als NEUES `.utdoc` gespeichert; das Original
/// bleibt unverändert).
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart' hide TableCell;
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import '../../../app/l10n_ext.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/contracts/editor/editor_ports.dart';
import '../../../core/contracts/editor/rich_document.dart';
import '../../../core/editor/quill_adapter.dart';
import '../../../core/editor/text_conversion.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/utils/user_error.dart';
import 'table_editor_dialog.dart';

class RichEditorScreen extends ConsumerStatefulWidget {
  const RichEditorScreen({super.key, this.id, this.convertFromId});

  /// Bestehendes `.utdoc`-Dokument bearbeiten.
  final String? id;

  /// TXT-/MD-Dokument beim Öffnen in Rich-Text umwandeln.
  final String? convertFromId;

  @override
  ConsumerState<RichEditorScreen> createState() => _RichEditorScreenState();
}

class _RichEditorScreenState extends ConsumerState<RichEditorScreen> {
  final _titleController = TextEditingController();
  final _focusNode = FocusNode();
  final _scrollController = ScrollController();
  QuillController? _controller;
  StreamSubscription<DocChange>? _changeSubscription;
  String? _error;
  bool _loading = true;
  bool _saving = false;
  bool _dirty = false;
  String? _docId;
  String _loadedTitle = '';
  int _charCount = 0;

  bool get _isConvert => widget.convertFromId != null;

  @override
  void initState() {
    super.initState();
    _docId = widget.id;
    _titleController.addListener(() {
      if (_titleController.text.trim() != _loadedTitle && !_dirty) {
        setState(() => _dirty = true);
      }
    });
    _load();
  }

  @override
  void dispose() {
    _changeSubscription?.cancel();
    _controller?.dispose();
    _titleController.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final RichDocument document;
      if (widget.id != null) {
        final loaded = await ref.read(utdocStoreProvider).load(widget.id!);
        if (loaded == null) {
          setState(() => _error = context.l10n.editorNotRichText);
          return;
        }
        document = loaded;
      } else if (widget.convertFromId != null) {
        final service = ref.read(documentFileServiceProvider);
        final source = await service.loadDocument(widget.convertFromId!);
        final bytes = await service.readBytes(source);
        document = textToRichDocument(
          utf8.decode(bytes),
          title: source.title,
        );
      } else {
        document = RichDocument(
          title: '',
          blocks: const [TextBlock(text: '')],
        );
      }
      _loadedTitle = document.title;
      _titleController.text = document.title;
      final controller = QuillController(
        document: Document.fromDelta(richDocumentToQuillDelta(document)),
        selection: const TextSelection.collapsed(offset: 0),
      );
      _changeSubscription = controller.document.changes.listen((_) {
        if (!mounted) return;
        setState(() {
          _dirty = true;
          _charCount = controller.document.toPlainText().length;
        });
      });
      setState(() {
        _controller = controller;
        _charCount = controller.document.toPlainText().length;
      });
    } on FormatException {
      setState(() => _error = context.l10n.editorNotUtf8);
    } catch (e) {
      setState(
        () => _error = errorWithDetail(
          e,
          context.l10n.editorLoadFailed,
          l10n: context.l10n,
        ),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  RichDocument _currentDocument() {
    return quillDeltaToRichDocument(
      _controller!.document.toDelta(),
      title: _titleController.text.trim(),
    );
  }

  Future<void> _save() async {
    final controller = _controller;
    if (controller == null || _saving) return;
    setState(() => _saving = true);
    try {
      final saved = await ref
          .read(utdocStoreProvider)
          .save(_currentDocument(), vaultDocumentId: _docId);
      _docId = saved.vaultDocumentId;
      _loadedTitle = saved.title;
      if (mounted) {
        setState(() => _dirty = false);
        showMessage(context, context.l10n.editorSaved);
        context.go('/vault/doc/${saved.vaultDocumentId}/view');
      }
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, context.l10n.save, l10n: context.l10n),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _export(DocumentExportFormat format) async {
    final ports = ref.read(utdocExportPortsProvider);
    final port = ports.firstWhere((p) => p.format == format);
    try {
      final document = _currentDocument();
      final bytes = await port.export(document);
      final fileName =
          '${port.suggestedBaseName(document)}.${format.fileExtension}';
      final mediaStore = ref.read(mediaStoreProvider);
      final fallback = await mediaStore.writeAtomic(
        'exports/$fileName',
        bytes,
      );
      final outcome = await exportBytesViaSaf(
        fileName: fileName,
        bytes: bytes,
        fallbackSharePath: fallback.path,
      );
      if (mounted) {
        showMessage(
          context,
          switch (outcome) {
            ExportOutcome.saved =>
              context.l10n.editorExportSaved(fileName),
            ExportOutcome.shared =>
              context.l10n.editorExportShared(fileName),
            ExportOutcome.cancelled => context.l10n.pdfExportCancelled,
          },
        );
      }
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, context.l10n.editorExportOp,
              l10n: context.l10n),
        );
      }
    }
  }

  void _insertEmbed(CustomBlockEmbed embed) {
    final controller = _controller;
    if (controller == null) return;
    final selection = controller.selection;
    final index = selection.start;
    controller.replaceText(
      index,
      selection.end - selection.start,
      embed,
      TextSelection.collapsed(offset: index + 1),
    );
    _focusNode.requestFocus();
  }

  Future<void> _insertTable() async {
    final initial = TableBlock(
      rows: const [
        [TableCell(text: '', header: true), TableCell(text: '', header: true)],
        [TableCell(text: ''), TableCell(text: '')],
      ],
    );
    final edited = await showTableEditorDialog(context, initial);
    if (edited == null || !mounted) return;
    _insertEmbed(
      CustomBlockEmbed(kUtdocTableEmbedType, tableBlockToEmbedData(edited)),
    );
  }

  Future<void> _insertImage() async {
    final picked = await pickSingleFile(
      allowedExtensions: ['jpg', 'jpeg', 'png', 'gif', 'webp', 'bmp'],
    );
    if (picked == null || !mounted) return;
    try {
      final bytes = await File(picked).readAsBytes();
      var extension = p.extension(picked).replaceFirst('.', '').toLowerCase();
      if (extension.isEmpty) extension = 'png';
      final mediaStore = ref.read(mediaStoreProvider);
      final relPath = mediaStore.mediaRelativePath(
        const Uuid().v4(),
        extension,
      );
      await mediaStore.writeAtomic(relPath, bytes);
      int? width;
      int? height;
      final decoded = img.decodeImage(bytes);
      if (decoded != null) {
        width = decoded.width;
        height = decoded.height;
      }
      if (!mounted) return;
      _insertEmbed(
        CustomBlockEmbed(
          kUtdocImageEmbedType,
          imageBlockToEmbedData(
            ImageBlock(relativePath: relPath, width: width, height: height),
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, context.l10n.editorInsertImage,
              l10n: context.l10n),
        );
      }
    }
  }

  Future<void> _editTableEmbed(EmbedContext embedContext) async {
    final node = embedContext.node;
    final data = node.value.data as String;
    final offset = node.documentOffset;
    final edited = await showTableEditorDialog(
      context,
      tableBlockFromEmbedData(data),
    );
    final controller = _controller;
    if (edited == null || controller == null || !mounted) return;
    controller.replaceText(
      offset,
      1,
      CustomBlockEmbed(kUtdocTableEmbedType, tableBlockToEmbedData(edited)),
      TextSelection.collapsed(offset: offset + 1),
    );
  }

  Future<bool> _confirmLeave() async {
    if (!_dirty) return true;
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.editorDiscardTitle),
        content: Text(context.l10n.editorDiscardBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.editorKeepEditing),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.editorDiscard),
          ),
        ],
      ),
    );
    return leave ?? false;
  }

  @override
  Widget build(BuildContext context) {
    // Die Editor-Werkzeugleiste braucht die flutter_quill-Lokalisierung
    // im Baum — in der aktuell effektiven UI-Locale der App. Die innere
    // Localizations ersetzt den Scope für ihre Teilbaum-Hälfte, daher
    // muss auch AppLocalizations hier mitgeführt werden (der Tabellen-
    // Embed-Builder liest context.l10n innerhalb des Editors).
    return Localizations(
      locale: Localizations.localeOf(context),
      delegates: const [
        AppLocalizations.delegate,
        FlutterQuillLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      child: PopScope(
        canPop: !_dirty,
        onPopInvokedWithResult: (didPop, result) async {
          if (didPop) return;
          if (await _confirmLeave() && context.mounted) {
            context.pop();
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              _isConvert
                  ? context.l10n.editorOpenInEditor
                  : (widget.id == null
                        ? context.l10n.editorNewDocument
                        : context.l10n.editorEditDocument),
            ),
            actions: [
              if (_controller != null)
                PopupMenuButton<DocumentExportFormat>(
                  icon: const Icon(Icons.ios_share_outlined),
                  tooltip: context.l10n.editorExportTooltip,
                  onSelected: _export,
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: DocumentExportFormat.pdf,
                      child: Text(context.l10n.editorExportPdf),
                    ),
                    PopupMenuItem(
                      value: DocumentExportFormat.docx,
                      child: Text(context.l10n.editorExportDocx),
                    ),
                    PopupMenuItem(
                      value: DocumentExportFormat.markdown,
                      child: Text(context.l10n.editorExportMarkdown),
                    ),
                  ],
                ),
              IconButton(
                icon: const Icon(Icons.save_outlined),
                tooltip: context.l10n.save,
                onPressed: _saving || _controller == null ? null : _save,
              ),
            ],
          ),
          body: _buildBody(),
        ),
      ),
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
          child: Text(_error!, textAlign: TextAlign.center),
        ),
      );
    }
    final controller = _controller!;
    final mediaStore = ref.read(mediaStoreProvider);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            controller: _titleController,
            decoration: InputDecoration(
              labelText: context.l10n.editorTitleLabel,
              border: const OutlineInputBorder(),
              isDense: true,
            ),
            textInputAction: TextInputAction.next,
          ),
        ),
        if (_isConvert)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(context.l10n.editorConvertNote),
            ),
          ),
        QuillSimpleToolbar(
          controller: controller,
          config: QuillSimpleToolbarConfig(
            showAlignmentButtons: true,
            showDirection: true,
            showSearchButton: false,
            showClipboardCut: false,
            showClipboardCopy: false,
            showClipboardPaste: false,
            buttonOptions: QuillSimpleToolbarButtonOptions(
              fontFamily: QuillToolbarFontFamilyButtonOptions(
                items: {
                  context.l10n.editorFontSerif: 'serif',
                  context.l10n.editorFontMonospace: 'monospace',
                },
              ),
              fontSize: QuillToolbarFontSizeButtonOptions(
                items: {
                  context.l10n.editorFontSmall: 'small',
                  context.l10n.editorFontLarge: 'large',
                  context.l10n.editorFontHuge: 'huge',
                },
              ),
            ),
            customButtons: [
              QuillToolbarCustomButtonOptions(
                icon: const Icon(Icons.image_outlined),
                tooltip: context.l10n.editorInsertImage,
                onPressed: _insertImage,
              ),
              QuillToolbarCustomButtonOptions(
                icon: const Icon(Icons.table_chart_outlined),
                tooltip: context.l10n.editorInsertTable,
                onPressed: _insertTable,
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: QuillEditor(
            controller: controller,
            focusNode: _focusNode,
            scrollController: _scrollController,
            config: QuillEditorConfig(
              placeholder: context.l10n.editorPlaceholder,
              padding: const EdgeInsets.all(16),
              embedBuilders: [
                _TableEmbedBuilder(onEdit: _editTableEmbed),
                _ImageEmbedBuilder(
                  resolvePath: (relPath) => mediaStore.resolve(relPath),
                ),
              ],
              onLaunchUrl: (url) {
                showMessage(context, context.l10n.editorLinksOffline);
              },
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.editorCharCountNote(_charCount),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton.icon(
                  onPressed: _saving ? null : _save,
                  icon: const Icon(Icons.save_outlined),
                  label: Text(_saving
                      ? context.l10n.editorSaving
                      : context.l10n.save),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Raster-Ansicht einer Tabelle im Editor-Fluss (nicht direkt
/// editierbar — Bearbeiten über den Knopf öffnet den Zellen-Editor).
class _TableEmbedBuilder extends EmbedBuilder {
  _TableEmbedBuilder({required this.onEdit});

  final Future<void> Function(EmbedContext context) onEdit;

  @override
  String get key => kUtdocTableEmbedType;

  @override
  Widget build(BuildContext context, EmbedContext embedContext) {
    TableBlock table;
    try {
      table = tableBlockFromEmbedData(
        embedContext.node.value.data as String,
      );
    } catch (_) {
      return Card(
        child: ListTile(
          leading: const Icon(Icons.error_outline),
          title: Text(context.l10n.editorTableUnreadable),
        ),
      );
    }
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.table_chart_outlined, size: 18),
              const SizedBox(width: 6),
              Text(
                context.l10n
                    .editorTableSize(table.columnCount, table.rowCount),
                style: theme.textTheme.bodySmall,
              ),
              const Spacer(),
              if (!embedContext.readOnly)
                TextButton.icon(
                  onPressed: () => onEdit(embedContext),
                  icon: const Icon(Icons.edit_outlined, size: 16),
                  label: Text(context.l10n.editorEditTable),
                ),
            ],
          ),
          Table(
            border: TableBorder.all(
              color: theme.colorScheme.outlineVariant,
            ),
            children: [
              for (var r = 0; r < table.rows.length; r++)
                TableRow(
                  decoration: r == 0 &&
                          table.rows.first.any((cell) => cell.header)
                      ? BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest,
                        )
                      : null,
                  children: [
                    for (final cell in table.rows[r])
                      Padding(
                        padding: const EdgeInsets.all(6),
                        child: Text(
                          cell.text,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: cell.header
                              ? theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                )
                              : theme.textTheme.bodyMedium,
                        ),
                      ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Bild-Ansicht im Editor-Fluss: lädt die Datei aus dem MediaStore;
/// eine fehlende Datei wird ehrlich als Platzhalter gezeigt.
class _ImageEmbedBuilder extends EmbedBuilder {
  _ImageEmbedBuilder({required this.resolvePath});

  final String Function(String relativePath) resolvePath;

  @override
  String get key => kUtdocImageEmbedType;

  @override
  Widget build(BuildContext context, EmbedContext embedContext) {
    ImageBlock block;
    try {
      block = imageBlockFromEmbedData(
        embedContext.node.value.data as String,
      );
    } catch (_) {
      return Card(
        child: ListTile(
          leading: const Icon(Icons.error_outline),
          title: Text(context.l10n.editorImageUnreadable),
        ),
      );
    }
    final file = File(resolvePath(block.relativePath));
    if (!file.existsSync()) {
      return Card(
        child: ListTile(
          leading: const Icon(Icons.image_not_supported_outlined),
          title: Text(context.l10n.editorImageMissing),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Image.file(
        file,
        width: block.width?.toDouble(),
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => Card(
          child: ListTile(
            leading: const Icon(Icons.image_not_supported_outlined),
            title: Text(context.l10n.editorImageNotDisplayable),
          ),
        ),
      ),
    );
  }
}
