/// DAO für Umzüge, Checkliste, Kartons und Gegenstände (Spezifikation §6).
/// Schreibvorgänge, die mehrere Tabellen betreffen, laufen in Transaktionen.
library;

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../l10n/generated/app_localizations_de.dart';
import '../../utils/qr_payload.dart';
import '../database.dart';
import '../seed.dart';
import '../seed_text.dart';

class MoveDao {
  MoveDao(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  int _now() => DateTime.now().millisecondsSinceEpoch;

  // ---------------------------------------------------------------- Umzüge

  Stream<List<MoveRow>> watchMoves() {
    return (_db.select(
      _db.moves,
    )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();
  }

  Future<MoveRow?> getMove(String id) {
    return (_db.select(
      _db.moves,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  /// Legt einen Umzug an und sät die Checkliste (Anhang A) ein — in der
  /// Sprache von [seedL10n] (ohne Angabe: Deutsch als Quellsprache;
  /// die UI übergibt immer die aufgelöste App-Sprache, §10.20).
  Future<MoveRow> createMove({
    required String title,
    DateTime? targetDate,
    String oldAddress = '',
    String newAddress = '',
    int? budgetCents,
    AppLocalizations? seedL10n,
  }) async {
    final l10n = seedL10n ?? AppLocalizationsDe();
    final now = _now();
    final id = _uuid.v4();
    await _db.transaction(() async {
      await _db
          .into(_db.moves)
          .insert(
            MovesCompanion.insert(
              id: id,
              title: title,
              targetDate: Value(targetDate?.millisecondsSinceEpoch),
              oldAddress: Value(oldAddress),
              newAddress: Value(newAddress),
              budgetCents: Value(budgetCents),
              createdAt: now,
              updatedAt: now,
            ),
          );
      var order = 0;
      for (final item in checklistTemplate) {
        await _db
            .into(_db.checklistItems)
            .insert(
              ChecklistItemsCompanion.insert(
                id: _uuid.v4(),
                moveId: id,
                title: seedText(l10n, item.titleKey),
                description: Value(
                  item.descriptionKey == null
                      ? ''
                      : seedText(l10n, item.descriptionKey!),
                ),
                category: Value(item.category),
                daysOffset: Value(item.daysOffset),
                sortOrder: Value(order++),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }
    });
    return (await getMove(id))!;
  }

  Future<void> updateMove(MoveRow move) async {
    await _db.update(_db.moves).replace(move.copyWith(updatedAt: _now()));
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
    await _db
        .into(_db.checklistItems)
        .insert(
          ChecklistItemsCompanion.insert(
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
          ),
        );
    return (await (_db.select(
      _db.checklistItems,
    )..where((t) => t.id.equals(id))).getSingleOrNull())!;
  }

  Future<void> setChecklistDone(ChecklistItemRow item, bool done) async {
    await _db
        .update(_db.checklistItems)
        .replace(
          item.copyWith(
            isDone: done,
            doneAt: Value(done ? _now() : null),
            updatedAt: _now(),
          ),
        );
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
    return (_db.select(
      _db.boxes,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<BoxRow?> getBoxByQrPayload(String payload) {
    return (_db.select(
      _db.boxes,
    )..where((t) => t.qrPayload.equals(payload))).getSingleOrNull();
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
    final counterRow = await (_db.select(
      _db.appSettings,
    )..where((t) => t.key.equals(counterKey))).getSingleOrNull();
    final counter = int.tryParse(counterRow?.value ?? '') ?? 0;
    final next = (counter > maxNumber ? counter : maxNumber) + 1;
    await _db
        .into(_db.appSettings)
        .insertOnConflictUpdate(
          AppSettingsCompanion.insert(key: counterKey, value: next.toString()),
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
    await _db
        .into(_db.boxes)
        .insert(
          BoxesCompanion.insert(
            id: id,
            moveId: moveId,
            boxNumber: number,
            label: Value(label),
            room: Value(room),
            qrPayload: buildBoxQrPayload(boxId: id, boxNumber: number),
            notes: Value(notes),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return (await getBox(id))!;
  }

  Future<void> updateBox(BoxRow box) async {
    await _db.update(_db.boxes).replace(box.copyWith(updatedAt: _now()));
  }

  Future<void> markLabelPrinted(String boxId) async {
    final box = await getBox(boxId);
    if (box == null) return;
    await _db
        .update(_db.boxes)
        .replace(
          box.copyWith(labelPrintedAt: Value(_now()), updatedAt: _now()),
        );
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
    ])..where(_db.boxes.moveId.equals(moveId));
    final rows = await query.get();
    return rows.map((r) => r.readTable(_db.boxItems)).toList();
  }

  Future<BoxItemRow?> getItem(String id) {
    return (_db.select(
      _db.boxItems,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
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
    await _db
        .into(_db.boxItems)
        .insert(
          BoxItemsCompanion.insert(
            id: id,
            boxId: boxId,
            name: name,
            quantity: Value(quantity),
            estimatedValueCents: Value(estimatedValueCents),
            photoPath: Value(photoPath),
            notes: Value(notes),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return (await (_db.select(
      _db.boxItems,
    )..where((t) => t.id.equals(id))).getSingleOrNull())!;
  }

  Future<void> updateItem(BoxItemRow item) async {
    await _db.update(_db.boxItems).replace(item.copyWith(updatedAt: _now()));
  }

  Future<void> deleteItem(String id) async {
    await (_db.delete(_db.boxItems)..where((t) => t.id.equals(id))).go();
  }

  // ------------------------------------------- Paket 3: Status + Historie

  /// Setzt den Status eines Kartons und protokolliert den Wechsel in
  /// `status_history` — beides in EINER Transaktion, damit nie ein
  /// Status ohne Verlauf (oder umgekehrt) entsteht. Gleicher Status =
  /// kein Eintrag, kein Schreibvorgang.
  Future<void> setBoxStatus(
    String boxId,
    String newStatus, {
    String note = '',
  }) async {
    await _db.transaction(() async {
      final box = await getBox(boxId);
      if (box == null || box.status == newStatus) return;
      final now = _now();
      await (_db.update(_db.boxes)..where((t) => t.id.equals(boxId))).write(
        BoxesCompanion(status: Value(newStatus), updatedAt: Value(now)),
      );
      await _db
          .into(_db.statusHistory)
          .insert(
            StatusHistoryCompanion.insert(
              id: _uuid.v4(),
              entityType: 'box',
              entityId: boxId,
              moveId: Value(box.moveId),
              fromStatus: Value(box.status),
              toStatus: newStatus,
              note: Value(note),
              createdAt: now,
            ),
          );
    });
  }

  /// Setzt den Status eines Gegenstands (packed|unpacked|damaged|missing)
  /// und protokolliert den Wechsel in `status_history` — in EINER
  /// Transaktion wie bei [setBoxStatus].
  Future<void> setItemStatus(
    String itemId,
    String newStatus, {
    String note = '',
  }) async {
    await _db.transaction(() async {
      final item = await (_db.select(
        _db.boxItems,
      )..where((t) => t.id.equals(itemId))).getSingleOrNull();
      if (item == null || item.status == newStatus) return;
      final box = await getBox(item.boxId);
      final now = _now();
      await (_db.update(_db.boxItems)..where((t) => t.id.equals(itemId))).write(
        BoxItemsCompanion(status: Value(newStatus), updatedAt: Value(now)),
      );
      await _db
          .into(_db.statusHistory)
          .insert(
            StatusHistoryCompanion.insert(
              id: _uuid.v4(),
              entityType: 'box_item',
              entityId: itemId,
              moveId: Value(box?.moveId),
              fromStatus: Value(item.status),
              toStatus: newStatus,
              note: Value(note),
              createdAt: now,
            ),
          );
    });
  }

  /// Verlauf einer Entität (`box` | `box_item`), neueste zuerst.
  Future<List<StatusHistoryRow>> statusHistoryFor(
    String entityType,
    String entityId,
  ) {
    return (_db.select(_db.statusHistory)
          ..where(
            (t) =>
                t.entityType.equals(entityType) & t.entityId.equals(entityId),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  Stream<List<StatusHistoryRow>> watchStatusHistory(
    String entityType,
    String entityId,
  ) {
    return (_db.select(_db.statusHistory)
          ..where(
            (t) =>
                t.entityType.equals(entityType) & t.entityId.equals(entityId),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  /// „Sofort öffnen"-Markierung eines Kartons setzen/entfernen.
  Future<void> setBoxOpenFirst(String boxId, bool openFirst) async {
    await (_db.update(_db.boxes)..where((t) => t.id.equals(boxId))).write(
      BoxesCompanion(openFirst: Value(openFirst), updatedAt: Value(_now())),
    );
  }

  /// Alle Kartons eines Umzugs als Liste (für Packquote/Find).
  Future<List<BoxRow>> boxesOfMove(String moveId) {
    return (_db.select(_db.boxes)
          ..where((t) => t.moveId.equals(moveId))
          ..orderBy([(t) => OrderingTerm.asc(t.boxNumber)]))
        .get();
  }

  // ------------------------------------------------- Paket 3: „Wo ist X?"

  /// Strukturierte, umzugs-lokale Suche über Kartons und Gegenstände:
  /// Treffer auf Karton-Ebene (Nummer, Label, Raum, Notizen) und auf
  /// Item-Ebene (Name, Notizen, Zugangsnotizen, Türbreite). Groß-/
  /// Kleinschreibung egal, Teilwort reicht.
  Future<List<MoveFindHit>> findInMove(String moveId, String query) async {
    final q = query.trim().toLowerCase();
    final boxes = await boxesOfMove(moveId);
    if (q.isEmpty) {
      return [for (final b in boxes) MoveFindHit(box: b)];
    }
    final items = await itemsOfMove(moveId);
    final itemsByBox = <String, List<BoxItemRow>>{};
    for (final item in items) {
      itemsByBox.putIfAbsent(item.boxId, () => []).add(item);
    }
    bool boxMatches(BoxRow b) =>
        'karton ${b.boxNumber}'.contains(q) ||
        b.label.toLowerCase().contains(q) ||
        b.room.toLowerCase().contains(q) ||
        b.notes.toLowerCase().contains(q);
    bool itemMatches(BoxItemRow i) =>
        i.name.toLowerCase().contains(q) ||
        i.notes.toLowerCase().contains(q) ||
        i.stairsNote.toLowerCase().contains(q) ||
        i.disassemblyNote.toLowerCase().contains(q) ||
        (i.doorWidthCm != null && '${i.doorWidthCm}'.contains(q));
    final hits = <MoveFindHit>[];
    for (final box in boxes) {
      final boxItems = itemsByBox[box.id] ?? const <BoxItemRow>[];
      final matching = boxItems.where(itemMatches).toList();
      if (boxMatches(box)) {
        hits.add(MoveFindHit(box: box, matchingItems: boxItems));
      } else if (matching.isNotEmpty) {
        hits.add(MoveFindHit(box: box, matchingItems: matching));
      }
    }
    return hits;
  }

  // ------------------------------------- Paket 3: Retouren-/Schadensakte

  Stream<List<MoveCaseRow>> watchCases(String moveId) {
    return (_db.select(_db.moveCases)
          ..where((t) => t.moveId.equals(moveId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Future<List<MoveCaseRow>> casesOfMove(String moveId) {
    return (_db.select(_db.moveCases)
          ..where((t) => t.moveId.equals(moveId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  Future<MoveCaseRow?> getCase(String id) {
    return (_db.select(
      _db.moveCases,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<MoveCaseRow> createCase({
    required String moveId,
    required String type,
    required String title,
    String description = '',
    int? amountCents,
    String? linkedDocumentId,
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db
        .into(_db.moveCases)
        .insert(
          MoveCasesCompanion.insert(
            id: id,
            moveId: moveId,
            type: type,
            title: title,
            description: Value(description),
            amountCents: Value(amountCents),
            linkedDocumentId: Value(linkedDocumentId),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return (await getCase(id))!;
  }

  Future<void> updateCase(MoveCaseRow moveCase) async {
    await _db
        .update(_db.moveCases)
        .replace(moveCase.copyWith(updatedAt: _now()));
  }

  Future<void> setCaseStatus(String caseId, String status) async {
    await (_db.update(_db.moveCases)..where((t) => t.id.equals(caseId))).write(
      MoveCasesCompanion(status: Value(status), updatedAt: Value(_now())),
    );
  }

  /// Verknüpft (oder löst mit null) den Kaufbeleg aus dem Tresor.
  Future<void> setCaseLinkedDocument(String caseId, String? documentId) async {
    await (_db.update(_db.moveCases)..where((t) => t.id.equals(caseId))).write(
      MoveCasesCompanion(
        linkedDocumentId: Value(documentId),
        updatedAt: Value(_now()),
      ),
    );
  }

  Future<void> deleteCase(String id) async {
    await (_db.delete(_db.moveCases)..where((t) => t.id.equals(id))).go();
  }

  Stream<List<MoveCasePhotoRow>> watchCasePhotos(String caseId) {
    return (_db.select(_db.moveCasePhotos)
          ..where((t) => t.caseId.equals(caseId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .watch();
  }

  Future<List<MoveCasePhotoRow>> casePhotosOf(String caseId) {
    return (_db.select(_db.moveCasePhotos)
          ..where((t) => t.caseId.equals(caseId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }

  /// Foto an eine Akte hängen (Import läuft wie bei DefectPhotos über
  /// MediaStore/PhotoImport in der UI; hier nur Pfad + Hash ablegen).
  Future<MoveCasePhotoRow> addCasePhoto({
    required String caseId,
    required String photoPath,
    required String photoSha256,
    String caption = '',
  }) async {
    final existing = await casePhotosOf(caseId);
    final id = _uuid.v4();
    await _db
        .into(_db.moveCasePhotos)
        .insert(
          MoveCasePhotosCompanion.insert(
            id: id,
            caseId: caseId,
            photoPath: photoPath,
            photoSha256: photoSha256,
            caption: Value(caption),
            sortOrder: Value(existing.length),
            createdAt: _now(),
          ),
        );
    return (await (_db.select(
      _db.moveCasePhotos,
    )..where((t) => t.id.equals(id))).getSingleOrNull())!;
  }

  Future<void> deleteCasePhoto(String id) async {
    await (_db.delete(_db.moveCasePhotos)..where((t) => t.id.equals(id))).go();
  }

  // ------------------------------------------- Paket 3: Kosten-Szenarien

  Stream<List<CostScenarioRow>> watchScenarios(String moveId) {
    return (_db.select(_db.costScenarios)
          ..where((t) => t.moveId.equals(moveId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch();
  }

  Future<List<CostScenarioRow>> scenariosOfMove(String moveId) {
    return (_db.select(_db.costScenarios)
          ..where((t) => t.moveId.equals(moveId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  Future<CostScenarioRow?> getScenario(String id) {
    return (_db.select(
      _db.costScenarios,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<CostScenarioRow> createScenario({
    required String moveId,
    required String name,
    String kind = 'alternative',
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db
        .into(_db.costScenarios)
        .insert(
          CostScenariosCompanion.insert(
            id: id,
            moveId: moveId,
            name: name,
            kind: Value(kind),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return (await getScenario(id))!;
  }

  Future<void> updateScenario(CostScenarioRow scenario) async {
    await _db
        .update(_db.costScenarios)
        .replace(scenario.copyWith(updatedAt: _now()));
  }

  Future<void> deleteScenario(String id) async {
    await (_db.delete(_db.costScenarios)..where((t) => t.id.equals(id))).go();
  }

  Stream<List<CostScenarioItemRow>> watchScenarioItems(String scenarioId) {
    return (_db.select(_db.costScenarioItems)
          ..where((t) => t.scenarioId.equals(scenarioId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.sortOrder),
            (t) => OrderingTerm.asc(t.createdAt),
          ]))
        .watch();
  }

  Future<List<CostScenarioItemRow>> scenarioItemsOf(String scenarioId) {
    return (_db.select(_db.costScenarioItems)
          ..where((t) => t.scenarioId.equals(scenarioId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.sortOrder),
            (t) => OrderingTerm.asc(t.createdAt),
          ]))
        .get();
  }

  Future<CostScenarioItemRow> addScenarioItem({
    required String scenarioId,
    required String label,
    required int amountCents,
  }) async {
    final existing = await scenarioItemsOf(scenarioId);
    final now = _now();
    final id = _uuid.v4();
    await _db
        .into(_db.costScenarioItems)
        .insert(
          CostScenarioItemsCompanion.insert(
            id: id,
            scenarioId: scenarioId,
            label: label,
            amountCents: amountCents,
            sortOrder: Value(existing.length),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return (await (_db.select(
      _db.costScenarioItems,
    )..where((t) => t.id.equals(id))).getSingleOrNull())!;
  }

  Future<void> updateScenarioItem(CostScenarioItemRow item) async {
    await _db
        .update(_db.costScenarioItems)
        .replace(item.copyWith(updatedAt: _now()));
  }

  Future<void> deleteScenarioItem(String id) async {
    await (_db.delete(
      _db.costScenarioItems,
    )..where((t) => t.id.equals(id))).go();
  }

  /// Summe eines Szenarios in Cent (0 ohne Positionen).
  Future<int> scenarioTotalCents(String scenarioId) async {
    final items = await scenarioItemsOf(scenarioId);
    return items.fold<int>(0, (sum, i) => sum + i.amountCents);
  }
}

/// Ein Treffer der „Wo ist X?"-Suche: der Karton als Standort plus die
/// (bei Item-Treffern gefilterten) Gegenstände darin.
class MoveFindHit {
  const MoveFindHit({required this.box, this.matchingItems = const []});

  final BoxRow box;

  /// Gegenstände des Kartons: bei einem Karton-Treffer alle, bei einem
  /// reinen Item-Treffer nur die passenden.
  final List<BoxItemRow> matchingItems;
}
