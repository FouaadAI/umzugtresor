/// Signatur-Canvas (Spezifikation §10.6): Freihand-Striche mit Glättung
/// durch Linienzug, Rückgängig und Löschen. Export als SVG (Pfaddaten aus
/// core/utils/signature_svg.dart) und als PNG (RepaintBoundary).
library;

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../../app/l10n_ext.dart';
import '../../../core/utils/signature_svg.dart';

/// Zustand eines Signaturfelds.
class SignaturePadController extends ChangeNotifier {
  final List<List<Offset>> _strokes = [];
  List<Offset>? _current;

  /// Feldgrenzen in lokalen Koordinaten (vom Pad per Layout gesetzt).
  /// Punkte außerhalb werden nie übernommen: Ein Strich, der das Feld
  /// verlässt, endet an der Kante und wird nicht über den Dialog
  /// weitergezogen (v1.5.1, Fehler 2/§10.6).
  Size? bounds;

  List<List<Offset>> get strokes => List.unmodifiable(_strokes);
  bool get isEmpty => _strokes.every((s) => s.isEmpty);

  /// Setzt die Feldgröße (aus dem Layout des Pads). Kein notify: reine
  /// Geometrie, kein sichtbarer Zustand.
  void setBounds(Size size) {
    if (bounds != size) bounds = size;
  }

  bool _inside(Offset point) {
    final b = bounds;
    if (b == null) return true;
    return point.dx >= 0 &&
        point.dy >= 0 &&
        point.dx <= b.width &&
        point.dy <= b.height;
  }

  void startStroke(Offset point) {
    if (!_inside(point)) {
      _current = null;
      return;
    }
    _current = [point];
    _strokes.add(_current!);
    notifyListeners();
  }

  void addPoint(Offset point) {
    if (_current == null) return;
    if (!_inside(point)) {
      // Feld verlassen: Strich an der Kante beenden statt ihn über das
      // Feld hinaus zu verbinden.
      endStroke();
      return;
    }
    _current!.add(point);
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
              tooltip: context.l10n.signUndoStroke,
              onPressed: widget.enabled ? widget.controller.undo : null,
            ),
            IconButton(
              icon: const Icon(Icons.clear),
              tooltip: context.l10n.signClearSignature,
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
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // Feldgrenzen an den Controller melden, damit Striche
                  // strikt innerhalb des Feldes bleiben (§10.6).
                  widget.controller.setBounds(
                      Size(constraints.maxWidth, widget.height));
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onPanStart: widget.enabled
                        ? (d) =>
                            widget.controller.startStroke(d.localPosition)
                        : null,
                    onPanUpdate: widget.enabled
                        ? (d) =>
                            widget.controller.addPoint(d.localPosition)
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
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Rendert NUR die Striche auf transparentem Grund als PNG (v1.2,
  /// Spezifikation §10.5/§10.6): kein weißer Kasten, damit die Signatur
  /// beim Einbetten in PDFs und für gespeicherte Signaturen sauber über
  /// dem Seiteninhalt liegt. Das Bild wird auf die Striche zugeschnitten
  /// (plus Strichbreiten-Polster). Null bei leerer Signatur.
  Future<Uint8List?> toTransparentPngBytes({double pixelRatio = 2.0}) async {
    final strokes = widget.controller.strokes;
    var minX = double.infinity;
    var minY = double.infinity;
    var maxX = double.negativeInfinity;
    var maxY = double.negativeInfinity;
    for (final stroke in strokes) {
      for (final point in stroke) {
        if (point.dx < minX) minX = point.dx;
        if (point.dy < minY) minY = point.dy;
        if (point.dx > maxX) maxX = point.dx;
        if (point.dy > maxY) maxY = point.dy;
      }
    }
    if (minX == double.infinity) return null;
    const pad = 4.0;
    final width = (maxX - minX) + pad * 2;
    final height = (maxY - minY) + pad * 2;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.scale(pixelRatio);
    canvas.translate(-minX + pad, -minY + pad);
    drawSignatureStrokes(canvas, strokes);
    final picture = recorder.endRecording();
    final image = await picture.toImage(
      (width * pixelRatio).ceil(),
      (height * pixelRatio).ceil(),
    );
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData?.buffer.asUint8List();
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

/// Zeichnet die Striche mit der Pad-Strichlogik (Glättung per
/// quadratischen Bézier-Kurven über die Mittelpunkte). Gemeinsam genutzt
/// vom Painter und vom transparenten PNG-Rendering, damit beide Wege
/// exakt dieselbe Signatur zeigen.
void drawSignatureStrokes(Canvas canvas, List<List<Offset>> strokes) {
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

class _SignaturePainter extends CustomPainter {
  _SignaturePainter(this.strokes);

  final List<List<Offset>> strokes;

  @override
  void paint(Canvas canvas, Size size) {
    // Hartes Clipping auf die Feldfläche: selbst ein bereits
    // gespeicherter Punkt außerhalb kann nicht sichtbar herausragen.
    canvas.clipRect(Offset.zero & size);
    drawSignatureStrokes(canvas, strokes);
  }

  @override
  bool shouldRepaint(_SignaturePainter oldDelegate) => true;
}
