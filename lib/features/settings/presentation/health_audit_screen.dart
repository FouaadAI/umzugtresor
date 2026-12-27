/// Gesundheits- & Schutz-Audit (Paket 4, Teil B): zeigt das Ergebnis
/// des rein lesenden [HealthAuditService] je Prüfpunkt mit Status,
/// echten Zahlen und Beispielen. Reparatur-Aktionen gibt es nur zwei
/// und nur auf ausdrückliche Nutzer-Aktion: „Erinnerungen neu
/// planen" und „Verwaiste Dateien löschen" (erst nach Auflistung +
/// Bestätigungsdialog). Der Audit selbst verändert nichts.
library;

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/daos/handover_dao.dart';
import '../../../core/database/daos/ledger_dao.dart';
import '../../../core/utils/user_error.dart';
import '../../handover/application/handover_service.dart';
import '../application/health_audit_service.dart';

class HealthAuditScreen extends ConsumerStatefulWidget {
  const HealthAuditScreen({super.key});

  @override
  ConsumerState<HealthAuditScreen> createState() => _HealthAuditScreenState();
}

class _HealthAuditScreenState extends ConsumerState<HealthAuditScreen> {
  HealthAuditReport? _report;
  Object? _loadError;
  bool _running = false;
  bool _rescheduling = false;
  String? _rescheduleMessage;
  bool _deletingOrphans = false;

  @override
  void initState() {
    super.initState();
    _runAudit();
  }

  HealthAuditService _buildService() {
    final plugin = FlutterLocalNotificationsPlugin();
    return HealthAuditService(
      db: ref.read(databaseProvider),
      mediaStore: ref.read(mediaStoreProvider),
      settingsDao: ref.read(settingsDaoProvider),
      // HandoverService wird hier aus den vorhandenen DAOs gebaut,
      // statt providers.dart anzufassen (Paket-4-Vorgabe).
      handoverService: HandoverService(
        dao: HandoverDao(ref.read(databaseProvider)),
        ledgerDao: LedgerDao(ref.read(databaseProvider)),
        mediaStore: ref.read(mediaStoreProvider),
      ),
      notificationPermissionChecker: () async {
        final android = plugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();
        if (android == null) return null;
        return android.areNotificationsEnabled();
      },
    );
  }

  Future<void> _runAudit() async {
    setState(() {
      _running = true;
      _loadError = null;
    });
    try {
      final report = await _buildService().runAudit();
      if (!mounted) return;
      setState(() {
        _report = report;
        _running = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadError = e;
        _running = false;
      });
    }
  }

  Future<void> _rescheduleReminders() async {
    setState(() {
      _rescheduling = true;
      _rescheduleMessage = null;
    });
    try {
      await ref.read(reminderSyncProvider).rescheduleAll();
      if (!mounted) return;
      setState(() {
        _rescheduling = false;
        _rescheduleMessage =
            'Erinnerungen wurden neu geplant. Hinweis: Fehler des '
            'Benachrichtigungs-Plugins werden von der Erinnerungs-'
            'Synchronisation intern protokolliert und nicht als '
            'Ausnahme weitergereicht — ein stiller Plugin-Fehler '
            'kann hier daher nicht einzeln ausgewiesen werden.';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _rescheduling = false;
        _rescheduleMessage = userErrorText(
          e,
          fallback:
              'Erinnerungen konnten nicht neu geplant werden. '
              'Bitte versuche es erneut.',
        );
      });
    }
  }

  Future<void> _deleteOrphans() async {
    final report = _report;
    if (report == null || report.orphanFiles.isEmpty) return;
    final orphans = report.orphanFiles;
    final listed = orphans.take(AuditCheckResult.maxExamples).join('\n');
    final ok = await showConfirmDialog(
      context,
      title: 'Verwaiste Dateien löschen?',
      message:
          '${orphans.length} Datei(en) ohne Datenbank-Eintrag '
          'werden endgültig gelöscht:\n\n$listed'
          '${orphans.length > AuditCheckResult.maxExamples ? '\n… und '
                    '${orphans.length - AuditCheckResult.maxExamples} weitere' : ''}'
          '\n\nDas kann nicht rückgängig gemacht werden.',
      confirmLabel: 'Endgültig löschen',
    );
    if (!ok || !mounted) return;
    setState(() => _deletingOrphans = true);
    final result = await deleteOrphanFiles(
      mediaStore: ref.read(mediaStoreProvider),
      orphans: orphans,
    );
    if (!mounted) return;
    setState(() => _deletingOrphans = false);
    showMessage(
      context,
      result.failed.isEmpty
          ? '${result.deleted.length} verwaiste Datei(en) gelöscht.'
          : '${result.deleted.length} gelöscht, ${result.failed.length} '
                'konnten nicht gelöscht werden.',
    );
    await _runAudit();
  }

  IconData _iconFor(AuditStatus status) => switch (status) {
    AuditStatus.ok => Icons.verified_outlined,
    AuditStatus.warning => Icons.warning_amber_outlined,
    AuditStatus.error => Icons.error_outline,
  };

  Color? _colorFor(BuildContext context, AuditStatus status) =>
      switch (status) {
        AuditStatus.ok => null,
        AuditStatus.warning => Colors.orange,
        AuditStatus.error => Theme.of(context).colorScheme.error,
      };

  String _labelFor(AuditStatus status) => switch (status) {
    AuditStatus.ok => 'OK',
    AuditStatus.warning => 'Warnung',
    AuditStatus.error => 'Fehler',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gesundheits- & Schutz-Audit'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Audit erneut ausführen',
            onPressed: _running ? null : _runAudit,
          ),
        ],
      ),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_running && _report == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_loadError != null && _report == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 40),
              const SizedBox(height: 12),
              Text(
                userErrorText(
                  _loadError!,
                  fallback: 'Der Audit konnte nicht ausgeführt werden.',
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: _runAudit,
                child: const Text('Erneut versuchen'),
              ),
            ],
          ),
        ),
      );
    }
    final report = _report;
    if (report == null) {
      return const Center(child: Text('Kein Audit-Ergebnis verfügbar.'));
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          leading: Icon(
            _iconFor(report.overall),
            color: _colorFor(context, report.overall),
          ),
          title: Text('Gesamtergebnis: ${_labelFor(report.overall)}'),
          subtitle: Text(
            '${report.countOf(AuditStatus.ok)} OK · '
            '${report.countOf(AuditStatus.warning)} Warnung(en) · '
            '${report.countOf(AuditStatus.error)} Fehler. '
            'Der Audit ist rein lesend und verändert nichts.',
          ),
        ),
        if (_running) const LinearProgressIndicator(),
        for (final check in report.checks)
          Card(
            child: ListTile(
              leading: Icon(
                _iconFor(check.status),
                color: _colorFor(context, check.status),
              ),
              title: Text('${check.title} — ${_labelFor(check.status)}'),
              subtitle: Text(check.detail),
              isThreeLine: false,
            ),
          ),
        const SectionHeader('Reparatur-Aktionen'),
        const ListTile(
          title: Text(
            'Nur auf deine ausdrückliche Aktion — der Audit '
            'selbst repariert und löscht nichts.',
          ),
        ),
        ListTile(
          leading: const Icon(Icons.notifications_active_outlined),
          title: const Text('Erinnerungen neu planen'),
          subtitle: Text(
            _rescheduleMessage ??
                'Plant alle Erinnerungen aus dem aktuellen Datenbestand '
                    'neu (ReminderSync.rescheduleAll).',
          ),
          trailing: _rescheduling
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : FilledButton(
                  onPressed: _rescheduleReminders,
                  child: const Text('Neu planen'),
                ),
        ),
        ListTile(
          leading: const Icon(Icons.delete_sweep_outlined),
          title: Text(
            'Verwaiste Dateien löschen (${report.orphanFiles.length})',
          ),
          subtitle: const Text(
            'Listet die Dateien vorher auf und löscht erst nach '
            'deiner ausdrücklichen Bestätigung im Dialog.',
          ),
          trailing: _deletingOrphans
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : FilledButton(
                  onPressed: report.orphanFiles.isEmpty ? null : _deleteOrphans,
                  child: const Text('Löschen …'),
                ),
        ),
      ],
    );
  }
}
