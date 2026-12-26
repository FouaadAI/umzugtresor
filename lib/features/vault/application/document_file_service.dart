/// App-Schicht für Datei-Operationen an Tresor-Dokumenten (Viewer und
/// Editoren, Spezifikation §10.8): Bytes lesen, atomar ersetzen und als
/// neues Dokument speichern. Nach jedem Schreiben werden SHA-256 und
/// Dateigröße in der DB aktualisiert (§7.3) — Datei zuerst (atomar per
/// MediaStore), dann der DB-Eintrag.
library;

import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' show Value;

import '../../../core/database/daos/vault_dao.dart';
import '../../../core/database/database.dart';
import '../../../core/media/media_store.dart';

class DocumentFileService {
  DocumentFileService({required this.mediaStore, required this.dao});

  final MediaStore mediaStore;
  final VaultDao dao;

  /// Lädt ein Dokument oder wirft mit verständlicher Meldung.
  Future<VaultDocumentRow> loadDocument(String id) async {
    final doc = await dao.getDocument(id);
    if (doc == null) {
      throw StateError('Dokument nicht gefunden.');
    }
    return doc;
  }

  /// Liest die gespeicherte Datei eines Dokuments vollständig.
  Future<Uint8List> readBytes(VaultDocumentRow doc) async {
    final path = doc.filePath;
    if (path == null) {
      throw StateError('Zu diesem Dokument ist keine Datei gespeichert.');
    }
    if (!await mediaStore.exists(path)) {
      throw StateError('Die Datei des Dokuments fehlt im App-Ordner.');
    }
    return Uint8List.fromList(await mediaStore.readBytes(path));
  }

  /// Ersetzt die Datei eines Dokuments atomar durch [bytes] und
  /// aktualisiert Hash, Größe und Zeitstempel in der DB.
  Future<VaultDocumentRow> replaceBytes(
    VaultDocumentRow doc,
    List<int> bytes,
  ) async {
    final path = doc.filePath;
    if (path == null) {
      throw StateError('Zu diesem Dokument ist keine Datei gespeichert.');
    }
    await mediaStore.writeAtomic(path, bytes);
    final updated = doc.copyWith(
      fileSha256: Value(sha256.convert(bytes).toString()),
      fileSizeBytes: bytes.length,
    );
    await dao.updateDocument(updated);
    return (await dao.getDocument(doc.id)) ?? updated;
  }

  /// Speichert [bytes] als NEUES Tresor-Dokument (Original bleibt
  /// unverändert) — z. B. Ergebnis des Bild-Editors.
  Future<VaultDocumentRow> saveAsNewDocument({
    required VaultDocumentRow source,
    required List<int> bytes,
    required String title,
    required String extension,
    required String mimeType,
  }) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final relPath = mediaStore.mediaRelativePath(
      'doc-$id',
      extension.isEmpty ? 'bin' : extension,
    );
    await mediaStore.writeAtomic(relPath, bytes);
    return dao.addDocument(
      title: title,
      category: source.category,
      filePath: relPath,
      fileSha256: sha256.convert(bytes).toString(),
      mimeType: mimeType,
      fileSizeBytes: bytes.length,
      notes: source.notes,
    );
  }
}
