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
import '../utils/user_message.dart';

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

/// Ergebnis einer Farb-Abtastung auf einem Seiten-Raster.
class PdfColorSample {
  const PdfColorSample({
    required this.argb,
    required this.uniform,
    required this.spread,
  });

  /// Median-Farbe als ARGB-Wert.
  final int argb;

  /// Ob die abgetastete Umgebung annähernd einfarbig ist
  /// (mittlere Kanal-Streuung unter der Schwelle in
  /// [sampleRingColor]). Über Fotos/Mustern ist sie es nicht —
  /// die UI warnt dann ehrlich, dass eine Abdeckung sichtbar
  /// bleiben kann (Spezifikation §10.7).
  final bool uniform;

  /// Mittlere absolute Abweichung der Kanäle vom Median (0–255).
  final double spread;
}

int _medianOf(List<int> values) {
  values.sort();
  final n = values.length;
  return n.isOdd ? values[n ~/ 2] : (values[n ~/ 2 - 1] + values[n ~/ 2]) ~/ 2;
}

int _argbFromMedians(List<img.Pixel> pixels) {
  final r = _medianOf([for (final p in pixels) p.r.toInt()]);
  final g = _medianOf([for (final p in pixels) p.g.toInt()]);
  final b = _medianOf([for (final p in pixels) p.b.toInt()]);
  return 0xFF000000 | (r << 16) | (g << 8) | b;
}

double _spreadOf(List<img.Pixel> pixels, int argb) {
  if (pixels.isEmpty) return 0;
  final mr = (argb >> 16) & 0xFF;
  final mg = (argb >> 8) & 0xFF;
  final mb = argb & 0xFF;
  var total = 0.0;
  for (final p in pixels) {
    total += (p.r.toInt() - mr).abs() +
        (p.g.toInt() - mg).abs() +
        (p.b.toInt() - mb).abs();
  }
  return total / (pixels.length * 3);
}

/// Tastet die Hintergrundfarbe um ein Rechteck herum ab: Median der
/// Pixel in einem schmalen Ring knapp AUßERHALB von [rect]
/// (relative Koordinaten). So trifft die Abdeckung beim visuellen
/// Ersetzen die Papierfarbe statt der Textfarbe. [uniform] meldet,
/// ob die Umgebung annähernd einfarbig ist (Streuung < 24 je Kanal
/// — Heuristik-Schwelle für die UI-Warnung, keine Inhaltsgrenze).
PdfColorSample sampleRingColor(Uint8List pngBytes, RelativeRect rect) {
  final decoded = img.decodeImage(pngBytes);
  if (decoded == null) {
    throw ArgumentError('Seitenbild konnte nicht gelesen werden.');
  }
  final r = rect.normalized();
  final x0 = (r.left * decoded.width).round();
  final y0 = (r.top * decoded.height).round();
  final x1 = ((r.left + r.width) * decoded.width).round();
  final y1 = ((r.top + r.height) * decoded.height).round();
  // Ringdicke: 2 % der kleineren Rechteckseite, mindestens 2 px.
  final ring = ((x1 - x0 < y1 - y0 ? x1 - x0 : y1 - y0) * 0.02)
      .round()
      .clamp(2, 40);
  final pixels = <img.Pixel>[];
  for (var y = y0 - ring; y < y1 + ring; y++) {
    if (y < 0 || y >= decoded.height) continue;
    for (var x = x0 - ring; x < x1 + ring; x++) {
      if (x < 0 || x >= decoded.width) continue;
      final inside = x >= x0 && x < x1 && y >= y0 && y < y1;
      if (inside) continue;
      pixels.add(decoded.getPixel(x, y));
    }
  }
  if (pixels.isEmpty) {
    throw ArgumentError('Kein Hintergrund um den Bereich abtastbar.');
  }
  final argb = _argbFromMedians(pixels);
  final spread = _spreadOf(pixels, argb);
  return PdfColorSample(argb: argb, uniform: spread < 24, spread: spread);
}

/// Tastet die Textfarbe IN einem Rechteck ab: Median der dunkelsten
/// 10 % der Pixel (mindestens 16, höchstens alle) — Text ist auf
/// Papier typischerweise das Dunkelste in seiner Zeile. Liefert
/// null, wenn der Bereich praktisch leer ist (keine Pixel deutlich
/// dunkler als der hellste Wert — dann gibt es nichts zu treffen).
int? sampleDarkestColor(Uint8List pngBytes, RelativeRect rect) {
  final decoded = img.decodeImage(pngBytes);
  if (decoded == null) {
    throw ArgumentError('Seitenbild konnte nicht gelesen werden.');
  }
  final r = rect.normalized();
  final x0 = (r.left * decoded.width).round().clamp(0, decoded.width - 1);
  final y0 = (r.top * decoded.height).round().clamp(0, decoded.height - 1);
  final x1 = ((r.left + r.width) * decoded.width).round().clamp(x0 + 1, decoded.width);
  final y1 = ((r.top + r.height) * decoded.height).round().clamp(y0 + 1, decoded.height);
  final pixels = <img.Pixel>[];
  for (var y = y0; y < y1; y++) {
    for (var x = x0; x < x1; x++) {
      pixels.add(decoded.getPixel(x, y));
    }
  }
  if (pixels.isEmpty) return null;
  double luminance(img.Pixel p) =>
      0.2126 * p.r + 0.7152 * p.g + 0.0722 * p.b;
  final sorted = [...pixels]
    ..sort((a, b) => luminance(a).compareTo(luminance(b)));
  final brightest = luminance(sorted.last);
  final darkest = luminance(sorted.first);
  // Kein nennenswerter Kontrast im Bereich → kein Text zu treffen.
  if (brightest - darkest < 24) return null;
  final take = (sorted.length * 0.10).ceil().clamp(16, sorted.length);
  return _argbFromMedians(sorted.sublist(0, take));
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
    throw const UserMessageException('errNoPagesToMerge');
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
