/// Service für gespeicherte Signaturen (v1.2, Spezifikation §10.5):
/// SVG + transparentes Strich-PNG atomar in den Medienordner schreiben,
/// SHA-256 über die SVG-Datei berechnen und den DB-Eintrag anlegen —
/// als ein Vorgang mit definierter Fehlerbehandlung (§7.3): Schlägt die
/// DB fehl, werden die Dateien wieder entfernt.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:uuid/uuid.dart';
import '../../../core/utils/user_message.dart';

import '../../../core/database/daos/signature_dao.dart';
import '../../../core/database/database.dart';
import '../../../core/media/media_store.dart';

class SignatureService {
  SignatureService({required this.dao, required this.mediaStore});

  final SignatureDao dao;
  final MediaStore mediaStore;

  static const _uuid = Uuid();

  /// Speichert eine gezeichnete Signatur (SVG-Text + transparentes PNG).
  Future<SavedSignatureRow> saveSignature({
    required String name,
    required String svg,
    required Uint8List transparentPng,
  }) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw const UserMessageException('errSignatureNameRequired');
    }
    if (transparentPng.isEmpty) {
      throw ArgumentError('Die Signatur ist leer.');
    }
    final id = _uuid.v4();
    final svgPath = mediaStore.mediaRelativePath(id, 'svg');
    final pngPath = mediaStore.mediaRelativePath('${id}_sig', 'png');
    final svgBytes = utf8.encode(svg);
    await mediaStore.writeAtomic(svgPath, svgBytes);
    try {
      await mediaStore.writeAtomic(pngPath, transparentPng);
      return await dao.addSignature(
        id: id,
        name: trimmed,
        svgPath: svgPath,
        pngPath: pngPath,
        sha256: sha256.convert(svgBytes).toString(),
      );
    } catch (_) {
      // DB oder PNG fehlgeschlagen: keine verwaisten Dateien (§7.3).
      await mediaStore.deleteFile(svgPath);
      await mediaStore.deleteFile(pngPath);
      rethrow;
    }
  }

  /// PNG-Bytes einer gespeicherten Signatur (fürs Einbetten).
  Future<Uint8List> loadPngBytes(SavedSignatureRow signature) async {
    final bytes = await mediaStore.readBytes(signature.pngPath);
    return Uint8List.fromList(bytes);
  }

  /// Löscht DB-Eintrag und beide Dateien (DB zuerst, §7.3).
  Future<void> deleteSignature(SavedSignatureRow signature) async {
    await dao.deleteSignature(signature.id);
    await mediaStore.deleteFile(signature.svgPath);
    await mediaStore.deleteFile(signature.pngPath);
  }
}
