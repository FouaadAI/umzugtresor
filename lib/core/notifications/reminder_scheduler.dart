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

  /// Das Fristdatum (Tagesebene); erinnert wird [leadDays] Tage vorher.
  final DateTime deadline;

  /// Deep-Link-Payload, z. B. `"/vault/doc/<id>"`.
  final String payload;

  /// Stabiler Benachrichtigungs-ID aus der Entität abgeleitet.
  int notificationId(int leadDays) =>
      '${entityType}_${entityId}_$leadDays'.hashCode & 0x7fffffff;
}

class ReminderScheduler {
  ReminderScheduler(this._plugin);

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  static const _channelId = 'fristen_erinnerungen';
  static const _channelName = 'Fristen-Erinnerungen';
  static const _channelDescription =
      'Erinnerungen an Kündigungs- und Ablauffristen (lokal, ohne Server).';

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
    final now = DateTime.now();
    for (final lead in leadDays) {
      final date = DateTime(
        request.deadline.year,
        request.deadline.month,
        request.deadline.day - lead,
        9,
      );
      if (date.isBefore(now)) continue;
      final tzDate = tz.TZDateTime.from(date, tz.local);
      await _plugin.zonedSchedule(
        request.notificationId(lead),
        request.title,
        request.body,
        tzDate,
        const NotificationDetails(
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
  }

  /// Entfernt alle Erinnerungen einer Entität (für die bekannten Vorläufe).
  Future<void> cancelForEntity({
    required String entityType,
    required String entityId,
    required List<int> leadDays,
  }) async {
    await initialize();
    for (final lead in leadDays) {
      final id = '${entityType}_${entityId}_$lead'.hashCode & 0x7fffffff;
      await _plugin.cancel(id);
    }
  }

  /// Entfernt alle geplanten Erinnerungen (vor Neu-Planung/Restore).
  Future<void> cancelAll() async {
    await initialize();
    await _plugin.cancelAll();
  }
}
