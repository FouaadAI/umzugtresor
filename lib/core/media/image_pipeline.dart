/// Bild-Pipeline (Spezifikation §7.1): läuft in einem Isolate über
/// `compute`, verkleinert auf max. 1600 px Kantenlänge, erzeugt ein
/// 300-px-Thumbnail und entfernt EXIF-Daten (Standard an), damit keine
/// Standortdaten in geteilten Übergabefotos landen.
library;

import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:image/image.dart' as img;

/// Maximale Kantenlänge gespeicherter Bilder.
const int maxImageEdge = 1600;

/// Maximale Kantenlänge der Thumbnails.
const int maxThumbnailEdge = 300;

/// JPEG-Qualität der gespeicherten Bilder.
const int imageJpegQuality = 82;

/// JPEG-Qualität der Thumbnails.
const int thumbnailJpegQuality = 75;

/// Auftrag für die Bildverarbeitung im Isolate (sendbar, keine Closure-Captures).
class ImageJob {
  const ImageJob({required this.inputBytes, required this.stripExif});

  final Uint8List inputBytes;
  final bool stripExif;
}

/// Ergebnis der Bildverarbeitung.
class ProcessedImage {
  const ProcessedImage({
    required this.jpegBytes,
    required this.thumbnailBytes,
    required this.width,
    required this.height,
    required this.sha256,
  });

  final Uint8List jpegBytes;
  final Uint8List thumbnailBytes;
  final int width;
  final int height;

  /// SHA-256 über die gespeicherten JPEG-Bytes (DB-Integritätsprüfung).
  final String sha256;
}

/// Fehler bei der Bildverarbeitung (defekte Datei, unbekanntes Format).
class ImageProcessingException implements Exception {
  ImageProcessingException(this.message);
  final String message;
  @override
  String toString() => 'ImageProcessingException: $message';
}

img.Image _resizeToMaxEdge(img.Image src, int maxEdge) {
  final longest = src.width > src.height ? src.width : src.height;
  if (longest <= maxEdge) return src;
  if (src.width >= src.height) {
    return img.copyResize(src, width: maxEdge);
  }
  return img.copyResize(src, height: maxEdge);
}

img.Image _stripExif(img.Image src) {
  // Neuaufbau aus reinen Pixeldaten: EXIF (inkl. GPS) wird nicht übernommen.
  final rgb = src.convert(numChannels: 3);
  return img.Image.fromBytes(
    width: rgb.width,
    height: rgb.height,
    bytes: rgb.getBytes(order: img.ChannelOrder.rgb).buffer,
    numChannels: 3,
  );
}

/// Verarbeitet ein Bild vollständig (Top-Level-Funktion für `compute`).
ProcessedImage processImageJob(ImageJob job) {
  final decoded = img.decodeImage(job.inputBytes);
  if (decoded == null) {
    throw ImageProcessingException(
        'Das Bild konnte nicht gelesen werden (unbekanntes oder defektes Format).');
  }
  // EXIF-Orientierung anwenden, dann optional alle Metadaten entfernen.
  var oriented = img.bakeOrientation(decoded);
  if (job.stripExif) {
    oriented = _stripExif(oriented);
  }
  final resized = _resizeToMaxEdge(oriented, maxImageEdge);
  final jpeg = img.encodeJpg(resized, quality: imageJpegQuality);
  final thumbSource = _resizeToMaxEdge(resized, maxThumbnailEdge);
  final thumb = img.encodeJpg(thumbSource, quality: thumbnailJpegQuality);
  return ProcessedImage(
    jpegBytes: jpeg,
    thumbnailBytes: thumb,
    width: resized.width,
    height: resized.height,
    sha256: sha256.convert(jpeg).toString(),
  );
}

/// Erzeugt nur ein Thumbnail aus bereits gespeicherten JPEG-Bytes.
Uint8List makeThumbnail(Uint8List jpegBytes) {
  final decoded = img.decodeImage(jpegBytes);
  if (decoded == null) {
    throw ImageProcessingException('Das Bild konnte nicht gelesen werden.');
  }
  final resized = _resizeToMaxEdge(img.bakeOrientation(decoded), maxThumbnailEdge);
  return img.encodeJpg(resized, quality: thumbnailJpegQuality);
}
