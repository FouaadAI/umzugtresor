/// Paket 4, Teil B: Gesundheits- & Schutz-Audit — reine Prüf-Logik
/// (Status-Aggregation, integrity_check-Auswertung, Dateien-Abgleich,
/// FTS-Zähl-/Verweisvergleich, Stichproben-Auswahl) plus Integration
/// gegen eine echte In-Memory-DB und ein Temp-Medienverzeichnis
/// (konsistente vs. manipulierte Hashkette, verwaiste/fehlende
/// Dateien, SHA-256-Stichprobe mit manipulierter Datei).
library;

import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/crypto/hash_chain.dart';
import 'package:umzugtresor/core/database/daos/handover_dao.dart';
import 'package:umzugtresor/core/database/daos/ledger_dao.dart';
import 'package:umzugtresor/core/database/daos/search_dao.dart';
import 'package:umzugtresor/core/database/daos/settings_dao.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/features/handover/application/handover_service.dart';
import 'package:umzugtresor/features/settings/application/health_audit_service.dart';

void main() {
  group('Reine Prüf-Logik', () {
    test('Status-Aggregation: Fehler schlägt Warnung schlägt OK', () {
      expect(aggregateAuditStatus(const []), AuditStatus.ok);
      expect(
        aggregateAuditStatus(const [AuditStatus.ok, AuditStatus.ok]),
        AuditStatus.ok,
      );
      expect(
        aggregateAuditStatus(const [AuditStatus.ok, AuditStatus.warning]),
        AuditStatus.warning,
      );
      expect(
        aggregateAuditStatus(const [AuditStatus.warning, AuditStatus.error]),
        AuditStatus.error,
      );
    });

    test('integrity_check-Auswertung ist wörtlich', () {
      expect(integrityViolations(const ['ok']), isEmpty);
      expect(integrityViolations(const ['ok', 'ok']), isEmpty);
      expect(integrityViolations(const ['ok', 'row 5 missing from index']), [
        'row 5 missing from index',
      ]);
      expect(
        integrityViolations(const []),
        isEmpty,
        reason: 'Leere Liste meldet der Service selbst als Fehler.',
      );
    });

    test('Dateien-Abgleich: Waisen, Fehlende, Thumbnails, Signatur-PNG', () {
      final rec = reconcileFiles(
        onDisk: const [
          'media/a.jpg',
          'media/orphan.jpg',
          'media/sig.svg',
          'media/sig.svg.png',
          'media/thumbs/a.jpg',
        ],
        referenced: const {'media/a.jpg', 'media/sig.svg', 'media/gone.pdf'},
      );
      expect(rec.orphans, ['media/orphan.jpg']);
      expect(rec.missing, ['media/gone.pdf']);
      expect(rec.thumbnailCount, 1);
      expect(rec.isClean, isFalse);
      final clean = reconcileFiles(
        onDisk: const ['media/a.jpg'],
        referenced: const {'media/a.jpg'},
      );
      expect(clean.isClean, isTrue);
    });

    test('FTS-Auswertung: fehlende Tabelle = Fehler, Waisen = Warnung', () {
      final missing = evaluateFtsConsistency(
        tableExists: false,
        indexRows: 0,
        danglingRows: 0,
        integrityCheckRan: false,
        integrityCheckOk: false,
      );
      expect(missing.status, AuditStatus.error);
      final dangling = evaluateFtsConsistency(
        tableExists: true,
        indexRows: 7,
        danglingRows: 2,
        integrityCheckRan: true,
        integrityCheckOk: true,
      );
      expect(dangling.status, AuditStatus.warning);
      expect(dangling.detail, contains('Index-Zeilen: 7'));
      final clean = evaluateFtsConsistency(
        tableExists: true,
        indexRows: 3,
        danglingRows: 0,
        integrityCheckRan: true,
        integrityCheckOk: true,
      );
      expect(clean.status, AuditStatus.ok);
      final broken = evaluateFtsConsistency(
        tableExists: true,
        indexRows: 3,
        danglingRows: 0,
        integrityCheckRan: true,
        integrityCheckOk: false,
      );
      expect(broken.status, AuditStatus.error);
    });

    test('Stichproben-Auswahl ist begrenzt, sortiert und ausgewiesen', () {
      final entries = [
        for (var i = 60; i >= 1; i--)
          HashedFileEntry(
            relativePath: 'media/f${i.toString().padLeft(3, '0')}.bin',
            expectedSha256: 'x',
            sourceLabel: 'Test',
          ),
      ];
      final sample = selectHashSample(entries);
      expect(sample, hasLength(hashSampleLimit));
      expect(sample.first.relativePath, 'media/f001.bin');
      final result = evaluateFileHashSample(
        checked: sample.length,
        total: entries.length,
        mismatches: const [],
      );
      expect(result.status, AuditStatus.ok);
      expect(result.detail, contains('Stichprobe von $hashSampleLimit'));
      expect(result.detail, contains('60'));
      final bad = evaluateFileHashSample(
        checked: 1,
        total: 1,
        mismatches: const ['media/f001.bin'],
      );
      expect(bad.status, AuditStatus.error);
    });

    test('Hashkette: konsistent vs. manipuliert (verifyChain)', () {
      HandoverChainData data(String tenant) => HandoverChainData(
        id: 'h1',
        type: 'move_in',
        propertyAddress: 'Testweg 1',
        handoverDateIso: '2026-01-10T00:00:00.000Z',
        landlordName: 'Vermieter',
        tenantName: tenant,
        rooms: const [],
        meters: const [],
        keys: const [],
        tenantSignatureSha256: 'aaa',
        landlordSignatureSha256: 'bbb',
        signedAtIso: '2026-01-10T01:00:00.000Z',
      );
      final stored = hashToHex(
        computeChainHash(prevHash: genesisHash, data: data('M')),
      );
      expect(
        verifyChain(
          prevHash: genesisHash,
          data: data('M'),
          storedChainHashHex: stored,
        ).matches,
        isTrue,
      );
      expect(
        verifyChain(
          prevHash: genesisHash,
          data: data('Manipuliert'),
          storedChainHashHex: stored,
        ).matches,
        isFalse,
      );
    });

    test('Deklarierte Berechtigungen spiegeln das Manifest', () {
      expect(declaredPermissions.map((p) => p.name), [
        'INTERNET',
        'CAMERA',
        'POST_NOTIFICATIONS',
        'RECEIVE_BOOT_COMPLETED',
        'VIBRATE',
      ]);
      expect(
        declaredPermissions.where((p) => p.runtimeCheckable).map((p) => p.name),
        ['POST_NOTIFICATIONS'],
      );
    });
  });

  group('Integration (DB + Temp-Verzeichnis)', () {
    late AppDatabase db;
    late Directory tempDir;
    late MediaStore store;
    late HandoverDao handoverDao;
    late HandoverService handoverService;
    late HealthAuditService audit;

    setUp(() async {
      db = AppDatabase(NativeDatabase.memory());
      tempDir = await Directory.systemTemp.createTemp('paket4_audit');
      store = MediaStore(tempDir);
      await store.ensureDirs();
      handoverDao = HandoverDao(db);
      handoverService = HandoverService(
        dao: handoverDao,
        ledgerDao: LedgerDao(db),
        mediaStore: store,
      );
      audit = HealthAuditService(
        db: db,
        mediaStore: store,
        settingsDao: SettingsDao(db),
        handoverService: handoverService,
        notificationPermissionChecker: () async => true,
      );
    });

    tearDown(() async {
      await db.close();
      if (await tempDir.exists()) await tempDir.delete(recursive: true);
    });

    AuditCheckResult checkOf(HealthAuditReport r, String id) =>
        r.checks.firstWhere((c) => c.id == id);

    test('Leere DB: Audit läuft, alle Kernpunkte OK, Update nicht '
        'gespeichert, Offline aus', () async {
      final report = await audit.runAudit();
      expect(checkOf(report, 'dbIntegrity').status, AuditStatus.ok);
      expect(checkOf(report, 'dbIntegrity').detail, contains('„ok"'));
      expect(checkOf(report, 'fts').status, AuditStatus.ok);
      expect(checkOf(report, 'files').status, AuditStatus.ok);
      expect(checkOf(report, 'hashChain').status, AuditStatus.ok);
      expect(checkOf(report, 'fileHashes').status, AuditStatus.ok);
      expect(checkOf(report, 'permissions').status, AuditStatus.ok);
      expect(checkOf(report, 'updateCheck').status, AuditStatus.warning);
      expect(
        checkOf(report, 'updateCheck').detail,
        contains('Nicht gespeichert'),
      );
      expect(checkOf(report, 'offlineMode').detail, contains('AUS'));
      expect(
        report.overall,
        AuditStatus.warning,
        reason: 'Nur die ehrliche Update-Lücke warnt.',
      );
    });

    test('Offline-Modus AN wird angezeigt', () async {
      await SettingsDao(db).setBool(SettingKeys.forceOffline, true);
      final report = await audit.runAudit();
      expect(checkOf(report, 'offlineMode').detail, contains('AN'));
    });

    test('Verwaiste + fehlende Dateien werden gefunden; Löschen der '
        'Waisen heilt den Abgleich', () async {
      await store.writeAtomic('media/orphan.jpg', [1, 2, 3]);
      final vault = VaultDao(db);
      await vault.addDocument(
        title: 'Fehlendes Dokument',
        filePath: 'media/gone.pdf',
        fileSha256: 'abc',
      );
      var report = await audit.runAudit();
      final files = checkOf(report, 'files');
      expect(
        files.status,
        AuditStatus.error,
        reason: 'Fehlende Datei ist ein Fehler, keine Warnung.',
      );
      expect(files.detail, contains('1 verwaiste'));
      expect(files.detail, contains('media/gone.pdf'));
      expect(report.orphanFiles, ['media/orphan.jpg']);

      final result = await deleteOrphanFiles(
        mediaStore: store,
        orphans: report.orphanFiles,
      );
      expect(result.deleted, ['media/orphan.jpg']);
      expect(result.failed, isEmpty);
      report = await audit.runAudit();
      expect(report.orphanFiles, isEmpty);
      expect(
        checkOf(report, 'files').detail,
        contains('media/gone.pdf'),
        reason: 'Fehlende Datei bleibt ehrlich gemeldet.',
      );
    });

    test(
      'SHA-256-Stichprobe: intakte Datei OK, manipulierte = Fehler',
      () async {
        final bytes = [10, 20, 30, 40];
        await store.writeAtomic('media/doc.pdf', bytes);
        final hash = sha256HexOfBytes(bytes);
        final vault = VaultDao(db);
        await vault.addDocument(
          title: 'Vertrag',
          filePath: 'media/doc.pdf',
          fileSha256: hash,
        );
        var report = await audit.runAudit();
        expect(checkOf(report, 'fileHashes').status, AuditStatus.ok);

        await store.writeAtomic('media/doc.pdf', [99, 99]);
        report = await audit.runAudit();
        final hashes = checkOf(report, 'fileHashes');
        expect(hashes.status, AuditStatus.error);
        expect(hashes.detail, contains('media/doc.pdf'));
      },
    );

    test('FTS: Index-Zeile auf gelöschten Datensatz wird als verwaist '
        'gezählt', () async {
      final searchDao = SearchDao(db);
      await searchDao.indexEntity(
        entityType: 'document',
        entityId: 'existiert-nicht',
        title: 'Geisterdokument',
      );
      final report = await audit.runAudit();
      final fts = checkOf(report, 'fts');
      expect(fts.status, AuditStatus.warning);
      expect(fts.detail, contains('Index-Zeilen: 1'));
      expect(fts.detail, contains('1 Index-Zeile'));
    });

    test('Hashkette: signierte Übergabe verifiziert; Manipulation '
        'wird als Fehler mit Komponente gemeldet', () async {
      final h = await handoverDao.createHandover(
        type: 'move_in',
        propertyAddress: 'Testweg 1',
        handoverDate: DateTime(2026, 1, 10),
        landlordName: 'Vermieter',
        tenantName: 'Mieter',
      );
      final rooms = await handoverDao.roomsOf(h.id);
      await handoverDao.addDefect(
        roomId: rooms.first.id,
        title: 'Kratzer',
        description: 'Am Türrahmen',
      );
      await handoverService.sign(
        handover: h,
        tenantSignatureSvg: '<svg xmlns="http://www.w3.org/2000/svg"/>',
        landlordSignatureSvg: '<svg xmlns="http://www.w3.org/2000/svg"/>',
      );
      var report = await audit.runAudit();
      var chain = checkOf(report, 'hashChain');
      expect(chain.status, AuditStatus.ok);
      expect(chain.detail, contains('1 signierten Übergabe'));

      // Manipulation: Mietername direkt in der DB ändern.
      await db.customStatement(
        "UPDATE handovers SET tenant_name = 'Manipuliert' WHERE id = ?",
        [h.id],
      );
      report = await audit.runAudit();
      chain = checkOf(report, 'hashChain');
      expect(chain.status, AuditStatus.error);
      expect(chain.detail, contains('NICHT'));
      expect(chain.detail, contains('Kopfdaten'));
    });
  });
}
