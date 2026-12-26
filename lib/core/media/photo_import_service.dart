/// Foto-Import: Auswahl über den System-Picker (SAF/Galerie), Verarbeitung
/// im Isolate (Original bleibt unverändert erhalten, Thumbnail,
/// EXIF-Strip nach Einstellung), atomares Speichern im Medienordner
/// (Spezifikation §7.1).
library;

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../export/saf_export.dart';
import 'image_pipeline.dart';
import 'media_store.dart';

/// Ergebnis eines Foto-Imports.
class ImportedPhoto {
  const ImportedPhoto({
    required this.relativePath,
    required this.thumbnailRelativePath,
    required this.sha256,
  });

  final String relativePath;
  final String thumbnailRelativePath;
  final String sha256;
}

class PhotoImportService {
  PhotoImportService(this._mediaStore);

  final MediaStore _mediaStore;
  static const _uuid = Uuid();

  /// Lässt den Nutzer ein Bild wählen und importiert es verarbeitet.
  /// Gibt null zurück, wenn die Auswahl abgebrochen wurde.
  Future<ImportedPhoto?> importFromPicker({required bool stripExif}) async {
    final path = await pickSingleFile(
      allowedExtensions: ['jpg', 'jpeg', 'png', 'webp', 'heic'],
    );
    if (path == null) return null;
    return importFromFile(File(path), stripExif: stripExif);
  }

  /// Importiert eine vorhandene Datei (verarbeitet + gespeichert).
  Future<ImportedPhoto> importFromFile(
    File source, {
    required bool stripExif,
  }) async {
    final bytes = await source.readAsBytes();
    final processed = await compute(
      processImageJob,
      ImageJob(inputBytes: bytes, stripExif: stripExif),
    );
    final id = _uuid.v4();
    final relPath = _mediaStore.mediaRelativePath(id, processed.extension);
    final thumbRelPath = _mediaStore.thumbRelativePath(id);
    await _mediaStore.writeAtomic(relPath, processed.storedBytes);
    await _mediaStore.writeAtomic(thumbRelPath, processed.thumbnailBytes);
    return ImportedPhoto(
      relativePath: relPath,
      thumbnailRelativePath: thumbRelPath,
      sha256: processed.sha256,
    );
  }
}
