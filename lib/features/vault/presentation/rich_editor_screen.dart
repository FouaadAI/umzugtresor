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
          setState(
            () => _error =
                'Dieses Dokument ist kein Rich-Text-Dokument oder '
                'wurde gelöscht.',
          );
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
      setState(
        () => _error =
            'Die Datei ist keine gültige UTF-8-Textdatei und kann nicht '
            'umgewandelt werden.',
      );
    } catch (e) {
      setState(
        () => _error = errorWithDetail(e, 'Dokument konnte nicht geladen werden'),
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
        showMessage(context, 'Dokument gespeichert.');
        context.go('/vault/doc/${saved.vaultDocumentId}/view');
      }
    } catch (e) {
      if (mounted) showMessage(context, operationFailedText(e, 'Speichern'));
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
        showMessage(context, operationFailedText(e, 'Bild einfügen'));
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
        title: const Text('Änderungen verwerfen?'),
        content: const Text(
          'Das Dokument wurde geändert, aber nicht gespeichert.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Weiter bearbeiten'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Verwerfen'),
          ),
        ],
      ),
    );
    return leave ?? false;
  }

  @override
  Widget build(BuildContext context) {
    // Die Editor-Werkzeugleiste braucht die flutter_quill-Lokalisierung
    // im Baum (die App selbst läuft fest auf Deutsch).
    return Localizations(
      locale: const Locale('de'),
      delegates: const [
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
                  ? 'Im Editor öffnen'
                  : (widget.id == null
                        ? 'Neues Dokument'
                        : 'Dokument bearbeiten'),
            ),
            actions: [
              if (_controller != null)
                PopupMenuButton<DocumentExportFormat>(
                  icon: const Icon(Icons.ios_share_outlined),
                  tooltip: 'Exportieren',
                  onSelected: _export,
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
              IconButton(
                icon: const Icon(Icons.save_outlined),
                tooltip: 'Speichern',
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
            decoration: const InputDecoration(
              labelText: 'Titel',
              border: OutlineInputBorder(),
              isDense: true,
            ),
            textInputAction: TextInputAction.next,
          ),
        ),
        if (_isConvert)
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Der Text wird vollständig übernommen und als neues '
                'Rich-Text-Dokument gespeichert — das Original bleibt '
                'unverändert.',
              ),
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
                items: const {'Serif': 'serif', 'Festbreite': 'monospace'},
              ),
              fontSize: QuillToolbarFontSizeButtonOptions(
                items: const {
                  'Klein': 'small',
                  'Groß': 'large',
                  'Sehr groß': 'huge',
                },
              ),
            ),
            customButtons: [
              QuillToolbarCustomButtonOptions(
                icon: const Icon(Icons.image_outlined),
                tooltip: 'Bild einfügen',
                onPressed: _insertImage,
              ),
              QuillToolbarCustomButtonOptions(
                icon: const Icon(Icons.table_chart_outlined),
                tooltip: 'Tabelle einfügen',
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
              placeholder: 'Text schreiben …',
              padding: const EdgeInsets.all(16),
              embedBuilders: [
                _TableEmbedBuilder(onEdit: _editTableEmbed),
                _ImageEmbedBuilder(
                  resolvePath: (relPath) => mediaStore.resolve(relPath),
                ),
              ],
              onLaunchUrl: (url) {
                showMessage(
                  context,
                  'Links werden nicht geöffnet — die App arbeitet '
                  'vollständig offline.',
                );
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
                    '$_charCount Zeichen · Es wird immer der vollständige '
                    'Text übernommen und exportiert.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton.icon(
                  onPressed: _saving ? null : _save,
                  icon: const Icon(Icons.save_outlined),
                  label: Text(_saving ? 'Speichern …' : 'Speichern'),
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
      return const Card(
        child: ListTile(
          leading: Icon(Icons.error_outline),
          title: Text('Tabelle konnte nicht gelesen werden'),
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
                'Tabelle ${table.rowCount}×${table.columnCount}',
                style: theme.textTheme.bodySmall,
              ),
              const Spacer(),
              if (!embedContext.readOnly)
                TextButton.icon(
                  onPressed: () => onEdit(embedContext),
                  icon: const Icon(Icons.edit_outlined, size: 16),
                  label: const Text('Tabelle bearbeiten'),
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
      return const Card(
        child: ListTile(
          leading: Icon(Icons.error_outline),
          title: Text('Bild konnte nicht gelesen werden'),
        ),
      );
    }
    final file = File(resolvePath(block.relativePath));
    if (!file.existsSync()) {
      return const Card(
        child: ListTile(
          leading: Icon(Icons.image_not_supported_outlined),
          title: Text('Bild fehlt im App-Ordner'),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Image.file(
        file,
        width: block.width?.toDouble(),
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => const Card(
          child: ListTile(
            leading: Icon(Icons.image_not_supported_outlined),
            title: Text('Bild kann nicht angezeigt werden'),
          ),
        ),
      ),
    );
  }
}
