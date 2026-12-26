import 'package:drift/native.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/database/daos/settings_dao.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/notifications/reminder_scheduler.dart';
import 'package:umzugtresor/core/utils/dates.dart';
import 'package:umzugtresor/features/vault/application/reminder_sync.dart';

/// Scheduler-Doppel ohne Plattform-Kanäle: hält die Menge der aktuell
/// geplanten Benachrichtigungen als `entityType|entityId|key` und
/// wendet Planen/Stornieren exakt wie der echte Scheduler an
/// (Stornieren entfernt, Planen ersetzt gleichen Schlüssel).
class FakeReminderScheduler extends ReminderScheduler {
  FakeReminderScheduler() : super(FlutterLocalNotificationsPlugin());

  final Set<String> active = {};
  bool permissionGranted = true;
  int permissionRequests = 0;

  static String _key(String entityType, String entityId, String key) =>
      '$entityType|$entityId|$key';

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    return permissionGranted;
  }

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
  Future<void> cancelAll() async {
    active.clear();
  }
}

void main() {
  group('reminderDate', () {
    test('Tage: direkt vor dem Anker', () {
      expect(reminderDate(DateTime(2027, 3, 12), 14, 'days'),
          DateTime(2027, 2, 26));
      expect(reminderDate(DateTime(2027, 3, 12), 1, 'days'),
          DateTime(2027, 3, 11));
    });

    test('Wochen: 7 Tage je Woche', () {
      expect(reminderDate(DateTime(2027, 3, 12), 2, 'weeks'),
          DateTime(2027, 2, 26));
      expect(reminderDate(DateTime(2027, 1, 15), 1, 'weeks'),
          DateTime(2027, 1, 8));
    });

    test('Monate: gleicher Tag im Zielmonat', () {
      expect(reminderDate(DateTime(2027, 6, 12), 3, 'months'),
          DateTime(2027, 3, 12));
    });

    test('Monate: Monatsende fällt auf den Monatsletzten', () {
      // 31. März minus 1 Monat -> 28. Februar (kein Schaltjahr).
      expect(reminderDate(DateTime(2027, 3, 31), 1, 'months'),
          DateTime(2027, 2, 28));
      // 31. Januar minus 1 Monat -> 31. Dezember des Vorjahrs.
      expect(reminderDate(DateTime(2027, 1, 31), 1, 'months'),
          DateTime(2026, 12, 31));
    });

    test('Monate: Schaltjahr — 29. Februar wird respektiert', () {
      // 31. März 2024 minus 1 Monat -> 29. Februar 2024 (Schaltjahr).
      expect(reminderDate(DateTime(2024, 3, 31), 1, 'months'),
          DateTime(2024, 2, 29));
      // 29. Februar 2024 minus 12 Monate -> 28. Februar 2023.
      expect(reminderDate(DateTime(2024, 2, 29), 12, 'months'),
          DateTime(2023, 2, 28));
    });
  });

  group('Scheduler-ID-Schlüssel', () {
    ReminderRequest request(String entityType, String entityId) =>
        ReminderRequest(
          entityType: entityType,
          entityId: entityId,
          title: 'T',
          body: 'B',
          deadline: DateTime(2027, 1, 1),
          payload: '/x',
        );

    test('Bestands-Schlüssel: Format und stabile ID-Formel unverändert', () {
      expect(ReminderScheduler.leadDaysKey(14), '14_days');
      expect(ReminderScheduler.leadDaysKey(3), '3_days');
      final req = request('document', 'abc');
      // Die ID-Formel (entityType_entityId_key, Hash, 31-Bit-Maske) ist
      // die bisherige — nur der Schlüssel ist jetzt ein String.
      expect(
        req.notificationId(ReminderScheduler.leadDaysKey(14)),
        'document_abc_14_days'.hashCode & 0x7fffffff,
      );
      // Stabil: gleiche Eingabe -> gleiche ID, andere Entität -> andere ID.
      expect(req.notificationId('14_days'), req.notificationId('14_days'));
      expect(req.notificationId('14_days'),
          isNot(request('document', 'xyz').notificationId('14_days')));
      expect(req.notificationId('14_days'),
          isNot(request('document_notice', 'abc').notificationId('14_days')));
    });

    test('Custom-Schlüssel: Format und kollisionsfrei zu Bestandsreihen', () {
      expect(ReminderScheduler.customReminderKey(3, 'months'), '3_months');
      expect(ReminderScheduler.customReminderKey(2, 'weeks'), '2_weeks');
      final req = request('document_custom_notice', 'abc');
      final customIds = <int>{
        for (final v in [1, 2, 3, 6, 12])
          for (final u in ['days', 'weeks', 'months'])
            req.notificationId(ReminderScheduler.customReminderKey(v, u)),
      };
      // 15 verschiedene Custom-Kombinationen -> 15 verschiedene IDs.
      expect(customIds.length, 15);
      // Kein Custom-Schlüssel kollidiert mit einer Bestands-ID der
      // festen Reihen (anderer Entitätstyp document/document_notice).
      final noticeReq = request('document_notice', 'abc');
      for (final lead in noticeLeadDaysStaggered) {
        expect(
          customIds.contains(
              noticeReq.notificationId(ReminderScheduler.leadDaysKey(lead))),
          isFalse,
        );
      }
      // Custom-Notice- und Custom-End-Reihe sind getrennte Entitätstypen.
      expect(
        request('document_custom_notice', 'abc')
            .notificationId(ReminderScheduler.customReminderKey(3, 'months')),
        isNot(request('document_custom_end', 'abc')
            .notificationId(ReminderScheduler.customReminderKey(3, 'months'))),
      );
    });
  });

  group('ReminderSync', () {
    late AppDatabase db;
    late VaultDao vaultDao;
    late FakeReminderScheduler scheduler;
    late ReminderSync sync;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      vaultDao = VaultDao(db);
      scheduler = FakeReminderScheduler();
      sync = ReminderSync(
        scheduler: scheduler,
        vaultDao: vaultDao,
        settingsDao: SettingsDao(db),
      );
    });

    tearDown(() async {
      await db.close();
    });

    Future<VaultDocumentRow> seedDocument() async {
      final doc = await vaultDao.addDocument(
        title: 'Stromvertrag',
        category: 'contract',
        contractEndDate: DateTime(2027, 6, 30),
        noticePeriodDays: 3,
        noticePeriodUnit: 'months',
        reminderEnabled: true,
      );
      await vaultDao.replaceCustomReminders(
        entityType: reminderEntityDocument,
        entityId: doc.id,
        entries: const [
          (offsetValue: 3, offsetUnit: 'months', anchor: 'notice_deadline'),
          (offsetValue: 14, offsetUnit: 'days', anchor: 'contract_end'),
        ],
      );
      return doc;
    }

    test('Aktives Dokument: feste Enddatum-Reihe + Custom-Einträge geplant',
        () async {
      final doc = await seedDocument();
      final granted = await sync.syncDocument(doc);
      expect(granted, isTrue);
      // Feste Reihe aus den Einstellungen (Standard 14,3) am Vertragsende.
      expect(scheduler.active,
          contains('document|${doc.id}|${ReminderScheduler.leadDaysKey(14)}'));
      expect(scheduler.active,
          contains('document|${doc.id}|${ReminderScheduler.leadDaysKey(3)}'));
      // Custom-Einträge in ihren eigenen Reihen.
      expect(scheduler.active,
          contains('document_custom_notice|${doc.id}|3_months'));
      expect(scheduler.active,
          contains('document_custom_end|${doc.id}|14_days'));
      expect(scheduler.active.length, 4);
    });

    test('Statuswechsel auf gekündigt räumt alle Erinnerungen ab', () async {
      final doc = await seedDocument();
      await sync.syncDocument(doc);
      expect(scheduler.active, isNotEmpty);

      await vaultDao.cancelDocument(doc.id);
      final cancelled = await vaultDao.getDocument(doc.id);
      await sync.syncDocument(cancelled!);
      expect(scheduler.active, isEmpty,
          reason: 'Gekündigte Dokumente dürfen keine Benachrichtigung '
              'mehr geplant haben');
    });

    test('Erinnerung deaktiviert: nichts wird geplant', () async {
      final doc = await vaultDao.addDocument(
        title: 'Ohne Erinnerung',
        contractEndDate: DateTime(2027, 6, 30),
        reminderEnabled: false,
      );
      await sync.syncDocument(doc);
      expect(scheduler.active, isEmpty);
      expect(scheduler.permissionRequests, 0);
    });

    test('Berechtigung abgelehnt: nichts geplant, false zurück', () async {
      scheduler.permissionGranted = false;
      final doc = await seedDocument();
      final granted = await sync.syncDocument(doc);
      expect(granted, isFalse);
      expect(scheduler.active, isEmpty);
    });

    test('Abo: Custom-Einträge geplant, Kündigung räumt ab', () async {
      final sub = await vaultDao.addSubscription(
        title: 'Fitnessstudio',
        amountCents: 2999,
        nextRenewalDate: DateTime(2027, 1, 1),
        noticePeriodDays: 1,
        noticePeriodUnit: 'months',
      );
      await vaultDao.replaceCustomReminders(
        entityType: reminderEntitySubscription,
        entityId: sub.id,
        entries: const [
          (offsetValue: 1, offsetUnit: 'months', anchor: 'notice_deadline'),
          (offsetValue: 7, offsetUnit: 'days', anchor: 'contract_end'),
        ],
      );
      await sync.syncSubscription(sub);
      expect(scheduler.active,
          contains('subscription_custom_notice|${sub.id}|1_months'));
      expect(scheduler.active,
          contains('subscription_custom_end|${sub.id}|7_days'));
      expect(scheduler.active.length, 2);

      await vaultDao.cancelSubscription(sub.id);
      final cancelled = await vaultDao.getSubscription(sub.id);
      await sync.syncSubscription(cancelled!);
      expect(scheduler.active, isEmpty);
    });

    test('Abo ohne Einträge: leer = aus, keine Berechtigungs-Anfrage',
        () async {
      final sub = await vaultDao.addSubscription(
        title: 'Stilles Abo',
        amountCents: 999,
        nextRenewalDate: DateTime(2027, 1, 1),
        noticePeriodDays: 30,
      );
      await sync.syncSubscription(sub);
      expect(scheduler.active, isEmpty);
      expect(scheduler.permissionRequests, 0);
    });

    test('rescheduleAll plant aktive Entitäten neu, gekündigte nicht',
        () async {
      final doc = await seedDocument();
      final sub = await vaultDao.addSubscription(
        title: 'Streaming',
        amountCents: 1299,
        nextRenewalDate: DateTime(2027, 2, 1),
        noticePeriodDays: 14,
      );
      await vaultDao.replaceCustomReminders(
        entityType: reminderEntitySubscription,
        entityId: sub.id,
        entries: const [
          (offsetValue: 14, offsetUnit: 'days', anchor: 'notice_deadline'),
        ],
      );

      await sync.rescheduleAll();
      expect(scheduler.active,
          contains('document_custom_notice|${doc.id}|3_months'));
      expect(scheduler.active,
          contains('subscription_custom_notice|${sub.id}|14_days'));
      // Bootstrap plant ohne Berechtigungs-Rückfrage.
      expect(scheduler.permissionRequests, 0);

      // Nach Kündigung des Dokuments plant rescheduleAll es nicht mehr.
      await vaultDao.cancelDocument(doc.id);
      await sync.rescheduleAll();
      expect(
        scheduler.active.where((k) => k.contains(doc.id)),
        isEmpty,
      );
      expect(scheduler.active,
          contains('subscription_custom_notice|${sub.id}|14_days'));
    });

    test('Vorbelegung: Staffel 90/60/30/14/7/1 als Tage-Einträge', () {
      final drafts = defaultNoticeReminderDrafts();
      expect(drafts.map((d) => d.offsetValue), [90, 60, 30, 14, 7, 1]);
      for (final d in drafts) {
        expect(d.offsetUnit, 'days');
        expect(d.anchor, reminderAnchorNoticeDeadline);
      }
    });
  });
}
