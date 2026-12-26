/// PDF Studio (Paket C, Spezifikation §10.7): PDF erstellen.
/// Kompositions-Modus: Leere Seiten (A4/Letter, Hoch/Quer) mit
/// Elementen (Textblock, Bild, Rechteck, Linie), die per Drag
/// platziert und per Eckgriff skaliert werden (Muster aus §10.5).
/// Elementliste je Seite (Reihenfolge ändern/Löschen), Seiten
/// hinzufügen/entfernen/sortieren (Muster aus „Seiten verwalten").
/// Der Export läuft über den PdfProService (neues PdfDocument) und
/// wird als neues Dokument mit SHA-256 im Tresor abgelegt — dort ist
/// es im Dokument-Viewer öffenbar.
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
import '../../../app/widgets.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_pro_planner.dart';
import 'pdf_studio_color.dart';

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
    this.imageBytes,
    this.imageAspect,
  });

  final PdfComposeElementKind kind;
  double relLeft;
  double relTop;
  double relWidth;
  double relHeight;
  String text;
  double fontSize;
  int colorArgb;
  Uint8List? imageBytes;

  /// Breite/Höhe, nur für Bilder (Seitenverhältnis bleibt gesperrt).
  double? imageAspect;

  Color get color => Color(colorArgb);
}

class _PageDraft {
  _PageDraft({this.format = PdfComposeFormat.a4, this.landscape = false});

  PdfComposeFormat format;
  bool landscape;
  final List<_ElementDraft> elements = [];
}

class PdfComposeScreen extends ConsumerStatefulWidget {
  const PdfComposeScreen({super.key});

  @override
  ConsumerState<PdfComposeScreen> createState() => _PdfComposeScreenState();
}

class _PdfComposeScreenState extends ConsumerState<PdfComposeScreen> {
  final _titleController = TextEditingController(text: 'Neues PDF');
  final List<_PageDraft> _pages = [_PageDraft()];
  int _pageIndex = 0;
  int? _selectedElement;
  bool _busy = false;
  String? _status;
  String? _createdPath;
  Size _canvasSize = Size.zero;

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

  // --- Element-Geometrie (Punkte <-> relativ, wie im PlacementScreen) ---

  double _elementWidthPt(_ElementDraft element) {
    final size = _pageSizePt;
    if (element.kind == PdfComposeElementKind.text) {
      final painter = TextPainter(
        text: TextSpan(
          text: element.text,
          style: TextStyle(fontSize: element.fontSize),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      return painter.width + 4;
    }
    return element.relWidth * size.width;
  }

  double _elementHeightPt(_ElementDraft element) {
    final size = _pageSizePt;
    switch (element.kind) {
      case PdfComposeElementKind.text:
        return element.fontSize * 1.5;
      case PdfComposeElementKind.image:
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

  // --- Elemente hinzufügen ---

  Future<void> _addText() async {
    final controller = TextEditingController();
    var fontSize = 14.0;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Textblock hinzufügen'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                decoration: const InputDecoration(labelText: 'Text'),
                autofocus: true,
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text('Größe: ${fontSize.round()}'),
                  Expanded(
                    child: Slider(
                      value: fontSize,
                      min: 8,
                      max: 200,
                      divisions: 192,
                      onChanged: (v) => setState(() => fontSize = v),
                    ),
                  ),
                ],
              ),
            ],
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
    final text = controller.text.trim();
    controller.dispose();
    if (confirmed != true) return;
    if (text.isEmpty) {
      if (mounted) showMessage(context, 'Bitte einen Text eingeben.');
      return;
    }
    setState(() {
      _page.elements.add(_ElementDraft(
        kind: PdfComposeElementKind.text,
        relLeft: 0.1,
        relTop: 0.1,
        relWidth: 0.5,
        relHeight: 0.05,
        text: text,
        fontSize: fontSize,
      ));
      _selectedElement = _page.elements.length - 1;
    });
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
  }

  Future<void> _deletePage() async {
    if (_pages.length <= 1) return;
    final ok = await showConfirmDialog(
      context,
      title: 'Seite löschen?',
      message: 'Seite ${_pageIndex + 1} mit ${_page.elements.length} '
          'Element(en) wird aus der Komposition entfernt.',
      confirmLabel: 'Löschen',
    );
    if (!ok) return;
    setState(() {
      _pages.removeAt(_pageIndex);
      if (_pageIndex >= _pages.length) _pageIndex = _pages.length - 1;
      _selectedElement = null;
    });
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
  }

  // --- Export ---

  Future<void> _create() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      setState(() => _status = 'Bitte einen Titel eingeben.');
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final specs = <PdfComposePageSpec>[];
      for (final page in _pages) {
        specs.add(PdfComposePageSpec(
          format: page.format,
          landscape: page.landscape,
          elements: [for (final e in page.elements) _toSpecElementFor(page, e)],
        ));
      }
      final file =
          await ref.read(pdfProServiceProvider).createPdf(pages: specs);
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
        _status = 'PDF erstellt und im Tresor gespeichert '
            '(${specs.length} Seite(n), SHA-256: $hash). Es ist über '
            'die Dokumentenliste im Viewer öffenbar.';
      });
    } catch (e) {
      setState(() => _status = 'Erstellen fehlgeschlagen: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Wie [_toSpecElement], aber mit der Seitengröße von [page]
  /// (der Export läuft über alle Seiten, nicht nur die sichtbare).
  PdfComposeElement _toSpecElementFor(_PageDraft page, _ElementDraft element) {
    final size = composePageSizePt(page.format, landscape: page.landscape);
    final double widthPt;
    final double heightPt;
    if (element.kind == PdfComposeElementKind.text) {
      final painter = TextPainter(
        text: TextSpan(
          text: element.text,
          style: TextStyle(fontSize: element.fontSize),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      widthPt = painter.width + 4;
      heightPt = element.fontSize * 1.5;
    } else if (element.kind == PdfComposeElementKind.image &&
        element.imageAspect != null &&
        element.imageAspect! > 0) {
      widthPt = element.relWidth * size.width;
      heightPt = widthPt / element.imageAspect!;
    } else {
      widthPt = element.relWidth * size.width;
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
        ExportOutcome.saved => 'PDF zusätzlich gespeichert.',
        ExportOutcome.shared => 'PDF wurde geteilt.',
        ExportOutcome.cancelled => 'Export abgebrochen.',
      };
    });
  }

  // --- Aufbau ---

  @override
  Widget build(BuildContext context) {
    final size = _pageSizePt;
    return Scaffold(
      appBar: AppBar(title: const Text('PDF erstellen')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Titel im Tresor',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('Seite:'),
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
                label: const Text('Seite hinzufügen'),
              ),
              OutlinedButton.icon(
                onPressed: _busy || _pages.length <= 1 ? null : _deletePage,
                icon: const Icon(Icons.delete_outline),
                label: const Text('Seite löschen'),
              ),
              OutlinedButton.icon(
                onPressed: _busy || _pageIndex == 0 ? null : () => _movePage(-1),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Seite nach vorn'),
              ),
              OutlinedButton.icon(
                onPressed: _busy || _pageIndex >= _pages.length - 1
                    ? null
                    : () => _movePage(1),
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Seite nach hinten'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('Format:'),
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
                    : (v) => setState(() => _page.format = v ?? _page.format),
              ),
              const SizedBox(width: 16),
              DropdownButton<bool>(
                value: _page.landscape,
                items: const [
                  DropdownMenuItem(value: false, child: Text('Hochformat')),
                  DropdownMenuItem(value: true, child: Text('Querformat')),
                ],
                onChanged: _busy
                    ? null
                    : (v) =>
                        setState(() => _page.landscape = v ?? _page.landscape),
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
                label: const Text('Textblock'),
              ),
              FilledButton.tonalIcon(
                onPressed: _busy ? null : _addImage,
                icon: const Icon(Icons.image_outlined),
                label: const Text('Bild'),
              ),
              FilledButton.tonalIcon(
                onPressed: _busy
                    ? null
                    : () => _addShape(PdfComposeElementKind.rectangle),
                icon: const Icon(Icons.rectangle_outlined),
                label: const Text('Rechteck'),
              ),
              FilledButton.tonalIcon(
                onPressed: _busy
                    ? null
                    : () => _addShape(PdfComposeElementKind.line),
                icon: const Icon(Icons.horizontal_rule),
                label: const Text('Linie'),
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
                      _buildElement(_page.elements[i], i, canvasW, canvasH, scale),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          const Text(
            'Elemente der Seite (Zeichenreihenfolge):',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          if (_page.elements.isEmpty)
            const ListTile(
              dense: true,
              title: Text('Noch keine Elemente — oben hinzufügen.'),
            ),
          for (var i = 0; i < _page.elements.length; i++)
            ListTile(
              dense: true,
              selected: i == _selectedElement,
              leading: Icon(_iconFor(_page.elements[i].kind)),
              title: Text(_labelFor(_page.elements[i])),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_upward),
                    tooltip: 'Nach oben (darüber zeichnen)',
                    onPressed: i == 0
                        ? null
                        : () => setState(() {
                              final e = _page.elements.removeAt(i);
                              _page.elements.insert(i - 1, e);
                              _selectedElement = i - 1;
                            }),
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_downward),
                    tooltip: 'Nach unten',
                    onPressed: i >= _page.elements.length - 1
                        ? null
                        : () => setState(() {
                              final e = _page.elements.removeAt(i);
                              _page.elements.insert(i + 1, e);
                              _selectedElement = i + 1;
                            }),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: 'Element löschen',
                    onPressed: () => setState(() {
                      _page.elements.removeAt(i);
                      _selectedElement = null;
                    }),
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
            label: const Text('PDF erstellen und im Tresor speichern'),
          ),
          if (_createdPath != null) ...[
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _busy ? null : _exportCreated,
              icon: const Icon(Icons.save_alt),
              label: const Text('Erstelltes PDF zusätzlich exportieren'),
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
        onPanUpdate: (d) {
          setState(() {
            element.relLeft = (element.relLeft + d.delta.dx / canvasW)
                .clamp(0.0, math.max(0.0, 1.0 - elemW / canvasW));
            element.relTop = (element.relTop + d.delta.dy / canvasH)
                .clamp(0.0, math.max(0.0, 1.0 - elemH / canvasH));
            _selectedElement = index;
          });
        },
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
            if (selected)
              Positioned(
                right: 0,
                bottom: 0,
                child: GestureDetector(
                  onPanUpdate: (d) => _scaleElement(element, d.delta),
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
      if (element.kind == PdfComposeElementKind.text) {
        // Wie im PlacementScreen: Text skaliert über die Schriftgröße,
        // der Faktor kommt aus der Breitenänderung auf der Canvas.
        final scale = _canvasSize.width / _pageSizePt.width;
        final currentW = _elementWidthPt(element) * scale;
        if (currentW <= 0) return;
        final factor = (currentW + delta.dx) / currentW;
        element.fontSize = (element.fontSize * factor).clamp(6.0, 200.0);
        return;
      }
      final maxWidth = 1.0 - element.relLeft;
      element.relWidth = (element.relWidth + delta.dx / _canvasSize.width)
          .clamp(0.03, maxWidth < 0.03 ? 0.03 : maxWidth);
      if (element.kind == PdfComposeElementKind.rectangle ||
          element.kind == PdfComposeElementKind.line) {
        final maxHeight = 1.0 - element.relTop;
        element.relHeight = (element.relHeight + delta.dy / _canvasSize.height)
            .clamp(0.01, maxHeight < 0.01 ? 0.01 : maxHeight);
      }
      // Bilder: Höhe folgt beim Export aus dem Seitenverhältnis.
    });
  }

  Widget _elementPreview(_ElementDraft element, double scale) {
    switch (element.kind) {
      case PdfComposeElementKind.text:
        return Text(
          element.text,
          style: TextStyle(
            fontSize: element.fontSize * scale,
            color: element.color,
          ),
        );
      case PdfComposeElementKind.image:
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
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ausgewählt: ${_labelFor(element)}'),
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
                    }
                  },
                  child: const Text('Farbwähler'),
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
                      value: element.fontSize,
                      min: 6,
                      max: 200,
                      divisions: 194,
                      onChanged: (v) =>
                          setState(() => element.fontSize = v),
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
      PdfComposeElementKind.rectangle => Icons.rectangle_outlined,
      PdfComposeElementKind.line => Icons.horizontal_rule,
    };
  }

  String _labelFor(_ElementDraft element) {
    return switch (element.kind) {
      PdfComposeElementKind.text =>
        'Text: ${element.text.length > 24 ? '${element.text.substring(0, 24)}…' : element.text}',
      PdfComposeElementKind.image => 'Bild',
      PdfComposeElementKind.rectangle => 'Rechteck',
      PdfComposeElementKind.line => 'Linie',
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
