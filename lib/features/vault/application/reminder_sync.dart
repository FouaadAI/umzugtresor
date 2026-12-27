/// Gemeinsame Erinnerungs-Synchronisation für Dokumente und Abos
/// (Spezifikation §12, Schema v4): erst werden alle Benachrichtigungen
/// einer Entität storniert, dann — nur wenn die Entität aktiv bzw.
/// nicht gekündigt ist — neu geplant. Geplant werden die festen Reihen
/// (Dokumente: Enddatum-Reihe aus den Einstellungen) und die
/// benutzerdefinierten Einträge aus `custom_reminders`
/// (Kündigungstag-Staffel der Dokumente ist seit v4 eine vorbelegte,
/// editierbare Custom-Reihe statt einer fest verdrahteten Reihe).
/// Aufrufer: Dokument- und Abo-Formular, die Status-/Cancel-Pfade
/// beider Entitäten und der App-Bootstrap (rescheduleAll).
library;

import 'package:flutter/foundation.dart' show debugPrint;

import '../../../core/database/daos/settings_dao.dart';
import '../../../core/database/daos/vault_dao.dart';
import '../../../core/database/database.dart';
import '../../../core/notifications/reminder_scheduler.dart';
import '../../../core/utils/dates.dart';

/// Entitätstypen der benutzerdefinierten Erinnerungen (Spalte
/// `custom_reminders.entity_type`).
const String reminderEntityDocument = 'document';
const String reminderEntitySubscription = 'subscription';

/// Bezugspunkte einer benutzerdefinierten Erinnerung (Spalte
/// `custom_reminders.anchor`).
const String reminderAnchorNoticeDeadline = 'notice_deadline';
const String reminderAnchorContractEnd = 'contract_end';

/// Ein Formular-Eintrag einer benutzerdefinierten Erinnerung.
typedef CustomReminderDraft = ({
  int offsetValue,
  String offsetUnit,
  String anchor,
});

/// Die bisherige feste Kündigungstag-Staffel (90/60/30/14/7/1 Tage) als
/// editierbare Vorbelegung für Dokumente (Anker: Kündigungstag).
List<CustomReminderDraft> defaultNoticeReminderDrafts() => [
      for (final days in noticeLeadDaysStaggered)
        (
          offsetValue: days,
          offsetUnit: noticeUnitDays,
          anchor: reminderAnchorNoticeDeadline,
        ),
    ];

/// Benachrichtigungs-Entitätstyp der Custom-Reihe zum Kündigungstag
/// (getrennt von den festen Reihen, damit IDs kollisionfrei bleiben).
String customNoticeEntityType(String entityType) =>
    '${entityType}_custom_notice';

/// Benachrichtigungs-Entitätstyp der Custom-Reihe zum Vertragsende.
String customEndEntityType(String entityType) => '${entityType}_custom_end';

class ReminderSync {
  ReminderSync({
    required this.scheduler,
    required this.vaultDao,
    required this.settingsDao,
  });

  final ReminderScheduler scheduler;
  final VaultDao vaultDao;
  final SettingsDao settingsDao;

  /// Scheduler-/Plugin-Fehler dürfen nie in die Aufrufer durchschlagen
  /// (v1.5.1, Fehler 1/§10.14): Erinnerungen sind eine Komfort-Funktion,
  /// der Datensatz ist zum Zeitpunkt des Abgleichs längst gespeichert —
  /// ein PlatformException-Volltext im Speicher-Formular ließ die App
  /// kaputt wirken, obwohl alles gespeichert war. Fehler werden nur
  /// intern geloggt; der Abgleich gilt dann als erledigt.
  Future<T> _guarded<T>(Future<T> Function() op, T fallback) async {
    try {
      return await op();
    } catch (e) {
      debugPrint(
          'ReminderSync: Benachrichtigungs-Abgleich fehlgeschlagen: $e');
      return fallback;
    }
  }

  Future<void> _guardedVoid(Future<void> Function() op) =>
      _guarded<bool>(() async {
        await op();
        return true;
      }, false);

  /// Einstellbare Enddatum-Vorläufe aus den Einstellungen (Standard
  /// "14,3" wie bisher im Dokument-Formular).
  Future<List<int>> _settingsLeadDays() async {
    final raw = await settingsDao.get(SettingKeys.reminderLeadDays) ?? '14,3';
    return raw
        .split(',')
        .map((s) => int.tryParse(s.trim()))
        .whereType<int>()
        .toList();
  }

  /// Storniert alle Custom-Benachrichtigungen einer Entität (beide
  /// Anker-Reihen) anhand ihrer gespeicherten Einträge.
  Future<void> _cancelCustom(
    String entityType,
    String entityId,
    List<CustomReminderRow> entries,
  ) async {
    final noticeKeys = <String>[];
    final endKeys = <String>[];
    for (final entry in entries) {
      final key =
          ReminderScheduler.customReminderKey(entry.offsetValue, entry.offsetUnit);
      if (entry.anchor == reminderAnchorContractEnd) {
        endKeys.add(key);
      } else {
        noticeKeys.add(key);
      }
    }
    if (noticeKeys.isNotEmpty) {
      await scheduler.cancelForEntity(
        entityType: customNoticeEntityType(entityType),
        entityId: entityId,
        leadKeys: noticeKeys,
      );
    }
    if (endKeys.isNotEmpty) {
      await scheduler.cancelForEntity(
        entityType: customEndEntityType(entityType),
        entityId: entityId,
        leadKeys: endKeys,
      );
    }
  }

  /// Plant die Custom-Einträge einer Entität. [noticeDeadline] ist der
  /// berechnete letzte Kündigungstag (null ohne Kündigungsfrist — dann
  /// entfallen die Einträge mit diesem Anker), [contractEnd] das
  /// Vertragsende/die Verlängerung (null — dann entfallen die Einträge
  /// mit Vertragsende-Anker).
  Future<void> _scheduleCustom({
    required String entityType,
    required String entityId,
    required String title,
    required String payload,
    required List<CustomReminderRow> entries,
    required DateTime? noticeDeadlineDate,
    required DateTime? contractEnd,
  }) async {
    final noticeDates = <String, DateTime>{};
    final endDates = <String, DateTime>{};
    for (final entry in entries) {
      final key =
          ReminderScheduler.customReminderKey(entry.offsetValue, entry.offsetUnit);
      if (entry.anchor == reminderAnchorContractEnd) {
        if (contractEnd != null) {
          endDates[key] =
              reminderDate(contractEnd, entry.offsetValue, entry.offsetUnit);
        }
      } else if (noticeDeadlineDate != null) {
        noticeDates[key] = reminderDate(
            noticeDeadlineDate, entry.offsetValue, entry.offsetUnit);
      }
    }
    if (noticeDates.isNotEmpty) {
      await scheduler.scheduleReminderDates(
        request: ReminderRequest(
          entityType: customNoticeEntityType(entityType),
          entityId: entityId,
          title: 'Kündigung spätestens: $title',
          body: 'Der letzte Kündigungstag rückt näher — jetzt prüfen.',
          deadline: noticeDeadlineDate!,
          payload: payload,
        ),
        datesByKey: noticeDates,
      );
    }
    if (endDates.isNotEmpty) {
      await scheduler.scheduleReminderDates(
        request: ReminderRequest(
          entityType: customEndEntityType(entityType),
          entityId: entityId,
          title: 'Frist: $title',
          body: 'Vertrag/Dokument läuft bald aus — jetzt prüfen.',
          deadline: contractEnd!,
          payload: payload,
        ),
        datesByKey: endDates,
      );
    }
  }

  /// Gleicht die Erinnerungen eines Dokuments mit seinem aktuellen
  /// Stand ab. Gibt zurück, ob die Benachrichtigungs-Berechtigung
  /// vorliegt, wenn Erinnerungen zu planen waren (false = abgelehnt,
  /// Aufrufer zeigt den Hinweis wie bisher). Mit [askPermission] false
  /// wird ohne Rückfrage geplant (App-Bootstrap/Neu-Planung).
  Future<bool> syncDocument(
    VaultDocumentRow doc, {
    bool askPermission = true,
  }) =>
      _guarded(() => _syncDocument(doc, askPermission: askPermission), true);

  Future<bool> _syncDocument(
    VaultDocumentRow doc, {
    required bool askPermission,
  }) async {
    final leadDays = await _settingsLeadDays();
    final customs =
        await vaultDao.customRemindersFor(reminderEntityDocument, doc.id);
    // Erst alles stornieren: feste Enddatum-Reihe + beide Custom-Reihen.
    // (Die frühere feste Kündigungstag-Staffel ist seit v4 eine
    // Custom-Reihe und wird über _cancelCustom abgeräumt.)
    await scheduler.cancelForEntity(
      entityType: reminderEntityDocument,
      entityId: doc.id,
      leadKeys: [for (final d in leadDays) ReminderScheduler.leadDaysKey(d)],
    );
    await _cancelCustom(reminderEntityDocument, doc.id, customs);
    // Nur aktive Dokumente mit aktivierter Erinnerung erinnern (§6.2/§12).
    if (doc.status != 'active' ||
        !doc.reminderEnabled ||
        doc.contractEndDate == null) {
      return true;
    }
    final hasCustom = customs.isNotEmpty;
    if (askPermission) {
      final granted = await scheduler.requestPermission();
      if (!granted) return false;
    }
    final end = DateTime.fromMillisecondsSinceEpoch(doc.contractEndDate!);
    // Einstellbare Reihe für das Enddatum (wie bisher).
    await scheduler.scheduleDeadline(
      request: ReminderRequest(
        entityType: reminderEntityDocument,
        entityId: doc.id,
        title: 'Frist: ${doc.title}',
        body: 'Vertrag/Dokument läuft bald aus — jetzt prüfen.',
        deadline: end,
        payload: '/vault/doc/${doc.id}',
      ),
      leadDays: leadDays,
    );
    if (hasCustom) {
      final deadline = doc.noticePeriodDays != null
          ? noticeDeadline(
              contractEnd: end,
              noticePeriodDays: doc.noticePeriodDays!,
              noticePeriodUnit: doc.noticePeriodUnit,
            )
          : null;
      await _scheduleCustom(
        entityType: reminderEntityDocument,
        entityId: doc.id,
        title: doc.title,
        payload: '/vault/doc/${doc.id}',
        entries: customs,
        noticeDeadlineDate: deadline,
        contractEnd: end,
      );
    }
    return true;
  }

  /// Gleicht die Erinnerungen eines Abos ab. Abos haben keine festen
  /// Reihen und keinen Master-Schalter: vorhandene Custom-Einträge sind
  /// die Erinnerung; leer = aus. Rückgabe wie [syncDocument].
  Future<bool> syncSubscription(
    SubscriptionRow sub, {
    bool askPermission = true,
  }) =>
      _guarded(() => _syncSubscription(sub, askPermission: askPermission),
          true);

  Future<bool> _syncSubscription(
    SubscriptionRow sub, {
    required bool askPermission,
  }) async {
    final customs =
        await vaultDao.customRemindersFor(reminderEntitySubscription, sub.id);
    await _cancelCustom(reminderEntitySubscription, sub.id, customs);
    if (sub.isCancelled || sub.nextRenewalDate == null || customs.isEmpty) {
      return true;
    }
    if (askPermission) {
      final granted = await scheduler.requestPermission();
      if (!granted) return false;
    }
    final end = DateTime.fromMillisecondsSinceEpoch(sub.nextRenewalDate!);
    final deadline = sub.noticePeriodDays != null
        ? noticeDeadline(
            contractEnd: end,
            noticePeriodDays: sub.noticePeriodDays!,
            noticePeriodUnit: sub.noticePeriodUnit,
          )
        : null;
    await _scheduleCustom(
      entityType: reminderEntitySubscription,
      entityId: sub.id,
      title: sub.title,
      payload: '/vault/subs/${sub.id}',
      entries: customs,
      noticeDeadlineDate: deadline,
      contractEnd: end,
    );
    return true;
  }

  /// Storniert nur die Erinnerungen eines Dokuments (Lösch-Pfad:
  /// Einträge sind danach weg, Benachrichtigungen müssen trotzdem
  /// abgeräumt werden — [customs] sind die Einträge vor dem Löschen).
  Future<void> cancelDocumentReminders(
    String documentId,
    List<CustomReminderRow> customs,
  ) =>
      _guardedVoid(() async {
        final leadDays = await _settingsLeadDays();
        await scheduler.cancelForEntity(
          entityType: reminderEntityDocument,
          entityId: documentId,
          leadKeys: [
            for (final d in leadDays) ReminderScheduler.leadDaysKey(d)
          ],
        );
        await _cancelCustom(reminderEntityDocument, documentId, customs);
      });

  /// Storniert nur die Erinnerungen eines Abos (Lösch-Pfad, siehe
  /// [cancelDocumentReminders]).
  Future<void> cancelSubscriptionReminders(
    String subscriptionId,
    List<CustomReminderRow> customs,
  ) =>
      _guardedVoid(() =>
          _cancelCustom(reminderEntitySubscription, subscriptionId, customs));

  /// Plant nach App-Start (und damit auch nach Restore, der einen
  /// Neustart verlangt) alle Erinnerungen neu: erst alles stornieren,
  /// dann jede aktive Entität mit ihrem aktuellen Stand abgleichen —
  /// ohne Berechtigungs-Rückfrage (Komfort-Funktion, §12).
  Future<void> rescheduleAll() async {
    await _guardedVoid(() => scheduler.cancelAll());
    for (final doc in await vaultDao.documentsWithReminders()) {
      await syncDocument(doc, askPermission: false);
    }
    for (final sub in await vaultDao.activeSubscriptions()) {
      await syncSubscription(sub, askPermission: false);
    }
  }
}
