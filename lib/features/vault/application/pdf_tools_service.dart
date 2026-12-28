/// App-Schicht der PDF-Werkzeuge: rendert PDF-Seiten mit pdfx (lokal,
/// ohne Netz) zu Bitmaps und übergibt sie an die reinen Raster-Funktionen
/// in core/pdf/pdf_raster_tools.dart (Spezifikation §10.4/§10.5).
/// Originale werden nie überschrieben; Ergebnisse sind neue Dateien.
library;

import '../../../core/utils/user_error.dart';
import 'dart:io';
import 'dart:typed_data';

import 'package:pdfx/pdfx.dart';

import '../../../core/media/media_store.dart';
import '../../../core/pdf/pdf_raster_tools.dart';

/// Standard-Renderauflösung für Redaction (mind. 200 dpi, Spezifikation §10.4).
const double redactionDpi = 200.0;

/// Auflösung für Merge (gute Qualität bei vertretbarer Dateigröße).
const double mergeDpi = 150.0;

/// Auflösung für das Komprimieren-Werkzeug.
const double compressDpi = 120.0;

class PdfToolsService {
  PdfToolsService({required this.mediaStore});

  final MediaStore mediaStore;

  /// Anzahl der Seiten eines PDFs.
  Future<int> pageCount(String absolutePath) async {
    final doc = await PdfDocument.openFile(absolutePath);
    try {
      return doc.pagesCount;
    } finally {
      await doc.close();
    }
  }

  /// Rendert eine Seite (1-basiert) bei [dpi] als PNG.
  Future<RenderedPage> renderPage(
    String absolutePath,
    int pageNumber, {
    double dpi = redactionDpi,
  }) async {
    final doc = await PdfDocument.openFile(absolutePath);
    try {
      final page = await doc.getPage(pageNumber);
      try {
        final scale = dpi / 72.0;
        final image = await page.render(
          width: page.width * scale,
          height: page.height * scale,
          format: PdfPageImageFormat.png,
          backgroundColor: '#FFFFFF',
        );
        if (image == null) {
          throw StateError('Die Seite konnte nicht gerendert werden.');
        }
        final widthPx = image.width;
        final heightPx = image.height;
        if (widthPx == null || heightPx == null) {
          throw StateError('Die Seite konnte nicht gerendert werden.');
        }
        return RenderedPage(
          pngBytes: image.bytes,
          widthPx: widthPx,
          heightPx: heightPx,
          dpi: dpi,
        );
      } finally {
        await page.close();
      }
    } finally {
      await doc.close();
    }
  }

  /// Rendert alle Seiten eines PDFs.
  Future<List<RenderedPage>> renderAllPages(
    String absolutePath, {
    double dpi = mergeDpi,
  }) async {
    final count = await pageCount(absolutePath);
    final pages = <RenderedPage>[];
    for (var i = 1; i <= count; i++) {
      pages.add(await renderPage(absolutePath, i, dpi: dpi));
    }
    return pages;
  }

  /// Führt mehrere PDFs in der gegebenen Reihenfolge zusammen.
  /// Ergebnis: neues PDF, Seiten als Bilder ohne Textlayer.
  Future<File> mergePdfs(List<String> absolutePaths) async {
    if (absolutePaths.length < 2) {
      throw const UserMessageException('errMergeMinTwo');
    }
    final allPages = <RenderedPage>[];
    for (final path in absolutePaths) {
      allPages.addAll(await renderAllPages(path));
    }
    final bytes = await buildPdfFromRenderedPages(allPages);
    return _saveResult(bytes, 'zusammengefuehrt');
  }

  /// Schwärzt Bereiche auf einer Seite ECHT (Rasterung, Pixel schwarz,
  /// neue Seite ohne Textlayer). Alle Seiten werden übernommen; nur die
  /// bearbeitete Seite wird gerastert, übrige Seiten werden ebenfalls als
  /// Bild übernommen, damit keine Metadaten/Textfragmente der bearbeiteten
  /// Seite im Ergebnis verbleiben (konservative, ehrliche Variante).
  Future<File> redactPage({
    required String absolutePath,
    required int pageNumber,
    required List<RelativeRect> rects,
  }) async {
    if (rects.isEmpty) {
      throw const UserMessageException('errNoRedactAreas');
    }
    final pages = await renderAllPages(absolutePath, dpi: redactionDpi);
    final target = pages[pageNumber - 1];
    final blackened = blackenRectsOnPng(target.pngBytes, rects);
    pages[pageNumber - 1] = RenderedPage(
      pngBytes: blackened,
      widthPx: target.widthPx,
      heightPx: target.heightPx,
      dpi: target.dpi,
    );
    final bytes = await buildPdfFromRenderedPages(pages);
    return _saveResult(bytes, 'geschwaerzt');
  }

  /// Bettet eine Signatur (PNG) auf einer Seite ein.
  Future<File> embedSignature({
    required String absolutePath,
    required int pageNumber,
    required Uint8List signaturePng,
    required RelativeRect target,
  }) async {
    final pages = await renderAllPages(absolutePath);
    final page = pages[pageNumber - 1];
    final modified =
        embedSignatureOnPng(page.pngBytes, signaturePng, target);
    pages[pageNumber - 1] = RenderedPage(
      pngBytes: modified,
      widthPx: page.widthPx,
      heightPx: page.heightPx,
      dpi: page.dpi,
    );
    final bytes = await buildPdfFromRenderedPages(pages);
    return _saveResult(bytes, 'signiert');
  }

  /// Komprimiert ein PDF ehrlich per Bild-Neukodierung. Gibt die Ergebnis-
  /// datei und beide Größen zurück; wenn das Ergebnis größer ist, erfährt
  /// es die UI und behält auf Wunsch das Original (Spezifikation §10.5).
  Future<({File file, int originalBytes, int resultBytes})> compressPdf(
    String absolutePath, {
    int jpegQuality = 65,
  }) async {
    final originalBytes = await File(absolutePath).length();
    final pages = await renderAllPages(absolutePath, dpi: compressDpi);
    final jpegPages = pages.map((page) {
      final jpeg = recompressPngAsJpeg(page.pngBytes, quality: jpegQuality);
      return (
        jpegBytes: jpeg,
        widthPx: page.widthPx,
        heightPx: page.heightPx,
        dpi: page.dpi,
      );
    }).toList();
    final bytes = await buildPdfFromJpegPages(jpegPages);
    final file = await _saveResult(bytes, 'komprimiert');
    return (
      file: file,
      originalBytes: originalBytes,
      resultBytes: bytes.length,
    );
  }

  Future<File> _saveResult(List<int> bytes, String suffix) async {
    await mediaStore.ensureDirs();
    final name =
        'pdf-${DateTime.now().millisecondsSinceEpoch}-$suffix.pdf';
    return mediaStore.writeAtomic('exports/$name', bytes);
  }
}
