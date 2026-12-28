/// „Mehr“-Tab: Einstieg zu Suche, Einstellungen, Backup, Speicher und
/// Rechtlichem.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../core/update/app_version.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navMore)),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.article_outlined),
            title: Text(l10n.moreTemplatesTitle),
            subtitle: Text(l10n.moreTemplatesSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/templates'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.search),
            title: Text(l10n.search),
            subtitle: Text(l10n.moreSearchSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/search'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: Text(l10n.settings),
            subtitle: Text(l10n.moreSettingsSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings'),
          ),
          ListTile(
            leading: const Icon(Icons.backup_outlined),
            title: Text(l10n.backupTitle),
            subtitle: Text(l10n.moreBackupSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/backup'),
          ),
          ListTile(
            leading: const Icon(Icons.storage_outlined),
            title: Text(l10n.storageTitle),
            subtitle: Text(l10n.moreStorageSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/storage'),
          ),
          ListTile(
            leading: const Icon(Icons.gavel_outlined),
            title: Text(l10n.legalTitle),
            subtitle: Text(l10n.moreLegalSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/legal'),
          ),
          ListTile(
            leading: const Icon(Icons.translate_outlined),
            title: Text(l10n.termAidTitle),
            subtitle: Text(l10n.termAidEntrySubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/term-aid'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(l10n.moreVersionTitle(appVersionName)),
            subtitle: Text(l10n.moreAboutText),
          ),
        ],
      ),
    );
  }
}
