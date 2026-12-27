/// Einstellungen: Theme-Modus, Erinnerungs-Vorlauf, EXIF-Standard,
/// Backup-Erinnerung, Update-Prüfung (inkl. „Offline-Modus
/// erzwingen") und ein Diagnose-Bereich zum Kopieren (es wird
/// nichts gesendet; der einzige Netz-Zugriff der App ist die
/// Update-Prüfung, Spezifikation §13).
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/daos/settings_dao.dart';
import '../../../core/update/app_version.dart';
import '../../../core/update/update_service.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _themeMode = 'system';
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
          _updateCheckMessage = 'Version ${info.version} ist verfügbar.';
        case UpdateUpToDate():
          _updateCheckMessage = 'Du bist auf dem neuesten Stand.';
        case UpdateCheckBlocked():
          _updateCheckMessage =
              'Die Update-Prüfung ist durch den erzwungenen '
              'Offline-Modus blockiert.';
        case UpdateCheckFailed():
          _updateCheckMessage =
              'Prüfung gerade nicht möglich (kein Netz oder Server '
              'nicht erreichbar) — die App läuft offline normal weiter.';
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
    final lead = await dao.get(SettingKeys.reminderLeadDays) ?? '14,3';
    final exif = await dao.getBool(SettingKeys.stripExif, defaultValue: true);
    final reminder = await dao.getBool(SettingKeys.backupReminderEnabled,
        defaultValue: true);
    final forceOffline =
        await dao.getBool(SettingKeys.forceOffline, defaultValue: false);
    if (mounted) {
      setState(() {
        _themeMode = theme;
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
    final dao = ref.watch(settingsDaoProvider);
    if (!_loaded) {
      return Scaffold(
        appBar: AppBar(title: const Text('Einstellungen')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Einstellungen')),
      body: ListView(
        children: [
          const SectionHeader('Darstellung'),
          RadioGroup<String>(
            groupValue: _themeMode,
            onChanged: (v) async {
              if (v == null) return;
              setState(() => _themeMode = v);
              await dao.set(SettingKeys.themeMode, v);
            },
            child: const Column(
              children: [
                RadioListTile<String>(
                  value: 'system',
                  title: Text('Systemstandard'),
                ),
                RadioListTile<String>(
                  value: 'light',
                  title: Text('Hell'),
                ),
                RadioListTile<String>(
                  value: 'dark',
                  title: Text('Dunkel'),
                ),
              ],
            ),
          ),
          const SectionHeader('Erinnerungen'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextFormField(
              initialValue: _leadDays,
              decoration: const InputDecoration(
                labelText: 'Erinnerungs-Vorlauf (Tage, kommagetrennt)',
                helperText: 'Z. B. „14,3“ = 14 und 3 Tage vor der Frist. '
                    'Es werden ungenaue Alarme verwendet (kein exakter '
                    'Wecker), Erinnerungen kommen gegen 09:00 Uhr.',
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
                    showMessage(context,
                        'Bitte nur ganze Zahlen, kommagetrennt angeben — '
                        'nicht gespeichert.');
                  }
                  return;
                }
                if (values.isEmpty) {
                  if (context.mounted) {
                    showMessage(context,
                        'Bitte mindestens einen gültigen Vorlauf angeben.');
                  }
                  return;
                }
                await dao.set(
                    SettingKeys.reminderLeadDays, values.join(','));
                if (context.mounted) {
                  showMessage(context, 'Vorlauf gespeichert.');
                }
              },
            ),
          ),
          SwitchListTile(
            value: _backupReminder,
            title: const Text('Backup-Erinnerung auf dem Startbildschirm'),
            subtitle: const Text(
                'Hinweis, wenn noch nie oder seit über 30 Tagen kein '
                'Backup erstellt wurde.'),
            onChanged: (v) async {
              setState(() => _backupReminder = v);
              await dao.setBool(SettingKeys.backupReminderEnabled, v);
            },
          ),
          const SectionHeader('Fotos'),
          SwitchListTile(
            value: _stripExif,
            title: const Text('EXIF-Daten beim Import entfernen (Standard)'),
            subtitle: const Text(
                'Entfernt u. a. GPS-Positionen aus importierten Fotos. '
                'Pro Foto im Importdialog änderbar.'),
            onChanged: (v) async {
              setState(() => _stripExif = v);
              await dao.setBool(SettingKeys.stripExif, v);
            },
          ),
          const SectionHeader('Updates'),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Installierte Version'),
            subtitle: Text('$appVersionName (Build $appBuildNumber)'),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Die App arbeitet vollständig offline. Nur die '
              'Update-Prüfung nutzt das Internet: Sie lädt eine kleine '
              'Versionsdatei und vergleicht die Version — es werden '
              'keine Daten von deinem Gerät gesendet. Updates lädst '
              'du selbst über die Release-Seite; die App installiert '
              'nichts von selbst.',
            ),
          ),
          SwitchListTile(
            value: _forceOffline,
            title: const Text('Offline-Modus erzwingen'),
            subtitle: const Text(
                'Blockiert die Update-Prüfung vollständig: Es findet '
                'keinerlei Internet-Zugriff statt — auch nicht bei '
                '„Nach Updates suchen".'),
            onChanged: (v) async {
              setState(() => _forceOffline = v);
              await dao.setBool(SettingKeys.forceOffline, v);
            },
          ),
          if (_forceOffline)
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Text(
                'Die Update-Prüfung ist durch den erzwungenen '
                'Offline-Modus blockiert.',
              ),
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
              label: const Text('Nach Updates suchen'),
            ),
          ),
          if (_updateCheckMessage != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Text(_updateCheckMessage!),
            ),
          const SectionHeader('Diagnose'),
          ListTile(
            leading: const Icon(Icons.copy_outlined),
            title: const Text('Diagnoseinfos kopieren'),
            subtitle: const Text(
                'Kopiert App-Version und Geräteinfos in die Zwischenablage. '
                'Es wird nichts automatisch gesendet.'),
            onTap: () async {
              final info = 'UmzugTresor $appVersionName '
                  '(Build $appBuildNumber)\n'
                  'Schema-Version: '
                  '${ref.read(databaseProvider).schemaVersion}\n'
                  'Plattform: Android (offline)';
              await Clipboard.setData(ClipboardData(text: info));
              if (context.mounted) {
                showMessage(context, 'Diagnoseinfos kopiert.');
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
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Version ${info.version} ist verfügbar',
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
                  showMessage(context,
                      'Der Browser konnte nicht geöffnet werden — '
                      'bitte die Adresse oben manuell aufrufen.');
                }
              },
              icon: const Icon(Icons.open_in_browser),
              label: const Text('Release-Seite öffnen'),
            ),
          ],
        ),
      ),
    );
  }
}
