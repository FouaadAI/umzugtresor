/// PDF-Werkzeuge auf Rasterbasis (Spezifikation §10.4/§10.5).
///
/// Ehrliche Technikentscheidung (in docs/SPEC.md, Anhang D, begründet):
/// Die App rendert PDF-Seiten mit dem On-Device-Renderer (pdfx, App-Schicht)
/// zu Bitmaps. Zusammenführen, Komprimieren, Signatur einbetten und
/// Schwärzen arbeiten auf diesen Bitmaps; das Ergebnis ist ein neues PDF,
/// dessen Seiten reine Bilder OHNE Textlayer sind. Dadurch ist die
/// Schwärzung echt (Pixel werden ersetzt, nicht übermalt) — der Preis ist,
/// dass bearbeitete Seiten nicht mehr durchsuchbar sind. Die UI sagt das.
library;

import 'dart:typed_data';

import 'package:image/image.dart' as img;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Ein Rechteck in relativen Koordinaten (0..1) bezogen auf die Seite.
class RelativeRect {
  const RelativeRect({
    required this.left,
    required this.top,
    required this.width,
    required this.height,
  });

  final double left;
  final double top;
  final double width;
  final double height;

  RelativeRect normalized() {
    final l = left.clamp(0.0, 1.0);
    final t = top.clamp(0.0, 1.0);
    final w = width.clamp(0.0, 1.0 - l);
    final h = height.clamp(0.0, 1.0 - t);
    return RelativeRect(left: l, top: t, width: w, height: h);
  }
}

/// Eine gerenderte PDF-Seite als PNG-Bytes mit ihrer DPI.
class RenderedPage {
  const RenderedPage({
    required this.pngBytes,
    required this.widthPx,
    required this.heightPx,
    required this.dpi,
  });

  final Uint8List pngBytes;
  final int widthPx;
  final int heightPx;
  final double dpi;

  /// Seitengröße in PDF-Punkten (1 pt = 1/72 Zoll).
  double get widthPt => widthPx / dpi * 72.0;
  double get heightPt => heightPx / dpi * 72.0;
}

/// Schwärzt die angegebenen Bereiche DAUERHAFT auf dem Seiten-Bitmap:
/// Die Pixel werden schwarz ersetzt. Es gibt danach keinen Textlayer und
/// kein Overlay — der Inhalt ist im Ergebnis nicht wiederherstellbar.
Uint8List blackenRectsOnPng(Uint8List pngBytes, List<RelativeRect> rects) {
  final decoded = img.decodeImage(pngBytes);
  if (decoded == null) {
    throw ArgumentError('Seitenbild konnte nicht gelesen werden.');
  }
  final black = img.ColorRgb8(0, 0, 0);
  for (final rect in rects.map((r) => r.normalized())) {
    final x = (rect.left * decoded.width).round();
    final y = (rect.top * decoded.height).round();
    final w = (rect.width * decoded.width).round();
    final h = (rect.height * decoded.height).round();
    if (w <= 0 || h <= 0) continue;
    img.fillRect(decoded, x1: x, y1: y, x2: x + w, y2: y + h, color: black);
  }
  return img.encodePng(decoded);
}

/// Bettet eine Signatur (PNG mit Transparenz) an einer relativen Position
/// in ein Seiten-Bitmap ein.
Uint8List embedSignatureOnPng(
  Uint8List pagePngBytes,
  Uint8List signaturePngBytes,
  RelativeRect target,
) {
  final page = img.decodeImage(pagePngBytes);
  final signature = img.decodeImage(signaturePngBytes);
  if (page == null || signature == null) {
    throw ArgumentError('Seite oder Signatur konnte nicht gelesen werden.');
  }
  final rect = target.normalized();
  final targetW = (rect.width * page.width).round();
  final targetH = (rect.height * page.height).round();
  if (targetW <= 0 || targetH <= 0) {
    throw ArgumentError('Signaturbereich ist leer.');
  }
  final scaled = img.copyResize(signature, width: targetW, height: targetH);
  final dstX = (rect.left * page.width).round();
  final dstY = (rect.top * page.height).round();
  img.compositeImage(page, scaled, dstX: dstX, dstY: dstY);
  return img.encodePng(page);
}

/// Kodiert ein Seiten-Bitmap als JPEG neu (Komprimieren-Werkzeug).
/// [quality] 40..95. Gibt die neuen Bytes zurück; der Aufrufer vergleicht
/// die Größe ehrlich mit dem Original (Spezifikation §10.5).
Uint8List recompressPngAsJpeg(Uint8List pngBytes, {int quality = 70}) {
  final decoded = img.decodeImage(pngBytes);
  if (decoded == null) {
    throw ArgumentError('Seitenbild konnte nicht gelesen werden.');
  }
  final q = quality.clamp(40, 95);
  return img.encodeJpg(decoded, quality: q);
}

/// Baut ein neues PDF aus gerenderten Seiten: Jede Seite wird ein
/// ganzseitiges Bild ohne Textlayer. Metadaten des Originals werden
/// nicht übernommen (leerer Titel/Autor der neuen Datei).
Future<Uint8List> buildPdfFromRenderedPages(List<RenderedPage> pages) async {
  if (pages.isEmpty) {
    throw ArgumentError('Keine Seiten zum Zusammenführen.');
  }
  final doc = pw.Document(
    title: '',
    author: '',
    creator: 'UmzugTresor (lokal)',
    producer: 'UmzugTresor',
  );
  for (final page in pages) {
    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat(page.widthPt, page.heightPt),
        margin: pw.EdgeInsets.zero,
        build: (context) => pw.Image(
          pw.MemoryImage(page.pngBytes),
          width: page.widthPt,
          height: page.heightPt,
          fit: pw.BoxFit.fill,
        ),
      ),
    );
  }
  return doc.save();
}

/// Baut ein PDF aus bereits als JPEG kodierten Seiten (Komprimieren-Pfad).
Future<Uint8List> buildPdfFromJpegPages(
  List<({Uint8List jpegBytes, int widthPx, int heightPx, double dpi})> pages,
) async {
  final rendered = pages
      .map((p) => RenderedPage(
            pngBytes: p.jpegBytes,
            widthPx: p.widthPx,
            heightPx: p.heightPx,
            dpi: p.dpi,
          ))
      .toList();
  return buildPdfFromRenderedPages(rendered);
}
