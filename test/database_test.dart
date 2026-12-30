import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:umzugtresor/core/database/daos/handover_dao.dart';
import 'package:umzugtresor/core/database/daos/move_dao.dart';
import 'package:umzugtresor/core/database/daos/search_dao.dart';
import 'package:umzugtresor/core/database/daos/signature_dao.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';

void main() {
  late AppDatabase db;
  late MoveDao moveDao;
  late HandoverDao handoverDao;
  late VaultDao vaultDao;
  late SearchDao searchDao;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    moveDao = MoveDao(db);
    handoverDao = HandoverDao(db);
    vaultDao = VaultDao(db);
    searchDao = SearchDao(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('Schema wird vollständig erstellt (alle Tabellen vorhanden)', () async {
    final rows = await db
        .customSelect(
            "SELECT name FROM sqlite_master WHERE type='table' ORDER BY name")
        .get();
    final names = rows.map((r) => r.read<String>('name')).toSet();
    for (final expected in [
      'moves',
      'boxes',
      'box_items',
      'checklist_items',
      'handovers',
      'handover_rooms',
      'handover_defects',
      'defect_photos',
      'meter_readings',
      'keys_inventory',
      'ledger_entries',
      'vault_documents',
      'external_documents',
      'external_document_versions',
      'subscriptions',
      'saved_signatures',
      'template_documents',
      'custom_reminders',
      'emergency_cards',
      'app_settings',
    ]) {
      expect(names, contains(expected), reason: 'Tabelle $expected fehlt');
    }
    expect(db.schemaVersion, 6);
    // Globaler UNIQUE-Index auf boxes.qr_payload muss existieren (§6.2).
    final indexes = await db
        .customSelect(
            "SELECT name, sql FROM sqlite_master WHERE type='index' AND tbl_name='boxes'")
        .get();
    final qrIndex = indexes.where(
        (r) => (r.readNullable<String>('sql') ?? '').contains('qr_payload'));
    expect(qrIndex, isNotEmpty,
        reason: 'UNIQUE-Index auf boxes.qr_payload fehlt');
    expect(qrIndex.first.readNullable<String>('sql'), contains('UNIQUE'));
  });

  test('Umzug anlegen seedet die deutsche Standard-Checkliste', () async {
    final move = await moveDao.createMove(
      title: 'Umzug Berlin',
      targetDate: DateTime(2026, 6, 1),
    );
    final items = await moveDao.watchChecklist(move.id).first;
    expect(items.length, greaterThanOrEqualTo(15));
    final titles = items.map((i) => i.title).join(' ');
    expect(titles, contains('Ummeldung'));
    expect(titles, contains('Nachsendeauftrag'));
    expect(titles, contains('Rundfunkbeitrag'));
  });

  test('Kartonnummern steigen und werden nicht wiederverwendet', () async {
    final move = await moveDao.createMove(title: 'M');
    final b1 = await moveDao.createBox(moveId: move.id, label: 'Küche');
    final b2 = await moveDao.createBox(moveId: move.id, label: 'Bad');
    expect(b1.boxNumber, 1);
    expect(b2.boxNumber, 2);
    expect(b2.qrPayload, 'UT1:${b2.id}:2');
    await moveDao.deleteBox(b2.id);
    final b3 = await moveDao.createBox(moveId: move.id, label: 'Flur');
    expect(b3.boxNumber, 3);
  });

  test('Cascade: Umzug löschen entfernt Kartons und Checkliste', () async {
    final move = await moveDao.createMove(title: 'M');
    await moveDao.createBox(moveId: move.id, label: 'Küche');
    await moveDao.deleteMove(move.id);
    final boxes = await db.select(db.boxes).get();
    final items = await db.select(db.checklistItems).get();
    expect(boxes, isEmpty);
    expect(items, isEmpty);
  });

  test('Übergabe: Standardräume, Sperre nach Signatur, neue Version',
      () async {
    final h = await handoverDao.createHandover(
      type: 'move_in',
      propertyAddress: 'Musterstraße 1',
      handoverDate: DateTime(2026, 5, 1),
    );
    final rooms = await handoverDao.watchRooms(h.id).first;
    expect(rooms.length, greaterThanOrEqualTo(8));

    await handoverDao.markSigned(
      handover: h,
      tenantSigPath: 'media/sig-t.svg',
      landlordSigPath: 'media/sig-l.svg',
      tenantSigSha256: 'aa11',
      landlordSigSha256: 'bb22',
      prevHashHex: '00',
      chainHashHex: 'ab12',
      signedAtMillis: DateTime(2026, 5, 1).millisecondsSinceEpoch,
    );
    final signed = await handoverDao.getHandover(h.id);
    expect(signed?.chainHash, 'ab12');
    // Signatur-Hashes sind als eigene Spalten eingefroren (§9.2).
    expect(signed?.tenantSigSha256, 'aa11');
    expect(signed?.landlordSigSha256, 'bb22');

    // Gesperrt: Räume dürfen nicht mehr geändert werden.
    expect(
      () => handoverDao.addRoom(handover: signed!, name: 'Extra'),
      throwsStateError,
    );

    final v2 = await handoverDao.createNewVersion(signed!);
    expect(v2.supersedesHandoverId, h.id);
    expect(v2.prevHash, 'ab12');
    final v2Rooms = await handoverDao.watchRooms(v2.id).first;
    expect(v2Rooms.length, rooms.length);
  });

  test('FTS5-Suche findet Umlaute/diakritik-insensitiv', () async {
    final doc = await vaultDao.addDocument(title: 'Küchenmaschine Anleitung');
    await searchDao.indexEntity(
      entityType: 'document',
      entityId: doc.id,
      title: doc.title,
      body: 'Gerät für die Küche',
    );
    final hits = await searchDao.search('Kuchenmaschine');
    expect(hits.any((h) => h.entityId == doc.id), isTrue,
        reason: 'FTS5 unicode61 remove_diacritics sollte ü~u matchen; '
            'falls nicht, greift der LIKE-Fallback ggf. nicht');
  });

  test('Suche über LIKE-Fallback findet Dokumente nach Titel', () async {
    final doc = await vaultDao.addDocument(title: 'Mietvertrag 2026');
    await searchDao.indexEntity(
      entityType: 'document',
      entityId: doc.id,
      title: doc.title,
    );
    final hits = await searchDao.search('Mietvertrag');
    expect(hits.any((h) => h.entityId == doc.id), isTrue);
  });

  test('QR-Payload: global eindeutig und ohne Umzugsauswahl findbar',
      () async {
    final moveA = await moveDao.createMove(title: 'A');
    final moveB = await moveDao.createMove(title: 'B');
    final box = await moveDao.createBox(moveId: moveA.id, label: 'Küche');

    // Globaler Lookup per Payload (Scanner-Pfad, §6.2) — findet den
    // Karton unabhängig davon, welcher Umzug gerade geöffnet ist.
    final found = await moveDao.getBoxByQrPayload(box.qrPayload);
    expect(found?.id, box.id);
    expect(found?.moveId, moveA.id);

    // Derselbe Payload in einem anderen Umzug verletzt den UNIQUE-Index.
    await expectLater(
      db.into(db.boxes).insert(BoxesCompanion.insert(
            id: 'dup-box',
            moveId: moveB.id,
            boxNumber: 99,
            qrPayload: box.qrPayload,
            createdAt: 1,
            updatedAt: 1,
          )),
      throwsA(anything),
    );
  });

  test('supersedes_handover_id: FK setzt NULL beim Löschen des Vorgängers',
      () async {
    final h = await handoverDao.createHandover(
      type: 'move_in',
      propertyAddress: 'Musterstraße 2',
      handoverDate: DateTime(2026, 5, 2),
    );
    await handoverDao.markSigned(
      handover: h,
      prevHashHex: '00',
      chainHashHex: 'cd34',
      signedAtMillis: DateTime(2026, 5, 2).millisecondsSinceEpoch,
    );
    final signed = await handoverDao.getHandover(h.id);
    final v2 = await handoverDao.createNewVersion(signed!);
    expect(v2.supersedesHandoverId, h.id);

    await handoverDao.deleteHandover(h.id);
    final after = await handoverDao.getHandover(v2.id);
    expect(after, isNotNull);
    expect(after!.supersedesHandoverId, isNull,
        reason: 'ON DELETE SET NULL muss den Verweis leeren');
  });

  test('Dokument-Status: gekündigt setzt cancelled_at und erinnert nicht',
      () async {
    final doc = await vaultDao.addDocument(
      title: 'Stromvertrag',
      category: 'contract',
      contractEndDate: DateTime(2027, 1, 31),
      reminderEnabled: true,
    );
    expect(doc.status, 'active');
    expect(doc.cancelledAt, isNull);
    var withReminders = await vaultDao.documentsWithReminders();
    expect(withReminders.any((d) => d.id == doc.id), isTrue);

    await vaultDao.cancelDocument(doc.id);
    final cancelled = await vaultDao.getDocument(doc.id);
    expect(cancelled?.status, 'cancelled');
    expect(cancelled?.cancelledAt, isNotNull);
    withReminders = await vaultDao.documentsWithReminders();
    expect(withReminders.any((d) => d.id == doc.id), isFalse,
        reason: 'Gekündigte Verträge dürfen keine Erinnerungen auslösen');
  });

  test('Gespeicherte Signaturen: anlegen, lesen, löschen (v3)', () async {
    final dao = SignatureDao(db);
    final sig = await dao.addSignature(
      name: 'F. Beispiel',
      svgPath: 'media/sig1.svg',
      pngPath: 'media/sig1.png',
      sha256: 'abcd1234',
    );
    expect(sig.name, 'F. Beispiel');
    final all = await dao.allSignatures();
    expect(all.length, 1);
    expect(all.first.sha256, 'abcd1234');
    await dao.deleteSignature(sig.id);
    expect(await dao.allSignatures(), isEmpty);
  });

  test('template_documents: FK leert sich beim Löschen des Dokuments',
      () async {
    final doc = await vaultDao.addDocument(title: 'Vorlagen-PDF');
    await db.customStatement(
      'INSERT INTO template_documents '
      '(id, template_id, design_id, title, data_json, vault_document_id, '
      'created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
      ['t1', 'cv', 'klassisch', 'Lebenslauf', '{}', doc.id, 1, 1],
    );
    await vaultDao.deleteDocument(doc.id);
    final rows = await db.select(db.templateDocuments).get();
    expect(rows.length, 1);
    expect(rows.first.vaultDocumentId, isNull,
        reason: 'ON DELETE SET NULL muss den Verweis leeren');
  });

  test('Migration v1 -> v2 erhält Daten und ergänzt Spalten/Index/FK',
      () async {
    final dir = await Directory.systemTemp.createTemp('ut_migration_v1_');
    addTearDown(() async {
      if (await dir.exists()) await dir.delete(recursive: true);
    });
    final file = File(p.join(dir.path, 'v1.db'));
    // Das Setup läuft vor den Drift-Migrationen und legt eine echte
    // v1-Datenbank an (Schema wie in Version 1 ausgeliefert).
    final legacyDb = AppDatabase(
      NativeDatabase(file, setup: _createV1Fixture),
    );
    final legacyHandoverDao = HandoverDao(legacyDb);
    final legacyVaultDao = VaultDao(legacyDb);

    // Umbenannte Spalte übernimmt den Wert aus previous_version_id.
    final migrated = await legacyHandoverDao.getHandover('h2');
    expect(migrated, isNotNull);
    expect(migrated!.supersedesHandoverId, 'h1');
    expect(migrated.tenantSigSha256, isNull);
    expect(migrated.landlordSigSha256, isNull);

    // Neue Tresor-Spalten: Default greift im Altbestand.
    final doc = await legacyVaultDao.getDocument('d1');
    expect(doc?.status, 'active');
    expect(doc?.cancelledAt, isNull);

    // UNIQUE-Index auf qr_payload existiert auch nach der Migration.
    final indexes = await legacyDb
        .customSelect("SELECT sql FROM sqlite_master WHERE type='index' "
            "AND tbl_name='boxes' AND sql LIKE '%qr_payload%'")
        .get();
    expect(indexes, isNotEmpty);

    // Der FK (ON DELETE SET NULL) existiert auch im migrierten Bestand
    // (Tabellen-Rebuild in der Migration), nicht nur bei Neuinstallation.
    await legacyHandoverDao.deleteHandover('h1');
    final after = await legacyHandoverDao.getHandover('h2');
    expect(after, isNotNull);
    expect(after!.supersedesHandoverId, isNull);

    await legacyDb.close();
  });

  test('Migration v2 -> v3 erhält Daten, Defaults und neue Tabellen',
      () async {
    final dir = await Directory.systemTemp.createTemp('ut_migration_v2_');
    addTearDown(() async {
      if (await dir.exists()) await dir.delete(recursive: true);
    });
    final file = File(p.join(dir.path, 'v2.db'));
    final migratedDb = AppDatabase(
      NativeDatabase(file, setup: _createV2Fixture),
    );
    addTearDown(() async => migratedDb.close());

    // Datenerhalt + neue Spalten-Defaults (§6.4).
    final migratedVaultDao = VaultDao(migratedDb);
    final doc = await migratedVaultDao.getDocument('d1');
    expect(doc, isNotNull);
    expect(doc!.title, 'Bestandsvertrag');
    expect(doc.noticePeriodUnit, 'days');

    final subs = await migratedDb.select(migratedDb.subscriptions).get();
    expect(subs.length, 1);
    expect(subs.first.title, 'Fitnessstudio');
    expect(subs.first.noticePeriodUnit, 'days');

    final defects = await migratedDb.select(migratedDb.handoverDefects).get();
    expect(defects.length, 1);
    expect(defects.first.title, 'Kratzer Parkett');
    expect(defects.first.repairCostCents, isNull);

    // Neue Tabellen existieren und sind leer.
    final tables = await migratedDb
        .customSelect(
            "SELECT name FROM sqlite_master WHERE type='table'")
        .get();
    final names = tables.map((r) => r.read<String>('name')).toSet();
    expect(names, contains('saved_signatures'));
    expect(names, contains('template_documents'));
    expect(await migratedDb.select(migratedDb.savedSignatures).get(),
        isEmpty);
    expect(await migratedDb.select(migratedDb.templateDocuments).get(),
        isEmpty);
    // Die Migration läuft weiter bis zur aktuellen Version (v5).
    expect(names, contains('custom_reminders'));
    expect(migratedDb.schemaVersion, 6);
  });

  test('Migration v3 -> v4 erhält Daten und legt custom_reminders an',
      () async {
    final dir = await Directory.systemTemp.createTemp('ut_migration_v3_');
    addTearDown(() async {
      if (await dir.exists()) await dir.delete(recursive: true);
    });
    final file = File(p.join(dir.path, 'v3.db'));
    final migratedDb = AppDatabase(
      NativeDatabase(file, setup: _createV3Fixture),
    );
    addTearDown(() async => migratedDb.close());

    // Datenerhalt (§6.4).
    final migratedVaultDao = VaultDao(migratedDb);
    final doc = await migratedVaultDao.getDocument('d1');
    expect(doc, isNotNull);
    expect(doc!.title, 'Bestandsvertrag');
    expect(doc.noticePeriodUnit, 'months');

    final subs = await migratedDb.select(migratedDb.subscriptions).get();
    expect(subs.length, 1);
    expect(subs.first.title, 'Fitnessstudio');

    // Neue Tabelle existiert, ist leer und sofort nutzbar.
    final tables = await migratedDb
        .customSelect("SELECT name FROM sqlite_master WHERE type='table'")
        .get();
    final names = tables.map((r) => r.read<String>('name')).toSet();
    expect(names, contains('custom_reminders'));
    expect(
        await migratedVaultDao.customRemindersFor('document', 'd1'), isEmpty);
    final entry = await migratedVaultDao.addCustomReminder(
      entityType: 'document',
      entityId: 'd1',
      offsetValue: 3,
      offsetUnit: 'months',
      anchor: 'notice_deadline',
    );
    expect(entry.offsetValue, 3);
    final entries =
        await migratedVaultDao.customRemindersFor('document', 'd1');
    expect(entries.length, 1);
    expect(entries.first.anchor, 'notice_deadline');
    expect(migratedDb.schemaVersion, 6);
  });
}

/// Legt das v1-Schema (Stand vor den Spec-Patches) inkl. Fixture-Daten
/// an und setzt user_version = 1, damit Drift beim Öffnen auf v2
/// migriert. Läuft als NativeDatabase-Setup vor den Migrationen.
void _createV1Fixture(dynamic rawDb) {
  final db = rawDb as dynamic;
  // box_items existierte in v1 bereits (Kern-Tabelle); die v5-Migration
  // ergänzt dort Spalten, daher muss die Fixture sie enthalten.
  db.execute('''
CREATE TABLE box_items (
  id TEXT NOT NULL PRIMARY KEY,
  box_id TEXT NOT NULL,
  name TEXT NOT NULL,
  quantity INTEGER NOT NULL DEFAULT 1,
  estimated_value_cents INTEGER NULL,
  photo_path TEXT NULL,
  notes TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  // moves wird nur als FK-Ziel von handovers.move_id gebraucht.
  db.execute('''
CREATE TABLE moves (
  id TEXT NOT NULL PRIMARY KEY,
  title TEXT NOT NULL DEFAULT '',
  target_date INTEGER NULL,
  from_address TEXT NOT NULL DEFAULT '',
  to_address TEXT NOT NULL DEFAULT '',
  notes TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE handovers (
  id TEXT NOT NULL PRIMARY KEY,
  move_id TEXT NULL,
  type TEXT NOT NULL,
  property_address TEXT NOT NULL DEFAULT '',
  handover_date INTEGER NOT NULL,
  landlord_name TEXT NOT NULL DEFAULT '',
  tenant_name TEXT NOT NULL DEFAULT '',
  tenant_sig_path TEXT NULL,
  landlord_sig_path TEXT NULL,
  signed_at INTEGER NULL,
  prev_hash TEXT NULL,
  chain_hash TEXT NULL,
  previous_version_id TEXT NULL,
  notes TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE boxes (
  id TEXT NOT NULL PRIMARY KEY,
  move_id TEXT NOT NULL,
  box_number INTEGER NOT NULL,
  label TEXT NOT NULL DEFAULT '',
  room TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL DEFAULT 'packing',
  qr_payload TEXT NOT NULL,
  notes TEXT NOT NULL DEFAULT '',
  label_printed_at INTEGER NULL,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  // handover_rooms/handover_defects und subscriptions existierten in
  // v1 bereits (die v3-Migration ergänzt dort nur Spalten).
  db.execute('''
CREATE TABLE handover_rooms (
  id TEXT NOT NULL PRIMARY KEY,
  handover_id TEXT NOT NULL,
  name TEXT NOT NULL,
  condition TEXT NOT NULL DEFAULT 'uninspected',
  notes TEXT NOT NULL DEFAULT '',
  sort_order INTEGER NOT NULL DEFAULT 0,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE handover_defects (
  id TEXT NOT NULL PRIMARY KEY,
  room_id TEXT NOT NULL,
  title TEXT NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  severity TEXT NOT NULL DEFAULT 'minor',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE subscriptions (
  id TEXT NOT NULL PRIMARY KEY,
  provider TEXT NOT NULL DEFAULT '',
  title TEXT NOT NULL,
  amount_cents INTEGER NOT NULL,
  billing_cycle TEXT NOT NULL DEFAULT 'monthly',
  next_renewal_date INTEGER NULL,
  notice_period_days INTEGER NULL,
  linked_document_id TEXT NULL,
  is_cancelled INTEGER NOT NULL DEFAULT 0,
  cancelled_at INTEGER NULL,
  notes TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE vault_documents (
  id TEXT NOT NULL PRIMARY KEY,
  title TEXT NOT NULL,
  category TEXT NOT NULL DEFAULT 'other',
  file_path TEXT NULL,
  file_sha256 TEXT NULL,
  mime_type TEXT NOT NULL DEFAULT '',
  file_size_bytes INTEGER NOT NULL DEFAULT 0,
  is_encrypted INTEGER NOT NULL DEFAULT 0,
  ocr_text TEXT NULL,
  contract_end_date INTEGER NULL,
  notice_period_days INTEGER NULL,
  reminder_enabled INTEGER NOT NULL DEFAULT 0,
  notes TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute(
      'INSERT INTO handovers (id, type, handover_date, previous_version_id, created_at, updated_at) '
      "VALUES ('h1', 'move_in', 1700000000000, NULL, 1, 1)");
  db.execute(
      'INSERT INTO handovers (id, type, handover_date, previous_version_id, created_at, updated_at) '
      "VALUES ('h2', 'move_in', 1700000100000, 'h1', 2, 2)");
  db.execute(
      'INSERT INTO boxes (id, move_id, box_number, qr_payload, created_at, updated_at) '
      "VALUES ('b1', 'm1', 1, 'UT1:b1:1', 1, 1)");
  db.execute(
      'INSERT INTO vault_documents (id, title, created_at, updated_at) '
      "VALUES ('d1', 'Altvertrag', 1, 1)");
  db.execute('PRAGMA user_version = 1');
}

/// Legt das v2-Schema (Stand nach den Spec-Patches, vor der Erweiterung
/// v1.2) inkl. Fixture-Daten an und setzt user_version = 2, damit Drift
/// beim Öffnen auf v3 migriert. Läuft als NativeDatabase-Setup vor den
/// Migrationen.
void _createV2Fixture(dynamic rawDb) {
  final db = rawDb as dynamic;
  // boxes/box_items existierten in v2 bereits (Kern-Tabellen); die
  // v5-Migration ergänzt dort Spalten, daher enthält die Fixture sie.
  db.execute('''
CREATE TABLE boxes (
  id TEXT NOT NULL PRIMARY KEY,
  move_id TEXT NOT NULL,
  box_number INTEGER NOT NULL,
  label TEXT NOT NULL DEFAULT '',
  room TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL DEFAULT 'packing',
  qr_payload TEXT NOT NULL,
  notes TEXT NOT NULL DEFAULT '',
  label_printed_at INTEGER NULL,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE box_items (
  id TEXT NOT NULL PRIMARY KEY,
  box_id TEXT NOT NULL,
  name TEXT NOT NULL,
  quantity INTEGER NOT NULL DEFAULT 1,
  estimated_value_cents INTEGER NULL,
  photo_path TEXT NULL,
  notes TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE handovers (
  id TEXT NOT NULL PRIMARY KEY,
  move_id TEXT NULL,
  type TEXT NOT NULL,
  property_address TEXT NOT NULL DEFAULT '',
  handover_date INTEGER NOT NULL,
  landlord_name TEXT NOT NULL DEFAULT '',
  tenant_name TEXT NOT NULL DEFAULT '',
  tenant_sig_path TEXT NULL,
  landlord_sig_path TEXT NULL,
  tenant_sig_sha256 TEXT NULL,
  landlord_sig_sha256 TEXT NULL,
  signed_at INTEGER NULL,
  prev_hash TEXT NULL,
  chain_hash TEXT NULL,
  supersedes_handover_id TEXT NULL,
  notes TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE handover_rooms (
  id TEXT NOT NULL PRIMARY KEY,
  handover_id TEXT NOT NULL,
  name TEXT NOT NULL,
  condition TEXT NOT NULL DEFAULT 'uninspected',
  notes TEXT NOT NULL DEFAULT '',
  sort_order INTEGER NOT NULL DEFAULT 0,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE handover_defects (
  id TEXT NOT NULL PRIMARY KEY,
  room_id TEXT NOT NULL,
  title TEXT NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  severity TEXT NOT NULL DEFAULT 'minor',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE vault_documents (
  id TEXT NOT NULL PRIMARY KEY,
  title TEXT NOT NULL,
  category TEXT NOT NULL DEFAULT 'other',
  file_path TEXT NULL,
  file_sha256 TEXT NULL,
  mime_type TEXT NOT NULL DEFAULT '',
  file_size_bytes INTEGER NOT NULL DEFAULT 0,
  is_encrypted INTEGER NOT NULL DEFAULT 0,
  ocr_text TEXT NULL,
  status TEXT NOT NULL DEFAULT 'active',
  cancelled_at INTEGER NULL,
  contract_end_date INTEGER NULL,
  notice_period_days INTEGER NULL,
  reminder_enabled INTEGER NOT NULL DEFAULT 0,
  notes TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE subscriptions (
  id TEXT NOT NULL PRIMARY KEY,
  provider TEXT NOT NULL DEFAULT '',
  title TEXT NOT NULL,
  amount_cents INTEGER NOT NULL,
  billing_cycle TEXT NOT NULL DEFAULT 'monthly',
  next_renewal_date INTEGER NULL,
  notice_period_days INTEGER NULL,
  linked_document_id TEXT NULL,
  is_cancelled INTEGER NOT NULL DEFAULT 0,
  cancelled_at INTEGER NULL,
  notes TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute(
      'INSERT INTO handovers (id, type, handover_date, created_at, updated_at) '
      "VALUES ('h1', 'move_in', 1700000000000, 1, 1)");
  db.execute(
      'INSERT INTO handover_rooms (id, handover_id, name, created_at, updated_at) '
      "VALUES ('r1', 'h1', 'Wohnzimmer', 1, 1)");
  db.execute(
      'INSERT INTO handover_defects (id, room_id, title, created_at, updated_at) '
      "VALUES ('m1', 'r1', 'Kratzer Parkett', 1, 1)");
  db.execute(
      'INSERT INTO vault_documents (id, title, created_at, updated_at) '
      "VALUES ('d1', 'Bestandsvertrag', 1, 1)");
  db.execute(
      'INSERT INTO subscriptions (id, title, amount_cents, created_at, updated_at) '
      "VALUES ('s1', 'Fitnessstudio', 1999, 1, 1)");
  db.execute('PRAGMA user_version = 2');
}

/// Legt das v3-Schema (Stand der Erweiterung v1.2) inkl. Fixture-Daten
/// an und setzt user_version = 3, damit Drift beim Öffnen auf v4
/// migriert. Läuft als NativeDatabase-Setup vor den Migrationen.
void _createV3Fixture(dynamic rawDb) {
  final db = rawDb as dynamic;
  // boxes/box_items existierten in v3 bereits (Kern-Tabellen); die
  // v5-Migration ergänzt dort Spalten, daher enthält die Fixture sie.
  db.execute('''
CREATE TABLE boxes (
  id TEXT NOT NULL PRIMARY KEY,
  move_id TEXT NOT NULL,
  box_number INTEGER NOT NULL,
  label TEXT NOT NULL DEFAULT '',
  room TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL DEFAULT 'packing',
  qr_payload TEXT NOT NULL,
  notes TEXT NOT NULL DEFAULT '',
  label_printed_at INTEGER NULL,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE box_items (
  id TEXT NOT NULL PRIMARY KEY,
  box_id TEXT NOT NULL,
  name TEXT NOT NULL,
  quantity INTEGER NOT NULL DEFAULT 1,
  estimated_value_cents INTEGER NULL,
  photo_path TEXT NULL,
  notes TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE vault_documents (
  id TEXT NOT NULL PRIMARY KEY,
  title TEXT NOT NULL,
  category TEXT NOT NULL DEFAULT 'other',
  file_path TEXT NULL,
  file_sha256 TEXT NULL,
  mime_type TEXT NOT NULL DEFAULT '',
  file_size_bytes INTEGER NOT NULL DEFAULT 0,
  is_encrypted INTEGER NOT NULL DEFAULT 0,
  ocr_text TEXT NULL,
  status TEXT NOT NULL DEFAULT 'active',
  cancelled_at INTEGER NULL,
  contract_end_date INTEGER NULL,
  notice_period_days INTEGER NULL,
  notice_period_unit TEXT NOT NULL DEFAULT 'days',
  reminder_enabled INTEGER NOT NULL DEFAULT 0,
  notes TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute('''
CREATE TABLE subscriptions (
  id TEXT NOT NULL PRIMARY KEY,
  provider TEXT NOT NULL DEFAULT '',
  title TEXT NOT NULL,
  amount_cents INTEGER NOT NULL,
  billing_cycle TEXT NOT NULL DEFAULT 'monthly',
  next_renewal_date INTEGER NULL,
  notice_period_days INTEGER NULL,
  notice_period_unit TEXT NOT NULL DEFAULT 'days',
  linked_document_id TEXT NULL,
  is_cancelled INTEGER NOT NULL DEFAULT 0,
  cancelled_at INTEGER NULL,
  notes TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute(
      'INSERT INTO vault_documents (id, title, notice_period_days, notice_period_unit, created_at, updated_at) '
      "VALUES ('d1', 'Bestandsvertrag', 3, 'months', 1, 1)");
  db.execute(
      'INSERT INTO subscriptions (id, title, amount_cents, created_at, updated_at) '
      "VALUES ('s1', 'Fitnessstudio', 1999, 1, 1)");
  db.execute('PRAGMA user_version = 3');
}
