/// Einstellungen: Theme-Modus, Sprache, Erinnerungs-Vorlauf,
/// EXIF-Standard, Backup-Erinnerung, Update-Prüfung (inkl.
/// „Offline-Modus erzwingen") und ein Diagnose-Bereich zum Kopieren
/// (es wird nichts gesendet; der einzige Netz-Zugriff der App ist
/// die Update-Prüfung, Spezifikation §13).
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/daos/settings_dao.dart';
import '../../../core/l10n/app_locales.dart';
import '../../../core/update/app_version.dart';
import '../../../core/update/update_service.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _themeMode = 'system';
  String _language = '';
  String _leadDays = '14,3';
  bool _stripExif = true;
  bool _backupReminder = true;
  bool _forceOffline = false;
  bool _loaded = false;
  bool _checkingUpdate = false;
  String? _updateCheckMessage;

  /// Manuelle Update-Prüfung: Ergebnis wird als Text angezeigt; bei
  /// einem Fund zusätzlich der Hinweis-Bereich befüllt. Fehler sind
  /// kein Problem — die App läuft offline normal weiter.
  Future<void> _checkForUpdates() async {
    final l10n = context.l10n;
    setState(() {
      _checkingUpdate = true;
      _updateCheckMessage = null;
    });
    final result = await ref.read(updateCheckerProvider).check();
    if (!mounted) return;
    setState(() {
      _checkingUpdate = false;
      switch (result) {
        case UpdateAvailable(:final info):
          ref.read(availableUpdateProvider.notifier).state = info;
          _updateCheckMessage =
              l10n.settingsUpdateAvailableMessage(info.version.toString());
        case UpdateUpToDate():
          _updateCheckMessage = l10n.settingsUpdateUpToDate;
        case UpdateCheckBlocked():
          _updateCheckMessage = l10n.settingsUpdateBlockedOffline;
        case UpdateCheckFailed():
          _updateCheckMessage = l10n.settingsUpdateCheckFailed;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final dao = ref.read(settingsDaoProvider);
    final theme = await dao.get(SettingKeys.themeMode) ?? 'system';
    final language = await dao.get(SettingKeys.appLanguage) ?? '';
    final lead = await dao.get(SettingKeys.reminderLeadDays) ?? '14,3';
    final exif = await dao.getBool(SettingKeys.stripExif, defaultValue: true);
    final reminder = await dao.getBool(SettingKeys.backupReminderEnabled,
        defaultValue: true);
    final forceOffline =
        await dao.getBool(SettingKeys.forceOffline, defaultValue: false);
    if (mounted) {
      setState(() {
        _themeMode = theme;
        _language = language;
        _leadDays = lead;
        _stripExif = exif;
        _backupReminder = reminder;
        _forceOffline = forceOffline;
        _loaded = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final dao = ref.watch(settingsDaoProvider);
    // Effektive Sprachwahl: der Setting-Stream (languageSettingProvider)
    // ist massgeblich, der geladene Startwert nur der Rueckfall, bis der
    // Stream liefert. Nach dem Schreiben reagiert der appLocaleProvider
    // auf den Stream und die UI schaltet sofort um.
    final languageValue =
        ref.watch(languageSettingProvider).valueOrNull ?? _language;
    if (!_loaded) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.settings)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView(
        children: [
          SectionHeader(l10n.settingsSectionAppearance),
          RadioGroup<String>(
            groupValue: _themeMode,
            onChanged: (v) async {
              if (v == null) return;
              setState(() => _themeMode = v);
              await dao.set(SettingKeys.themeMode, v);
            },
            child: Column(
              children: [
                RadioListTile<String>(
                  value: 'system',
                  title: Text(l10n.settingsThemeSystem),
                ),
                RadioListTile<String>(
                  value: 'light',
                  title: Text(l10n.settingsThemeLight),
                ),
                RadioListTile<String>(
                  value: 'dark',
                  title: Text(l10n.settingsThemeDark),
                ),
              ],
            ),
          ),
          SectionHeader(l10n.settingsLanguage),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(l10n.settingsLanguageHint),
          ),
          RadioGroup<String>(
            groupValue: languageValue,
            onChanged: (v) async {
              if (v == null) return;
              setState(() => _language = v);
              await dao.set(SettingKeys.appLanguage, v);
            },
            child: Column(
              children: [
                RadioListTile<String>(
                  value: '',
                  title: Text(l10n.settingsLanguageSystem),
                ),
                for (final locale in kSupportedLocales)
                  RadioListTile<String>(
                    value: localeToSettingValue(locale),
                    title: Text(
                      kLanguageNativeNames[localeToSettingValue(locale)] ??
                          localeToSettingValue(locale),
                    ),
                  ),
              ],
            ),
          ),
          SectionHeader(l10n.settingsSectionReminders),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextFormField(
              initialValue: _leadDays,
              decoration: InputDecoration(
                labelText: l10n.settingsReminderLeadLabel,
                helperText: l10n.settingsReminderLeadHelper,
              ),
              keyboardType: TextInputType.text,
              onChanged: (v) => _leadDays = v,
              onEditingComplete: () async {
                // Werte werden übernommen, wie sie eingegeben wurden —
                // kein stilles Wegfiltern (früher: nur 0–365 übernommen,
                // Rest kommentarlos verworfen). Nicht parsebare Einträge
                // führen zu einer sichtbaren Rückmeldung, gespeichert
                // wird dann nichts.
                final tokens = _leadDays
                    .split(',')
                    .map((s) => s.trim())
                    .where((s) => s.isNotEmpty)
                    .toList();
                final values = <int>[];
                var hasInvalid = false;
                for (final token in tokens) {
                  final parsed = int.tryParse(token);
                  if (parsed == null) {
                    hasInvalid = true;
                  } else {
                    values.add(parsed);
                  }
                }
                if (hasInvalid) {
                  if (context.mounted) {
                    showMessage(context, l10n.settingsReminderLeadInvalid);
                  }
                  return;
                }
                if (values.isEmpty) {
                  if (context.mounted) {
                    showMessage(context, l10n.settingsReminderLeadEmpty);
                  }
                  return;
                }
                await dao.set(
                    SettingKeys.reminderLeadDays, values.join(','));
                if (context.mounted) {
                  showMessage(context, l10n.settingsReminderLeadSaved);
                }
              },
            ),
          ),
          SwitchListTile(
            value: _backupReminder,
            title: Text(l10n.settingsBackupReminderTitle),
            subtitle: Text(l10n.settingsBackupReminderSubtitle),
            onChanged: (v) async {
              setState(() => _backupReminder = v);
              await dao.setBool(SettingKeys.backupReminderEnabled, v);
            },
          ),
          SectionHeader(l10n.settingsSectionPhotos),
          SwitchListTile(
            value: _stripExif,
            title: Text(l10n.settingsStripExifTitle),
            subtitle: Text(l10n.settingsStripExifSubtitle),
            onChanged: (v) async {
              setState(() => _stripExif = v);
              await dao.setBool(SettingKeys.stripExif, v);
            },
          ),
          SectionHeader(l10n.settingsSectionUpdates),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(l10n.settingsInstalledVersion),
            subtitle: Text(
              l10n.settingsVersionBuild(appBuildNumber, appVersionName),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(l10n.settingsUpdateInfoText),
          ),
          SwitchListTile(
            value: _forceOffline,
            title: Text(l10n.settingsForceOfflineTitle),
            subtitle: Text(l10n.settingsForceOfflineSubtitle),
            onChanged: (v) async {
              setState(() => _forceOffline = v);
              await dao.setBool(SettingKeys.forceOffline, v);
            },
          ),
          if (_forceOffline)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Text(l10n.settingsUpdateBlockedOffline),
            ),
          if (ref.watch(availableUpdateProvider) case final updateInfo?)
            ...[
            const SizedBox(height: 8),
            _UpdateAvailableTile(info: updateInfo),
          ],
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: OutlinedButton.icon(
              onPressed: _checkingUpdate ? null : _checkForUpdates,
              icon: _checkingUpdate
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.system_update_outlined),
              label: Text(l10n.settingsCheckUpdates),
            ),
          ),
          if (_updateCheckMessage != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Text(_updateCheckMessage!),
            ),
          SectionHeader(l10n.settingsSectionDiagnostics),
          ListTile(
            leading: const Icon(Icons.copy_outlined),
            title: Text(l10n.settingsCopyDiagnostics),
            subtitle: Text(l10n.settingsCopyDiagnosticsSubtitle),
            onTap: () async {
              final info = l10n.settingsDiagnosticsInfo(
                appBuildNumber,
                ref.read(databaseProvider).schemaVersion,
                appVersionName,
              );
              await Clipboard.setData(ClipboardData(text: info));
              if (context.mounted) {
                showMessage(context, l10n.settingsDiagnosticsCopied);
              }
            },
          ),
        ],
      ),
    );
  }
}

/// Hinweis-Karte, wenn eine neuere Version verfügbar ist: zeigt
/// Version + Hinweise und öffnet die Release-Seite im Browser.
/// Heruntergeladen oder installiert wird durch die App nichts.
class _UpdateAvailableTile extends StatelessWidget {
  const _UpdateAvailableTile({required this.info});

  final UpdateInfo info;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.settingsUpdateAvailable(info.version.toString()),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (info.notes.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(info.notes),
            ],
            const SizedBox(height: 8),
            SelectableText(
              info.url.toString(),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: () async {
                final ok = await launchUrl(
                  info.url,
                  mode: LaunchMode.externalApplication,
                );
                if (!ok && context.mounted) {
                  showMessage(context, l10n.settingsBrowserOpenFailed);
                }
              },
              icon: const Icon(Icons.open_in_browser),
              label: Text(l10n.settingsOpenReleasePage),
            ),
          ],
        ),
      ),
    );
  }
}
