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

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/daos/handover_dao.dart';
import '../../../core/database/daos/ledger_dao.dart';
import '../../../core/utils/user_error.dart';
import '../../../l10n/generated/app_localizations.dart';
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
      // Audit-Texte in der aktiven UI-Sprache (§10.20).
      l10n: context.l10n,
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
    final l10n = context.l10n;
    setState(() {
      _rescheduling = true;
      _rescheduleMessage = null;
    });
    try {
      await ref.read(reminderSyncProvider).rescheduleAll();
      if (!mounted) return;
      setState(() {
        _rescheduling = false;
        _rescheduleMessage = l10n.healthRescheduleSuccess;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _rescheduling = false;
        _rescheduleMessage = userErrorText(
          e,
          fallback: l10n.healthRescheduleFailedFallback,
          l10n: l10n,
        );
      });
    }
  }

  Future<void> _deleteOrphans() async {
    final l10n = context.l10n;
    final report = _report;
    if (report == null || report.orphanFiles.isEmpty) return;
    final orphans = report.orphanFiles;
    final listed = orphans.take(AuditCheckResult.maxExamples).join('\n');
    final ok = await showConfirmDialog(
      context,
      title: l10n.healthDeleteOrphansTitle,
      message:
          '${l10n.healthDeleteOrphansIntro(orphans.length, listed)}'
          '${orphans.length > AuditCheckResult.maxExamples ? l10n.healthDeleteOrphansMore(orphans.length - AuditCheckResult.maxExamples) : ''}'
          '${l10n.healthDeleteOrphansIrreversible}',
      confirmLabel: l10n.healthDeletePermanently,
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
          ? l10n.healthDeletedMessage(result.deleted.length)
          : l10n.healthDeletedPartialMessage(
              result.deleted.length,
              result.failed.length,
            ),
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

  String _labelFor(AppLocalizations l10n, AuditStatus status) =>
      switch (status) {
        AuditStatus.ok => l10n.healthStatusOk,
        AuditStatus.warning => l10n.healthStatusWarning,
        AuditStatus.error => l10n.commonError,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.healthTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: l10n.healthRerunTooltip,
            onPressed: _running ? null : _runAudit,
          ),
        ],
      ),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    final l10n = context.l10n;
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
                  fallback: l10n.healthAuditFailedFallback,
                  l10n: l10n,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: _runAudit,
                child: Text(l10n.commonRetry),
              ),
            ],
          ),
        ),
      );
    }
    final report = _report;
    if (report == null) {
      return Center(child: Text(l10n.healthNoResult));
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          leading: Icon(
            _iconFor(report.overall),
            color: _colorFor(context, report.overall),
          ),
          title: Text(
            l10n.healthOverallTitle(_labelFor(l10n, report.overall)),
          ),
          subtitle: Text(
            l10n.healthOverallSummary(
              report.countOf(AuditStatus.error),
              report.countOf(AuditStatus.ok),
              report.countOf(AuditStatus.warning),
            ),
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
              title: Text('${check.title} — ${_labelFor(l10n, check.status)}'),
              subtitle: Text(check.detail),
              isThreeLine: false,
            ),
          ),
        SectionHeader(l10n.healthRepairSection),
        ListTile(
          title: Text(l10n.healthRepairNote),
        ),
        ListTile(
          leading: const Icon(Icons.notifications_active_outlined),
          title: Text(l10n.healthRescheduleTitle),
          subtitle: Text(
            _rescheduleMessage ?? l10n.healthRescheduleSubtitle,
          ),
          trailing: _rescheduling
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : FilledButton(
                  onPressed: _rescheduleReminders,
                  child: Text(l10n.healthRescheduleAction),
                ),
        ),
        ListTile(
          leading: const Icon(Icons.delete_sweep_outlined),
          title: Text(
            l10n.healthDeleteOrphansTitleCount(report.orphanFiles.length),
          ),
          subtitle: Text(l10n.healthDeleteOrphansSubtitle),
          trailing: _deletingOrphans
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : FilledButton(
                  onPressed: report.orphanFiles.isEmpty ? null : _deleteOrphans,
                  child: Text(l10n.healthDeleteAction),
                ),
        ),
      ],
    );
  }
}
