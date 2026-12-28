/// DAO für App-Einstellungen (Schlüssel/Wert). Keine Secrets hier ablegen.
library;


import '../database.dart';

/// Bekannte Einstellungsschlüssel.
abstract final class SettingKeys {
  /// Theme-Modus: system | light | dark
  static const themeMode = 'theme_mode';

  /// Erinnerungs-Vorlauf in Tagen (kommagetrennt), z. B. "14,3".
  static const reminderLeadDays = 'reminder_lead_days';

  /// EXIF beim Foto-Import entfernen (Standard: an).
  static const stripExif = 'strip_exif';

  /// Onboarding wurde gesehen.
  static const onboardingSeen = 'onboarding_seen';

  /// Zeitpunkt des letzten Backups (Unix-Millis), für die Backup-Erinnerung.
  static const lastBackupAt = 'last_backup_at';

  /// Backup-Erinnerung aktiviert.
  static const backupReminderEnabled = 'backup_reminder_enabled';

  /// Offline-Modus erzwingen: blockiert jede Update-Prüfung (§13) —
  /// bei aktivem Schalter findet keinerlei Netzaufruf statt.
  static const forceOffline = 'force_offline';

  /// Manuell gewählte App-Sprache (§10.20): leer/fehlend = System,
  /// sonst ein Sprach-Tag aus `app_locales.dart` (z. B. „ar“).
  static const appLanguage = 'app_language';
}

class SettingsDao {
  SettingsDao(this._db);

  final AppDatabase _db;

  Future<String?> get(String key) async {
    final row = await (_db.select(_db.appSettings)
          ..where((t) => t.key.equals(key)))
        .getSingleOrNull();
    return row?.value;
  }

  Stream<String?> watch(String key) {
    return (_db.select(_db.appSettings)..where((t) => t.key.equals(key)))
        .watchSingleOrNull()
        .map((row) => row?.value);
  }

  Future<void> set(String key, String value) async {
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(key: key, value: value),
        );
  }

  Future<bool> getBool(String key, {bool defaultValue = false}) async {
    final raw = await get(key);
    if (raw == null) return defaultValue;
    return raw == 'true' || raw == '1';
  }

  Future<void> setBool(String key, bool value) =>
      set(key, value ? 'true' : 'false');

  Future<int?> getInt(String key) async {
    final raw = await get(key);
    return raw == null ? null : int.tryParse(raw);
  }

  Future<void> setInt(String key, int value) => set(key, value.toString());
}
