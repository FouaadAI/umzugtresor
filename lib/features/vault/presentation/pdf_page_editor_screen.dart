/// PDF Studio (v1.4, Spezifikation §10.7): Seiten-Editor —
/// Bearbeiten-Modus des einheitlichen Editors (der Erstellen-Modus
/// ist der Kompositions-Screen). Zwei Arbeitsweisen auf derselben
/// gerenderten Seite:
/// 1. **Zeile bearbeiten (Tap-a-Line):** Eine extrahierte Textzeile
///    antippen → Editor mit vorbelegten Metadaten (Text, Größe,
///    Stil, Schrift-Kategorie; Farben aus dem Seiten-Raster
///    abgetastet) → Anwenden deckt die Zeile ab und zeichnet neu.
///    Ehrliche Grenze wie beim visuellen Ersetzen: Der Originaltext
///    bleibt in der Datei enthalten; endgültiges Entfernen geht nur
///    über „Schwärzen".
/// 2. **Elemente legen:** Textblöcke (mehrzeilig, Umbruch mit den
///    Metriken der Ziel-Schrift), Bilder, gespeicherte Signaturen
///    und Formen als Overlay-Elemente mit Gesten, Z-Reihenfolge und
///    Undo/Redo; „Anwenden" zeichnet sie strukturell auf die Seite.
/// Jede Anwendung schreibt eine neue Datei (Exporte-Ordner) und
/// lädt sie als neue Arbeitsgrundlage — das Original bleibt
/// unverändert, Ketten-Bearbeitung ist möglich.
library;

import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart' hide RelativeRect;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_pro_planner.dart';
import '../../../core/pdf/pdf_raster_tools.dart';
import '../../../core/pdf/pdf_search_index.dart';
import '../application/pdf_tools_service.dart';
import '../domain/replacement_homogeneity.dart';
import 'pdf_studio_color.dart';
import 'saved_signatures_screen.dart';
import '../../../core/utils/user_error.dart';

enum _EditorMode { lines, elements }

class _EditorElement {
  _EditorElement({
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
  double? imageAspect;
  bool hidden;
  bool locked;

  Color get color => Color(colorArgb);

  _EditorElement copy() => _EditorElement(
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

class PdfPageEditorScreen extends ConsumerStatefulWidget {
  const PdfPageEditorScreen({super.key, required this.pdfPath});

  final String pdfPath;

  @override
  ConsumerState<PdfPageEditorScreen> createState() =>
      _PdfPageEditorScreenState();
}

class _PdfPageEditorScreenState extends ConsumerState<PdfPageEditorScreen> {
  late String _path;
  int _pageCount = 0;
  int _page = 1;
  RenderedPage? _rendered;
  ({double widthPt, double heightPt, int rotationDegrees})? _pageInfo;
  PdfPageTextData? _pageText;
  _EditorMode _mode = _EditorMode.lines;
  bool _showLines = true;
  List<_EditorElement> _elements = [];
  final EditorHistory<List<_EditorElement>> _history =
      EditorHistory<List<_EditorElement>>(const []);
  int? _selectedElement;
  bool _busy = false;
  String? _status;
  Size _canvasSize = Size.zero;

  @override
  void initState() {
    super.initState();
    _path = widget.pdfPath;
    _load();
  }

  Future<void> _load() async {
    setState(() => _busy = true);
    try {
      final count = await ref.read(pdfProServiceProvider).pageCount(_path);
      setState(() => _pageCount = count);
      await _loadPage(1);
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'PDF konnte nicht gelesen werden'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _loadPage(int page) async {
    setState(() => _busy = true);
    try {
      final tools = ref.read(pdfToolsServiceProvider);
      final rendered = await tools.renderPage(_path, page, dpi: mergeDpi);
      final service = ref.read(pdfProServiceProvider);
      final info = await service.pageInfo(_path, page);
      final text = await service.extractPageText(
        absolutePath: _path,
        pageNumber: page,
      );
      setState(() {
        _page = page;
        _rendered = rendered;
        _pageInfo = info;
        _pageText = text;
        _selectedElement = null;
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Seite konnte nicht geladen werden'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  // --- Koordinaten ---

  /// Relative Anzeige-Position (0..1) eines gespeicherten Rechtecks.
  PdfPointRect _relativeOfStored(PdfPointRect stored) {
    final info = _pageInfo!;
    final displayRect = storedRectToDisplayRect(
      storedRect: stored,
      pageWidthPt: info.widthPt,
      pageHeightPt: info.heightPt,
      rotationDegrees: info.rotationDegrees,
    );
    return extractedRectToRelative(
      displayRect: displayRect,
      pageWidthPt: info.widthPt,
      pageHeightPt: info.heightPt,
      rotationDegrees: info.rotationDegrees,
    );
  }

  RelativeRect _relativeRectOfStored(PdfPointRect stored) {
    final rel = _relativeOfStored(stored);
    return RelativeRect(
      left: rel.left,
      top: rel.top,
      width: rel.width,
      height: rel.height,
    );
  }

  // --- Tap-a-Line ---

  void _onCanvasTap(Offset local) {
    if (_mode != _EditorMode.lines) return;
    final info = _pageInfo;
    final text = _pageText;
    if (info == null || text == null || _canvasSize.width <= 0) return;
    final shown = displayedPageSize(
      pageWidthPt: info.widthPt,
      pageHeightPt: info.heightPt,
      rotationDegrees: info.rotationDegrees,
    );
    final displayX = local.dx / _canvasSize.width * shown.width;
    final displayY = local.dy / _canvasSize.height * shown.height;
    final stored = displayPointToStoredPoint(
      x: displayX,
      y: displayY,
      pageWidthPt: info.widthPt,
      pageHeightPt: info.heightPt,
      rotationDegrees: info.rotationDegrees,
    );
    final line = pdfLineAtPoint(text.lines, stored.x, stored.y);
    if (line == null) {
      setState(() => _status = 'Keine Textzeile an dieser Stelle.');
      return;
    }
    _openLineEditor(line);
  }

  Future<void> _openLineEditor(PdfLineData line) async {
    final rendered = _rendered;
    var coverColor = Colors.white;
    var textColor = Colors.black;
    var uniform = true;
    // Abgetastete Original-Textfarbe (ARGB) für die Homogenitäts-
    // Prüfung (Paket 3); bleibt null, wenn die Abtastung fehlschlägt
    // — dann wird der Farbvergleich ehrlich ausgelassen.
    int? sampledTextArgb;
    if (rendered != null) {
      try {
        final relative = _relativeRectOfStored(line.bounds);
        final ring = sampleRingColor(rendered.pngBytes, relative);
        coverColor = Color(ring.argb);
        uniform = ring.uniform;
        sampledTextArgb = sampleDarkestColor(rendered.pngBytes, relative);
        textColor = Color(sampledTextArgb ?? 0xFF000000);
      } catch (_) {
        // Abtastung ist ein Vorschlagswert (siehe Replace-Screen).
        sampledTextArgb = null;
      }
    }
    final family = composeFontFamilyForExtractedName(line.fontName);
    final fontSize = line.fontSize > 0
        ? line.fontSize
        : (line.words.isNotEmpty && line.words.first.fontSize > 0
            ? line.words.first.fontSize
            : line.bounds.height);
    if (!mounted) return;
    final result = await showModalBottomSheet<({
      String text,
      double fontSize,
      bool bold,
      bool italic,
      Color coverColor,
      Color textColor,
    })>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _LineEditorSheet(
        initialText: line.text,
        initialFontSize: fontSize,
        initialBold: line.bold,
        initialItalic: line.italic,
        family: family,
        fontName: line.fontName,
        initialCoverColor: coverColor,
        initialTextColor: textColor,
        backgroundUniform: uniform,
      ),
    );
    if (result == null || !mounted) return;
    // Homogenitäts-Warnung (Paket 3) wie im Ersetzen-Screen: starke
    // Abweichung von Originalgröße/-farbe vorher anzeigen, mit
    // „Trotzdem ersetzen" — kein hartes Blockieren. Die Original-
    // größe ist die oben vorbelegte Extraktionsgröße, die
    // Originalfarbe die abgetastete dunkelste Zeilenfarbe.
    final homogeneity = evaluateReplacementHomogeneity(
      originalFontSize: fontSize,
      newFontSize: result.fontSize,
      originalColorArgb: sampledTextArgb,
      newColorArgb: result.textColor.toARGB32(),
    );
    if (homogeneity.hasWarning) {
      final proceed =
          await confirmReplacementHomogeneity(context, homogeneity);
      if (!proceed || !mounted) return;
    }
    await _applyLineEdit(line, result, family);
  }

  Future<void> _applyLineEdit(
    PdfLineData line,
    ({
      String text,
      double fontSize,
      bool bold,
      bool italic,
      Color coverColor,
      Color textColor,
    }) values,
    PdfComposeFontFamily family,
  ) async {
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final result = await ref.read(pdfProServiceProvider).replaceLineVisually(
            absolutePath: _path,
            pageNumber: _page,
            lineBounds: line.bounds,
            replacement: values.text,
            coverColor: values.coverColor,
            textColor: values.textColor,
            fontSize: values.fontSize,
            fontFamily: family,
            bold: values.bold,
            italic: values.italic,
          );
      setState(() => _path = result.path);
      await _loadPage(_page);
      if (mounted) {
        setState(() => _status =
            'Zeile ersetzt (neue Datei). Der ursprüngliche Text bleibt '
            'in der Datei enthalten und kopierbar.');
      }
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Ersetzen fehlgeschlagen'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  // --- Overlay-Elemente ---

  List<_EditorElement> _copyElements(List<_EditorElement> source) =>
      [for (final e in source) e.copy()];

  void _commitHistory() {
    _history.push(_copyElements(_elements));
  }

  void _undo() {
    final previous = _history.undo();
    if (previous == null) return;
    setState(() {
      _elements = _copyElements(previous);
      _selectedElement = null;
    });
  }

  void _redo() {
    final next = _history.redo();
    if (next == null) return;
    setState(() {
      _elements = _copyElements(next);
      _selectedElement = null;
    });
  }

  Future<void> _addTextElement() async {
    final result = await showDialog<({
      String text,
      double fontSize,
      PdfComposeFontFamily family,
      bool bold,
      bool italic,
      int colorArgb,
    })>(
      context: context,
      builder: (context) => const _TextElementDialog(),
    );
    if (result == null || !mounted) return;
    setState(() {
      _elements.add(_EditorElement(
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
      _selectedElement = _elements.length - 1;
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

  Future<void> _addImageElement() async {
    final file = await pickSingleFile(allowedExtensions: ['png', 'jpg', 'jpeg']);
    if (file == null) return;
    final bytes = await File(file).readAsBytes();
    final aspect = await _imageAspect(bytes);
    setState(() {
      _elements.add(_EditorElement(
        kind: PdfComposeElementKind.image,
        relLeft: 0.1,
        relTop: 0.1,
        relWidth: 0.4,
        relHeight: 0.3,
        imageBytes: bytes,
        imageAspect: aspect,
      ));
      _selectedElement = _elements.length - 1;
    });
    _commitHistory();
  }

  Future<void> _addSignatureElement() async {
    final signatures = ref.read(savedSignaturesProvider).valueOrNull;
    if (signatures == null || signatures.isEmpty) {
      if (mounted) {
        showMessage(context,
            'Noch keine gespeicherte Signatur — lege zuerst eine unter '
            '„Gespeicherte Signaturen" an.');
      }
      return;
    }
    final picked = await showModalBottomSheet<SavedSignatureRow>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ListTile(
              title: Text('Signatur wählen'),
              subtitle: Text(
                'Die Unterschrift wird als Bild eingefügt. Das ist '
                'keine digitale (kryptografische) Signatur.',
              ),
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
      _elements.add(_EditorElement(
        kind: PdfComposeElementKind.signature,
        relLeft: 0.1,
        relTop: 0.7,
        relWidth: 0.35,
        relHeight: 0.12,
        imageBytes: bytes,
        imageAspect: aspect,
      ));
      _selectedElement = _elements.length - 1;
    });
    _commitHistory();
  }

  void _addShape(PdfComposeElementKind kind) {
    setState(() {
      _elements.add(_EditorElement(
        kind: kind,
        relLeft: 0.1,
        relTop: 0.1,
        relWidth: 0.4,
        relHeight: kind == PdfComposeElementKind.line ? 0.08 : 0.2,
        colorArgb: kind == PdfComposeElementKind.rectangle
            ? 0xFF90A4AE
            : 0xFF000000,
      ));
      _selectedElement = _elements.length - 1;
    });
    _commitHistory();
  }

  Future<void> _applyElements() async {
    final info = _pageInfo;
    if (info == null || _elements.isEmpty) return;
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final service = ref.read(pdfProServiceProvider);
      final specs = <PdfComposeElement>[];
      for (final element in _elements) {
        if (element.hidden) continue;
        var rect = relativeRectToPoints(
          relLeft: element.relLeft,
          relTop: element.relTop,
          relWidth: element.relWidth,
          relHeight: element.relHeight,
          pageWidthPt: info.widthPt,
          pageHeightPt: info.heightPt,
          rotationDegrees: info.rotationDegrees,
        );
        if (element.kind == PdfComposeElementKind.text) {
          final lines = service.layoutComposeTextLines(
            text: element.text,
            fontSize: element.fontSize,
            family: element.fontFamily,
            bold: element.bold,
            italic: element.italic,
            maxWidthPt: rect.width,
          );
          rect = PdfPointRect(
            left: rect.left,
            top: rect.top,
            width: rect.width,
            height: lines.length * element.fontSize * 1.25,
          );
        } else if ((element.kind == PdfComposeElementKind.image ||
                element.kind == PdfComposeElementKind.signature) &&
            element.imageAspect != null &&
            element.imageAspect! > 0) {
          rect = PdfPointRect(
            left: rect.left,
            top: rect.top,
            width: rect.width,
            height: rect.width / element.imageAspect!,
          );
        }
        specs.add(PdfComposeElement(
          kind: element.kind,
          rect: clampRectToPage(
            rect,
            pageWidthPt: info.widthPt,
            pageHeightPt: info.heightPt,
          ),
          text: element.text,
          fontSize: element.fontSize,
          colorArgb: element.colorArgb,
          imageBytes: element.imageBytes,
          fontFamily: element.fontFamily,
          bold: element.bold,
          italic: element.italic,
        ));
      }
      if (specs.isEmpty) {
        setState(() => _status = 'Alle Elemente sind ausgeblendet.');
        return;
      }
      final result = await service.applyElementsToPage(
        absolutePath: _path,
        pageNumber: _page,
        elements: specs,
      );
      setState(() {
        _path = result.path;
        _elements = [];
        _selectedElement = null;
      });
      _commitHistory();
      await _loadPage(_page);
      if (mounted) {
        setState(() => _status =
            '${specs.length} Element(e) auf Seite $_page geschrieben '
            '(neue Datei).');
      }
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Anwenden fehlgeschlagen'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _exportCurrent() async {
    final bytes = await File(_path).readAsBytes();
    final outcome = await exportBytesViaSaf(
      fileName: 'pdf-bearbeitet.pdf',
      bytes: bytes,
      fallbackSharePath: _path,
    );
    if (!mounted) return;
    setState(() {
      _status = switch (outcome) {
        ExportOutcome.saved => 'Aktueller Stand gespeichert.',
        ExportOutcome.shared => 'Aktueller Stand wurde geteilt.',
        ExportOutcome.cancelled => 'Export abgebrochen.',
      };
    });
  }

  // --- Aufbau ---

  @override
  Widget build(BuildContext context) {
    final rendered = _rendered;
    final text = _pageText;
    return Scaffold(
      appBar: AppBar(title: const Text('Seite bearbeiten')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Zwei Wege auf einer Seite'),
              subtitle: Text(
                '„Zeile bearbeiten": Textzeile antippen und visuell '
                'ersetzen — der ursprüngliche Text bleibt in der Datei '
                'enthalten und kann weiterhin gefunden und kopiert '
                'werden; endgültiges Entfernen geht nur über '
                '„Schwärzen". „Elemente": neuen Text, Bilder und '
                'Signaturen auf die Seite legen. Die Unterschrift wird '
                'als Bild eingefügt — keine digitale (kryptografische) '
                'Signatur.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          SegmentedButton<_EditorMode>(
            segments: const [
              ButtonSegment(
                value: _EditorMode.lines,
                icon: Icon(Icons.text_fields),
                label: Text('Zeile bearbeiten'),
              ),
              ButtonSegment(
                value: _EditorMode.elements,
                icon: Icon(Icons.widgets_outlined),
                label: Text('Elemente'),
              ),
            ],
            selected: {_mode},
            onSelectionChanged: _busy
                ? null
                : (s) => setState(() => _mode = s.first),
          ),
          if (_pageCount > 0) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Text('Seite:'),
                const SizedBox(width: 12),
                DropdownButton<int>(
                  value: _page,
                  items: [
                    for (var i = 1; i <= _pageCount; i++)
                      DropdownMenuItem(value: i, child: Text('$i')),
                  ],
                  onChanged: _busy
                      ? null
                      : (v) {
                          if (v != null) _loadPage(v);
                        },
                ),
                const SizedBox(width: 16),
                if (_mode == _EditorMode.lines)
                  Expanded(
                    child: Text(
                      text == null
                          ? ''
                          : text.hasTextLayer
                              ? '${text.lines.length} Textzeile(n) erkannt — '
                                  'tippe eine Zeile an.'
                              : 'Diese Seite hat keinen Textlayer (Scan) — '
                                  'Zeilen-Bearbeitung ist nicht möglich, '
                                  'Elemente schon.',
                    ),
                  ),
              ],
            ),
          ],
          if (_mode == _EditorMode.lines)
            SwitchListTile(
              value: _showLines,
              onChanged: (v) => setState(() => _showLines = v),
              title: const Text('Erkannte Zeilen einblenden'),
              dense: true,
              contentPadding: EdgeInsets.zero,
            ),
          if (_mode == _EditorMode.elements) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.tonalIcon(
                  onPressed: _busy ? null : _addTextElement,
                  icon: const Icon(Icons.text_fields),
                  label: const Text('Text'),
                ),
                FilledButton.tonalIcon(
                  onPressed: _busy ? null : _addImageElement,
                  icon: const Icon(Icons.image_outlined),
                  label: const Text('Bild'),
                ),
                FilledButton.tonalIcon(
                  onPressed: _busy ? null : _addSignatureElement,
                  icon: const Icon(Icons.draw_outlined),
                  label: const Text('Signatur'),
                ),
                FilledButton.tonalIcon(
                  onPressed: _busy
                      ? null
                      : () => _addShape(PdfComposeElementKind.rectangle),
                  icon: const Icon(Icons.rectangle_outlined),
                  label: const Text('Rechteck'),
                ),
                FilledButton.tonalIcon(
                  onPressed:
                      _busy ? null : () => _addShape(PdfComposeElementKind.line),
                  icon: const Icon(Icons.horizontal_rule),
                  label: const Text('Linie'),
                ),
                IconButton(
                  onPressed: _busy || !_history.canUndo ? null : _undo,
                  icon: const Icon(Icons.undo),
                  tooltip: 'Rückgängig',
                ),
                IconButton(
                  onPressed: _busy || !_history.canRedo ? null : _redo,
                  icon: const Icon(Icons.redo),
                  tooltip: 'Wiederholen',
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          if (rendered != null)
            LayoutBuilder(
              builder: (context, constraints) {
                final canvasW = constraints.maxWidth;
                final canvasH =
                    canvasW * rendered.heightPx / rendered.widthPx;
                _canvasSize = Size(canvasW, canvasH);
                return GestureDetector(
                  onTapDown: (d) => _onCanvasTap(d.localPosition),
                  child: SizedBox(
                    width: canvasW,
                    height: canvasH,
                    child: Stack(
                      children: [
                        Image.memory(
                          rendered.pngBytes,
                          width: canvasW,
                          height: canvasH,
                          fit: BoxFit.fill,
                        ),
                        if (_mode == _EditorMode.lines &&
                            _showLines &&
                            text != null)
                          for (final line in text.lines)
                            Builder(
                              builder: (context) {
                                final rel = _relativeOfStored(line.bounds);
                                return Positioned(
                                  left: rel.left * canvasW,
                                  top: rel.top * canvasH,
                                  width: rel.width * canvasW,
                                  height: rel.height * canvasH,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary
                                            .withValues(alpha: 0.45),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                        if (_mode == _EditorMode.elements)
                          for (var i = 0; i < _elements.length; i++)
                            if (!_elements[i].hidden)
                              _buildElement(_elements[i], i, canvasW, canvasH),
                      ],
                    ),
                  ),
                );
              },
            ),
          if (_mode == _EditorMode.elements && _elements.isNotEmpty) ...[
            const SizedBox(height: 12),
            const Text(
              'Elemente (Zeichenreihenfolge):',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            for (var i = 0; i < _elements.length; i++)
              ListTile(
                dense: true,
                selected: i == _selectedElement,
                leading: Icon(_iconFor(_elements[i].kind)),
                title: Text(_labelFor(_elements[i])),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(_elements[i].hidden
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined),
                      tooltip: 'Ein-/Ausblenden',
                      onPressed: () => setState(() {
                        _elements[i].hidden = !_elements[i].hidden;
                      }),
                    ),
                    IconButton(
                      icon: const Icon(Icons.arrow_upward),
                      tooltip: 'Nach oben (darüber zeichnen)',
                      onPressed: i == 0
                          ? null
                          : () => setState(() {
                                final e = _elements.removeAt(i);
                                _elements.insert(i - 1, e);
                                _selectedElement = i - 1;
                              }),
                    ),
                    IconButton(
                      icon: const Icon(Icons.arrow_downward),
                      tooltip: 'Nach unten',
                      onPressed: i >= _elements.length - 1
                          ? null
                          : () => setState(() {
                                final e = _elements.removeAt(i);
                                _elements.insert(i + 1, e);
                                _selectedElement = i + 1;
                              }),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Element löschen',
                      onPressed: () {
                        setState(() {
                          _elements.removeAt(i);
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
                _selectedElement! < _elements.length)
              _buildElementControls(_elements[_selectedElement!]),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: _busy ? null : _applyElements,
              icon: const Icon(Icons.check),
              label: const Text('Elemente auf die Seite schreiben'),
            ),
          ],
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _busy ? null : _exportCurrent,
            icon: const Icon(Icons.save_alt),
            label: const Text('Aktuellen Stand exportieren'),
          ),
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
    _EditorElement element,
    int index,
    double canvasW,
    double canvasH,
  ) {
    final info = _pageInfo!;
    final shown = displayedPageSize(
      pageWidthPt: info.widthPt,
      pageHeightPt: info.heightPt,
      rotationDegrees: info.rotationDegrees,
    );
    final scale = canvasW / shown.width;
    double elemH;
    if (element.kind == PdfComposeElementKind.text) {
      // Vorschau-Höhe aus der verbindlichen Export-Zeilenanzahl
      // (Näherung über TextPainter mit denselben Parametern).
      final painter = TextPainter(
        text: TextSpan(
          text: element.text,
          style: TextStyle(
            fontSize: element.fontSize,
            fontWeight: element.bold ? FontWeight.bold : FontWeight.normal,
            fontStyle:
                element.italic ? FontStyle.italic : FontStyle.normal,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: element.relWidth * shown.width);
      elemH = painter.height;
    } else if ((element.kind == PdfComposeElementKind.image ||
            element.kind == PdfComposeElementKind.signature) &&
        element.imageAspect != null &&
        element.imageAspect! > 0) {
      elemH = element.relWidth * canvasW / element.imageAspect!;
    } else {
      elemH = element.relHeight * canvasH;
    }
    final elemW = element.relWidth * canvasW;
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
                  onPanUpdate: (d) {
                    setState(() {
                      if (element.kind == PdfComposeElementKind.text) {
                        final currentW = elemW;
                        if (currentW <= 0) return;
                        final factor = (currentW + d.delta.dx) / currentW;
                        element.fontSize =
                            (element.fontSize * factor).clamp(4.0, 400.0);
                        return;
                      }
                      final maxWidth = 1.0 - element.relLeft;
                      element.relWidth =
                          (element.relWidth + d.delta.dx / canvasW)
                              .clamp(0.03, maxWidth < 0.03 ? 0.03 : maxWidth);
                      if (element.kind == PdfComposeElementKind.rectangle ||
                          element.kind == PdfComposeElementKind.line) {
                        final maxHeight = 1.0 - element.relTop;
                        element.relHeight =
                            (element.relHeight + d.delta.dy / canvasH).clamp(
                                0.01, maxHeight < 0.01 ? 0.01 : maxHeight);
                      }
                    });
                  },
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

  Widget _elementPreview(_EditorElement element, double scale) {
    switch (element.kind) {
      case PdfComposeElementKind.text:
        return Text(
          element.text,
          style: TextStyle(
            fontSize: element.fontSize * scale,
            color: element.color,
            fontWeight: element.bold ? FontWeight.bold : FontWeight.normal,
            fontStyle: element.italic ? FontStyle.italic : FontStyle.normal,
          ),
        );
      case PdfComposeElementKind.image:
      case PdfComposeElementKind.signature:
        return Image.memory(element.imageBytes!, fit: BoxFit.fill);
      case PdfComposeElementKind.rectangle:
        return Container(color: element.color);
      case PdfComposeElementKind.line:
        return CustomPaint(
          painter: _EditorLinePainter(element.color),
          size: Size.infinite,
        );
    }
  }

  Widget _buildElementControls(_EditorElement element) {
    final info = _pageInfo;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ausgewählt: ${_labelFor(element)}'),
            if (info != null)
              Text(
                'Position: ${(element.relLeft * info.widthPt).round()} × '
                '${(element.relTop * info.heightPt).round()} pt · '
                'Breite: ${(element.relWidth * info.widthPt).round()} pt',
                style: const TextStyle(fontSize: 12),
              ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text('Farbe:'),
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
                  child: const Text('Farbwähler'),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: Icon(element.locked
                      ? Icons.lock_outlined
                      : Icons.lock_open_outlined),
                  tooltip: element.locked ? 'Entsperren' : 'Sperren',
                  onPressed: () =>
                      setState(() => element.locked = !element.locked),
                ),
                IconButton(
                  icon: const Icon(Icons.copy_outlined),
                  tooltip: 'Duplizieren',
                  onPressed: () {
                    setState(() {
                      final copy = element.copy()
                        ..relLeft = (element.relLeft + 0.03).clamp(0.0, 0.95)
                        ..relTop = (element.relTop + 0.03).clamp(0.0, 0.95);
                      _elements.add(copy);
                      _selectedElement = _elements.length - 1;
                    });
                    _commitHistory();
                  },
                ),
              ],
            ),
            if (element.kind == PdfComposeElementKind.text) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Text('Größe: ${element.fontSize.round()}'),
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

  String _labelFor(_EditorElement element) {
    return switch (element.kind) {
      PdfComposeElementKind.text =>
        'Text: ${element.text.length > 24 ? '${element.text.substring(0, 24)}…' : element.text}',
      PdfComposeElementKind.image => 'Bild',
      PdfComposeElementKind.signature => 'Signatur',
      PdfComposeElementKind.rectangle => 'Rechteck',
      PdfComposeElementKind.line => 'Linie',
    };
  }
}

class _EditorLinePainter extends CustomPainter {
  _EditorLinePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5;
    canvas.drawLine(Offset.zero, Offset(size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(_EditorLinePainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Editor-Blatt für eine angetippte Zeile (Tap-a-Line): vorbelegte
/// Metadaten, Farben aus der Abtastung, ehrliche Hinweise.
class _LineEditorSheet extends StatefulWidget {
  const _LineEditorSheet({
    required this.initialText,
    required this.initialFontSize,
    required this.initialBold,
    required this.initialItalic,
    required this.family,
    required this.fontName,
    required this.initialCoverColor,
    required this.initialTextColor,
    required this.backgroundUniform,
  });

  final String initialText;
  final double initialFontSize;
  final bool initialBold;
  final bool initialItalic;
  final PdfComposeFontFamily family;
  final String fontName;
  final Color initialCoverColor;
  final Color initialTextColor;
  final bool backgroundUniform;

  @override
  State<_LineEditorSheet> createState() => _LineEditorSheetState();
}

class _LineEditorSheetState extends State<_LineEditorSheet> {
  late final TextEditingController _textController;
  late final TextEditingController _sizeController;
  late bool _bold;
  late bool _italic;
  late Color _coverColor;
  late Color _textColor;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.initialText);
    _sizeController =
        TextEditingController(text: widget.initialFontSize.toStringAsFixed(1));
    _bold = widget.initialBold;
    _italic = widget.initialItalic;
    _coverColor = widget.initialCoverColor;
    _textColor = widget.initialTextColor;
  }

  @override
  void dispose() {
    _textController.dispose();
    _sizeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Zeile ersetzen (visuell)',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              'Original: ${widget.fontName.isEmpty ? 'unbekannte Schrift' : widget.fontName} '
              '→ neu gezeichnet als ${composeFontFamilyLabel(widget.family)}.',
            ),
            const Text(
              'Die Schrift wird so ähnlich wie möglich nachgebildet. '
              'Die Originalschrift ist in der Datei nur teilweise '
              'enthalten und kann nicht exakt wiederverwendet werden.',
              style: TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                labelText: 'Neuer Zeilentext',
                border: OutlineInputBorder(),
              ),
              minLines: 1,
              maxLines: 4,
              autofocus: true,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                SizedBox(
                  width: 110,
                  child: TextField(
                    controller: _sizeController,
                    decoration: const InputDecoration(
                      labelText: 'Größe (pt)',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                  ),
                ),
                const SizedBox(width: 12),
                FilterChip(
                  label: const Text('Fett'),
                  selected: _bold,
                  onSelected: (v) => setState(() => _bold = v),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Kursiv'),
                  selected: _italic,
                  onSelected: (v) => setState(() => _italic = v),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text('Textfarbe:'),
                const SizedBox(width: 12),
                PdfStudioColorSwatch(color: _textColor),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () async {
                    final color = await showPdfStudioColorPicker(
                      context,
                      initial: _textColor,
                    );
                    if (color != null) setState(() => _textColor = color);
                  },
                  child: const Text('Farbwähler'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text('Hintergrund:'),
                const SizedBox(width: 12),
                PdfStudioColorSwatch(color: _coverColor),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () async {
                    final color = await showPdfStudioColorPicker(
                      context,
                      initial: _coverColor,
                    );
                    if (color != null) setState(() => _coverColor = color);
                  },
                  child: const Text('Farbwähler'),
                ),
              ],
            ),
            if (!widget.backgroundUniform) ...[
              const SizedBox(height: 8),
              const Text(
                'Hinweis: Über Fotos oder Mustern kann die Abdeckung '
                'sichtbar sein. Für solche Stellen ist „Schwärzen" die '
                'sauberere Wahl.',
                style: TextStyle(fontSize: 12),
              ),
            ],
            const SizedBox(height: 8),
            const Text(
              'Längerer Ersatztext wird nicht automatisch umgebrochen '
              'wie in Word. Prüfe nach dem Ersetzen, ob alles auf die '
              'Seite passt.',
              style: TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Abbrechen'),
                ),
                FilledButton(
                  onPressed: () {
                    final text = _textController.text.trim();
                    final size = double.tryParse(
                            _sizeController.text.replaceAll(',', '.')) ??
                        widget.initialFontSize;
                    if (text.isEmpty || size <= 0) return;
                    Navigator.of(context).pop((
                      text: text,
                      fontSize: size,
                      bold: _bold,
                      italic: _italic,
                      coverColor: _coverColor,
                      textColor: _textColor,
                    ));
                  },
                  child: const Text('Ersetzen'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Dialog für ein neues Text-Element (mehrzeilig, mit Schrift-
/// Kategorie, Stil und Farbe).
class _TextElementDialog extends StatefulWidget {
  const _TextElementDialog();

  @override
  State<_TextElementDialog> createState() => _TextElementDialogState();
}

class _TextElementDialogState extends State<_TextElementDialog> {
  final _textController = TextEditingController();
  final _sizeController = TextEditingController(text: '14');
  PdfComposeFontFamily _family = PdfComposeFontFamily.helvetica;
  bool _bold = false;
  bool _italic = false;
  Color _color = Colors.black;

  @override
  void dispose() {
    _textController.dispose();
    _sizeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Textblock hinzufügen'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                labelText: 'Text (mehrzeilig möglich)',
                border: OutlineInputBorder(),
              ),
              minLines: 2,
              maxLines: 6,
              autofocus: true,
            ),
            // Transparenz (§10.18): Umfang live zeigen.
            LiveTextStats(controller: _textController),
            const SizedBox(height: 12),
            Row(
              children: [
                SizedBox(
                  width: 100,
                  child: TextField(
                    controller: _sizeController,
                    decoration: const InputDecoration(
                      labelText: 'Größe (pt)',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButton<PdfComposeFontFamily>(
                    value: _family,
                    isExpanded: true,
                    items: [
                      for (final family in PdfComposeFontFamily.values)
                        DropdownMenuItem(
                          value: family,
                          child: Text(composeFontFamilyLabel(family)),
                        ),
                    ],
                    onChanged: (v) =>
                        setState(() => _family = v ?? _family),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                FilterChip(
                  label: const Text('Fett'),
                  selected: _bold,
                  onSelected: (v) => setState(() => _bold = v),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Kursiv'),
                  selected: _italic,
                  onSelected: (v) => setState(() => _italic = v),
                ),
                const SizedBox(width: 12),
                PdfStudioColorSwatch(color: _color),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: () async {
                    final color =
                        await showPdfStudioColorPicker(context, initial: _color);
                    if (color != null) setState(() => _color = color);
                  },
                  child: const Text('Farbe'),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Abbrechen'),
        ),
        FilledButton(
          onPressed: () {
            final text = _textController.text.trim();
            final size =
                double.tryParse(_sizeController.text.replaceAll(',', '.')) ??
                    14;
            if (text.isEmpty || size <= 0) return;
            Navigator.of(context).pop((
              text: text,
              fontSize: size,
              family: _family,
              bold: _bold,
              italic: _italic,
              colorArgb: ((_color.r * 255).round() << 16) |
                  ((_color.g * 255).round() << 8) |
                  (_color.b * 255).round() |
                  0xFF000000,
            ));
          },
          child: const Text('Hinzufügen'),
        ),
      ],
    );
  }
}
