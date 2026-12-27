/// Bild-Editor (v1.2, Spezifikation §10.8): Zuschneiden per
/// Drag-Rechteck (Muster wie Schwärzen-Screen), Rotieren per Button und
/// Zeichnen per Canvas-Overlay (Muster wie Signatur-Pad). Die reine
/// Bildlogik liegt in core/media/image_edit.dart.
///
/// Am Ende wählt der Nutzer per Dialog: „Als neue Datei speichern"
/// (neues Tresor-Dokument, Original bleibt) oder „Ersetzen" (Original
/// wird überschrieben, Hash/Größe in der DB aktualisiert, §7.3).
library;

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart' hide RelativeRect;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/media/image_edit.dart';
import '../../../core/pdf/pdf_raster_tools.dart';
import 'document_kind.dart';
import '../../../core/utils/user_error.dart';

enum _ImageEditMode { crop, rotate, draw }

/// Strichfarbe des Zeichenmodus (fest: rot, auf Fotos gut sichtbar).
const int _strokeArgb = 0xFFFF0000;

/// Anzeigebreiten der drei Strichstufen (logische Pixel).
const List<double> _strokeWidthsDisplay = [3, 6, 12];

class ImageEditorScreen extends ConsumerStatefulWidget {
  const ImageEditorScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<ImageEditorScreen> createState() => _ImageEditorScreenState();
}

class _ImageEditorScreenState extends ConsumerState<ImageEditorScreen> {
  VaultDocumentRow? _doc;
  Uint8List? _bytes;
  int _imgW = 0;
  int _imgH = 0;
  String? _error;
  bool _loading = true;
  bool _saving = false;
  bool _changed = false;
  _ImageEditMode _mode = _ImageEditMode.crop;

  // Zuschneiden
  Offset? _dragStart;
  Offset? _dragCurrent;
  RelativeRect? _cropRect;
  Size _canvasSize = Size.zero;

  // Zeichnen (Punkte relativ 0..1, Breitenstufe als Index)
  final List<(List<(double, double)>, int)> _strokes = [];
  List<(double, double)>? _currentStroke;
  int _widthStep = 1;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final service = ref.read(documentFileServiceProvider);
      final doc = await service.loadDocument(widget.id);
      final bytes = await service.readBytes(doc);
      setState(() => _doc = doc);
      await _setBytes(bytes, markChanged: false);
    } catch (e) {
      setState(() => _error = errorWithDetail(e, 'Bild konnte nicht geladen werden'));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _setBytes(Uint8List bytes, {required bool markChanged}) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    if (!mounted) return;
    setState(() {
      _bytes = bytes;
      _imgW = frame.image.width;
      _imgH = frame.image.height;
      _changed = markChanged || _changed;
    });
    frame.image.dispose();
    codec.dispose();
  }

  Future<void> _applyRotate(int degrees) async {
    final bytes = _bytes;
    if (bytes == null) return;
    try {
      final rotated = rotateImageBytes(bytes, degrees);
      _strokes.clear();
      _cropRect = null;
      await _setBytes(rotated, markChanged: true);
    } catch (e) {
      if (mounted) showMessage(context, operationFailedText(e, 'Drehen'));
    }
  }

  Future<void> _applyCrop() async {
    final bytes = _bytes;
    final rect = _cropRect;
    if (bytes == null || rect == null) return;
    try {
      final cropped = cropImageBytes(bytes, rect);
      _strokes.clear();
      setState(() => _cropRect = null);
      await _setBytes(cropped, markChanged: true);
    } catch (e) {
      if (mounted) showMessage(context, operationFailedText(e, 'Zuschneiden'));
    }
  }

  /// Baut die finalen Bytes: Arbeitsbytes plus die Zeichenstriche
  /// (Strichbreite von Anzeige- auf Bildpixel umgerechnet).
  Uint8List _finalBytes() {
    final bytes = _bytes!;
    if (_strokes.isEmpty) return bytes;
    final scale = _canvasSize.width > 0 ? _imgW / _canvasSize.width : 1.0;
    final strokes = [
      for (final (points, step) in _strokes)
        DrawStroke(
          points: points,
          argbColor: _strokeArgb,
          widthPx: _strokeWidthsDisplay[step] * scale,
        ),
    ];
    return drawStrokesOnImageBytes(bytes, strokes);
  }

  bool get _hasChanges => _changed || _strokes.isNotEmpty;

  Future<void> _save() async {
    final doc = _doc;
    if (doc == null || _bytes == null) return;
    if (!_hasChanges) {
      showMessage(context, 'Keine Änderungen.');
      return;
    }
    final choice = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bearbeitetes Bild speichern'),
        content: const Text(
          'Als neue Datei speichern legt ein neues Dokument im Tresor an '
          'und das Original bleibt unverändert. Ersetzen überschreibt das '
          'Original unwiderruflich.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Abbrechen'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop('new'),
            child: const Text('Als neue Datei speichern'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop('replace'),
            child: const Text('Ersetzen'),
          ),
        ],
      ),
    );
    if (choice == null || !mounted) return;
    setState(() => _saving = true);
    try {
      final service = ref.read(documentFileServiceProvider);
      final bytes = _finalBytes();
      if (choice == 'replace') {
        await service.replaceBytes(doc, bytes);
        if (mounted) {
          showMessage(context, 'Bild ersetzt.');
          context.go('/vault/doc/${doc.id}/view');
        }
      } else {
        final created = await service.saveAsNewDocument(
          source: doc,
          bytes: bytes,
          title: '${doc.title} (bearbeitet)',
          extension: documentExtension(doc),
          mimeType: doc.mimeType,
        );
        if (mounted) {
          showMessage(context, 'Als neues Dokument gespeichert.');
          context.go('/vault/doc/${created.id}/view');
        }
      }
    } catch (e) {
      if (mounted) showMessage(context, operationFailedText(e, 'Speichern'));
    } finally {
      if (mounted) setState(() => _saving = false);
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
    return RelativeRect(
      left: left,
      top: top,
      width: width,
      height: height,
    ).normalized();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_doc?.title ?? 'Bild bearbeiten'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save_outlined),
            tooltip: 'Speichern',
            onPressed: _saving || _doc == null ? null : _save,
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
          child: Text(_error!, textAlign: TextAlign.center),
        ),
      );
    }
    final bytes = _bytes;
    if (bytes == null || _imgW == 0) {
      return const Center(child: CircularProgressIndicator());
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SegmentedButton<_ImageEditMode>(
          segments: const [
            ButtonSegment(
              value: _ImageEditMode.crop,
              icon: Icon(Icons.crop),
              label: Text('Zuschneiden'),
            ),
            ButtonSegment(
              value: _ImageEditMode.rotate,
              icon: Icon(Icons.rotate_right),
              label: Text('Drehen'),
            ),
            ButtonSegment(
              value: _ImageEditMode.draw,
              icon: Icon(Icons.draw_outlined),
              label: Text('Zeichnen'),
            ),
          ],
          selected: {_mode},
          onSelectionChanged: (s) => setState(() => _mode = s.first),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = width * _imgH / _imgW;
            _canvasSize = Size(width, height);
            return GestureDetector(
              onPanStart: _onPanStart,
              onPanUpdate: _onPanUpdate,
              onPanEnd: _onPanEnd,
              child: Stack(
                children: [
                  Image.memory(
                    bytes,
                    width: width,
                    height: height,
                    fit: BoxFit.fill,
                  ),
                  if (_mode == _ImageEditMode.crop) _cropOverlay(width, height),
                  if (_mode == _ImageEditMode.draw)
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _StrokePainter(
                          strokes: _strokes,
                          current: _currentStroke,
                          currentStep: _widthStep,
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        ..._modeControls(),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: _saving ? null : _save,
          icon: const Icon(Icons.save_outlined),
          label: Text(_saving ? 'Speichern …' : 'Fertig — speichern'),
        ),
      ],
    );
  }

  Widget _cropOverlay(double width, double height) {
    final rect =
        _cropRect ??
        (_dragStart != null && _dragCurrent != null
            ? _toRelative(_dragStart!, _dragCurrent!)
            : null);
    if (rect == null) return const SizedBox.shrink();
    return Positioned(
      left: rect.left * width,
      top: rect.top * height,
      width: rect.width * width,
      height: rect.height * height,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.red.withValues(alpha: 0.25),
          border: Border.all(color: Colors.red, width: 2),
        ),
      ),
    );
  }

  List<Widget> _modeControls() {
    switch (_mode) {
      case _ImageEditMode.crop:
        return [
          const Text('Bereich mit dem Finger oder der Maus aufziehen.'),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _cropRect == null ? null : _applyCrop,
            icon: const Icon(Icons.crop),
            label: const Text('Zuschneiden anwenden'),
          ),
        ];
      case _ImageEditMode.rotate:
        return [
          Wrap(
            spacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: () => _applyRotate(90),
                icon: const Icon(Icons.rotate_right),
                label: const Text('90°'),
              ),
              OutlinedButton.icon(
                onPressed: () => _applyRotate(180),
                icon: const Icon(Icons.flip),
                label: const Text('180°'),
              ),
              OutlinedButton.icon(
                onPressed: () => _applyRotate(270),
                icon: const Icon(Icons.rotate_left),
                label: const Text('270°'),
              ),
            ],
          ),
        ];
      case _ImageEditMode.draw:
        return [
          const Text(
            'Mit dem Finger oder der Maus auf dem Bild zeichnen '
            '(rot).',
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text('Strich:'),
              const SizedBox(width: 8),
              for (var i = 0; i < _strokeWidthsDisplay.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(['Dünn', 'Mittel', 'Dick'][i]),
                    selected: _widthStep == i,
                    onSelected: (_) => setState(() => _widthStep = i),
                  ),
                ),
              const Spacer(),
              TextButton.icon(
                onPressed: _strokes.isEmpty
                    ? null
                    : () => setState(() => _strokes.clear()),
                icon: const Icon(Icons.clear),
                label: const Text('Striche löschen'),
              ),
            ],
          ),
        ];
    }
  }

  void _onPanStart(DragStartDetails d) {
    if (_mode == _ImageEditMode.crop) {
      setState(() {
        _dragStart = d.localPosition;
        _dragCurrent = d.localPosition;
        _cropRect = null;
      });
    } else if (_mode == _ImageEditMode.draw) {
      setState(() {
        _currentStroke = [
          (
            (d.localPosition.dx / _canvasSize.width).clamp(0.0, 1.0),
            (d.localPosition.dy / _canvasSize.height).clamp(0.0, 1.0),
          ),
        ];
      });
    }
  }

  void _onPanUpdate(DragUpdateDetails d) {
    if (_mode == _ImageEditMode.crop) {
      setState(() => _dragCurrent = d.localPosition);
    } else if (_mode == _ImageEditMode.draw) {
      setState(() {
        _currentStroke = [
          ...?_currentStroke,
          (
            (d.localPosition.dx / _canvasSize.width).clamp(0.0, 1.0),
            (d.localPosition.dy / _canvasSize.height).clamp(0.0, 1.0),
          ),
        ];
      });
    }
  }

  void _onPanEnd(DragEndDetails d) {
    if (_mode == _ImageEditMode.crop) {
      if (_dragStart != null && _dragCurrent != null) {
        final rect = _toRelative(_dragStart!, _dragCurrent!);
        if (rect.width > 0.01 && rect.height > 0.01) {
          setState(() => _cropRect = rect);
        }
      }
      setState(() {
        _dragStart = null;
        _dragCurrent = null;
      });
    } else if (_mode == _ImageEditMode.draw) {
      final stroke = _currentStroke;
      if (stroke != null && stroke.isNotEmpty) {
        setState(() => _strokes.add((stroke, _widthStep)));
      }
      setState(() => _currentStroke = null);
    }
  }
}

/// Zeichnet die Striche des Zeichenmodus als Overlay über das Bild.
class _StrokePainter extends CustomPainter {
  _StrokePainter({
    required this.strokes,
    required this.current,
    required this.currentStep,
  });

  final List<(List<(double, double)>, int)> strokes;
  final List<(double, double)>? current;
  final int currentStep;

  void _paintStroke(
    Canvas canvas,
    Size size,
    List<(double, double)> points,
    int step,
  ) {
    if (points.isEmpty) return;
    final paint = Paint()
      ..color = Colors.red
      ..strokeWidth = _strokeWidthsDisplay[step]
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    final offsets = points
        .map((p) => Offset(p.$1 * size.width, p.$2 * size.height))
        .toList();
    if (offsets.length == 1) {
      canvas.drawPoints(ui.PointMode.points, offsets, paint);
      return;
    }
    final path = Path()..moveTo(offsets.first.dx, offsets.first.dy);
    for (final o in offsets.skip(1)) {
      path.lineTo(o.dx, o.dy);
    }
    canvas.drawPath(path, paint);
  }

  @override
  void paint(Canvas canvas, Size size) {
    for (final (points, step) in strokes) {
      _paintStroke(canvas, size, points, step);
    }
    final cur = current;
    if (cur != null) _paintStroke(canvas, size, cur, currentStep);
  }

  @override
  bool shouldRepaint(_StrokePainter oldDelegate) => true;
}
