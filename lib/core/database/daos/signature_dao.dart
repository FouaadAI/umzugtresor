/// DAO für gespeicherte, wiederverwendbare Signaturen (v1.2,
/// Spezifikation §6.2/§10.5). Die Dateien (SVG + transparentes PNG)
/// verwaltet der SignatureService; diese DAO hält nur die Metadaten.
library;

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';

class SignatureDao {
  SignatureDao(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  int _now() => DateTime.now().millisecondsSinceEpoch;

  Stream<List<SavedSignatureRow>> watchSignatures() {
    return (_db.select(_db.savedSignatures)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Future<List<SavedSignatureRow>> allSignatures() {
    return (_db.select(_db.savedSignatures)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  Future<SavedSignatureRow?> getSignature(String id) {
    return (_db.select(_db.savedSignatures)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<SavedSignatureRow> addSignature({
    required String name,
    required String svgPath,
    required String pngPath,
    required String sha256,
    String? id,
  }) async {
    final signatureId = id ?? _uuid.v4();
    await _db.into(_db.savedSignatures).insert(SavedSignaturesCompanion.insert(
          id: signatureId,
          name: name,
          svgPath: svgPath,
          pngPath: pngPath,
          sha256: sha256,
          createdAt: _now(),
        ));
    return (await getSignature(signatureId))!;
  }

  Future<void> deleteSignature(String id) async {
    await (_db.delete(_db.savedSignatures)..where((t) => t.id.equals(id)))
        .go();
  }
}
