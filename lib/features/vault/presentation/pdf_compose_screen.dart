/// PDF Studio (Spezifikation §10.11; Editor-Ausbau v1.4):
/// PDF erstellen — Erstellen-Modus des einheitlichen Editors
/// (der Bearbeiten-Modus für bestehende Seiten ist der
/// Seiten-Editor). Leere Seiten (A4/Letter, Hoch/Quer) mit
/// Elementen (Textblock, Bild, Signatur, Rechteck, Linie), die per
/// Drag platziert und per Eckgriff skaliert werden.
/// Textblöcke sind mehrzeilig mit echtem Umbruch: Die Vorschau
/// zeigt den Umbruch, der Export bricht mit den Metriken der
/// Ziel-Schrift um (Syncfusion `measureString` über den
/// PdfProService — dieser Umbruch ist verbindlich). Elemente haben
/// Z-Reihenfolge, Sichtbarkeit, Sperre und es gibt Undo/Redo über
/// unveränderliche Snapshots. Der Export läuft über den
/// PdfProService und wird als neues Dokument mit SHA-256 im Tresor
/// abgelegt — dort ist es im Dokument-Viewer öffenbar.
library;

import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../app/providers.dart';
import '../../../app/labels.dart';
import '../../../app/l10n_ext.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_pro_planner.dart';
import '../../../core/utils/text_stats.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/pdf_pro_service.dart';
import 'pdf_studio_color.dart';
import 'saved_signatures_screen.dart';
import '../../../core/utils/user_error.dart';

class _ElementDraft {
  _ElementDraft({
    required this.kind,
    required this.relLeft,
    required this.relTop,
    required this.relWidth,
    required this.relHeight,
    this.text = '',
    this.fontSize = 14,
    this.colorArgb = 0xFF000000,
    this.fontFamily = PdfComposeFontFamily.helvetica,
    this.bold = false,
    this.italic = false,
    this.imageBytes,
    this.imageAspect,
    this.hidden = false,
    this.locked = false,
  });

  final PdfComposeElementKind kind;
  double relLeft;
  double relTop;
  double relWidth;
  double relHeight;
  String text;
  double fontSize;
  int colorArgb;
  PdfComposeFontFamily fontFamily;
  bool bold;
  bool italic;
  Uint8List? imageBytes;

  /// Breite/Höhe, nur für Bilder/Signaturen (Seitenverhältnis
  /// bleibt gesperrt).
  double? imageAspect;
  bool hidden;
  bool locked;

  Color get color => Color(colorArgb);

  _ElementDraft copy() => _ElementDraft(
        kind: kind,
        relLeft: relLeft,
        relTop: relTop,
        relWidth: relWidth,
        relHeight: relHeight,
        text: text,
        fontSize: fontSize,
        colorArgb: colorArgb,
        fontFamily: fontFamily,
        bold: bold,
        italic: italic,
        imageBytes: imageBytes,
        imageAspect: imageAspect,
        hidden: hidden,
        locked: locked,
      );
}

class _PageDraft {
  _PageDraft({this.format = PdfComposeFormat.a4, this.landscape = false});

  PdfComposeFormat format;
  bool landscape;
  final List<_ElementDraft> elements = [];

  _PageDraft copy() {
    final result = _PageDraft(format: format, landscape: landscape);
    result.elements.addAll(elements.map((e) => e.copy()));
    return result;
  }
}

class PdfComposeScreen extends ConsumerStatefulWidget {
  const PdfComposeScreen({super.key});

  @override
  ConsumerState<PdfComposeScreen> createState() => _PdfComposeScreenState();
}

class _PdfComposeScreenState extends ConsumerState<PdfComposeScreen> {
  late final TextEditingController _titleController;
  List<_PageDraft> _pages = [_PageDraft()];
  late final EditorHistory<List<_PageDraft>> _history;
  int _pageIndex = 0;
  int? _selectedElement;
  bool _busy = false;
  String? _status;
  String? _createdPath;
  Size _canvasSize = Size.zero;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _history = EditorHistory<List<_PageDraft>>(_copyPages(_pages));
  }

  bool _titleSeeded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Der Standard-Titel braucht die Lokalisierung (InheritedWidget) —
    // daher nicht in initState, sondern einmalig hier gesetzt.
    if (!_titleSeeded) {
      _titleSeeded = true;
      _titleController.text = context.l10n.composeNewPdf;
    }
  }

  _PageDraft get _page => _pages[_pageIndex];

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  ({double width, double height}) get _pageSizePt => composePageSizePt(
        _page.format,
        landscape: _page.landscape,
      );

  // --- Undo/Redo (Snapshots nach abgeschlossenen Aktionen) ---

  List<_PageDraft> _copyPages(List<_PageDraft> source) =>
      [for (final page in source) page.copy()];

  void _commitHistory() {
    _history.push(_copyPages(_pages));
  }

  void _restoreHistory(List<_PageDraft>? snapshot) {
    if (snapshot == null) return;
    setState(() {
      _pages = _copyPages(snapshot);
      if (_pageIndex >= _pages.length) _pageIndex = _pages.length - 1;
      _selectedElement = null;
    });
  }

  // --- Element-Geometrie ---

  TextStyle _textStyleFor(_ElementDraft element, double scale) {
    return TextStyle(
      fontSize: element.fontSize * scale,
      color: element.color,
      fontWeight: element.bold ? FontWeight.bold : FontWeight.normal,
      fontStyle: element.italic ? FontStyle.italic : FontStyle.normal,
      fontFamily: switch (element.fontFamily) {
        PdfComposeFontFamily.helvetica => null,
        PdfComposeFontFamily.times => 'serif',
        PdfComposeFontFamily.courier => 'monospace',
      },
    );
  }

  double _elementWidthPt(_ElementDraft element) {
    final size = _pageSizePt;
    return element.relWidth * size.width;
  }

  double _elementHeightPt(_ElementDraft element) {
    final size = _pageSizePt;
    switch (element.kind) {
      case PdfComposeElementKind.text:
        // Umbruch-Vorschau: TextPainter mit Blockbreite. Der
        // verbindliche Umbruch kommt beim Export aus der Engine
        // (measureString) — die Höhen können minimal abweichen.
        final painter = TextPainter(
          text: TextSpan(
            text: element.text,
            style: _textStyleFor(element, 1),
          ),
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: _elementWidthPt(element));
        return painter.height;
      case PdfComposeElementKind.image:
      case PdfComposeElementKind.signature:
        final aspect = element.imageAspect;
        if (aspect != null && aspect > 0) {
          return _elementWidthPt(element) / aspect;
        }
        return element.relHeight * size.height;
      case PdfComposeElementKind.rectangle:
      case PdfComposeElementKind.line:
        return element.relHeight * size.height;
    }
  }

  bool _textOverflowsPage(_ElementDraft element) {
    if (element.kind != PdfComposeElementKind.text) return false;
    final size = _pageSizePt;
    final topPt = element.relTop * size.height;
    return topPt + _elementHeightPt(element) > size.height + 0.5;
  }

  /// Anzahl der umbrochenen Zeilen eines Textblocks bei seiner
  /// aktuellen Breite und Schrift (Vorschau-Metriken, §10.18).
  int _wrappedLineCount(_ElementDraft element) {
    if (element.kind != PdfComposeElementKind.text) return 0;
    final painter = TextPainter(
      text: TextSpan(
        text: element.text,
        style: _textStyleFor(element, 1),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: _elementWidthPt(element));
    return painter.computeLineMetrics().length;
  }

  /// Geschätzte Seitenzahl (§10.18): Wie viele volle Seiten des
  /// aktuellen Formats der Textblock bei dieser Schriftgröße
  /// füllen würde. Schätzung über die Zeilenhöhe des Exports
  /// (Faktor 1,25 wie im Planner) — in der UI mit „ca." markiert.
  int _estimatedPageCount(_ElementDraft element) {
    final lines = _wrappedLineCount(element);
    if (lines == 0) return 0;
    final size = _pageSizePt;
    final linesPerPage = (size.height / (element.fontSize * 1.25)).floor();
    return estimatePageCount(
      wrappedLines: lines,
      linesPerPage: linesPerPage,
    );
  }

  // --- Elemente hinzufügen / bearbeiten ---

  Future<({
    String text,
    double fontSize,
    PdfComposeFontFamily family,
    bool bold,
    bool italic,
    int colorArgb,
  })?> _showTextDialog({
    String initialText = '',
    double initialFontSize = 14,
    PdfComposeFontFamily initialFamily = PdfComposeFontFamily.helvetica,
    bool initialBold = false,
    bool initialItalic = false,
    int initialColorArgb = 0xFF000000,
  }) {
    final textController = TextEditingController(text: initialText);
    final sizeController =
        TextEditingController(text: initialFontSize.toStringAsFixed(0));
    var family = initialFamily;
    var bold = initialBold;
    var italic = initialItalic;
    var color = Color(initialColorArgb);
    return showDialog<
        ({
          String text,
          double fontSize,
          PdfComposeFontFamily family,
          bool bold,
          bool italic,
          int colorArgb,
        })>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(context.l10n.composeTextBlock),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: textController,
                  decoration: InputDecoration(
                    labelText: context.l10n.composeTextMultilineLabel,
                    border: const OutlineInputBorder(),
                  ),
                  minLines: 2,
                  maxLines: 8,
                  autofocus: true,
                ),
                // Transparenz (§10.18): Umfang live zeigen und klar
                // sagen, dass nichts gekürzt wird.
                LiveTextStats(controller: textController),
                const SizedBox(height: 4),
                Text(
                  context.l10n.composeFullTextNote,
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    SizedBox(
                      width: 100,
                      child: TextField(
                        controller: sizeController,
                        decoration: InputDecoration(
                          labelText: context.l10n.pdfSizePtLabel,
                          border: const OutlineInputBorder(),
                        ),
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButton<PdfComposeFontFamily>(
                        value: family,
                        isExpanded: true,
                        items: [
                          for (final f in PdfComposeFontFamily.values)
                            DropdownMenuItem(
                              value: f,
                              child: Text(composeFontFamilyLabel(f)),
                            ),
                        ],
                        onChanged: (v) =>
                            setState(() => family = v ?? family),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    FilterChip(
                      label: Text(context.l10n.pdfBold),
                      selected: bold,
                      onSelected: (v) => setState(() => bold = v),
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      label: Text(context.l10n.pdfItalic),
                      selected: italic,
                      onSelected: (v) => setState(() => italic = v),
                    ),
                    const SizedBox(width: 12),
                    PdfStudioColorSwatch(color: color),
                    const SizedBox(width: 8),
                    OutlinedButton(
                      onPressed: () async {
                        final picked = await showPdfStudioColorPicker(
                          context,
                          initial: color,
                        );
                        if (picked != null) {
                          setState(() => color = picked);
                        }
                      },
                      child: Text(context.l10n.pdfColorFieldLabel),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  context.l10n.composeWrapNote,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.l10n.cancel),
            ),
            FilledButton(
              onPressed: () {
                final text = textController.text.trim();
                final size = double.tryParse(
                        sizeController.text.replaceAll(',', '.')) ??
                    initialFontSize;
                if (text.isEmpty || size <= 0) return;
                Navigator.of(context).pop((
                  text: text,
                  fontSize: size,
                  family: family,
                  bold: bold,
                  italic: italic,
                  colorArgb: ((color.r * 255).round() << 16) |
                      ((color.g * 255).round() << 8) |
                      (color.b * 255).round() |
                      0xFF000000,
                ));
              },
              child: Text(context.l10n.pdfApply),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addText() async {
    final result = await _showTextDialog();
    if (result == null || !mounted) return;
    setState(() {
      _page.elements.add(_ElementDraft(
        kind: PdfComposeElementKind.text,
        relLeft: 0.1,
        relTop: 0.1,
        relWidth: 0.6,
        relHeight: 0.08,
        text: result.text,
        fontSize: result.fontSize,
        fontFamily: result.family,
        bold: result.bold,
        italic: result.italic,
        colorArgb: result.colorArgb,
      ));
      _selectedElement = _page.elements.length - 1;
    });
    _commitHistory();
  }

  Future<void> _editText(_ElementDraft element) async {
    final result = await _showTextDialog(
      initialText: element.text,
      initialFontSize: element.fontSize,
      initialFamily: element.fontFamily,
      initialBold: element.bold,
      initialItalic: element.italic,
      initialColorArgb: element.colorArgb,
    );
    if (result == null || !mounted) return;
    setState(() {
      element.text = result.text;
      element.fontSize = result.fontSize;
      element.fontFamily = result.family;
      element.bold = result.bold;
      element.italic = result.italic;
      element.colorArgb = result.colorArgb;
    });
    _commitHistory();
  }

  Future<double> _imageAspect(Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    final aspect = frame.image.width / frame.image.height;
    frame.image.dispose();
    codec.dispose();
    return aspect;
  }

  Future<void> _addImage() async {
    final file = await pickSingleFile(allowedExtensions: ['png', 'jpg', 'jpeg']);
    if (file == null) return;
    final bytes = await File(file).readAsBytes();
    final aspect = await _imageAspect(bytes);
    setState(() {
      _page.elements.add(_ElementDraft(
        kind: PdfComposeElementKind.image,
        relLeft: 0.1,
        relTop: 0.1,
        relWidth: 0.4,
        relHeight: 0.3,
        imageBytes: bytes,
        imageAspect: aspect,
      ));
      _selectedElement = _page.elements.length - 1;
    });
    _commitHistory();
  }

  Future<void> _addSignature() async {
    final signatures = ref.read(savedSignaturesProvider).valueOrNull;
    if (signatures == null || signatures.isEmpty) {
      if (mounted) {
        showMessage(context, context.l10n.signNoneYetLong);
      }
      return;
    }
    final picked = await showModalBottomSheet<SavedSignatureRow>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(context.l10n.signChooseTitle),
              subtitle: Text(context.l10n.signImageNote),
            ),
            for (final row in signatures)
              ListTile(
                leading: const Icon(Icons.draw_outlined),
                title: Text(row.name),
                onTap: () => Navigator.of(context).pop(row),
              ),
          ],
        ),
      ),
    );
    if (picked == null) return;
    final bytes =
        await ref.read(signatureServiceProvider).loadPngBytes(picked);
    final aspect = await _imageAspect(bytes);
    setState(() {
      _page.elements.add(_ElementDraft(
        kind: PdfComposeElementKind.signature,
        relLeft: 0.1,
        relTop: 0.7,
        relWidth: 0.35,
        relHeight: 0.12,
        imageBytes: bytes,
        imageAspect: aspect,
      ));
      _selectedElement = _page.elements.length - 1;
    });
    _commitHistory();
  }

  void _addShape(PdfComposeElementKind kind) {
    setState(() {
      _page.elements.add(_ElementDraft(
        kind: kind,
        relLeft: 0.1,
        relTop: 0.1,
        relWidth: 0.4,
        relHeight: kind == PdfComposeElementKind.line ? 0.08 : 0.2,
        colorArgb: kind == PdfComposeElementKind.rectangle
            ? 0xFF90A4AE
            : 0xFF000000,
      ));
      _selectedElement = _page.elements.length - 1;
    });
    _commitHistory();
  }

  // --- Seiten verwalten ---

  void _addPage() {
    setState(() {
      _pages.add(_PageDraft(
        format: _page.format,
        landscape: _page.landscape,
      ));
      _pageIndex = _pages.length - 1;
      _selectedElement = null;
    });
    _commitHistory();
  }

  Future<void> _deletePage() async {
    if (_pages.length <= 1) return;
    final ok = await showConfirmDialog(
      context,
      title: context.l10n.composeDeletePageTitle,
      message: context.l10n.composeDeletePageMessage(
        _page.elements.length,
        _pageIndex + 1,
      ),
      confirmLabel: context.l10n.delete,
    );
    if (!ok) return;
    setState(() {
      _pages.removeAt(_pageIndex);
      if (_pageIndex >= _pages.length) _pageIndex = _pages.length - 1;
      _selectedElement = null;
    });
    _commitHistory();
  }

  void _movePage(int delta) {
    final target = _pageIndex + delta;
    if (target < 0 || target >= _pages.length) return;
    setState(() {
      final page = _pages.removeAt(_pageIndex);
      _pages.insert(target, page);
      _pageIndex = target;
      _selectedElement = null;
    });
    _commitHistory();
  }

  // --- Export ---

  Future<void> _create() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      setState(() => _status = context.l10n.composeEnterTitle);
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final service = ref.read(pdfProServiceProvider);
      final specs = <PdfComposePageSpec>[];
      for (final page in _pages) {
        final elements = <PdfComposeElement>[];
        for (final e in page.elements) {
          elements.add(await _toSpecElement(service, page, e));
        }
        specs.add(PdfComposePageSpec(
          format: page.format,
          landscape: page.landscape,
          elements: elements,
        ));
      }
      final file = await service.createPdf(pages: specs);
      final bytes = await File(file.path).readAsBytes();
      final mediaStore = ref.read(mediaStoreProvider);
      final id = const Uuid().v4();
      final relPath = mediaStore.mediaRelativePath(id, 'pdf');
      await mediaStore.writeAtomic(relPath, bytes);
      final hash = sha256.convert(bytes).toString();
      await ref.read(vaultDaoProvider).addDocument(
            title: title,
            category: 'other',
            filePath: relPath,
            fileSha256: hash,
            mimeType: 'application/pdf',
            fileSizeBytes: bytes.length,
          );
      setState(() {
        _createdPath = file.path;
        _status = context.l10n.composeCreated(specs.length, hash);
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.composeCreateFailed,
            l10n: context.l10n,
          ));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Baut das Planner-Element zu einem Entwurf. Die Texthöhe kommt
  /// aus dem verbindlichen Export-Umbruch (Service, measureString).
  Future<PdfComposeElement> _toSpecElement(
    PdfProService service,
    _PageDraft page,
    _ElementDraft element,
  ) async {
    final size = composePageSizePt(page.format, landscape: page.landscape);
    final widthPt = element.relWidth * size.width;
    final double heightPt;
    if (element.kind == PdfComposeElementKind.text) {
      final lines = service.layoutComposeTextLines(
        text: element.text,
        fontSize: element.fontSize,
        family: element.fontFamily,
        bold: element.bold,
        italic: element.italic,
        maxWidthPt: widthPt,
      );
      heightPt = lines.length * element.fontSize * 1.25;
    } else if ((element.kind == PdfComposeElementKind.image ||
            element.kind == PdfComposeElementKind.signature) &&
        element.imageAspect != null &&
        element.imageAspect! > 0) {
      heightPt = widthPt / element.imageAspect!;
    } else {
      heightPt = element.relHeight * size.height;
    }
    final rect = PdfPointRect(
      left: element.relLeft * size.width,
      top: element.relTop * size.height,
      width: widthPt,
      height: heightPt,
    );
    return PdfComposeElement(
      kind: element.kind,
      rect: clampRectToPage(
        rect,
        pageWidthPt: size.width,
        pageHeightPt: size.height,
      ),
      text: element.text,
      fontSize: element.fontSize,
      colorArgb: element.colorArgb,
      imageBytes: element.imageBytes,
      fontFamily: element.fontFamily,
      bold: element.bold,
      italic: element.italic,
      hidden: element.hidden,
    );
  }

  Future<void> _exportCreated() async {
    final path = _createdPath;
    if (path == null) return;
    final bytes = await File(path).readAsBytes();
    final outcome = await exportBytesViaSaf(
      fileName: 'pdf-erstellt.pdf',
      bytes: bytes,
      fallbackSharePath: path,
    );
    if (!mounted) return;
    setState(() {
      _status = switch (outcome) {
        ExportOutcome.saved => context.l10n.composeExportExtraSaved,
        ExportOutcome.shared => context.l10n.pdfExportPdfShared,
        ExportOutcome.cancelled => context.l10n.pdfExportCancelled,
      };
    });
  }

  // --- Aufbau ---

  @override
  Widget build(BuildContext context) {
    final size = _pageSizePt;
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.pdfProCreatePdf),
        actions: [
          IconButton(
            onPressed: _busy || !_history.canUndo
                ? null
                : () => _restoreHistory(_history.undo()),
            icon: const Icon(Icons.undo),
            tooltip: context.l10n.composeUndo,
          ),
          IconButton(
            onPressed: _busy || !_history.canRedo
                ? null
                : () => _restoreHistory(_history.redo()),
            icon: const Icon(Icons.redo),
            tooltip: context.l10n.composeRedo,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              labelText: context.l10n.composeTitleInVault,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(context.l10n.pdfPageColon),
              const SizedBox(width: 8),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (var i = 0; i < _pages.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text('${i + 1}'),
                            selected: i == _pageIndex,
                            onSelected: (_) => setState(() {
                              _pageIndex = i;
                              _selectedElement = null;
                            }),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: _busy ? null : _addPage,
                icon: const Icon(Icons.add),
                label: Text(context.l10n.composeAddPage),
              ),
              OutlinedButton.icon(
                onPressed: _busy || _pages.length <= 1 ? null : _deletePage,
                icon: const Icon(Icons.delete_outline),
                label: Text(context.l10n.composeDeletePage),
              ),
              OutlinedButton.icon(
                onPressed: _busy || _pageIndex == 0 ? null : () => _movePage(-1),
                icon: const Icon(Icons.arrow_back),
                label: Text(context.l10n.composePageForward),
              ),
              OutlinedButton.icon(
                onPressed: _busy || _pageIndex >= _pages.length - 1
                    ? null
                    : () => _movePage(1),
                icon: const Icon(Icons.arrow_forward),
                label: Text(context.l10n.composePageBack),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(context.l10n.composeFormatLabel),
              const SizedBox(width: 12),
              DropdownButton<PdfComposeFormat>(
                value: _page.format,
                items: const [
                  DropdownMenuItem(
                      value: PdfComposeFormat.a4, child: Text('A4')),
                  DropdownMenuItem(
                      value: PdfComposeFormat.letter, child: Text('Letter')),
                ],
                onChanged: _busy
                    ? null
                    : (v) {
                        setState(() => _page.format = v ?? _page.format);
                        _commitHistory();
                      },
              ),
              const SizedBox(width: 16),
              DropdownButton<bool>(
                value: _page.landscape,
                items: [
                  DropdownMenuItem(
                      value: false,
                      child: Text(context.l10n.composePortrait)),
                  DropdownMenuItem(
                      value: true,
                      child: Text(context.l10n.composeLandscape)),
                ],
                onChanged: _busy
                    ? null
                    : (v) {
                        setState(
                            () => _page.landscape = v ?? _page.landscape);
                        _commitHistory();
                      },
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.tonalIcon(
                onPressed: _busy ? null : _addText,
                icon: const Icon(Icons.text_fields),
                label: Text(context.l10n.composeTextBlock),
              ),
              FilledButton.tonalIcon(
                onPressed: _busy ? null : _addImage,
                icon: const Icon(Icons.image_outlined),
                label: Text(context.l10n.pdfImage),
              ),
              FilledButton.tonalIcon(
                onPressed: _busy ? null : _addSignature,
                icon: const Icon(Icons.draw_outlined),
                label: Text(context.l10n.pdfSignature),
              ),
              FilledButton.tonalIcon(
                onPressed: _busy
                    ? null
                    : () => _addShape(PdfComposeElementKind.rectangle),
                icon: const Icon(Icons.rectangle_outlined),
                label: Text(context.l10n.pdfRectangle),
              ),
              FilledButton.tonalIcon(
                onPressed: _busy
                    ? null
                    : () => _addShape(PdfComposeElementKind.line),
                icon: const Icon(Icons.horizontal_rule),
                label: Text(context.l10n.pdfLine),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final canvasW = constraints.maxWidth;
              final canvasH = canvasW * size.height / size.width;
              final scale = canvasW / size.width;
              _canvasSize = Size(canvasW, canvasH);
              return Container(
                width: canvasW,
                height: canvasH,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
                child: Stack(
                  children: [
                    for (var i = 0; i < _page.elements.length; i++)
                      if (!_page.elements[i].hidden)
                        _buildElement(
                            _page.elements[i], i, canvasW, canvasH, scale),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          Text(
            context.l10n.composeElementsHeading,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          if (_page.elements.isEmpty)
            ListTile(
              dense: true,
              title: Text(context.l10n.composeNoElements),
            ),
          for (var i = 0; i < _page.elements.length; i++)
            ListTile(
              dense: true,
              selected: i == _selectedElement,
              leading: Icon(_iconFor(_page.elements[i].kind)),
              title: Text(_labelFor(context.l10n, _page.elements[i])),
              // Text-Elemente zeigen ihren vollen Umfang als
              // Untertitel (§10.18) — die Titel-Kürzung auf 24
              // Zeichen ist nur eine Vorschau, kein Abschneiden.
              subtitle: _page.elements[i].kind ==
                      PdfComposeElementKind.text
                  ? Text(textStatsLine(context.l10n, _page.elements[i].text))
                  : null,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(_page.elements[i].hidden
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined),
                    tooltip: context.l10n.composeToggleVisibility,
                    onPressed: () => setState(() {
                      _page.elements[i].hidden = !_page.elements[i].hidden;
                    }),
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_upward),
                    tooltip: context.l10n.composeMoveUpDraw,
                    onPressed: i == 0
                        ? null
                        : () {
                            setState(() {
                              final e = _page.elements.removeAt(i);
                              _page.elements.insert(i - 1, e);
                              _selectedElement = i - 1;
                            });
                            _commitHistory();
                          },
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_downward),
                    tooltip: context.l10n.pdfMoveDown,
                    onPressed: i >= _page.elements.length - 1
                        ? null
                        : () {
                            setState(() {
                              final e = _page.elements.removeAt(i);
                              _page.elements.insert(i + 1, e);
                              _selectedElement = i + 1;
                            });
                            _commitHistory();
                          },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: context.l10n.composeDeleteElement,
                    onPressed: () {
                      setState(() {
                        _page.elements.removeAt(i);
                        _selectedElement = null;
                      });
                      _commitHistory();
                    },
                  ),
                ],
              ),
              onTap: () => setState(() => _selectedElement = i),
            ),
          if (_selectedElement != null &&
              _selectedElement! < _page.elements.length)
            _buildElementControls(_page.elements[_selectedElement!]),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _busy ? null : _create,
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: Text(context.l10n.composeCreateAndSave),
          ),
          if (_createdPath != null) ...[
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _busy ? null : _exportCreated,
              icon: const Icon(Icons.save_alt),
              label: Text(context.l10n.composeExportExtra),
            ),
          ],
          if (_busy) ...[
            const SizedBox(height: 16),
            const Center(child: CircularProgressIndicator()),
          ],
          if (_status != null) ...[
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(_status!),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildElement(
    _ElementDraft element,
    int index,
    double canvasW,
    double canvasH,
    double scale,
  ) {
    final elemW = _elementWidthPt(element) * scale;
    final elemH = _elementHeightPt(element) * scale;
    final selected = index == _selectedElement;
    return Positioned(
      left: element.relLeft * canvasW,
      top: element.relTop * canvasH,
      width: elemW,
      height: elemH,
      child: GestureDetector(
        onTap: () => setState(() => _selectedElement = index),
        onPanUpdate: element.locked
            ? null
            : (d) {
                setState(() {
                  element.relLeft = (element.relLeft + d.delta.dx / canvasW)
                      .clamp(0.0, math.max(0.0, 1.0 - elemW / canvasW));
                  element.relTop = (element.relTop + d.delta.dy / canvasH)
                      .clamp(0.0, math.max(0.0, 1.0 - elemH / canvasH));
                  _selectedElement = index;
                });
              },
        onPanEnd: element.locked ? null : (_) => _commitHistory(),
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: selected
                    ? BoxDecoration(
                        border: Border.all(
                          color: Theme.of(context).colorScheme.primary,
                          width: 2,
                        ),
                      )
                    : null,
                child: _elementPreview(element, scale),
              ),
            ),
            if (selected && !element.locked)
              Positioned(
                right: 0,
                bottom: 0,
                child: GestureDetector(
                  onPanUpdate: (d) => _scaleElement(element, d.delta),
                  onPanEnd: (_) => _commitHistory(),
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.open_in_full,
                      size: 14,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _scaleElement(_ElementDraft element, Offset delta) {
    if (_canvasSize.width <= 0 || _canvasSize.height <= 0) return;
    setState(() {
      final maxWidth = 1.0 - element.relLeft;
      if (element.kind == PdfComposeElementKind.text) {
        // Text: horizontal = Blockbreite, vertikal = Schriftgröße.
        element.relWidth = (element.relWidth + delta.dx / _canvasSize.width)
            .clamp(0.05, maxWidth < 0.05 ? 0.05 : maxWidth);
        if (delta.dy != 0) {
          final scale = _canvasSize.width / _pageSizePt.width;
          final currentH = _elementHeightPt(element) * scale;
          if (currentH > 0) {
            final factor = (currentH + delta.dy) / currentH;
            element.fontSize = (element.fontSize * factor).clamp(4.0, 400.0);
          }
        }
        return;
      }
      element.relWidth = (element.relWidth + delta.dx / _canvasSize.width)
          .clamp(0.03, maxWidth < 0.03 ? 0.03 : maxWidth);
      if (element.kind == PdfComposeElementKind.rectangle ||
          element.kind == PdfComposeElementKind.line) {
        final maxHeight = 1.0 - element.relTop;
        element.relHeight = (element.relHeight + delta.dy / _canvasSize.height)
            .clamp(0.01, maxHeight < 0.01 ? 0.01 : maxHeight);
      }
      // Bilder/Signaturen: Höhe folgt aus dem Seitenverhältnis.
    });
  }

  Widget _elementPreview(_ElementDraft element, double scale) {
    switch (element.kind) {
      case PdfComposeElementKind.text:
        return Text(
          element.text,
          style: _textStyleFor(element, scale),
          softWrap: true,
        );
      case PdfComposeElementKind.image:
      case PdfComposeElementKind.signature:
        return Image.memory(element.imageBytes!, fit: BoxFit.fill);
      case PdfComposeElementKind.rectangle:
        return Container(color: element.color);
      case PdfComposeElementKind.line:
        return CustomPaint(
          painter: _LinePainter(element.color),
          size: Size.infinite,
        );
    }
  }

  Widget _buildElementControls(_ElementDraft element) {
    final size = _pageSizePt;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n
                .pdfSelectedElement(_labelFor(context.l10n, element))),
            Text(
              context.l10n.pdfPositionWidth(
                (element.relWidth * size.width).round(),
                (element.relLeft * size.width).round(),
                (element.relTop * size.height).round(),
              ),
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(context.l10n.pdfColorLabel),
                const SizedBox(width: 12),
                PdfStudioColorSwatch(color: element.color),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () async {
                    final color = await showPdfStudioColorPicker(
                      context,
                      initial: element.color,
                    );
                    if (color != null && mounted) {
                      setState(() => element.colorArgb =
                          ((color.r * 255).round() << 16) |
                              ((color.g * 255).round() << 8) |
                              (color.b * 255).round() |
                              0xFF000000);
                      _commitHistory();
                    }
                  },
                  child: Text(context.l10n.pdfColorPicker),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: Icon(element.locked
                      ? Icons.lock_outlined
                      : Icons.lock_open_outlined),
                  tooltip: element.locked
                      ? context.l10n.pdfUnlock
                      : context.l10n.pdfLock,
                  onPressed: () =>
                      setState(() => element.locked = !element.locked),
                ),
                IconButton(
                  icon: const Icon(Icons.copy_outlined),
                  tooltip: context.l10n.pdfDuplicate,
                  onPressed: () {
                    setState(() {
                      final copy = element.copy()
                        ..relLeft = (element.relLeft + 0.03).clamp(0.0, 0.95)
                        ..relTop = (element.relTop + 0.03).clamp(0.0, 0.95);
                      _page.elements.add(copy);
                      _selectedElement = _page.elements.length - 1;
                    });
                    _commitHistory();
                  },
                ),
                if (element.kind == PdfComposeElementKind.text)
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    tooltip: context.l10n.composeEditText,
                    onPressed: () => _editText(element),
                  ),
              ],
            ),
            if (element.kind == PdfComposeElementKind.text) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(context.l10n.pdfSizeValue(element.fontSize.round())),
                  Expanded(
                    child: Slider(
                      value: element.fontSize.clamp(6, 200),
                      min: 6,
                      max: 200,
                      divisions: 194,
                      onChanged: (v) =>
                          setState(() => element.fontSize = v),
                      onChangeEnd: (_) => _commitHistory(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Transparenz (§10.18): voller Umfang, Umbruch- und
              // Seiten-Schätzung und der komplette Text zum Prüfen.
              Text(
                textStatsLine(context.l10n, element.text),
                style: const TextStyle(fontSize: 12),
              ),
              Text(
                '${context.l10n.composeWrappedLines(_wrappedLineCount(element))} · '
                '${context.l10n.composeFillsPages(_estimatedPageCount(element))}',
                style: const TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 4),
              ExpandableTextPreview(text: element.text),
              Text(
                context.l10n.composeFullTextExported,
                style: const TextStyle(fontSize: 12),
              ),
              if (_textOverflowsPage(element))
                Text(
                  context.l10n.composeOverflowWarning,
                  style: const TextStyle(fontSize: 12),
                ),
            ],
          ],
        ),
      ),
    );
  }

  IconData _iconFor(PdfComposeElementKind kind) {
    return switch (kind) {
      PdfComposeElementKind.text => Icons.text_fields,
      PdfComposeElementKind.image => Icons.image_outlined,
      PdfComposeElementKind.signature => Icons.draw_outlined,
      PdfComposeElementKind.rectangle => Icons.rectangle_outlined,
      PdfComposeElementKind.line => Icons.horizontal_rule,
    };
  }

  String _labelFor(AppLocalizations l10n, _ElementDraft element) {
    return switch (element.kind) {
      PdfComposeElementKind.text => l10n.composeTextPreview(
          element.text.length > 24
              ? '${element.text.substring(0, 24)}…'
              : element.text),
      PdfComposeElementKind.image => l10n.pdfImage,
      PdfComposeElementKind.signature => l10n.pdfSignature,
      PdfComposeElementKind.rectangle => l10n.pdfRectangle,
      PdfComposeElementKind.line => l10n.pdfLine,
    };
  }
}

class _LinePainter extends CustomPainter {
  _LinePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5;
    canvas.drawLine(Offset.zero, Offset(size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(_LinePainter oldDelegate) => oldDelegate.color != color;
}
