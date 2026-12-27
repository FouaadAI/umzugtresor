import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/database/daos/move_dao.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/pdf/qr_sheet_pdf.dart';
import 'package:umzugtresor/features/move/domain/packing_progress.dart';
import 'package:umzugtresor/features/move/domain/scenario_compare.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Paket 3: Statuswechsel schreibt Historie (Transaktion)', () {
    late AppDatabase db;
    late MoveDao dao;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      dao = MoveDao(db);
    });
    tearDown(() async => db.close());

    test('Karton: from/to korrekt, gleicher Status ohne Eintrag', () async {
      final move = await dao.createMove(title: 'Umzug A');
      final box = await dao.createBox(moveId: move.id, label: 'Küche');
      expect(box.status, 'packing');

      await dao.setBoxStatus(box.id, 'sealed');
      await dao.setBoxStatus(box.id, 'sealed'); // kein Wechsel → kein Eintrag
      await dao.setBoxStatus(box.id, 'transit');

      expect((await dao.getBox(box.id))!.status, 'transit');
      final history = await dao.statusHistoryFor('box', box.id);
      expect(history.length, 2);
      // Neueste zuerst.
      expect(history.first.fromStatus, 'sealed');
      expect(history.first.toStatus, 'transit');
      expect(history.first.moveId, move.id);
      expect(history.last.fromStatus, 'packing');
      expect(history.last.toStatus, 'sealed');
    });

    test('Item: from/to korrekt, moveId über den Karton gesetzt', () async {
      final move = await dao.createMove(title: 'Umzug B');
      final box = await dao.createBox(moveId: move.id);
      final item = await dao.addItem(boxId: box.id, name: 'Lampe');
      expect(item.status, 'packed');

      await dao.setItemStatus(item.id, 'damaged', note: 'Fuß gebrochen');
      await dao.setItemStatus(item.id, 'damaged'); // kein Wechsel

      expect((await dao.getItem(item.id))!.status, 'damaged');
      final history = await dao.statusHistoryFor('box_item', item.id);
      expect(history.length, 1);
      expect(history.single.fromStatus, 'packed');
      expect(history.single.toStatus, 'damaged');
      expect(history.single.moveId, move.id);
      expect(history.single.note, 'Fuß gebrochen');
    });

    test('Unbekannte IDs: kein Eintrag, kein Fehler', () async {
      await dao.setBoxStatus('gibt-es-nicht', 'sealed');
      await dao.setItemStatus('gibt-es-nicht', 'missing');
      expect(await db.select(db.statusHistory).get(), isEmpty);
    });
  });

  group('Paket 3: Wo ist X? (findInMove)', () {
    test(
      'findet Items über Zugangsnotizen und Kartons über den Raum',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);
        final dao = MoveDao(db);
        final move = await dao.createMove(title: 'Umzug C');
        final box = await dao.createBox(
          moveId: move.id,
          label: 'Schrank',
          room: 'Flur',
        );
        final item = await dao.addItem(boxId: box.id, name: 'Kleiderschrank');
        await dao.updateItem(
          item.copyWith(stairsNote: 'Enges Treppenhaus, 3. OG'),
        );

        final byAccess = await dao.findInMove(move.id, 'treppenhaus');
        expect(byAccess.length, 1);
        expect(byAccess.single.box.id, box.id);
        expect(byAccess.single.matchingItems.single.name, 'Kleiderschrank');

        final byRoom = await dao.findInMove(move.id, 'flur');
        expect(byRoom.length, 1);
        expect(byRoom.single.box.room, 'Flur');

        expect(await dao.findInMove(move.id, 'gibtsnicht'), isEmpty);
      },
    );
  });

  group('Paket 3: Packquote (Domain)', () {
    test('je Raum gepackt/gesamt und Prozent', () {
      final progress = computeRoomPackingProgress(const [
        PackingBoxInput(room: 'Küche', status: 'sealed'),
        PackingBoxInput(room: 'Küche', status: 'packing'),
        PackingBoxInput(room: 'Küche', status: 'transit'),
        PackingBoxInput(room: 'Bad', status: 'packing'),
        PackingBoxInput(room: '', status: 'unpacked'),
      ]);
      expect(progress.length, 3);
      final kueche = progress.firstWhere((r) => r.room == 'Küche');
      expect(kueche.total, 3);
      expect(kueche.packed, 2);
      expect(kueche.percent, closeTo(66.67, 0.01));
      final bad = progress.firstWhere((r) => r.room == 'Bad');
      expect(bad.packed, 0);
      expect(bad.percent, 0);
      // Leerer Raum landet als „Ohne Zielraum" am Ende.
      expect(progress.last.room, 'Ohne Zielraum');
      expect(progress.last.packed, 1);
    });

    test('leere Liste und Raum ohne Kartons: 0 %', () {
      expect(computeRoomPackingProgress(const []), isEmpty);
      const empty = RoomPackingProgress(room: 'X', total: 0, packed: 0);
      expect(empty.percent, 0);
      expect(empty.fraction, 0);
    });
  });

  group('Paket 3: Szenario-Vergleich (Domain)', () {
    test('Matching, Differenzen, nur-in-einem-Szenario, Summen', () {
      final result = compareScenarios(
        const [
          ScenarioItemInput(label: 'Transporter', amountCents: 30000),
          ScenarioItemInput(label: 'Verpackung', amountCents: 5000),
          ScenarioItemInput(label: 'Halteverbot', amountCents: 8000),
        ],
        const [
          // Groß-/Kleinschreibung + Leerzeichen matchen trotzdem.
          ScenarioItemInput(label: ' transporter ', amountCents: 35000),
          ScenarioItemInput(label: 'Verpackung', amountCents: 5000),
          ScenarioItemInput(label: 'Endreinigung', amountCents: 12000),
        ],
      );
      expect(result.rows.length, 4);
      final transporter = result.rows.firstWhere(
        (r) => r.label == 'Transporter',
      );
      expect(transporter.inBoth, isTrue);
      expect(transporter.diffCents, 5000);
      final halteverbot = result.rows.firstWhere(
        (r) => r.label == 'Halteverbot',
      );
      expect(halteverbot.onlyInA, isTrue);
      expect(halteverbot.diffCents, isNull);
      final reinigung = result.rows.firstWhere(
        (r) => r.label == 'Endreinigung',
      );
      expect(reinigung.onlyInB, isTrue);
      expect(result.totalACents, 43000);
      expect(result.totalBCents, 52000);
      expect(result.totalDiffCents, 9000);
    });

    test('Doppelte Labels in einem Szenario werden summiert', () {
      final result = compareScenarios(
        const [
          ScenarioItemInput(label: 'Kartons', amountCents: 1000),
          ScenarioItemInput(label: 'Kartons', amountCents: 500),
        ],
        const [ScenarioItemInput(label: 'Kartons', amountCents: 2000)],
      );
      expect(result.rows.length, 1);
      expect(result.rows.single.amountACents, 1500);
      expect(result.rows.single.diffCents, 500);
    });
  });

  group('Paket 3: Case-DAO (Retouren-/Schadensakte)', () {
    late AppDatabase db;
    late MoveDao dao;
    late VaultDao vaultDao;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      dao = MoveDao(db);
      vaultDao = VaultDao(db);
    });
    tearDown(() async => db.close());

    test('CRUD, Status, Foto-Zuordnung und Cascade', () async {
      final move = await dao.createMove(title: 'Umzug D');
      final created = await dao.createCase(
        moveId: move.id,
        type: 'damage',
        title: 'Regal beschädigt',
        description: 'Kratzer an der Seite',
        amountCents: 4999,
      );
      expect(created.status, 'open');
      expect(created.amountCents, 4999);

      await dao.setCaseStatus(created.id, 'in_progress');
      expect((await dao.getCase(created.id))!.status, 'in_progress');

      final photo = await dao.addCasePhoto(
        caseId: created.id,
        photoPath: 'media/photos/a.jpg',
        photoSha256: 'abc123',
        caption: 'Kratzer',
      );
      expect(photo.sortOrder, 0);
      final photo2 = await dao.addCasePhoto(
        caseId: created.id,
        photoPath: 'media/photos/b.jpg',
        photoSha256: 'def456',
      );
      expect(photo2.sortOrder, 1);
      expect((await dao.casePhotosOf(created.id)).length, 2);

      await dao.deleteCasePhoto(photo.id);
      expect((await dao.casePhotosOf(created.id)).length, 1);

      // Löschen des Vorgangs löscht seine Fotos per FK-CASCADE mit.
      await dao.deleteCase(created.id);
      expect(await dao.getCase(created.id), isNull);
      expect(await dao.casePhotosOf(created.id), isEmpty);
    });

    test('Beleg-Löschen im Tresor setzt linkedDocumentId auf NULL', () async {
      final move = await dao.createMove(title: 'Umzug E');
      final doc = await vaultDao.addDocument(title: 'Kaufbeleg Regal');
      final created = await dao.createCase(
        moveId: move.id,
        type: 'return',
        title: 'Retoure Regal',
        linkedDocumentId: doc.id,
      );
      expect(created.linkedDocumentId, doc.id);

      await vaultDao.deleteDocument(doc.id);
      final after = await dao.getCase(created.id);
      expect(after, isNotNull);
      expect(after!.linkedDocumentId, isNull);
    });

    test('Beleg nachträglich verknüpfen und lösen', () async {
      final move = await dao.createMove(title: 'Umzug F');
      final doc = await vaultDao.addDocument(title: 'Rechnung');
      final created = await dao.createCase(
        moveId: move.id,
        type: 'return',
        title: 'Retoure Lampe',
      );
      await dao.setCaseLinkedDocument(created.id, doc.id);
      expect((await dao.getCase(created.id))!.linkedDocumentId, doc.id);
      await dao.setCaseLinkedDocument(created.id, null);
      expect((await dao.getCase(created.id))!.linkedDocumentId, isNull);
    });
  });

  group('Paket 3: Szenario-DAO', () {
    test('Positionen, Summe und Cascade beim Löschen', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final dao = MoveDao(db);
      final move = await dao.createMove(title: 'Umzug G');
      final scenario = await dao.createScenario(
        moveId: move.id,
        name: 'Voranschlag Müller',
        kind: 'estimate',
      );
      await dao.addScenarioItem(
        scenarioId: scenario.id,
        label: 'Transport',
        amountCents: 10000,
      );
      await dao.addScenarioItem(
        scenarioId: scenario.id,
        label: 'Helfer',
        amountCents: 5000,
      );
      expect(await dao.scenarioTotalCents(scenario.id), 15000);

      await dao.deleteScenario(scenario.id);
      expect(await dao.scenarioItemsOf(scenario.id), isEmpty);
    });
  });

  group('Paket 3: QR-Startposition (Restbogen)', () {
    test('Positionsberechnung compact (21 Plätze): Versatz auf Seite 1', () {
      // Startposition 2: Plätze 0 und 1 bleiben frei, erstes Etikett
      // landet auf Platz 2, letztes (bei 3 Etiketten) auf Platz 4.
      expect(
        qrGridSlotLabelIndex(
          page: 0,
          slot: 0,
          perPage: 21,
          labelCount: 3,
          startPosition: 2,
        ),
        isNull,
      );
      expect(
        qrGridSlotLabelIndex(
          page: 0,
          slot: 1,
          perPage: 21,
          labelCount: 3,
          startPosition: 2,
        ),
        isNull,
      );
      expect(
        qrGridSlotLabelIndex(
          page: 0,
          slot: 2,
          perPage: 21,
          labelCount: 3,
          startPosition: 2,
        ),
        0,
      );
      expect(
        qrGridSlotLabelIndex(
          page: 0,
          slot: 4,
          perPage: 21,
          labelCount: 3,
          startPosition: 2,
        ),
        2,
      );
      expect(
        qrGridSlotLabelIndex(
          page: 0,
          slot: 5,
          perPage: 21,
          labelCount: 3,
          startPosition: 2,
        ),
        isNull,
      );
    });

    test('Startposition 0 = bisheriges Verhalten; Seitenzählung', () {
      expect(
        qrGridSlotLabelIndex(page: 0, slot: 0, perPage: 21, labelCount: 25),
        0,
      );
      expect(
        qrGridSlotLabelIndex(page: 1, slot: 0, perPage: 21, labelCount: 25),
        21,
      );
      expect(qrGridPageCount(labelCount: 21, perPage: 21), 1);
      expect(qrGridPageCount(labelCount: 22, perPage: 21), 2);
      // Restbogen über die Seitengrenze: 20 frei + 2 Etiketten = 2 Seiten.
      expect(qrGridPageCount(labelCount: 2, perPage: 21, startPosition: 20), 2);
      expect(
        qrGridSlotLabelIndex(
          page: 1,
          slot: 0,
          perPage: 21,
          labelCount: 2,
          startPosition: 20,
        ),
        1,
      );
    });

    test('PDF mit Startposition wird erzeugt; negativ wirft', () async {
      const labels = [
        QrLabelData(
          qrPayload: 'UT1:x:1',
          boxNumber: 1,
          label: 'Küche',
          targetRoom: 'Küche',
        ),
        QrLabelData(
          qrPayload: 'UT1:y:2',
          boxNumber: 2,
          label: 'Bad',
          targetRoom: 'Bad',
        ),
      ];
      final bytes = await buildQrLabelSheetPdf(
        labels,
        layout: QrSheetLayout.compact,
        startPosition: 5,
      );
      expect(bytes.length, greaterThan(100));
      expect(String.fromCharCodes(bytes.take(4)), '%PDF');
      // Listen-Layout ignoriert die Startposition, erzeugt aber ein PDF.
      final listBytes = await buildQrLabelSheetPdf(
        labels,
        layout: QrSheetLayout.list,
        startPosition: 5,
      );
      expect(String.fromCharCodes(listBytes.take(4)), '%PDF');
      await expectLater(
        buildQrLabelSheetPdf(labels, startPosition: -1),
        throwsArgumentError,
      );
    });
  });
}
