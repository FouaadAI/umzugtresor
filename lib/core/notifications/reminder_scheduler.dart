/// Lokale Erinnerungen (Spezifikation §12): nur lokale Benachrichtigungen,
/// inexact alarms (kein SCHEDULE_EXACT_ALARM), POST_NOTIFICATIONS wird erst
/// angefragt, wenn der Nutzer die erste Erinnerung aktiviert. Standardzeit
/// 09:00 lokale Zeit. Nach Neustart plant die App alle Erinnerungen neu
/// (der Boot-Receiver des Plugins + Neu-Planung beim App-Start).
library;

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Eine zu planende Erinnerung.
class ReminderRequest {
  const ReminderRequest({
    required this.entityType,
    required this.entityId,
    required this.title,
    required this.body,
    required this.deadline,
    required this.payload,
  });

  final String entityType;
  final String entityId;
  final String title;
  final String body;

  /// Das Fristdatum (Tagesebene), zu dem die Vorläufe gerechnet werden.
  final DateTime deadline;

  /// Deep-Link-Payload, z. B. `"/vault/doc/<id>"`.
  final String payload;

  /// Stabiler Benachrichtigungs-ID aus der Entität und dem
  /// Vorlauf-Schlüssel [leadKey] abgeleitet (siehe
  /// [ReminderScheduler.leadDaysKey] und
  /// [ReminderScheduler.customReminderKey]).
  int notificationId(String leadKey) =>
      '${entityType}_${entityId}_$leadKey'.hashCode & 0x7fffffff;
}

class ReminderScheduler {
  ReminderScheduler(this._plugin);

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  /// Schlüssel eines festen Vorlaufs in Tagen (Bestandsreihen:
  /// Enddatum-Reihe aus den Einstellungen, Kündigungstag-Staffel).
  static String leadDaysKey(int leadDays) => '${leadDays}_days';

  /// Schlüssel einer benutzerdefinierten Erinnerung (Schema v4):
  /// Offset-Wert + Einheit, z. B. `3_months`. Kollidiert nie mit einem
  /// [leadDaysKey], weil dort die Einheit immer `days` ist und der Wert
  /// aus der festen/bekannten Reihe stammt.
  static String customReminderKey(int value, String unit) =>
      '${value}_$unit';

  static const _channelId = 'fristen_erinnerungen';

  /// Kanalname/-beschreibung in der aktuellen UI-Sprache (§10.20);
  /// Standard ist die Quellsprache Deutsch. Android übernimmt geänderte
  /// Kanaltexte nur, solange der Kanal noch nicht existiert — danach
  /// gelten die ursprünglich angelegten Texte weiter (Systemvorgabe).
  String _channelName = 'Fristen-Erinnerungen';
  String _channelDescription =
      'Erinnerungen an Kündigungs- und Ablauffristen (lokal, ohne Server).';

  /// Setzt die lokalisierten Kanaltexte (vor dem Planen aufrufen).
  void setChannelTexts({required String name, required String description}) {
    _channelName = name;
    _channelDescription = description;
  }

  /// Initialisiert Zeitzonen und das Plugin. Idempotent.
  Future<void> initialize() async {
    if (_initialized) return;
    tzdata.initializeTimeZones();
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: androidSettings);
    await _plugin.initialize(settings);
    _initialized = true;
  }

  /// Fragt POST_NOTIFICATIONS an (erst aufrufen, wenn der Nutzer die erste
  /// Erinnerung aktiviert — mit Erklärung davor, Spezifikation §12).
  Future<bool> requestPermission() async {
    await initialize();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return false;
    final granted = await android.requestNotificationsPermission();
    return granted ?? false;
  }

  /// Plant Erinnerungen für eine Frist: je Vorlauf-Tag eine Benachrichtigung
  /// um 09:00 lokaler Zeit. Vergangene Zeitpunkte werden übersprungen.
  Future<void> scheduleDeadline({
    required ReminderRequest request,
    required List<int> leadDays,
  }) async {
    await initialize();
    for (final lead in leadDays) {
      final date = DateTime(
        request.deadline.year,
        request.deadline.month,
        request.deadline.day - lead,
      );
      await _scheduleAt(request, leadDaysKey(lead), date);
    }
  }

  /// Plant Erinnerungen an expliziten Daten (benutzerdefinierte
  /// Erinnerungen, Schema v4): [datesByKey] ordnet jedem
  /// Vorlauf-Schlüssel (siehe [customReminderKey]) sein bereits
  /// berechnetes Erinnerungsdatum zu. Uhrzeit 09:00 lokale Zeit,
  /// vergangene Zeitpunkte werden übersprungen.
  Future<void> scheduleReminderDates({
    required ReminderRequest request,
    required Map<String, DateTime> datesByKey,
  }) async {
    await initialize();
    for (final entry in datesByKey.entries) {
      await _scheduleAt(request, entry.key, entry.value);
    }
  }

  /// Eine Benachrichtigung um 09:00 lokaler Zeit an [date] planen;
  /// Zeitpunkte in der Vergangenheit werden übersprungen.
  Future<void> _scheduleAt(
    ReminderRequest request,
    String leadKey,
    DateTime date,
  ) async {
    final at = DateTime(date.year, date.month, date.day, 9);
    if (at.isBefore(DateTime.now())) return;
    final tzDate = tz.TZDateTime.from(at, tz.local);
    await _plugin.zonedSchedule(
      request.notificationId(leadKey),
      request.title,
      request.body,
      tzDate,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: _channelDescription,
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: request.payload,
    );
  }

  /// Entfernt alle Erinnerungen einer Entität für die gegebenen
  /// Vorlauf-Schlüssel (feste Reihen über [leadDaysKey], benutzerdefinierte
  /// über [customReminderKey]).
  Future<void> cancelForEntity({
    required String entityType,
    required String entityId,
    required List<String> leadKeys,
  }) async {
    await initialize();
    for (final key in leadKeys) {
      final id = '${entityType}_${entityId}_$key'.hashCode & 0x7fffffff;
      await _plugin.cancel(id);
    }
  }

  /// Entfernt alle geplanten Erinnerungen (vor Neu-Planung/Restore).
  Future<void> cancelAll() async {
    await initialize();
    await _plugin.cancelAll();
  }
}
