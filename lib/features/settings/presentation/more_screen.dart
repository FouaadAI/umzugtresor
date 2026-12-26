/// „Mehr“-Tab: Einstieg zu Suche, Einstellungen, Backup, Speicher und
/// Rechtlichem.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/update/app_version.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mehr')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.article_outlined),
            title: const Text('Vorlagen & Lebenslauf'),
            subtitle: const Text('Lebenslauf, Kündigungen, Rechnung und '
                'mehr — Design wählen, ausfüllen, als PDF speichern'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/templates'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.search),
            title: const Text('Suche'),
            subtitle: const Text('Alle Module durchsuchen (lokal, FTS5)'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/search'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: const Text('Einstellungen'),
            subtitle: const Text('Design, Erinnerungen, Foto-Import'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings'),
          ),
          ListTile(
            leading: const Icon(Icons.backup_outlined),
            title: const Text('Backup & Wiederherstellung'),
            subtitle: const Text('Verschlüsseltes .utvault-Backup erstellen '
                'oder einspielen'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/backup'),
          ),
          ListTile(
            leading: const Icon(Icons.storage_outlined),
            title: const Text('Speicher & Integrität'),
            subtitle:
                const Text('Speicherverbrauch und Dateiprüfung ansehen'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/storage'),
          ),
          ListTile(
            leading: const Icon(Icons.gavel_outlined),
            title: const Text('Rechtliches & Hinweise'),
            subtitle: const Text('Haftungshinweise, Fristen, Datenschutz'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/legal'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text('UmzugTresor $appVersionName'),
            subtitle: const Text(
              'Offline-first · kein Konto · keine Werbung · kein Tracking. '
              'Alle Daten bleiben auf diesem Gerät; Internet nutzt die '
              'App nur für die Update-Prüfung.',
            ),
          ),
        ],
      ),
    );
  }
}
