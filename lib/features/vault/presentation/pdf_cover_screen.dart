/// PDF Studio (Paket C, Spezifikation §10.7): Bereich abdecken.
/// Rechteck per Drag auf der gerenderten Seite ziehen (Muster der
/// Raster-Schwärzung), Bereich strukturell mit einer Volltonfarbe
/// abdecken — danach kann an gleicher Stelle Text oder ein Bild über
/// die bestehende Platzierungs-Logik (§10.5/§10.7) gesetzt werden.
/// Ehrliche Grenze: Abdecken ist nur visuell, der Inhalt darunter
/// bleibt in der Datei enthalten; endgültiges Entfernen geht nur über
/// die Raster-Schwärzung. Das Original bleibt immer unverändert, jede
/// Anwendung erzeugt eine neue Arbeitsdatei.
library;

import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart' hide RelativeRect;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_pro_planner.dart';
import '../../../core/pdf/pdf_raster_tools.dart';
import '../application/pdf_tools_service.dart';
import 'pdf_studio_color.dart';
import 'placement_screen.dart';
import '../../../core/utils/user_error.dart';

class PdfCoverScreen extends ConsumerStatefulWidget {
  const PdfCoverScreen({super.key, required this.pdfPath});

  final String pdfPath;

  @override
  ConsumerState<PdfCoverScreen> createState() => _PdfCoverScreenState();
}

class _PdfCoverScreenState extends ConsumerState<PdfCoverScreen> {
  late String _workingPath;
  int _pageCount = 0;
  int _page = 1;
  RenderedPage? _rendered;
  Color _color = Colors.white;
  bool _eyedropper = false;
  bool _busy = false;
  String? _status;
  RelativeRect? _rect;
  Offset? _dragStart;
  Offset? _dragCurrent;
  Size _canvasSize = Size.zero;

  @override
  void initState() {
    super.initState();
    _workingPath = widget.pdfPath;
    _load();
  }

  Future<void> _load() async {
    setState(() => _busy = true);
    try {
      final count =
          await ref.read(pdfProServiceProvider).pageCount(_workingPath);
      setState(() => _pageCount = count);
      await _render(1);
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'PDF konnte nicht gelesen werden'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _render(int page) async {
    setState(() {
      _busy = true;
      _rect = null;
    });
    try {
      final rendered = await ref
          .read(pdfToolsServiceProvider)
          .renderPage(_workingPath, page, dpi: mergeDpi);
      setState(() {
        _page = page;
        _rendered = rendered;
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Seite konnte nicht gerendert werden'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  RelativeRect _toRelative(Offset a, Offset b) {
    final w = _canvasSize.width;
    final h = _canvasSize.height;
    if (w <= 0 || h <= 0) {
      return const RelativeRect(left: 0, top: 0, width: 0, height: 0);
    }
    final left = (a.dx < b.dx ? a.dx : b.dx) / w;
    final top = (a.dy < b.dy ? a.dy : b.dy) / h;
    final width = (a.dx - b.dx).abs() / w;
    final height = (a.dy - b.dy).abs() / h;
    return RelativeRect(left: left, top: top, width: width, height: height)
        .normalized();
  }

  Future<void> _sampleAt(Offset local) async {
    final rendered = _rendered;
    if (rendered == null || _canvasSize.width <= 0) return;
    final x = (local.dx / _canvasSize.width * rendered.widthPx).round();
    final y = (local.dy / _canvasSize.height * rendered.heightPx).round();
    final color = await samplePngPixel(rendered.pngBytes, x, y);
    if (color != null && mounted) {
      setState(() {
        _color = color;
        _eyedropper = false;
        _status = 'Farbe aus der Seite übernommen.';
      });
    }
  }

  Future<void> _pickColor() async {
    final color = await showPdfStudioColorPicker(context, initial: _color);
    if (color != null && mounted) {
      setState(() => _color = color);
    }
  }

  Future<void> _applyCover() async {
    final rect = _rect;
    if (rect == null) return;
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final pro = ref.read(pdfProServiceProvider);
      final info = await pro.pageInfo(_workingPath, _page);
      final points = relativeRectToPoints(
        relLeft: rect.left,
        relTop: rect.top,
        relWidth: rect.width,
        relHeight: rect.height,
        pageWidthPt: info.widthPt,
        pageHeightPt: info.heightPt,
        rotationDegrees: info.rotationDegrees,
      );
      final result = await pro.coverArea(
        absolutePath: _workingPath,
        pageNumber: _page,
        rect: points,
        color: _color,
      );
      setState(() {
        _workingPath = result.path;
        _status = 'Bereich abgedeckt (neue Arbeitsdatei). Jetzt kann '
            'Text oder ein Bild an dieser Stelle platziert oder das '
            'Ergebnis exportiert werden.';
      });
      await _render(_page);
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Abdecken fehlgeschlagen'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export() async {
    final bytes = await File(_workingPath).readAsBytes();
    final outcome = await exportBytesViaSaf(
      fileName: 'pdf-abgedeckt.pdf',
      bytes: bytes,
      fallbackSharePath: _workingPath,
    );
    if (!mounted) return;
    setState(() {
      _status = switch (outcome) {
        ExportOutcome.saved => 'Neues PDF gespeichert.',
        ExportOutcome.shared => 'Neues PDF wurde geteilt.',
        ExportOutcome.cancelled => 'Export abgebrochen.',
      };
    });
  }

  void _openPlacement(PlacementElement element, String title) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => PlacementScreen(
          pdfPath: _workingPath,
          element: element,
          target: PlacementTarget.pdfPro,
          title: title,
        ),
      ),
    );
  }

  Future<void> _placeText() async {
    final controller = TextEditingController();
    var fontSize = 14.0;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Text an dieser Stelle platzieren'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                decoration: const InputDecoration(labelText: 'Text'),
                autofocus: true,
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
              child: const Text('Weiter zur Platzierung'),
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
    _openPlacement(
      TextPlacementElement(
          text: text, fontSize: fontSize, color: Colors.black),
      'Text platzieren',
    );
  }

  Future<double> _imageAspect(Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    final aspect = frame.image.width / frame.image.height;
    frame.image.dispose();
    codec.dispose();
    return aspect;
  }

  Future<void> _placeImage() async {
    final file = await pickSingleFile(allowedExtensions: ['png', 'jpg', 'jpeg']);
    if (file == null) return;
    final bytes = await File(file).readAsBytes();
    final aspect = await _imageAspect(bytes);
    _openPlacement(
      ImagePlacementElement(bytes: bytes, aspect: aspect),
      'Bild platzieren',
    );
  }

  @override
  Widget build(BuildContext context) {
    final rendered = _rendered;
    return Scaffold(
      appBar: AppBar(title: const Text('Bereich abdecken')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Nur visuell abdecken'),
              subtitle: Text(
                'Das Rechteck wird farbig übermalt. Der Inhalt darunter '
                'bleibt in der Datei enthalten und kopierbar — zum '
                'endgültigen Entfernen bitte „Echt schwärzen" nutzen.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (_pageCount > 0)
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
                          if (v != null) _render(v);
                        },
                ),
              ],
            ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text('Farbe:'),
              const SizedBox(width: 12),
              PdfStudioColorSwatch(color: _color),
              const SizedBox(width: 12),
              OutlinedButton(
                onPressed: _busy ? null : _pickColor,
                child: const Text('Farbwähler'),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: _busy
                    ? null
                    : () => setState(() => _eyedropper = !_eyedropper),
                icon: const Icon(Icons.colorize_outlined),
                label: Text(_eyedropper ? 'Tippe die Seite an …' : 'Pipette'),
              ),
            ],
          ),
          if (rendered != null) ...[
            const SizedBox(height: 12),
            const Text('Bereich mit dem Finger oder der Maus aufziehen:'),
            const SizedBox(height: 8),
            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final height = width * rendered.heightPx / rendered.widthPx;
                _canvasSize = Size(width, height);
                return GestureDetector(
                  onTapDown: _eyedropper
                      ? (d) => _sampleAt(d.localPosition)
                      : null,
                  onPanStart: _eyedropper
                      ? null
                      : (d) => setState(() {
                            _dragStart = d.localPosition;
                            _dragCurrent = d.localPosition;
                          }),
                  onPanUpdate: _eyedropper
                      ? null
                      : (d) =>
                          setState(() => _dragCurrent = d.localPosition),
                  onPanEnd: _eyedropper
                      ? null
                      : (_) {
                          if (_dragStart != null && _dragCurrent != null) {
                            final rect =
                                _toRelative(_dragStart!, _dragCurrent!);
                            if (rect.width > 0.005 && rect.height > 0.005) {
                              setState(() => _rect = rect);
                            }
                          }
                          setState(() {
                            _dragStart = null;
                            _dragCurrent = null;
                          });
                        },
                  child: Stack(
                    children: [
                      Image.memory(
                        rendered.pngBytes,
                        width: width,
                        height: height,
                        fit: BoxFit.fill,
                      ),
                      if (_rect != null)
                        Positioned(
                          left: _rect!.left * width,
                          top: _rect!.top * height,
                          width: _rect!.width * width,
                          height: _rect!.height * height,
                          child: Container(color: _color),
                        ),
                      if (_dragStart != null && _dragCurrent != null)
                        Positioned(
                          left: (_dragStart!.dx < _dragCurrent!.dx
                              ? _dragStart!.dx
                              : _dragCurrent!.dx),
                          top: (_dragStart!.dy < _dragCurrent!.dy
                              ? _dragStart!.dy
                              : _dragCurrent!.dy),
                          width: (_dragStart!.dx - _dragCurrent!.dx).abs(),
                          height: (_dragStart!.dy - _dragCurrent!.dy).abs(),
                          child: Container(
                            color: _color.withValues(alpha: 0.6),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _busy || _rect == null ? null : _applyCover,
              icon: const Icon(Icons.format_color_fill),
              label: const Text('Bereich abdecken'),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: _busy ? null : _placeText,
                  icon: const Icon(Icons.text_fields),
                  label: const Text('Text hier platzieren'),
                ),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _placeImage,
                  icon: const Icon(Icons.image_outlined),
                  label: const Text('Bild hier platzieren'),
                ),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _export,
                  icon: const Icon(Icons.save_alt),
                  label: const Text('Ergebnis exportieren'),
                ),
              ],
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
}
