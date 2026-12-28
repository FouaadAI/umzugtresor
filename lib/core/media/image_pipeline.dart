/// Bild-Pipeline (Spezifikation §7.1): läuft in einem Isolate über
/// `compute`. Das Original wird **unverändert** gespeichert — keine
/// Verkleinerung, kein Qualitätsverlust; JPEG/PNG bleiben byte-identisch,
/// andere Formate werden in voller Auflösung mit maximaler Qualität in
/// JPEG gewandelt (nur JPEG/PNG kann die PDF-Engine einbetten).
/// Zusätzlich entsteht ein 300-px-Thumbnail für Listen. Nur wenn der
/// Nutzer die EXIF-Entfernung aktiviert hat (Einstellung, Standard an),
/// werden die Pixel ohne Metadaten neu aufgebaut; auch dann bleibt die
/// volle Auflösung erhalten und es wird mit maximaler JPEG-Qualität
/// (100) kodiert.
library;

import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:image/image.dart' as img;

/// Maximale Kantenlänge der Thumbnails.
const int maxThumbnailEdge = 300;

/// JPEG-Qualität der Thumbnails.
const int thumbnailJpegQuality = 75;

/// JPEG-Qualität, wenn wegen der EXIF-Entfernung neu kodiert werden
/// muss: Maximum — die Entfernung ist der einzige Grund für einen
/// Re-Encode, ein Qualitätsverlust ist es nicht.
const int strippedJpegQuality = 100;

/// Auftrag für die Bildverarbeitung im Isolate (sendbar, keine Closure-Captures).
class ImageJob {
  const ImageJob({required this.inputBytes, required this.stripExif});

  final Uint8List inputBytes;
  final bool stripExif;
}

/// Ergebnis der Bildverarbeitung.
class ProcessedImage {
  const ProcessedImage({
    required this.storedBytes,
    required this.thumbnailBytes,
    required this.width,
    required this.height,
    required this.sha256,
    required this.extension,
  });

  /// Die zu speichernde Datei: ohne EXIF-Entfernung byte-identisch zum
  /// Original, sonst das in voller Auflösung neu kodierte JPEG.
  final Uint8List storedBytes;
  final Uint8List thumbnailBytes;

  /// Anzeigedimensionen (nach EXIF-Orientierung) des gespeicherten Bilds.
  final int width;
  final int height;

  /// SHA-256 über die gespeicherten Bytes (DB-Integritätsprüfung).
  final String sha256;

  /// Dateiendung der gespeicherten Datei (ohne Punkt), passend zu
  /// [storedBytes] — das Original behält sein Format.
  final String extension;
}

/// Fehler bei der Bildverarbeitung (defekte Datei, unbekanntes Format).
class ImageProcessingException implements Exception {
  ImageProcessingException(this.message, {this.messageKey});
  final String message;

  /// Optionaler l10n-Meldungsschlüssel (§10.20).
  final String? messageKey;
  final Map<String, Object> messageArgs = const {};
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

/// Dateiendung zum Bildformat der Bytes (Magic-Bytes). Unbekannte —
/// aber dekodierbare — Formate fallen auf 'jpg' zurück.
String imageExtensionForBytes(Uint8List bytes) {
  bool hasPrefix(List<int> prefix) {
    if (bytes.length < prefix.length) return false;
    for (var i = 0; i < prefix.length; i++) {
      if (bytes[i] != prefix[i]) return false;
    }
    return true;
  }

  if (hasPrefix(const [0xFF, 0xD8, 0xFF])) return 'jpg';
  if (hasPrefix(const [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A])) {
    return 'png';
  }
  if (hasPrefix(const [0x47, 0x49, 0x46, 0x38])) return 'gif';
  if (bytes.length >= 12 &&
      hasPrefix(const [0x52, 0x49, 0x46, 0x46]) &&
      bytes[8] == 0x57 &&
      bytes[9] == 0x45 &&
      bytes[10] == 0x42 &&
      bytes[11] == 0x50) {
    return 'webp';
  }
  if (hasPrefix(const [0x42, 0x4D])) return 'bmp';
  if (hasPrefix(const [0x49, 0x49, 0x2A, 0x00]) ||
      hasPrefix(const [0x4D, 0x4D, 0x00, 0x2A])) {
    return 'tif';
  }
  return 'jpg';
}

/// Dekodiert Bild-Bytes und wandelt jeden Fehler (die `image`-Bibliothek
/// wirft bei manchen defekten Dateien statt null zu liefern) in eine
/// [ImageProcessingException] um.
img.Image _decodeOrThrow(Uint8List bytes) {
  final img.Image? decoded;
  try {
    decoded = img.decodeImage(bytes);
  } catch (_) {
    throw ImageProcessingException(
      'Das Bild konnte nicht gelesen werden (unbekanntes oder defektes Format).',
      messageKey: 'errImageUnreadable',
    );
  }
  if (decoded == null) {
    throw ImageProcessingException(
      'Das Bild konnte nicht gelesen werden (unbekanntes oder defektes Format).',
      messageKey: 'errImageUnreadable',
    );
  }
  return decoded;
}

/// Verarbeitet ein Bild vollständig (Top-Level-Funktion für `compute`).
ProcessedImage processImageJob(ImageJob job) {
  final decoded = _decodeOrThrow(job.inputBytes);
  // EXIF-Orientierung für Anzeige-Maße und Thumbnail anwenden.
  final oriented = img.bakeOrientation(decoded);
  final thumbSource = _resizeToMaxEdge(oriented, maxThumbnailEdge);
  final thumb = img.encodeJpg(thumbSource, quality: thumbnailJpegQuality);
  if (!job.stripExif) {
    final ext = imageExtensionForBytes(job.inputBytes);
    if (ext == 'jpg' || ext == 'png') {
      // Normalfall: Das Original bleibt byte-identisch erhalten.
      return ProcessedImage(
        storedBytes: job.inputBytes,
        thumbnailBytes: thumb,
        width: oriented.width,
        height: oriented.height,
        sha256: sha256.convert(job.inputBytes).toString(),
        extension: ext,
      );
    }
    // Andere Formate (z. B. WebP/GIF): Die PDF-Engine kann nur JPEG/PNG
    // einbetten — deshalb Umwandlung in JPEG, aber in voller Auflösung
    // und maximaler Qualität (100), ohne jede Verkleinerung.
    final jpeg = img.encodeJpg(oriented, quality: strippedJpegQuality);
    return ProcessedImage(
      storedBytes: jpeg,
      thumbnailBytes: thumb,
      width: oriented.width,
      height: oriented.height,
      sha256: sha256.convert(jpeg).toString(),
      extension: 'jpg',
    );
  }
  // EXIF-Entfernung (Nutzer-Einstellung): nur durch Neuaufbau der Pixel
  // möglich — volle Auflösung, maximale Qualität, keine Verkleinerung.
  final stripped = _stripExif(oriented);
  final jpeg = img.encodeJpg(stripped, quality: strippedJpegQuality);
  return ProcessedImage(
    storedBytes: jpeg,
    thumbnailBytes: thumb,
    width: stripped.width,
    height: stripped.height,
    sha256: sha256.convert(jpeg).toString(),
    extension: 'jpg',
  );
}

/// Erzeugt nur ein Thumbnail aus bereits gespeicherten Bild-Bytes.
Uint8List makeThumbnail(Uint8List imageBytes) {
  final decoded = _decodeOrThrow(imageBytes);
  final resized = _resizeToMaxEdge(img.bakeOrientation(decoded), maxThumbnailEdge);
  return img.encodeJpg(resized, quality: thumbnailJpegQuality);
}
