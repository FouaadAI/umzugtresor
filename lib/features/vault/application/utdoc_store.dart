/// Implementierung des [UtdocStore]-Ports (Paket F) auf VaultDao und
/// MediaStore: Die `.utdoc`-Datei liegt atomar geschrieben im
/// MediaStore (`media/<uuid>.utdoc`), die Datenbank trägt nur Pfad
/// und Metadaten (Titel, SHA-256, Größe, MIME — Ablage-Regel §7).
/// Der Fließtext des Dokuments wird bei jedem Speichern in den
/// FTS5-Suchindex übernommen (entityType 'document', wie bei allen
/// Tresor-Dokumenten).
library;

import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' show Value;
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import '../../../core/contracts/editor/editor_ports.dart';
import '../../../core/contracts/editor/rich_document.dart';
import '../../../core/database/daos/search_dao.dart';
import '../../../core/database/daos/vault_dao.dart';
import '../../../core/database/database.dart';
import '../../../core/media/media_store.dart';

/// MIME-Typ der `.utdoc`-Dateien im Tresor.
const String utdocMimeType = 'application/x-utdoc';

/// Dateiendung (ohne Punkt) der Rich-Text-Dokumente.
const String utdocExtension = 'utdoc';

/// Ob ein Tresor-Datensatz ein `.utdoc`-Dokument ist (Endung + MIME).
bool isUtdocDocument(VaultDocumentRow doc) {
  final path = doc.filePath;
  if (path == null) return false;
  return p.extension(path).toLowerCase() == '.$utdocExtension' ||
      doc.mimeType == utdocMimeType;
}

class VaultUtdocStore implements UtdocStore {
  VaultUtdocStore({
    required this.dao,
    required this.mediaStore,
    required this.searchDao,
  });

  final VaultDao dao;
  final MediaStore mediaStore;
  final SearchDao searchDao;

  static const _uuid = Uuid();

  @override
  Future<UtdocRef> save(
    RichDocument document, {
    String? vaultDocumentId,
  }) async {
    final bytes = utf8.encode(document.encode());
    final digest = sha256.convert(bytes).toString();
    final title = document.title.trim().isEmpty
        ? 'Neues Dokument'
        : document.title.trim();

    VaultDocumentRow? existing;
    if (vaultDocumentId != null) {
      existing = await dao.getDocument(vaultDocumentId);
      if (existing == null) {
        throw StateError('Das Dokument existiert nicht mehr.');
      }
      if (!isUtdocDocument(existing)) {
        throw StateError('Das Dokument ist kein Rich-Text-Dokument.');
      }
    }

    final VaultDocumentRow row;
    if (existing != null) {
      final path = existing.filePath!;
      await mediaStore.writeAtomic(path, bytes);
      final updated = existing.copyWith(
        title: title,
        fileSha256: Value(digest),
        fileSizeBytes: bytes.length,
        mimeType: utdocMimeType,
        ocrText: Value(document.plainText),
      );
      await dao.updateDocument(updated);
      row = (await dao.getDocument(existing.id)) ?? updated;
    } else {
      final relPath = mediaStore.mediaRelativePath(
        _uuid.v4(),
        utdocExtension,
      );
      await mediaStore.writeAtomic(relPath, bytes);
      row = await dao.addDocument(
        title: title,
        category: 'other',
        filePath: relPath,
        fileSha256: digest,
        mimeType: utdocMimeType,
        fileSizeBytes: bytes.length,
        ocrText: document.plainText,
      );
    }
    await searchDao.indexEntity(
      entityType: 'document',
      entityId: row.id,
      title: row.title,
      body: document.plainText,
    );
    return UtdocRef(
      vaultDocumentId: row.id,
      relativePath: row.filePath!,
      title: row.title,
    );
  }

  @override
  Future<RichDocument?> load(String vaultDocumentId) async {
    final row = await dao.getDocument(vaultDocumentId);
    if (row == null || !isUtdocDocument(row)) return null;
    return loadByRelativePath(row.filePath!);
  }

  @override
  Future<RichDocument> loadByRelativePath(String relativePath) async {
    final bytes = await mediaStore.readBytes(relativePath);
    return RichDocument.decode(utf8.decode(bytes));
  }

  @override
  Future<UtdocRef?> refFor(String vaultDocumentId) async {
    final row = await dao.getDocument(vaultDocumentId);
    if (row == null || !isUtdocDocument(row)) return null;
    return UtdocRef(
      vaultDocumentId: row.id,
      relativePath: row.filePath!,
      title: row.title,
    );
  }

  @override
  Future<bool> exists(String vaultDocumentId) async {
    final ref = await refFor(vaultDocumentId);
    if (ref == null) return false;
    return mediaStore.exists(ref.relativePath);
  }

  @override
  Future<bool> delete(String vaultDocumentId) async {
    final row = await dao.getDocument(vaultDocumentId);
    if (row == null || !isUtdocDocument(row)) return false;
    final path = row.filePath;
    if (path != null) {
      await mediaStore.deleteFile(path);
    }
    await dao.deleteDocument(vaultDocumentId);
    await searchDao.removeEntity(
      entityType: 'document',
      entityId: vaultDocumentId,
    );
    return true;
  }
}
