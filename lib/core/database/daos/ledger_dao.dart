/// DAO für das lokale Ledger (Kaution, Miete, Umzugskosten, Abos).
/// Rein lokal: keine IBAN-Pflicht, kein Zahlungsdienst (Spezifikation §2.5).
library;

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';

class LedgerDao {
  LedgerDao(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  int _now() => DateTime.now().millisecondsSinceEpoch;

  Stream<List<LedgerEntryRow>> watchEntries({
    required String scope,
    String? refId,
  }) {
    final query = _db.select(_db.ledgerEntries)
      ..where((t) => t.scope.equals(scope))
      ..orderBy([(t) => OrderingTerm.desc(t.entryDate)]);
    if (refId != null) {
      query.where((t) => t.refId.equals(refId));
    }
    return query.watch();
  }

  Future<List<LedgerEntryRow>> entries({
    required String scope,
    String? refId,
  }) {
    final query = _db.select(_db.ledgerEntries)
      ..where((t) => t.scope.equals(scope))
      ..orderBy([(t) => OrderingTerm.asc(t.entryDate)]);
    if (refId != null) {
      query.where((t) => t.refId.equals(refId));
    }
    return query.get();
  }

  Future<LedgerEntryRow> addEntry({
    required String scope,
    required String title,
    required int amountCents,
    required DateTime entryDate,
    String? refId,
    String? receiptPath,
    String notes = '',
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db.into(_db.ledgerEntries).insert(LedgerEntriesCompanion.insert(
          id: id,
          scope: scope,
          refId: Value(refId),
          title: title,
          amountCents: amountCents,
          entryDate: entryDate.millisecondsSinceEpoch,
          receiptPath: Value(receiptPath),
          notes: Value(notes),
          createdAt: now,
          updatedAt: now,
        ));
    return (await (_db.select(_db.ledgerEntries)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull())!;
  }

  Future<void> updateEntry(LedgerEntryRow entry) async {
    await _db
        .update(_db.ledgerEntries)
        .replace(entry.copyWith(updatedAt: _now()));
  }

  Future<void> deleteEntry(String id) async {
    await (_db.delete(_db.ledgerEntries)..where((t) => t.id.equals(id))).go();
  }

  /// Summe aller Einträge eines Scopes (Cent; Ausgaben sind negativ).
  Future<int> sumCents({required String scope, String? refId}) async {
    final amount = _db.ledgerEntries.amountCents;
    final query = _db.selectOnly(_db.ledgerEntries)
      ..addColumns([amount.sum()])
      ..where(_db.ledgerEntries.scope.equals(scope));
    if (refId != null) {
      query.where(_db.ledgerEntries.refId.equals(refId));
    }
    final row = await query.getSingle();
    return row.read(amount.sum()) ?? 0;
  }

  /// Summe der Ausgaben (negative Einträge) als positiver Betrag — für den
  /// Budget-Fortschrittsbalken: Fortschritt = Ausgaben / Budget.
  Future<int> expenseCents({required String scope, String? refId}) async {
    final amount = _db.ledgerEntries.amountCents;
    final query = _db.selectOnly(_db.ledgerEntries)
      ..addColumns([amount.sum()])
      ..where(_db.ledgerEntries.scope.equals(scope) &
          _db.ledgerEntries.amountCents.isSmallerThanValue(0));
    if (refId != null) {
      query.where(_db.ledgerEntries.refId.equals(refId));
    }
    final row = await query.getSingle();
    final sum = row.read(amount.sum()) ?? 0;
    return -sum;
  }
}
