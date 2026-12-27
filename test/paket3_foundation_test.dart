import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:umzugtresor/core/database/daos/settings_dao.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/notifications/reminder_scheduler.dart';
import 'package:umzugtresor/features/vault/application/reminder_sync.dart';

/// Scheduler-Doppel wie in reminders_test.dart: hält die geplanten
/// Benachrichtigungen als `entityType|entityId|key`.
class _FakeReminderScheduler extends ReminderScheduler {
  _FakeReminderScheduler() : super(FlutterLocalNotificationsPlugin());

  final Set<String> active = {};
  bool permissionGranted = true;

  static String _key(String entityType, String entityId, String key) =>
      '$entityType|$entityId|$key';

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> requestPermission() async => permissionGranted;

  @override
  Future<void> scheduleDeadline({
    required ReminderRequest request,
    required List<int> leadDays,
  }) async {
    for (final lead in leadDays) {
      active.add(_key(request.entityType, request.entityId,
          ReminderScheduler.leadDaysKey(lead)));
    }
  }

  @override
  Future<void> scheduleReminderDates({
    required ReminderRequest request,
    required Map<String, DateTime> datesByKey,
  }) async {
    for (final key in datesByKey.keys) {
      active.add(_key(request.entityType, request.entityId, key));
    }
  }

  @override
  Future<void> cancelForEntity({
    required String entityType,
    required String entityId,
    required List<String> leadKeys,
  }) async {
    for (final key in leadKeys) {
      active.remove(_key(entityType, entityId, key));
    }
  }

  @override
  Future<void> cancelAll() async => active.clear();
}

void main() {
  group('Paket 3 Fundament: Schema v5', () {
    test('Frische DB: alle neuen Tabellen existieren, Version 5', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final tables = await db
          .customSelect("SELECT name FROM sqlite_master WHERE type='table'")
          .get();
      final names = tables.map((r) => r.read<String>('name')).toSet();
      for (final expected in [
        'deposits',
        'deposit_documents',
        'handover_presets',
        'handover_component_hashes',
        'status_history',
        'move_cases',
        'move_case_photos',
        'cost_scenarios',
        'cost_scenario_items',
        'document_links',
        'cancellation_packages',
        'redaction_profiles',
        'stamp_favorites',
      ]) {
        expect(names, contains(expected), reason: 'Tabelle $expected fehlt');
      }
      expect(db.schemaVersion, 5);
    });

    test('Migration v4 -> v5 erhält Daten und ergänzt Spalten/Tabellen',
        () async {
      final dir = await Directory.systemTemp.createTemp('ut_migration_v4_');
      addTearDown(() async {
        if (await dir.exists()) await dir.delete(recursive: true);
      });
      final file = File(p.join(dir.path, 'v4.db'));
      final migratedDb = AppDatabase(
        NativeDatabase(file, setup: _createV4Fixture),
      );
      addTearDown(() async => migratedDb.close());

      // Bestandsdaten + neue Spalten-Defaults (§6.4).
      final boxes = await migratedDb.select(migratedDb.boxes).get();
      expect(boxes.length, 1);
      expect(boxes.first.label, 'Bestandskarton');
      expect(boxes.first.openFirst, isFalse);

      final items = await migratedDb.select(migratedDb.boxItems).get();
      expect(items.length, 1);
      expect(items.first.name, 'Lampe');
      expect(items.first.status, 'packed');
      expect(items.first.doorWidthCm, isNull);
      expect(items.first.stairsNote, '');
      expect(items.first.disassemblyNote, '');

      final docs = await migratedDb.select(migratedDb.vaultDocuments).get();
      expect(docs.length, 1);
      expect(docs.first.title, 'Bestandsvertrag');
      expect(docs.first.warrantyUntil, isNull);
      expect(docs.first.guaranteeUntil, isNull);

      // Neue Tabellen existieren, sind leer und sofort nutzbar.
      final tables = await migratedDb
          .customSelect("SELECT name FROM sqlite_master WHERE type='table'")
          .get();
      final names = tables.map((r) => r.read<String>('name')).toSet();
      expect(names, contains('deposits'));
      expect(names, contains('status_history'));
      expect(names, contains('redaction_profiles'));
      expect(await migratedDb.select(migratedDb.deposits).get(), isEmpty);
      expect(migratedDb.schemaVersion, 5);
    });

    test('Kaution: FK-Cascade löscht Verknüpfungen mit der Übergabe',
        () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final now = DateTime.now().millisecondsSinceEpoch;
      await db.into(db.handovers).insert(HandoversCompanion.insert(
            id: 'h1',
            type: 'move_in',
            handoverDate: now,
            createdAt: now,
            updatedAt: now,
          ));
      await db.into(db.deposits).insert(DepositsCompanion.insert(
            id: 'dep1',
            handoverId: 'h1',
            amountCents: 150000,
            createdAt: now,
            updatedAt: now,
          ));
      final doc = await VaultDao(db).addDocument(title: 'Kautionsquittung');
      await db.into(db.depositDocuments).insert(
            DepositDocumentsCompanion.insert(
              id: 'dd1',
              depositId: 'dep1',
              documentId: doc.id,
              createdAt: now,
            ),
          );
      await (db.delete(db.handovers)..where((t) => t.id.equals('h1'))).go();
      expect(await db.select(db.deposits).get(), isEmpty);
      expect(await db.select(db.depositDocuments).get(), isEmpty);
      // Das Dokument selbst bleibt bestehen (nur die Verknüpfung fällt).
      expect(await VaultDao(db).getDocument(doc.id), isNotNull);
    });
  });

  group('Paket 3 Fundament: Kautions-Erinnerungen (ReminderSync)', () {
    late AppDatabase db;
    late _FakeReminderScheduler scheduler;
    late ReminderSync sync;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      scheduler = _FakeReminderScheduler();
      sync = ReminderSync(
        scheduler: scheduler,
        vaultDao: VaultDao(db),
        settingsDao: SettingsDao(db),
      );
    });
    tearDown(() async => db.close());

    var depositCounter = 0;

    Future<DepositRow> insertDeposit({
      int? returnDue,
      int? utilitiesDue,
      String returnStatus = 'open',
    }) async {
      depositCounter++;
      final suffix = '$depositCounter';
      final now = DateTime.now().millisecondsSinceEpoch;
      await db.into(db.handovers).insert(HandoversCompanion.insert(
            id: 'h$suffix',
            type: 'move_out',
            handoverDate: now,
            createdAt: now,
            updatedAt: now,
          ));
      await db.into(db.deposits).insert(DepositsCompanion.insert(
            id: 'dep$suffix',
            handoverId: 'h$suffix',
            amountCents: 120000,
            returnStatus: Value(returnStatus),
            returnDueDate: Value(returnDue),
            utilitiesDueDate: Value(utilitiesDue),
            createdAt: now,
            updatedAt: now,
          ));
      return (await (db.select(db.deposits)
                ..where((t) => t.id.equals('dep$suffix')))
              .get())
          .single;
    }

    test('Beide Fristen werden mit den Einstellungs-Vorläufen geplant',
        () async {
      final future = DateTime.now()
          .add(const Duration(days: 60))
          .millisecondsSinceEpoch;
      final dep = await insertDeposit(returnDue: future, utilitiesDue: future);
      expect(await sync.syncDeposit(dep), isTrue);
      // Standard-Vorläufe 14 und 3 Tage je Frist-Reihe.
      expect(
          scheduler.active,
          containsAll([
            'deposit|dep1|14_days',
            'deposit|dep1|3_days',
            'deposit_utilities|dep1|14_days',
            'deposit_utilities|dep1|3_days',
          ]));
    });

    test('Zurückgezahlte Kaution: keine Rückzahlungs-Erinnerung mehr',
        () async {
      final future = DateTime.now()
          .add(const Duration(days: 60))
          .millisecondsSinceEpoch;
      final dep = await insertDeposit(
          returnDue: future, utilitiesDue: future, returnStatus: 'returned');
      await sync.syncDeposit(dep);
      expect(scheduler.active.where((k) => k.startsWith('deposit|')),
          isEmpty);
      expect(
          scheduler.active
              .where((k) => k.startsWith('deposit_utilities|'))
              .length,
          2);
    });

    test('Ohne Fristen wird nichts geplant; Stornieren räumt ab', () async {
      final future = DateTime.now()
          .add(const Duration(days: 30))
          .millisecondsSinceEpoch;
      final dep = await insertDeposit(returnDue: future);
      await sync.syncDeposit(dep);
      expect(scheduler.active, isNotEmpty);
      await sync.cancelDepositReminders(dep.id);
      expect(scheduler.active, isEmpty);

      final empty = await insertDeposit();
      expect(await sync.syncDeposit(empty), isTrue);
      expect(scheduler.active, isEmpty);
    });

    test('rescheduleAll plant Kautionen mit Fristen neu', () async {
      final future = DateTime.now()
          .add(const Duration(days: 45))
          .millisecondsSinceEpoch;
      final dep = await insertDeposit(returnDue: future);
      await sync.rescheduleAll();
      expect(scheduler.active, contains('deposit|${dep.id}|14_days'));
    });
  });
}

/// Legt das v4-Schema für die drei von der v5-Migration angefassten
/// Bestandstabellen an (boxes, box_items, vault_documents — jeweils
/// ohne die v5-Spalten) und setzt user_version = 4.
void _createV4Fixture(dynamic rawDb) {
  final db = rawDb as dynamic;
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
  db.execute(
      'INSERT INTO boxes (id, move_id, box_number, label, qr_payload, created_at, updated_at) '
      "VALUES ('b1', 'm1', 1, 'Bestandskarton', 'UT1:b1:1', 1, 1)");
  db.execute(
      'INSERT INTO box_items (id, box_id, name, created_at, updated_at) '
      "VALUES ('i1', 'b1', 'Lampe', 1, 1)");
  db.execute(
      'INSERT INTO vault_documents (id, title, created_at, updated_at) '
      "VALUES ('d1', 'Bestandsvertrag', 1, 1)");
  db.execute('PRAGMA user_version = 4');
}
