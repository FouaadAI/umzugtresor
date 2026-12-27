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

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/crypto/vault_packer.dart';
import '../../../core/database/daos/settings_dao.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/utils/validation.dart';
import '../application/backup_service.dart';
import '../../../core/utils/user_error.dart';

/// Ergebnis des Sicherheits-Backup-Angebots vor einem Restore.
enum _SafetyChoice { create, skip, abort }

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
            'Übersicht konnte nicht geladen werden',
          ),
        );
      }
    }
  }

  bool get _isFullSelection =>
      _selectedAreas.length == BackupArea.values.length;

  Future<void> _create() async {
    final pw = _createPw1.text;
    final error = validateBackupPassword(pw);
    if (error != null) {
      setState(() => _status = error);
      return;
    }
    if (pw != _createPw2.text) {
      setState(() => _status = 'Die Passwörter stimmen nicht überein.');
      return;
    }
    if (!_understoodLoss) {
      setState(
        () => _status =
            'Bitte bestätige unten: Passwort verloren = Backup verloren.',
      );
      return;
    }
    if (_selectedAreas.isEmpty) {
      setState(() => _status = 'Bitte mindestens einen Bereich auswählen.');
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
          ExportOutcome.saved =>
            'Backup gespeichert. Bewahre Datei und Passwort getrennt und '
                'sicher auf.',
          ExportOutcome.shared => 'Backup wurde geteilt.',
          ExportOutcome.cancelled =>
            'Backup liegt im App-Ordner (Export abgebrochen).',
        };
      });
      await _loadOverview();
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Backup fehlgeschlagen'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Bietet vor dem Restore ein Sicherheits-Backup des Bestands an.
  /// Erstellen braucht ein eigenes Passwort (Dialog); Ablehnen ist
  /// möglich, wird aber sichtbar vermerkt — kein stilles Überschreiben.
  Future<_SafetyChoice> _offerSafetyBackup() async {
    final pwController = TextEditingController();
    try {
      final choice = await showDialog<_SafetyChoice>(
        context: context,
        builder: (context) => StatefulBuilder(
          builder: (context, setDialogState) => AlertDialog(
            title: const Text('Sicherheits-Backup erstellen?'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Vor der Wiederherstellung kann der aktuelle Bestand '
                  'als eigenes Voll-Backup (Dateiname mit „sicherheit") '
                  'gesichert werden. So lässt sich der Restore rückgängig '
                  'machen.',
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: pwController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Passwort für das Sicherheits-Backup',
                  ),
                  onChanged: (_) => setDialogState(() {}),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(_SafetyChoice.abort),
                child: const Text('Abbrechen'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(_SafetyChoice.skip),
                child: const Text('Ohne fortfahren'),
              ),
              FilledButton(
                onPressed: validateBackupPassword(pwController.text) == null
                    ? () => Navigator.of(context).pop(_SafetyChoice.create)
                    : null,
                child: const Text('Sichern & fortfahren'),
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
          setState(
            () => _status =
                'Sicherheits-Backup des aktuellen Bestands wurde im '
                'App-Ordner erstellt.',
          );
        }
      }
      return result;
    } finally {
      pwController.dispose();
    }
  }

  Future<void> _restore() async {
    final path = await pickSingleFile(allowedExtensions: ['utvault']);
    if (path == null) return;
    final pw = _restorePw.text;
    if (pw.isEmpty) {
      setState(() => _status = 'Bitte zuerst das Backup-Passwort eingeben.');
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
        setState(
          () => _status =
              'Passwort falsch oder Datei beschädigt — es wurde nichts verändert.',
        );
        return;
      } on VaultSchemaTooNewException {
        setState(
          () => _status =
              'Dieses Backup stammt aus einer neueren App-Version. Bitte '
              'zuerst die App aktualisieren — es wurde nichts verändert.',
        );
        return;
      }
      if (!mounted) return;
      final areaNames = preview.areas.map((a) => a.label).join(', ');
      final confirmed = await showConfirmDialog(
        context,
        title: preview.isPartial
            ? 'Teil-Backup wiederherstellen?'
            : 'Backup wiederherstellen?',
        message:
            'Erstellt am ${preview.createdAtIso}\n'
            'App-Version ${preview.appVersion}, Schema ${preview.schemaVersion}\n'
            'Umfang: ${preview.isPartial ? 'Teil-Backup ($areaNames)' : 'Voll-Backup'}\n'
            'Umzüge: ${preview.moveCount}, Dokumente: ${preview.documentCount}, '
            'Mediendateien: ${preview.mediaFileCount}\n\n'
            '${preview.isPartial ? 'Nur die enthaltenen Bereiche werden ersetzt; alle anderen Daten bleiben unverändert. ' : 'Die aktuellen Daten werden vorher im App-Ordner gesichert und dann durch das Backup ersetzt. '}'
            'Vorher wird ein Sicherheits-Backup des aktuellen Bestands angeboten.',
        confirmLabel: 'Weiter',
      );
      if (!confirmed) return;
      if (!mounted) return;
      final safety = await _offerSafetyBackup();
      if (safety == _SafetyChoice.abort) {
        setState(
          () => _status =
              'Wiederherstellung abgebrochen — es wurde nichts verändert.',
        );
        return;
      }
      if (safety == _SafetyChoice.skip) {
        setState(
          () =>
              _status = 'Hinweis: Es wird ohne Sicherheitskopie fortgefahren.',
        );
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
            title: const Text('Teil-Wiederherstellung abgeschlossen'),
            content: Text(
              'Die Bereiche $areaNames wurden aus dem Backup übernommen. '
              'Alle anderen Bereiche sind unverändert. Ein Neustart der '
              'App ist nicht nötig.',
            ),
            actions: [
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Verstanden'),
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
            title: const Text('Wiederherstellung abgeschlossen'),
            content: const Text(
              'Bitte die App jetzt vollständig beenden und neu starten, '
              'damit die wiederhergestellte Datenbank geöffnet wird.',
            ),
            actions: [
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Verstanden'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      setState(
        () => _status =
            '${operationFailedText(e, 'Wiederherstellung')} '
            'Die bisherigen Daten wurden nicht ersetzt.',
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
      return const Card(
        child: ListTile(
          leading: CircularProgressIndicator(),
          title: Text('Bestand wird gelesen …'),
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
              'App-Version ${overview.appVersion} · '
              'Datenbank-Schema ${overview.schemaVersion}',
            ),
            Text('Datenbank: ${_formatBytes(overview.databaseBytes)}'),
            const SizedBox(height: 8),
            for (final area in overview.areas)
              Text(
                '${area.area.label}: ${area.recordCount} Datensätze, '
                '${area.mediaFileCount} Mediendateien '
                '(${_formatBytes(area.mediaBytes)})',
              ),
            const SizedBox(height: 8),
            Text(
              'Geschätzter Speicherbedarf für die Auswahl: '
              '${_formatBytes(estimate)} (Schätzung'
              '${_isFullSelection ? '' : ', Obergrenze — ein Teil-Backup ist meist kleiner'})',
            ),
            const SizedBox(height: 8),
            const Text(
              'Hinweis zur Signatur: Ob diese Installation eine '
              'Test-Version oder eine regulär signierte Version ist, '
              'kann die App selbst nicht zuverlässig erkennen. Falls '
              'diese Installation noch eine Test-Version ist, kann eine '
              'später regulär signierte Version nicht einfach darüber '
              'installiert werden — dann zuerst ein Backup erstellen, '
              'die alte Version deinstallieren und das Backup in der '
              'neuen Version wiederherstellen.',
            ),
            const SizedBox(height: 8),
            const Text(
              'Bitte vor dem Erstellen prüfen, dass am Zielort genügend '
              'freier Speicher vorhanden ist — der freie Speicher lässt '
              'sich aus der App heraus nicht zuverlässig abfragen.',
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strength = passwordStrength(_createPw1.text);
    return Scaffold(
      appBar: AppBar(title: const Text('Backup & Wiederherstellung')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: Icon(Icons.warning_amber),
              title: Text('Kein Cloud-Backup'),
              subtitle: Text(
                'UmzugTresor speichert nichts auf Servern. Das verschlüsselte '
                'Backup ist die einzige Sicherung. Ohne Passwort kann das '
                'Backup niemand öffnen — auch nicht der Support. '
                'Passwort verloren = Backup verloren.',
              ),
            ),
          ),
          const SectionHeader('Schritt 1: Übersicht'),
          _overviewCard(),
          const SectionHeader('Schritt 2: Bereiche wählen'),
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
              title: Text(area.label),
              subtitle: Text(
                _overview == null
                    ? ''
                    : '${_overview!.areaOverview(area).recordCount} Datensätze',
              ),
            ),
          Text(
            _isFullSelection
                ? 'Alle Bereiche gewählt: Es wird ein Voll-Backup erstellt.'
                : 'Teil-Backup: Nur die gewählten Bereiche kommen ins '
                      'Backup; beim Wiederherstellen bleiben alle anderen '
                      'Bereiche unverändert.',
          ),
          const SectionHeader('Schritt 3: Passwort'),
          TextField(
            controller: _createPw1,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Backup-Passwort (mind. 10 Zeichen)',
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: _createPw1.text.isEmpty ? 0 : strength / 4,
          ),
          Text('Passwortstärke: $strength von 4'),
          const SizedBox(height: 12),
          TextField(
            controller: _createPw2,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Passwort wiederholen',
            ),
          ),
          CheckboxListTile(
            value: _understoodLoss,
            onChanged: (v) => setState(() => _understoodLoss = v ?? false),
            title: const Text(
              'Ich weiß: Wenn ich das Passwort verliere, ist das Backup '
              'endgültig verloren.',
            ),
          ),
          const SectionHeader('Schritt 4: Erstellen & Export'),
          FilledButton.icon(
            onPressed: _busy ? null : _create,
            icon: const Icon(Icons.backup_outlined),
            label: Text(
              _isFullSelection
                  ? 'Verschlüsseltes Voll-Backup erstellen'
                  : 'Verschlüsseltes Teil-Backup erstellen',
            ),
          ),
          const Divider(height: 32),
          const SectionHeader('Backup wiederherstellen'),
          TextField(
            controller: _restorePw,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Passwort des Backups',
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _busy ? null : _restore,
            icon: const Icon(Icons.restore_outlined),
            label: const Text('Backup-Datei wählen und Vorschau ansehen'),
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
