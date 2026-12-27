/// Backup erstellen (verschlüsseltes .utvault) und wiederherstellen.
/// Restore zeigt zuerst eine Vorschau und ersetzt Daten erst nach
/// ausdrücklicher Bestätigung; danach muss die App neu gestartet werden.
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

class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  final _createPw1 = TextEditingController();
  final _createPw2 = TextEditingController();
  final _restorePw = TextEditingController();
  bool _understoodLoss = false;
  bool _busy = false;
  String? _status;

  @override
  void dispose() {
    _createPw1.dispose();
    _createPw2.dispose();
    _restorePw.dispose();
    super.dispose();
  }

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
      setState(() => _status =
          'Bitte bestätige unten: Passwort verloren = Backup verloren.');
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final file =
          await ref.read(backupServiceProvider).createBackup(password: pw);
      await ref.read(settingsDaoProvider).setInt(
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
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Backup fehlgeschlagen'));
    } finally {
      if (mounted) setState(() => _busy = false);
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
        setState(() => _status =
            'Passwort falsch oder Datei beschädigt — es wurde nichts verändert.');
        return;
      } on VaultSchemaTooNewException {
        setState(() => _status =
            'Dieses Backup stammt aus einer neueren App-Version. Bitte '
                'zuerst die App aktualisieren — es wurde nichts verändert.');
        return;
      }
      if (!mounted) return;
      final confirmed = await showConfirmDialog(
        context,
        title: 'Backup wiederherstellen?',
        message: 'Erstellt am ${preview.createdAtIso}\n'
            'App-Version ${preview.appVersion}, Schema ${preview.schemaVersion}\n'
            'Umzüge: ${preview.moveCount}, Dokumente: ${preview.documentCount}, '
            'Mediendateien: ${preview.mediaFileCount}\n\n'
            'Die aktuellen Daten werden vorher im App-Ordner gesichert und '
            'dann durch das Backup ersetzt. Danach muss die App neu '
            'gestartet werden.',
        confirmLabel: 'Wiederherstellen',
      );
      if (!confirmed) return;
      await service.restoreBackup(
        fileBytes: bytes,
        password: pw,
        closeDatabase: () async {
          await ref.read(databaseProvider).close();
        },
      );
      if (!mounted) return;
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
    } catch (e) {
      setState(() => _status =
          '${operationFailedText(e, 'Wiederherstellung')} '
              'Die bisherigen Daten wurden nicht ersetzt.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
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
          const SectionHeader('Backup erstellen'),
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
          FilledButton.icon(
            onPressed: _busy ? null : _create,
            icon: const Icon(Icons.backup_outlined),
            label: const Text('Verschlüsseltes Backup erstellen'),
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
