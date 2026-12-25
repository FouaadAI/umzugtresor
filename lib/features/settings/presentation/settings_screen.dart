/// Einstellungen: Theme-Modus, Erinnerungs-Vorlauf, EXIF-Standard,
/// Backup-Erinnerung und ein Diagnose-Bereich zum Kopieren (es wird
/// nichts gesendet — die App hat keine Netzberechtigung).
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/daos/settings_dao.dart';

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
  bool _loaded = false;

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
    if (mounted) {
      setState(() {
        _themeMode = theme;
        _leadDays = lead;
        _stripExif = exif;
        _backupReminder = reminder;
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
          RadioListTile<String>(
            value: 'system',
            groupValue: _themeMode,
            title: const Text('Systemstandard'),
            onChanged: (v) async {
              setState(() => _themeMode = v!);
              await dao.set(SettingKeys.themeMode, v!);
            },
          ),
          RadioListTile<String>(
            value: 'light',
            groupValue: _themeMode,
            title: const Text('Hell'),
            onChanged: (v) async {
              setState(() => _themeMode = v!);
              await dao.set(SettingKeys.themeMode, v!);
            },
          ),
          RadioListTile<String>(
            value: 'dark',
            groupValue: _themeMode,
            title: const Text('Dunkel'),
            onChanged: (v) async {
              setState(() => _themeMode = v!);
              await dao.set(SettingKeys.themeMode, v!);
            },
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
                final cleaned = _leadDays
                    .split(',')
                    .map((s) => int.tryParse(s.trim()))
                    .whereType<int>()
                    .where((d) => d >= 0 && d <= 365)
                    .toList();
                if (cleaned.isEmpty) {
                  showMessage(context,
                      'Bitte mindestens einen gültigen Vorlauf angeben.');
                  return;
                }
                await dao.set(
                    SettingKeys.reminderLeadDays, cleaned.join(','));
                if (mounted) {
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
          const SectionHeader('Diagnose'),
          ListTile(
            leading: const Icon(Icons.copy_outlined),
            title: const Text('Diagnoseinfos kopieren'),
            subtitle: const Text(
                'Kopiert App-Version und Geräteinfos in die Zwischenablage. '
                'Es wird nichts automatisch gesendet.'),
            onTap: () async {
              const info = 'UmzugTresor 1.0.0\n'
                  'Schema-Version: 1\n'
                  'Plattform: Android (offline)';
              await Clipboard.setData(
                  const ClipboardData(text: info));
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
