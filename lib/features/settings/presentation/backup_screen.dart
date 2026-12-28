/// Backup-Wizard (Paket 4): geführtes Erstellen in vier Schritten
/// (Übersicht → Bereichsauswahl → Passwort → Erstellen/Export) und
/// Wiederherstellen mit Vorschau. Teil-Backups ersetzen nur die
/// enthaltenen Bereiche; vor jedem Restore bietet der Wizard ein
/// Sicherheits-Backup des aktuellen Bestands an. Ein Voll-Restore
/// ersetzt alles und verlangt danach einen App-Neustart.
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/crypto/vault_packer.dart';
import '../../../core/database/daos/settings_dao.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/utils/validation.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/backup_service.dart';
import '../../../core/utils/user_error.dart';

/// Ergebnis des Sicherheits-Backup-Angebots vor einem Restore.
enum _SafetyChoice { create, skip, abort }

/// Lokalisierter Anzeigename eines Backup-Bereichs. Die Labels des
/// Enums in backup_service.dart bleiben die stabilen deutschen
/// Fallback-Namen; die UI zeigt die Übersetzung der aktuellen Locale.
String _areaLabel(AppLocalizations l10n, BackupArea area) => switch (area) {
      BackupArea.handover => l10n.navHandover,
      BackupArea.move => l10n.navMove,
      BackupArea.vault => l10n.navVault,
      BackupArea.settings => l10n.settings,
    };

class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  final _createPw1 = TextEditingController();
  final _createPw2 = TextEditingController();
  final _restorePw = TextEditingController();
  final Set<BackupArea> _selectedAreas = BackupArea.values.toSet();
  bool _understoodLoss = false;
  bool _busy = false;
  String? _status;
  BackupOverview? _overview;
  String? _overviewError;

  @override
  void initState() {
    super.initState();
    _loadOverview();
  }

  @override
  void dispose() {
    _createPw1.dispose();
    _createPw2.dispose();
    _restorePw.dispose();
    super.dispose();
  }

  Future<void> _loadOverview() async {
    try {
      final overview = await ref.read(backupServiceProvider).overview();
      if (mounted) setState(() => _overview = overview);
    } catch (e) {
      if (mounted) {
        setState(
          () => _overviewError = errorWithDetail(
            e,
            context.l10n.backupOverviewLoadFailed,
            l10n: context.l10n,
          ),
        );
      }
    }
  }

  bool get _isFullSelection =>
      _selectedAreas.length == BackupArea.values.length;

  Future<void> _create() async {
    final l10n = context.l10n;
    final pw = _createPw1.text;
    final error = validateBackupPassword(pw);
    if (error != null) {
      setState(() => _status = l10n.errPasswordTooShort);
      return;
    }
    if (pw != _createPw2.text) {
      setState(() => _status = l10n.backupPasswordsMismatch);
      return;
    }
    if (!_understoodLoss) {
      setState(() => _status = l10n.backupConfirmLossRequired);
      return;
    }
    if (_selectedAreas.isEmpty) {
      setState(() => _status = l10n.backupSelectAreaRequired);
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final file = await ref
          .read(backupServiceProvider)
          .createBackup(
            password: pw,
            areas: _isFullSelection ? null : _selectedAreas,
          );
      await ref
          .read(settingsDaoProvider)
          .setInt(
            SettingKeys.lastBackupAt,
            DateTime.now().millisecondsSinceEpoch,
          );
      final bytes = await file.readAsBytes();
      final outcome = await exportBytesViaSaf(
        fileName: file.path.split('/').last,
        bytes: bytes,
        fallbackSharePath: file.path,
      );
      setState(() {
        _status = switch (outcome) {
          ExportOutcome.saved => l10n.backupSaved,
          ExportOutcome.shared => l10n.backupShared,
          ExportOutcome.cancelled => l10n.backupExportCancelled,
        };
      });
      await _loadOverview();
    } catch (e) {
      setState(
        () => _status = errorWithDetail(e, l10n.backupFailed, l10n: l10n),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Bietet vor dem Restore ein Sicherheits-Backup des Bestands an.
  /// Erstellen braucht ein eigenes Passwort (Dialog); Ablehnen ist
  /// möglich, wird aber sichtbar vermerkt — kein stilles Überschreiben.
  Future<_SafetyChoice> _offerSafetyBackup() async {
    final l10n = context.l10n;
    final pwController = TextEditingController();
    try {
      final choice = await showDialog<_SafetyChoice>(
        context: context,
        builder: (context) => StatefulBuilder(
          builder: (context, setDialogState) => AlertDialog(
            title: Text(l10n.backupSafetyTitle),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.backupSafetyText),
                const SizedBox(height: 12),
                TextField(
                  controller: pwController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: l10n.backupSafetyPasswordLabel,
                  ),
                  onChanged: (_) => setDialogState(() {}),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(_SafetyChoice.abort),
                child: Text(l10n.cancel),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(_SafetyChoice.skip),
                child: Text(l10n.backupContinueWithout),
              ),
              FilledButton(
                onPressed: validateBackupPassword(pwController.text) == null
                    ? () => Navigator.of(context).pop(_SafetyChoice.create)
                    : null,
                child: Text(l10n.backupSaveAndContinue),
              ),
            ],
          ),
        ),
      );
      final result = choice ?? _SafetyChoice.abort;
      if (result == _SafetyChoice.create) {
        await ref
            .read(backupServiceProvider)
            .createSafetyBackup(password: pwController.text);
        await ref
            .read(settingsDaoProvider)
            .setInt(
              SettingKeys.lastBackupAt,
              DateTime.now().millisecondsSinceEpoch,
            );
        if (mounted) {
          setState(() => _status = l10n.backupSafetyCreated);
        }
      }
      return result;
    } finally {
      pwController.dispose();
    }
  }

  Future<void> _restore() async {
    final l10n = context.l10n;
    final path = await pickSingleFile(allowedExtensions: ['utvault']);
    if (path == null) return;
    final pw = _restorePw.text;
    if (pw.isEmpty) {
      setState(() => _status = l10n.backupEnterPasswordFirst);
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final bytes = await File(path).readAsBytes();
      final service = ref.read(backupServiceProvider);
      final BackupPreview preview;
      try {
        preview = await service.previewBackup(fileBytes: bytes, password: pw);
      } on VaultAuthenticationException {
        setState(() => _status = l10n.backupWrongPasswordOrCorrupt);
        return;
      } on VaultSchemaTooNewException {
        setState(() => _status = l10n.backupFromNewerVersion);
        return;
      }
      if (!mounted) return;
      final areaNames =
          preview.areas.map((a) => _areaLabel(l10n, a)).join(', ');
      final confirmed = await showConfirmDialog(
        context,
        title: preview.isPartial
            ? l10n.backupRestorePartialTitle
            : l10n.backupRestoreFullTitle,
        message:
            '${l10n.backupRestoreMeta(preview.appVersion, preview.createdAtIso, preview.schemaVersion)}\n'
            '${l10n.backupRestoreScopeLine(preview.isPartial ? l10n.backupRestoreScopePartial(areaNames) : l10n.backupRestoreScopeFull)}\n'
            '${l10n.backupRestoreCounts(preview.documentCount, preview.mediaFileCount, preview.moveCount)}\n\n'
            '${preview.isPartial ? l10n.backupRestorePartialNote : l10n.backupRestoreFullNote}'
            '${l10n.backupRestoreSafetyOffer}',
        confirmLabel: l10n.backupContinue,
      );
      if (!confirmed) return;
      if (!mounted) return;
      final safety = await _offerSafetyBackup();
      if (safety == _SafetyChoice.abort) {
        setState(() => _status = l10n.backupRestoreAborted);
        return;
      }
      if (safety == _SafetyChoice.skip) {
        setState(() => _status = l10n.backupRestoreNoSafetyNote);
      }
      await service.restoreBackup(
        fileBytes: bytes,
        password: pw,
        closeDatabase: () async {
          await ref.read(databaseProvider).close();
        },
      );
      if (!mounted) return;
      if (preview.isPartial) {
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(l10n.backupPartialRestoreDoneTitle),
            content: Text(l10n.backupPartialRestoreDoneMessage(areaNames)),
            actions: [
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.backupUnderstood),
              ),
            ],
          ),
        );
        await _loadOverview();
      } else {
        await showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: Text(l10n.backupRestoreDoneTitle),
            content: Text(l10n.backupRestoreDoneMessage),
            actions: [
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.backupUnderstood),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      setState(
        () => _status =
            '${operationFailedText(e, l10n.backupRestoreOperation, l10n: l10n)} '
            '${l10n.backupRestoreDataKept}',
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  Widget _overviewCard() {
    final l10n = context.l10n;
    if (_overviewError != null) {
      return Card(
        child: ListTile(
          leading: const Icon(Icons.info_outline),
          title: Text(_overviewError!),
        ),
      );
    }
    final overview = _overview;
    if (overview == null) {
      return Card(
        child: ListTile(
          leading: const CircularProgressIndicator(),
          title: Text(l10n.backupLoadingOverview),
        ),
      );
    }
    final estimate = overview.estimatedBytesFor(_selectedAreas);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.backupOverviewVersion(
                overview.appVersion,
                overview.schemaVersion,
              ),
            ),
            Text(l10n.backupOverviewDatabase(_formatBytes(overview.databaseBytes))),
            const SizedBox(height: 8),
            for (final area in overview.areas)
              Text(
                l10n.backupOverviewAreaLine(
                  _areaLabel(l10n, area.area),
                  area.mediaFileCount,
                  area.recordCount,
                  _formatBytes(area.mediaBytes),
                ),
              ),
            const SizedBox(height: 8),
            Text(
              _isFullSelection
                  ? l10n.backupOverviewEstimateFull(_formatBytes(estimate))
                  : l10n.backupOverviewEstimatePartial(_formatBytes(estimate)),
            ),
            const SizedBox(height: 8),
            Text(l10n.backupSignatureNote),
            const SizedBox(height: 8),
            Text(l10n.backupFreeSpaceNote),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final strength = passwordStrength(_createPw1.text);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.backupTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.warning_amber),
              title: Text(l10n.backupNoCloudTitle),
              subtitle: Text(l10n.backupNoCloudText),
            ),
          ),
          SectionHeader(l10n.backupStep1Overview),
          _overviewCard(),
          SectionHeader(l10n.backupStep2Areas),
          for (final area in BackupArea.values)
            CheckboxListTile(
              value: _selectedAreas.contains(area),
              onChanged: (v) => setState(() {
                if (v ?? false) {
                  _selectedAreas.add(area);
                } else {
                  _selectedAreas.remove(area);
                }
              }),
              title: Text(_areaLabel(l10n, area)),
              subtitle: Text(
                _overview == null
                    ? ''
                    : l10n.backupAreaRecords(
                        _overview!.areaOverview(area).recordCount,
                      ),
              ),
            ),
          Text(
            _isFullSelection
                ? l10n.backupFullSelectionNote
                : l10n.backupPartialSelectionNote,
          ),
          SectionHeader(l10n.backupStep3Password),
          TextField(
            controller: _createPw1,
            obscureText: true,
            decoration: InputDecoration(
              labelText: l10n.backupPasswordLabel,
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: _createPw1.text.isEmpty ? 0 : strength / 4,
          ),
          Text(l10n.backupPasswordStrength(strength)),
          const SizedBox(height: 12),
          TextField(
            controller: _createPw2,
            obscureText: true,
            decoration: InputDecoration(
              labelText: l10n.backupPasswordRepeatLabel,
            ),
          ),
          CheckboxListTile(
            value: _understoodLoss,
            onChanged: (v) => setState(() => _understoodLoss = v ?? false),
            title: Text(l10n.backupLossCheckbox),
          ),
          SectionHeader(l10n.backupStep4Create),
          FilledButton.icon(
            onPressed: _busy ? null : _create,
            icon: const Icon(Icons.backup_outlined),
            label: Text(
              _isFullSelection
                  ? l10n.backupCreateFull
                  : l10n.backupCreatePartial,
            ),
          ),
          const Divider(height: 32),
          SectionHeader(l10n.backupRestoreSection),
          TextField(
            controller: _restorePw,
            obscureText: true,
            decoration: InputDecoration(
              labelText: l10n.backupRestorePasswordLabel,
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _busy ? null : _restore,
            icon: const Icon(Icons.restore_outlined),
            label: Text(l10n.backupPickFile),
          ),
          if (_busy) ...[
            const SizedBox(height: 16),
            const Center(child: CircularProgressIndicator()),
          ],
          if (_status != null) ...[
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(_status!),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
