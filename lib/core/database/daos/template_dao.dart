/// DAO für gespeicherte Vorlagen-Dokumente (v1.2, Spezifikation
/// §6.2/§10.10). Die Formulardaten liegen als JSON in `data_json`, damit
/// jedes Dokument später weiterbearbeitet und in einem anderen Design
/// neu exportiert werden kann.
library;

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';

class TemplateDao {
  TemplateDao(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  int _now() => DateTime.now().millisecondsSinceEpoch;

  Stream<List<TemplateDocumentRow>> watchDocuments() {
    return (_db.select(_db.templateDocuments)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Future<List<TemplateDocumentRow>> allDocuments() {
    return (_db.select(_db.templateDocuments)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .get();
  }

  Future<TemplateDocumentRow?> getDocument(String id) {
    return (_db.select(_db.templateDocuments)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<TemplateDocumentRow> createDocument({
    required String templateId,
    required String designId,
    required String title,
    required String dataJson,
    String? id,
  }) async {
    final docId = id ?? _uuid.v4();
    final now = _now();
    await _db.into(_db.templateDocuments).insert(TemplateDocumentsCompanion.insert(
          id: docId,
          templateId: templateId,
          designId: designId,
          title: title,
          dataJson: Value(dataJson),
          createdAt: now,
          updatedAt: now,
        ));
    return (await getDocument(docId))!;
  }

  /// Aktualisiert Design, Titel und Formulardaten eines Dokuments.
  Future<void> updateDocument(TemplateDocumentRow doc) async {
    await _db
        .update(_db.templateDocuments)
        .replace(doc.copyWith(updatedAt: _now()));
  }

  /// Verknüpft das erzeugte PDF im Tresor mit diesem Vorlagen-Dokument.
  Future<void> setVaultDocumentId(String id, String? vaultDocumentId) async {
    final doc = await getDocument(id);
    if (doc == null) return;
    await _db.update(_db.templateDocuments).replace(doc.copyWith(
          vaultDocumentId: Value(vaultDocumentId),
          updatedAt: _now(),
        ));
  }

  Future<void> deleteDocument(String id) async {
    await (_db.delete(_db.templateDocuments)..where((t) => t.id.equals(id)))
        .go();
  }
}
