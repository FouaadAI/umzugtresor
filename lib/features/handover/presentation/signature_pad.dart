/// Signatur-Canvas (Spezifikation §10.6): Freihand-Striche mit Glättung
/// durch Linienzug, Rückgängig und Löschen. Export als SVG (Pfaddaten aus
/// core/utils/signature_svg.dart) und als PNG (RepaintBoundary).
library;

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../../core/utils/signature_svg.dart';

/// Zustand eines Signaturfelds.
class SignaturePadController extends ChangeNotifier {
  final List<List<Offset>> _strokes = [];
  List<Offset>? _current;

  List<List<Offset>> get strokes => List.unmodifiable(_strokes);
  bool get isEmpty => _strokes.every((s) => s.isEmpty);

  void startStroke(Offset point) {
    _current = [point];
    _strokes.add(_current!);
    notifyListeners();
  }

  void addPoint(Offset point) {
    _current?.add(point);
    notifyListeners();
  }

  void endStroke() {
    _current = null;
    notifyListeners();
  }

  void undo() {
    if (_strokes.isNotEmpty) {
      _strokes.removeLast();
      notifyListeners();
    }
  }

  void clear() {
    _strokes.clear();
    _current = null;
    notifyListeners();
  }

  /// Striche als Kern-Punkte (für SVG/Hash).
  List<List<SignaturePoint>> toCorePoints() {
    return _strokes
        .map((stroke) =>
            stroke.map((o) => SignaturePoint(o.dx, o.dy)).toList())
        .toList();
  }

  bool get isValid => isSignatureValid(toCorePoints());

  /// SVG-Dokument der Signatur in der gegebenen Canvas-Größe.
  String toSvg({required double width, required double height}) {
    return buildSignatureSvg(toCorePoints(), width: width, height: height);
  }
}

class SignaturePad extends StatefulWidget {
  const SignaturePad({
    super.key,
    required this.controller,
    required this.label,
    this.enabled = true,
    this.height = 180,
  });

  final SignaturePadController controller;
  final String label;
  final bool enabled;
  final double height;

  @override
  State<SignaturePad> createState() => SignaturePadState();
}

class SignaturePadState extends State<SignaturePad> {
  final GlobalKey _boundaryKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                widget.label,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.undo),
              tooltip: 'Letzten Strich zurücknehmen',
              onPressed: widget.enabled ? widget.controller.undo : null,
            ),
            IconButton(
              icon: const Icon(Icons.clear),
              tooltip: 'Signatur löschen',
              onPressed: widget.enabled ? widget.controller.clear : null,
            ),
          ],
        ),
        RepaintBoundary(
          key: _boundaryKey,
          child: Container(
            height: widget.height,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: scheme.outline),
              borderRadius: BorderRadius.circular(8),
            ),
            child: GestureDetector(
              onPanStart: widget.enabled
                  ? (d) => widget.controller.startStroke(d.localPosition)
                  : null,
              onPanUpdate: widget.enabled
                  ? (d) => widget.controller.addPoint(d.localPosition)
                  : null,
              onPanEnd: widget.enabled
                  ? (_) => widget.controller.endStroke()
                  : null,
              child: AnimatedBuilder(
                animation: widget.controller,
                builder: (context, _) => CustomPaint(
                  size: Size.infinite,
                  painter: _SignaturePainter(widget.controller.strokes),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Rendert das Pad als PNG (für das Protokoll-PDF).
  Future<Uint8List?> toPngBytes() async {
    final boundary = _boundaryKey.currentContext?.findRenderObject()
        as RenderRepaintBoundary?;
    if (boundary == null) return null;
    final image = await boundary.toImage(pixelRatio: 2.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData?.buffer.asUint8List();
  }
}

class _SignaturePainter extends CustomPainter {
  _SignaturePainter(this.strokes);

  final List<List<Offset>> strokes;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    for (final stroke in strokes) {
      if (stroke.length < 2) {
        if (stroke.length == 1) {
          canvas.drawPoints(ui.PointMode.points, stroke, paint);
        }
        continue;
      }
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (var i = 1; i < stroke.length - 1; i++) {
        final mid = Offset(
          (stroke[i].dx + stroke[i + 1].dx) / 2,
          (stroke[i].dy + stroke[i + 1].dy) / 2,
        );
        path.quadraticBezierTo(stroke[i].dx, stroke[i].dy, mid.dx, mid.dy);
      }
      path.lineTo(stroke.last.dx, stroke.last.dy);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_SignaturePainter oldDelegate) => true;
}
