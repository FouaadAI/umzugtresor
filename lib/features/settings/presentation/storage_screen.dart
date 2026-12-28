/// Speicher & Integrität: Gesamtgröße, Datenbank-Integritätscheck und
/// ein Bericht über Mediendateien ohne Datenbank-Referenz (Waisen).
/// Gelöscht wird nur nach ausdrücklicher Bestätigung und nur im
/// Export-Ordner bzw. bei bestätigten Waisen.
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import 'health_audit_screen.dart';

class _StorageReport {
  const _StorageReport({
    required this.totalBytes,
    required this.mediaCount,
    required this.integrityOk,
    required this.orphans,
    required this.exports,
  });

  final int totalBytes;
  final int mediaCount;
  final bool integrityOk;
  final List<String> orphans;
  final List<File> exports;
}

final storageReportProvider = FutureProvider<_StorageReport>((ref) async {
  final db = ref.watch(databaseProvider);
  final store = ref.watch(mediaStoreProvider);
  await store.ensureDirs();

  final total = await store.totalSizeBytes();
  final mediaPaths = await store.listMediaRelativePaths();

  final integrityRows = await db.customSelect('PRAGMA integrity_check').get();
  final integrityOk =
      integrityRows.isNotEmpty &&
      integrityRows.first.data.values.first?.toString() == 'ok';

  // Referenzierte relative Pfade aus allen Tabellen mit Dateibezug.
  final referenced = <String>{};
  Future<void> collect(String sql) async {
    final rows = await db.customSelect(sql).get();
    for (final row in rows) {
      final value = row.data.values.first;
      if (value is String && value.isNotEmpty) referenced.add(value);
    }
  }

  await collect('SELECT photo_path FROM defect_photos');
  await collect(
    'SELECT receipt_path FROM ledger_entries WHERE receipt_path IS NOT NULL',
  );
  await collect(
    'SELECT file_path FROM vault_documents WHERE file_path IS NOT NULL',
  );
  await collect(
    'SELECT tenant_sig_path FROM handovers WHERE tenant_sig_path IS NOT NULL',
  );
  await collect(
    'SELECT landlord_sig_path FROM handovers WHERE landlord_sig_path IS NOT NULL',
  );
  // Signatur-PNGs liegen neben den SVGs gleichen Namens.
  for (final sig in referenced.where((r) => r.endsWith('.svg')).toList()) {
    referenced.add('$sig.png');
  }

  final orphans = mediaPaths
      .where((rel) => !rel.startsWith('media/thumbs/'))
      .where((rel) => !referenced.contains(rel))
      .toList();

  final exports = <File>[];
  await for (final entity in store.exportsDir.list()) {
    if (entity is File) exports.add(entity);
  }
  exports.sort((a, b) => a.path.compareTo(b.path));

  return _StorageReport(
    totalBytes: total,
    mediaCount: mediaPaths.length,
    integrityOk: integrityOk,
    orphans: orphans,
    exports: exports,
  );
});

String _formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes Bytes';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
  return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
}

class StorageScreen extends ConsumerWidget {
  const StorageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final report = ref.watch(storageReportProvider);
    final store = ref.watch(mediaStoreProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.storageTitle)),
      body: AsyncValueView<_StorageReport>(
        value: report,
        emptyText: l10n.storageEmptyReport,
        onRetry: () => ref.invalidate(storageReportProvider),
        data: (r) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ListTile(
              leading: const Icon(Icons.health_and_safety_outlined),
              title: Text(l10n.healthTitle),
              subtitle: Text(l10n.storageHealthSubtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const HealthAuditScreen()),
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.storage_outlined),
              title: Text(l10n.storageTotalSize(_formatBytes(r.totalBytes))),
              subtitle: Text(l10n.storageMediaCount(r.mediaCount)),
            ),
            ListTile(
              leading: Icon(
                r.integrityOk ? Icons.verified_outlined : Icons.error_outline,
                color: r.integrityOk
                    ? null
                    : Theme.of(context).colorScheme.error,
              ),
              title: Text(
                r.integrityOk
                    ? l10n.storageIntegrityOk
                    : l10n.storageIntegrityError,
              ),
              subtitle: Text(l10n.storageIntegrityNote),
            ),
            SectionHeader(l10n.storageOrphansSection),
            if (r.orphans.isEmpty)
              ListTile(title: Text(l10n.storageNoOrphans))
            else ...[
              ListTile(
                title: Text(l10n.storageOrphanCount(r.orphans.length)),
                subtitle: Text(l10n.storageOrphanNote),
              ),
              for (final rel in r.orphans)
                ListTile(
                  leading: const Icon(Icons.insert_drive_file_outlined),
                  title: Text(p.basename(rel)),
                  subtitle: Text(rel),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: l10n.storageDeleteFileTooltip,
                    onPressed: () async {
                      final ok = await showConfirmDialog(
                        context,
                        title: l10n.storageDeleteFileTitle,
                        message: l10n.storageDeleteFileMessage(rel),
                      );
                      if (ok) {
                        await store.deleteFile(rel);
                        ref.invalidate(storageReportProvider);
                      }
                    },
                  ),
                ),
            ],
            SectionHeader(l10n.storageExportsSection),
            if (r.exports.isEmpty)
              ListTile(title: Text(l10n.storageNoExports))
            else
              for (final file in r.exports)
                ListTile(
                  leading: const Icon(Icons.file_present_outlined),
                  title: Text(p.basename(file.path)),
                  subtitle: FutureBuilder<int>(
                    future: file.length(),
                    builder: (context, snap) =>
                        Text(_formatBytes(snap.data ?? 0)),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: l10n.storageDeleteExportTooltip,
                    onPressed: () async {
                      final ok = await showConfirmDialog(
                        context,
                        title: l10n.storageDeleteExportTitle,
                        message: l10n.storageDeleteExportMessage(
                          p.basename(file.path),
                        ),
                      );
                      if (ok) {
                        await file.delete();
                        ref.invalidate(storageReportProvider);
                      }
                    },
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
