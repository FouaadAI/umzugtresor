/// DAO für Umzüge, Checkliste, Kartons und Gegenstände (Spezifikation §6).
/// Schreibvorgänge, die mehrere Tabellen betreffen, laufen in Transaktionen.
library;

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../utils/qr_payload.dart';
import '../database.dart';
import '../seed.dart';

class MoveDao {
  MoveDao(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  int _now() => DateTime.now().millisecondsSinceEpoch;

  // ---------------------------------------------------------------- Umzüge

  Stream<List<MoveRow>> watchMoves() {
    return (_db.select(_db.moves)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Future<MoveRow?> getMove(String id) {
    return (_db.select(_db.moves)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Legt einen Umzug an und sät die DE-Checkliste (Anhang A) ein.
  Future<MoveRow> createMove({
    required String title,
    DateTime? targetDate,
    String oldAddress = '',
    String newAddress = '',
    int? budgetCents,
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db.transaction(() async {
      await _db.into(_db.moves).insert(MovesCompanion.insert(
            id: id,
            title: title,
            targetDate: Value(targetDate?.millisecondsSinceEpoch),
            oldAddress: Value(oldAddress),
            newAddress: Value(newAddress),
            budgetCents: Value(budgetCents),
            createdAt: now,
            updatedAt: now,
          ));
      var order = 0;
      for (final item in checklistTemplate) {
        await _db.into(_db.checklistItems).insert(ChecklistItemsCompanion.insert(
              id: _uuid.v4(),
              moveId: id,
              title: item.title,
              description: Value(item.description),
              category: Value(item.category),
              daysOffset: Value(item.daysOffset),
              sortOrder: Value(order++),
              createdAt: now,
              updatedAt: now,
            ));
      }
    });
    return (await getMove(id))!;
  }

  Future<void> updateMove(MoveRow move) async {
    await _db.update(_db.moves).replace(
          move.copyWith(updatedAt: _now()),
        );
  }

  /// Löscht einen Umzug; Kartons, Gegenstände und Checkliste werden per
  /// FK-CASCADE mitgelöscht. Die UI fragt vorher nach und benennt die Folgen.
  Future<void> deleteMove(String id) async {
    await (_db.delete(_db.moves)..where((t) => t.id.equals(id))).go();
  }

  // ------------------------------------------------------------- Checkliste

  Stream<List<ChecklistItemRow>> watchChecklist(String moveId) {
    return (_db.select(_db.checklistItems)
          ..where((t) => t.moveId.equals(moveId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.daysOffset),
            (t) => OrderingTerm.asc(t.sortOrder),
          ]))
        .watch();
  }

  Future<ChecklistItemRow> addChecklistItem({
    required String moveId,
    required String title,
    String description = '',
    String category = 'other',
    int daysOffset = 0,
    DateTime? dueDateOverride,
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db.into(_db.checklistItems).insert(ChecklistItemsCompanion.insert(
          id: id,
          moveId: moveId,
          title: title,
          description: Value(description),
          category: Value(category),
          daysOffset: Value(daysOffset),
          dueDateOverride: Value(dueDateOverride?.millisecondsSinceEpoch),
          isCustom: const Value(true),
          createdAt: now,
          updatedAt: now,
        ));
    return (await (_db.select(_db.checklistItems)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull())!;
  }

  Future<void> setChecklistDone(ChecklistItemRow item, bool done) async {
    await _db.update(_db.checklistItems).replace(item.copyWith(
          isDone: done,
          doneAt: Value(done ? _now() : null),
          updatedAt: _now(),
        ));
  }

  Future<void> updateChecklistItem(ChecklistItemRow item) async {
    await _db
        .update(_db.checklistItems)
        .replace(item.copyWith(updatedAt: _now()));
  }

  Future<void> deleteChecklistItem(String id) async {
    await (_db.delete(_db.checklistItems)..where((t) => t.id.equals(id))).go();
  }

  /// Fälligkeitsdatum eines Punkts: explizites Datum schlägt den Offset.
  DateTime? checklistDueDate(ChecklistItemRow item, MoveRow move) {
    if (item.dueDateOverride != null) {
      return DateTime.fromMillisecondsSinceEpoch(item.dueDateOverride!);
    }
    if (move.targetDate == null) return null;
    final target = DateTime.fromMillisecondsSinceEpoch(move.targetDate!);
    return DateTime(target.year, target.month, target.day + item.daysOffset);
  }

  // ---------------------------------------------------------------- Kartons

  Stream<List<BoxRow>> watchBoxes(String moveId) {
    return (_db.select(_db.boxes)
          ..where((t) => t.moveId.equals(moveId))
          ..orderBy([(t) => OrderingTerm.asc(t.boxNumber)]))
        .watch();
  }

  Future<BoxRow?> getBox(String id) {
    return (_db.select(_db.boxes)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<BoxRow?> getBoxByQrPayload(String payload) {
    return (_db.select(_db.boxes)..where((t) => t.qrPayload.equals(payload)))
        .getSingleOrNull();
  }

  /// Nächste freie Kartonnummer. Nummern werden NIE wiederverwendet —
  /// auch nicht nach dem Löschen des zuletzt angelegten Kartons. Dafür
  /// wird je Umzug ein Zähler in app_settings geführt (Schlüssel
  /// `box_counter_<moveId>` = zuletzt vergebene Nummer); das Maximum der
  /// vorhandenen Kartons dient als Untergrenze, falls der Zähler fehlt.
  Future<int> nextBoxNumber(String moveId) async {
    final query = _db.selectOnly(_db.boxes)
      ..addColumns([_db.boxes.boxNumber.max()])
      ..where(_db.boxes.moveId.equals(moveId));
    final row = await query.getSingle();
    final maxNumber = row.read(_db.boxes.boxNumber.max()) ?? 0;
    final counterKey = 'box_counter_$moveId';
    final counterRow = await (_db.select(_db.appSettings)
          ..where((t) => t.key.equals(counterKey)))
        .getSingleOrNull();
    final counter = int.tryParse(counterRow?.value ?? '') ?? 0;
    final next = (counter > maxNumber ? counter : maxNumber) + 1;
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            key: counterKey,
            value: next.toString(),
          ),
        );
    return next;
  }

  Future<BoxRow> createBox({
    required String moveId,
    String label = '',
    String room = '',
    String notes = '',
  }) async {
    final now = _now();
    final id = _uuid.v4();
    final number = await nextBoxNumber(moveId);
    await _db.into(_db.boxes).insert(BoxesCompanion.insert(
          id: id,
          moveId: moveId,
          boxNumber: number,
          label: Value(label),
          room: Value(room),
          qrPayload: buildBoxQrPayload(boxId: id, boxNumber: number),
          notes: Value(notes),
          createdAt: now,
          updatedAt: now,
        ));
    return (await getBox(id))!;
  }

  Future<void> updateBox(BoxRow box) async {
    await _db.update(_db.boxes).replace(box.copyWith(updatedAt: _now()));
  }

  Future<void> markLabelPrinted(String boxId) async {
    final box = await getBox(boxId);
    if (box == null) return;
    await _db.update(_db.boxes).replace(box.copyWith(
          labelPrintedAt: Value(_now()),
          updatedAt: _now(),
        ));
  }

  Future<void> deleteBox(String id) async {
    await (_db.delete(_db.boxes)..where((t) => t.id.equals(id))).go();
  }

  // ------------------------------------------------------------- Gegenstände

  Stream<List<BoxItemRow>> watchItems(String boxId) {
    return (_db.select(_db.boxItems)
          ..where((t) => t.boxId.equals(boxId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch();
  }

  Future<List<BoxItemRow>> itemsOfMove(String moveId) async {
    final query = _db.select(_db.boxItems).join([
      innerJoin(_db.boxes, _db.boxes.id.equalsExp(_db.boxItems.boxId)),
    ])
      ..where(_db.boxes.moveId.equals(moveId));
    final rows = await query.get();
    return rows.map((r) => r.readTable(_db.boxItems)).toList();
  }

  Future<BoxItemRow> addItem({
    required String boxId,
    required String name,
    int quantity = 1,
    int? estimatedValueCents,
    String? photoPath,
    String notes = '',
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db.into(_db.boxItems).insert(BoxItemsCompanion.insert(
          id: id,
          boxId: boxId,
          name: name,
          quantity: Value(quantity),
          estimatedValueCents: Value(estimatedValueCents),
          photoPath: Value(photoPath),
          notes: Value(notes),
          createdAt: now,
          updatedAt: now,
        ));
    return (await (_db.select(_db.boxItems)..where((t) => t.id.equals(id)))
            .getSingleOrNull())!;
  }

  Future<void> updateItem(BoxItemRow item) async {
    await _db.update(_db.boxItems).replace(item.copyWith(updatedAt: _now()));
  }

  Future<void> deleteItem(String id) async {
    await (_db.delete(_db.boxItems)..where((t) => t.id.equals(id))).go();
  }
}
