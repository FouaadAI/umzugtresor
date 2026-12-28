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

import '../../../app/l10n_ext.dart';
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
      setState(() => _status =
          errorWithDetail(e, context.l10n.pdfLoadFailed, l10n: context.l10n));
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
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.pdfPageLoadFailed,
            l10n: context.l10n,
          ));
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
        _status = context.l10n.pdfColorSampled;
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
        _status = context.l10n.pdfCoverApplied;
      });
      await _render(_page);
    } catch (e) {
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.pdfCoverFailed,
            l10n: context.l10n,
          ));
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
        ExportOutcome.saved => context.l10n.pdfExportNewPdfSaved,
        ExportOutcome.shared => context.l10n.pdfExportNewPdfShared,
        ExportOutcome.cancelled => context.l10n.pdfExportCancelled,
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
    final l10n = context.l10n;
    final controller = TextEditingController();
    var fontSize = 14.0;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(l10n.pdfCoverPlaceTextTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                decoration: InputDecoration(labelText: l10n.pdfText),
                autofocus: true,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(l10n.pdfSizeValue(fontSize.round())),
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
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.pdfContinueToPlacement),
            ),
          ],
        ),
      ),
    );
    final text = controller.text.trim();
    controller.dispose();
    if (confirmed != true) return;
    if (text.isEmpty) {
      if (mounted) showMessage(context, l10n.pdfEnterText);
      return;
    }
    _openPlacement(
      TextPlacementElement(
          text: text, fontSize: fontSize, color: Colors.black),
      l10n.pdfPlaceTextTitle,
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
    final l10n = context.l10n;
    final file = await pickSingleFile(allowedExtensions: ['png', 'jpg', 'jpeg']);
    if (file == null) return;
    final bytes = await File(file).readAsBytes();
    final aspect = await _imageAspect(bytes);
    _openPlacement(
      ImagePlacementElement(bytes: bytes, aspect: aspect),
      l10n.pdfPlaceImageTitle,
    );
  }

  @override
  Widget build(BuildContext context) {
    final rendered = _rendered;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.pdfCoverArea)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(context.l10n.pdfCoverInfoTitle),
              subtitle: Text(context.l10n.pdfCoverInfoBody),
            ),
          ),
          const SizedBox(height: 12),
          if (_pageCount > 0)
            Row(
              children: [
                Text(context.l10n.pdfPageColon),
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
              Text(context.l10n.pdfColorLabel),
              const SizedBox(width: 12),
              PdfStudioColorSwatch(color: _color),
              const SizedBox(width: 12),
              OutlinedButton(
                onPressed: _busy ? null : _pickColor,
                child: Text(context.l10n.pdfColorPicker),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: _busy
                    ? null
                    : () => setState(() => _eyedropper = !_eyedropper),
                icon: const Icon(Icons.colorize_outlined),
                label: Text(_eyedropper
                    ? context.l10n.pdfTapPageHint
                    : context.l10n.pdfEyedropper),
              ),
            ],
          ),
          if (rendered != null) ...[
            const SizedBox(height: 12),
            Text(context.l10n.pdfDragAreaHint),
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
              label: Text(context.l10n.pdfCoverArea),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: _busy ? null : _placeText,
                  icon: const Icon(Icons.text_fields),
                  label: Text(context.l10n.pdfCoverTextHere),
                ),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _placeImage,
                  icon: const Icon(Icons.image_outlined),
                  label: Text(context.l10n.pdfCoverImageHere),
                ),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _export,
                  icon: const Icon(Icons.save_alt),
                  label: Text(context.l10n.pdfExportResult),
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
