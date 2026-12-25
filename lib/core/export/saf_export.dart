/// Exporte ausschließlich über das Android Storage Access Framework (SAF)
/// oder das Share-Sheet (Spezifikation N7). Kein breiter Speicherzugriff,
/// kein MANAGE_EXTERNAL_STORAGE.
library;

import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:share_plus/share_plus.dart';

/// Ergebnis eines Exportversuchs.
enum ExportOutcome {
  /// Datei wurde über SAF gespeichert.
  saved,

  /// Nutzer hat den Dialog abgebrochen.
  cancelled,

  /// SAF war nicht verfügbar; Datei wurde stattdessen geteilt.
  shared,
}

/// Speichert Bytes über den SAF-Speicherdialog. Fällt auf das Share-Sheet
/// zurück, wenn die Plattform keinen Speicherdialog anbietet.
/// [fallbackSharePath] ist eine bereits geschriebene Datei im App-Ordner,
/// die im Fallback geteilt wird.
Future<ExportOutcome> exportBytesViaSaf({
  required String fileName,
  required List<int> bytes,
  String? fallbackSharePath,
}) async {
  final path = await FilePicker.platform.saveFile(
    dialogTitle: 'Datei speichern',
    fileName: fileName,
    bytes: Uint8List.fromList(bytes),
    type: FileType.any,
  );
  if (path != null) return ExportOutcome.saved;
  if (fallbackSharePath != null) {
    await shareFile(fallbackSharePath);
    return ExportOutcome.shared;
  }
  return ExportOutcome.cancelled;
}

/// Teilt eine Datei über das System-Share-Sheet.
Future<void> shareFile(String absolutePath, {String? subject}) async {
  final file = File(absolutePath);
  if (!await file.exists()) {
    throw StateError('Die zu teilende Datei existiert nicht.');
  }
  await Share.shareXFiles([XFile(absolutePath)], subject: subject);
}

/// Öffnet den SAF-Dateiwähler für einen Import (eine Datei).
/// Gibt den Plattform-Pfad der Auswahl zurück oder null bei Abbruch.
/// Die Datei wird danach von der App in den eigenen Medienordner kopiert.
Future<String?> pickSingleFile({List<String>? allowedExtensions}) async {
  final result = await FilePicker.platform.pickFiles(
    type: allowedExtensions != null ? FileType.custom : FileType.any,
    allowedExtensions: allowedExtensions,
    allowMultiple: false,
    withData: false,
  );
  if (result == null || result.files.isEmpty) return null;
  return result.files.single.path;
}

/// Öffnet den SAF-Dateiwähler für mehrere Dateien (z. B. PDF-Merge).
Future<List<String>> pickMultipleFiles({
  List<String>? allowedExtensions,
}) async {
  final result = await FilePicker.platform.pickFiles(
    type: allowedExtensions != null ? FileType.custom : FileType.any,
    allowedExtensions: allowedExtensions,
    allowMultiple: true,
    withData: false,
  );
  if (result == null) return const [];
  return result.files.map((f) => f.path).whereType<String>().toList();
}
