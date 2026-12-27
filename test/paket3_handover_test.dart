/// Paket 3 (Übergabe): Kautions-Safe-DAO, Wohnungs-Presets,
/// Mängel-Timeline- und Zähler-Verlauf-Domain sowie das
/// Komponenten-Hash-Siegel (Signieren → lokalisierte Abweichung).
library;

import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/database/daos/handover_dao.dart';
import 'package:umzugtresor/core/database/daos/ledger_dao.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/features/handover/application/handover_service.dart';
import 'package:umzugtresor/features/handover/domain/defect_timeline.dart';
import 'package:umzugtresor/features/handover/domain/deposit_deadline.dart';
import 'package:umzugtresor/features/handover/domain/meter_course.dart';
import 'package:umzugtresor/features/handover/domain/preset_data.dart';

void main() {
  late AppDatabase db;
  late HandoverDao dao;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    dao = HandoverDao(db);
  });
  tearDown(() async => db.close());

  Future<HandoverRow> makeHandover({String address = 'Testweg 1'}) {
    return dao.createHandover(
      type: 'move_in',
      propertyAddress: address,
      handoverDate: DateTime(2026, 1, 10),
      landlordName: 'Vermieter',
      tenantName: 'Mieter',
    );
  }

  group('Deposit-DAO (Kautions-Safe)', () {
    test('CRUD: anlegen, lesen, ändern, löschen', () async {
      final h = await makeHandover();
      final dep = await dao.createDeposit(
        handoverId: h.id,
        amountCents: 150000,
        paymentStatus: 'partial',
        paidCents: 50000,
        returnDueDate: DateTime(2026, 7, 1),
        notes: 'Quittung folgt',
      );
      expect(dep.amountCents, 150000);
      expect(dep.paymentStatus, 'partial');
      expect(dep.paidCents, 50000);
      expect(dep.returnStatus, 'open');

      final listed = await dao.depositsOf(h.id);
      expect(listed, hasLength(1));

      await dao.updateDeposit(dep.copyWith(
        returnStatus: 'returned',
        returnedCents: const Value(150000),
      ));
      final updated = await dao.getDeposit(dep.id);
      expect(updated!.returnStatus, 'returned');
      expect(updated.returnedCents, 150000);

      await dao.deleteDeposit(dep.id);
      expect(await dao.getDeposit(dep.id), isNull);
      expect(await dao.depositsOf(h.id), isEmpty);
    });

    test('Dokument-Verknüpfungen: setzen, ersetzen, einzeln lösen',
        () async {
      final h = await makeHandover();
      final dep = await dao.createDeposit(handoverId: h.id, amountCents: 90000);
      final vault = VaultDao(db);
      final docA = await vault.addDocument(title: 'Kautionsquittung');
      final docB = await vault.addDocument(title: 'Abrechnung');

      await dao.setDepositDocuments(dep.id, [docA.id, docB.id, docA.id]);
      expect(await dao.linkedDocumentIds(dep.id),
          containsAll([docA.id, docB.id]));
      expect(await dao.linkedDocumentIds(dep.id), hasLength(2));

      await dao.unlinkDepositDocument(dep.id, docA.id);
      expect(await dao.linkedDocumentIds(dep.id), [docB.id]);

      await dao.linkDepositDocument(dep.id, docA.id);
      await dao.linkDepositDocument(dep.id, docA.id); // idempotent
      expect(await dao.linkedDocumentIds(dep.id), hasLength(2));

      await dao.setDepositDocuments(dep.id, const []);
      expect(await dao.linkedDocumentIds(dep.id), isEmpty);
    });

    test('Cascade: Übergabe löschen entfernt Kaution + Verknüpfungen',
        () async {
      final h = await makeHandover();
      final dep = await dao.createDeposit(handoverId: h.id, amountCents: 1000);
      final doc = await VaultDao(db).addDocument(title: 'Beleg');
      await dao.setDepositDocuments(dep.id, [doc.id]);

      await dao.deleteHandover(h.id);
      expect(await db.select(db.deposits).get(), isEmpty);
      expect(await db.select(db.depositDocuments).get(), isEmpty);
      // Das Tresor-Dokument selbst bleibt bestehen.
      expect(await VaultDao(db).getDocument(doc.id), isNotNull);
    });

    test('Cascade: Kaution löschen entfernt nur ihre Verknüpfungen',
        () async {
      final h = await makeHandover();
      final dep = await dao.createDeposit(handoverId: h.id, amountCents: 1000);
      final doc = await VaultDao(db).addDocument(title: 'Beleg');
      await dao.setDepositDocuments(dep.id, [doc.id]);

      await dao.deleteDeposit(dep.id);
      expect(await db.select(db.depositDocuments).get(), isEmpty);
      expect(await VaultDao(db).getDocument(doc.id), isNotNull);
    });

    test('Merkposten: nächste offene Frist, zurückgezahlte zählt nicht',
        () async {
      final h = await makeHandover();
      final now = DateTime(2026, 6, 1);
      await dao.createDeposit(
        handoverId: h.id,
        amountCents: 1000,
        returnStatus: 'returned',
        returnDueDate: DateTime(2026, 6, 5),
      );
      final open = await dao.createDeposit(
        handoverId: h.id,
        amountCents: 2000,
        returnDueDate: DateTime(2026, 6, 20),
        utilitiesDueDate: DateTime(2026, 6, 10),
      );
      final deposits = await dao.depositsOf(h.id);
      final info = nextDepositDeadline(deposits, now: now);
      expect(info, isNotNull);
      expect(info!.depositId, open.id);
      expect(info.kind, 'utilities');
      expect(info.daysFromNow, 9);
      expect(depositDeadlineLabel(info), contains('Nebenkostenabrechnung'));
    });
  });

  group('Preset-DAO + JSON-Rundreise', () {
    test('Domain: Räume und Zähler überleben encode → decode', () {
      const rooms = ['Küche', 'Bad', 'Flur'];
      const meters = [
        PresetMeter(type: 'electricity', meterNumber: 'Z-9', unit: 'kWh'),
        PresetMeter(type: 'water_cold', meterNumber: '', unit: 'm³'),
      ];
      expect(decodePresetRooms(encodePresetRooms(rooms)), rooms);
      expect(decodePresetMeters(encodePresetMeters(meters)), meters);
      expect(decodePresetRooms('kein json'), isEmpty);
      expect(decodePresetMeters('{}'), isEmpty);
    });

    test('DAO CRUD + Preset aus Übergabe + Anwenden füllt vor', () async {
      final h = await makeHandover();
      // Standardräume sind vorgesät; eigenen Zähler ergänzen.
      await dao.addMeter(
        handoverId: h.id,
        type: 'electricity',
        meterNumber: 'E-1',
        currentValue: 42,
        unit: 'kWh',
      );
      final preset = await dao.createPresetFromHandover(
        handoverId: h.id,
        name: 'Preset Testweg',
      );
      expect(decodePresetRooms(preset.roomsJson), isNotEmpty);
      final presetMeters = decodePresetMeters(preset.metersJson);
      expect(presetMeters, hasLength(1));
      expect(presetMeters.single.meterNumber, 'E-1');

      final listed = await dao.presetsOf();
      expect(listed.map((p) => p.id), contains(preset.id));

      await dao.updatePreset(preset.copyWith(name: 'Umbenannt'));
      expect((await dao.getPreset(preset.id))!.name, 'Umbenannt');

      // Anwenden auf eine neue Übergabe: Räume ersetzt, Zähler angelegt.
      final target = await dao.createHandover(
        type: 'move_out',
        propertyAddress: 'Anderswo 2',
        handoverDate: DateTime(2026, 2, 1),
      );
      final roomsBefore = await dao.roomsOf(target.id);
      await dao.applyPresetToHandover(handover: target, preset: preset);
      final roomsAfter = await dao.roomsOf(target.id);
      expect(roomsAfter.map((r) => r.name),
          decodePresetRooms(preset.roomsJson));
      expect(roomsAfter.length, roomsBefore.length); // gleiche Quelle
      final metersAfter = await dao.metersOf(target.id);
      expect(metersAfter, hasLength(1));
      expect(metersAfter.single.meterNumber, 'E-1');

      await dao.deletePreset(preset.id);
      expect(await dao.getPreset(preset.id), isNull);
    });
  });

  group('Mängel-Timeline (Domain)', () {
    TimelineHandoverInput handover(
      String id,
      String type,
      int date,
      String roomCondition,
      List<TimelineDefectInput> defects,
    ) {
      return TimelineHandoverInput(
        handoverId: id,
        type: type,
        handoverDateMillis: date,
        rooms: [
          TimelineRoomInput(
            roomId: 'room-$id',
            name: 'Küche',
            condition: roomCondition,
            defects: defects,
          ),
        ],
      );
    }

    test('Gruppierung über Einzug/Auszug, chronologisch, Foto-Zeitpunkte',
        () {
      const tIn = 1000;
      const tOut = 3000;
      final timeline = buildDefectTimeline([
        // Bewusst umgekehrte Reihenfolge: Sortierung ist Teil der Logik.
        handover('out', 'move_out', tOut, 'defect', [
          const TimelineDefectInput(
            defectId: 'd2',
            title: 'Kratzer am Boden',
            severity: 'major',
            photos: [TimelinePhotoInput(sha256: 'bbb', capturedAtMillis: 3100)],
          ),
          const TimelineDefectInput(defectId: 'd3', title: 'Fleck an Wand'),
        ]),
        handover('in', 'move_in', tIn, 'ok', [
          const TimelineDefectInput(
            defectId: 'd1',
            title: ' kratzer am boden ',
            photos: [TimelinePhotoInput(sha256: 'aaa', capturedAtMillis: 1100)],
          ),
        ]),
      ]);

      expect(timeline.entries, hasLength(2));
      final scratch = timeline.entries.first;
      expect(scratch.title.toLowerCase(), contains('kratzer'));
      expect(scratch.occurrences, hasLength(2));
      expect(scratch.occurrences.first.handoverId, 'in');
      expect(scratch.occurrences.last.handoverId, 'out');
      expect(scratch.occurrences.first.photos.single.sha256, 'aaa');
      expect(scratch.occurrences.first.photos.single.capturedAtMillis, 1100);

      // Raumzustand: ok (erstmals) → defect.
      expect(timeline.conditionChanges, hasLength(2));
      expect(timeline.conditionChanges.first.fromCondition, isNull);
      expect(timeline.conditionChanges.first.toCondition, 'ok');
      expect(timeline.conditionChanges.last.fromCondition, 'ok');
      expect(timeline.conditionChanges.last.toCondition, 'defect');
    });

    test('Leere Eingabe ergibt leere Timeline', () {
      final timeline = buildDefectTimeline(const []);
      expect(timeline.entries, isEmpty);
      expect(timeline.conditionChanges, isEmpty);
    });
  });

  group('Zähler-Verlauf (Domain)', () {
    MeterPointInput point(String id, int date, double value,
            {String type = 'electricity', String number = 'Z-1'}) =>
        MeterPointInput(
          meterId: id,
          handoverId: 'h-$id',
          dateMillis: date,
          type: type,
          meterNumber: number,
          unit: 'kWh',
          currentValue: value,
        );

    test('Gruppierung, Sortierung, Differenzen, Normierung', () {
      final courses = buildMeterCourses([
        point('m3', 3000, 1600),
        point('m1', 1000, 1000),
        point('m2', 2000, 1250),
        point('w1', 1000, 50, type: 'water_cold', number: 'W-1'),
      ]);
      expect(courses, hasLength(2));
      final electricity =
          courses.firstWhere((c) => c.type == 'electricity');
      expect(electricity.points.map((p) => p.value), [1000, 1250, 1600]);
      expect(electricity.points[0].deltaFromPrevious, isNull);
      expect(electricity.points[1].deltaFromPrevious, 250);
      expect(electricity.points[2].deltaFromPrevious, 350);
      expect(electricity.totalDelta, 600);
      expect(electricity.minValue, 1000);
      expect(electricity.maxValue, 1600);
      expect(electricity.points.map((p) => p.normalized),
          [0.0, closeTo(250 / 600, 1e-9), 1.0]);
    });

    test('Einzelpunkt: Normierung Mitte, keine Differenz', () {
      final courses = buildMeterCourses([point('m1', 1000, 77)]);
      expect(courses.single.points.single.normalized, 0.5);
      expect(courses.single.points.single.deltaFromPrevious, isNull);
      expect(courses.single.totalDelta, isNull);
    });

    test('Gleicher Typ, andere Nummer = eigener Verlauf', () {
      final courses = buildMeterCourses([
        point('a', 1000, 10, number: 'Z-1'),
        point('b', 1000, 20, number: 'Z-2'),
      ]);
      expect(courses, hasLength(2));
    });
  });

  group('Komponenten-Hash-Siegel', () {
    late Directory tempDir;
    late HandoverService service;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('paket3_seal');
      service = HandoverService(
        dao: dao,
        ledgerDao: LedgerDao(db),
        mediaStore: MediaStore(tempDir),
      );
    });
    tearDown(() async {
      if (await tempDir.exists()) await tempDir.delete(recursive: true);
    });

    Future<({HandoverRow signed, HandoverDefectRow defect})> signFixture() async {
      final h = await makeHandover();
      final rooms = await dao.roomsOf(h.id);
      final defect = await dao.addDefect(
        roomId: rooms.first.id,
        title: 'Kratzer',
        description: 'Am Türrahmen',
      );
      await dao.addMeter(
        handoverId: h.id,
        type: 'electricity',
        meterNumber: 'Z-1',
        currentValue: 100,
      );
      await dao.addKey(handoverId: h.id, keyType: 'Wohnung', quantity: 2);
      final signed = await service.sign(
        handover: h,
        tenantSignatureSvg: '<svg xmlns="http://www.w3.org/2000/svg"/>',
        landlordSignatureSvg: '<svg xmlns="http://www.w3.org/2000/svg"/>',
      );
      return (signed: signed, defect: defect);
    }

    test('Signieren speichert Komponenten-Hashes aller Komponenten',
        () async {
      final fixture = await signFixture();
      final hashes = await dao.componentHashesOf(fixture.signed.id);
      final keys = hashes.map((r) => r.componentKey).toSet();
      expect(keys, contains('header'));
      expect(keys, contains('keys'));
      expect(keys, contains('signatures'));
      expect(keys.any((k) => k.startsWith('room:')), isTrue);
      expect(keys, contains('defect:${fixture.defect.id}'));
      expect(keys.any((k) => k.startsWith('meter:')), isTrue);
      for (final row in hashes) {
        expect(row.hashHex, hasLength(64));
      }
      final result = await service.verifyDetailed(fixture.signed);
      expect(result.hasComponentHashes, isTrue);
      expect(result.matches, isTrue);
      expect(result.deviatingComponents, isEmpty);
    });

    test('Mangel-Änderung meldet genau die Mangel-Komponente', () async {
      final fixture = await signFixture();
      // Manipulation direkt an der DB (DAO ist für Signierte gesperrt).
      final defect = fixture.defect;
      await db.update(db.handoverDefects).replace(
            defect.copyWith(title: 'Manipulierter Titel'),
          );
      final result = await service.verifyDetailed(fixture.signed);
      expect(result.chain.matches, isFalse);
      expect(result.matches, isFalse);
      expect(
        result.deviatingComponents.map((c) => c.componentKey),
        ['defect:${defect.id}'],
      );
      final component = result.deviatingComponents.single;
      expect(component.targetId, defect.id);
      expect(component.roomId, isNotNull);
      expect(component.label, contains('Manipulierter Titel'));
    });

    test('Altbestand ohne Komponenten-Hashes: nur Gesamtergebnis',
        () async {
      final fixture = await signFixture();
      // Altbestand simulieren: Komponenten-Hashes entfernen.
      await (db.delete(db.handoverComponentHashes)
            ..where((t) => t.handoverId.equals(fixture.signed.id)))
          .go();
      final okResult = await service.verifyDetailed(fixture.signed);
      expect(okResult.hasComponentHashes, isFalse);
      expect(okResult.matches, isTrue);
      expect(okResult.deviatingComponents, isEmpty);

      // Auch bei Abweichung bleibt es beim Gesamtergebnis.
      await db.update(db.handoverDefects).replace(
            fixture.defect.copyWith(description: 'Geändert'),
          );
      final badResult = await service.verifyDetailed(fixture.signed);
      expect(badResult.hasComponentHashes, isFalse);
      expect(badResult.chain.matches, isFalse);
      expect(badResult.deviatingComponents, isEmpty);
    });
  });
}
