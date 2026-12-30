/// DAO für extern geöffnete Dokumente (Dokument- & Tabellen-Paket,
/// Spezifikation §10.21): Herkunfts- und Versions-Metadaten zu
/// Tresor-Dokumenten, die über „Öffnen mit…" in die App kamen.
/// Inhalts-Operationen (Datei lesen/schreiben) laufen weiter über den
/// VaultDao bzw. DocumentFileService — hier liegen nur Metadaten.
library;

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';

class ExternalDocumentDao {
  ExternalDocumentDao(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  int _now() => DateTime.now().millisecondsSinceEpoch;

  /// Herkunft zu einem Tresor-Dokument (null = nicht extern geöffnet).
  Future<ExternalDocumentRow?> byDocumentId(String documentId) {
    return (_db.select(_db.externalDocuments)
          ..where((t) => t.documentId.equals(documentId)))
        .getSingleOrNull();
  }

  /// Alle Versions-Metadaten eines externen Dokuments, älteste zuerst.
  Future<List<ExternalDocumentVersionRow>> versionsOf(
    String externalDocumentId,
  ) {
    return (_db.select(_db.externalDocumentVersions)
          ..where((t) => t.externalDocumentId.equals(externalDocumentId))
          ..orderBy([(t) => OrderingTerm.asc(t.version)]))
        .get();
  }

  /// Legt Herkunft + ersten Versions-Eintrag (Version 1, Herkunft
  /// `imported`) in einer Transaktion an.
  Future<ExternalDocumentRow> recordImport({
    required String documentId,
    required String sourceUri,
    required String displayName,
    required String mimeType,
    required String format,
    required int sizeBytes,
    required String sha256,
    required bool canWriteBack,
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db.transaction(() async {
      await _db.into(_db.externalDocuments).insert(
            ExternalDocumentsCompanion.insert(
              id: id,
              documentId: documentId,
              sourceUri: sourceUri,
              displayName: Value(displayName),
              mimeType: Value(mimeType),
              format: Value(format),
              sizeBytes: Value(sizeBytes),
              sha256: Value(sha256),
              canWriteBack: Value(canWriteBack),
              currentVersion: const Value(1),
              importedAt: now,
            ),
          );
      await _db.into(_db.externalDocumentVersions).insert(
            ExternalDocumentVersionsCompanion.insert(
              id: _uuid.v4(),
              externalDocumentId: id,
              version: 1,
              origin: const Value('imported'),
              sha256: Value(sha256),
              sizeBytes: Value(sizeBytes),
              createdAt: now,
            ),
          );
    });
    return (await (_db.select(_db.externalDocuments)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull()) ??
        (throw StateError('Externes Dokument wurde nicht angelegt.'));
  }

  /// Zählt die Version hoch und vermerkt den neuen Stand (Hash/Größe)
  /// — [origin] ist `edited` (Tresor-Kopie gespeichert) oder
  /// `saved_back` (in die Quell-URI zurückgeschrieben). Transaktional.
  Future<ExternalDocumentRow> recordSave(
    String externalDocumentId, {
    required String sha256,
    required int sizeBytes,
    required String origin,
  }) async {
    final now = _now();
    late ExternalDocumentRow updated;
    await _db.transaction(() async {
      final current = await (_db.select(_db.externalDocuments)
            ..where((t) => t.id.equals(externalDocumentId)))
          .getSingleOrNull();
      if (current == null) {
        throw StateError('Externes Dokument nicht gefunden.');
      }
      final nextVersion = current.currentVersion + 1;
      updated = current.copyWith(
        sha256: sha256,
        sizeBytes: sizeBytes,
        currentVersion: nextVersion,
        lastEditedAt: Value(now),
      );
      await _db.update(_db.externalDocuments).replace(updated);
      await _db.into(_db.externalDocumentVersions).insert(
            ExternalDocumentVersionsCompanion.insert(
              id: _uuid.v4(),
              externalDocumentId: externalDocumentId,
              version: nextVersion,
              origin: Value(origin),
              sha256: Value(sha256),
              sizeBytes: Value(sizeBytes),
              createdAt: now,
            ),
          );
    });
    return updated;
  }
}
