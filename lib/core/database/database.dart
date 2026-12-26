/// Zentrale Drift-Datenbank (Spezifikation §6). Enthält alle Tabellen und
/// legt zusätzlich die FTS5-Suchtabelle an. Die Verbindung (Datei im
/// App-Verzeichnis) stellt database_connection.dart her, damit diese Datei
/// frei von Flutter-Abhängigkeiten bleibt (Tests, Codegen).
library;

import 'package:drift/drift.dart';

import 'tables.dart';

part 'database.g.dart';

/// Name der FTS5-Suchtabelle.
const String searchIndexTable = 'search_index';

/// SQL zum Anlegen des FTS5-Index. Tokenizer unicode61 mit
/// remove_diacritics 2, damit "Kündigung" auch über "Kundigung" gefunden
/// wird (Spezifikation §6.3).
const String createSearchIndexSql =
    'CREATE VIRTUAL TABLE IF NOT EXISTS search_index USING fts5('
    'entity_type UNINDEXED, entity_id UNINDEXED, title, body, '
    'tokenize = "unicode61 remove_diacritics 2")';

/// Globaler UNIQUE-Index auf boxes.qr_payload (Spezifikation §6.2):
/// Der QR-Payload enthält die Karton-UUID und ist damit weltweit
/// eindeutig. Der Index macht die Scanner-Suche per Payload zu einem
/// direkten Index-Lookup — ohne vorherige Umzugsauswahl. Wie der
/// FTS5-Index wird er per SQL angelegt, weil Drift ihn nicht als
/// Tabellen-Constraint modelliert.
const String createBoxQrIndexSql =
    'CREATE UNIQUE INDEX IF NOT EXISTS idx_boxes_qr_payload '
    'ON boxes (qr_payload)';

@DriftDatabase(
  tables: [
    Moves,
    Boxes,
    BoxItems,
    ChecklistItems,
    Handovers,
    HandoverRooms,
    HandoverDefects,
    DefectPhotos,
    MeterReadings,
    KeysInventory,
    LedgerEntries,
    VaultDocuments,
    Subscriptions,
    SavedSignatures,
    TemplateDocuments,
    CustomReminders,
    EmergencyCards,
    AppSettings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// Aktuelle Schema-Version. Bei jeder Schemaänderung: +1, Migrationsschritt
  /// ergänzen und Migrationstest mit Fixture schreiben (Spezifikation §6.4).
  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (m) async {
        await m.createAll();
        await customStatement(createSearchIndexSql);
        await customStatement(createBoxQrIndexSql);
      },
      onUpgrade: (m, from, to) async {
        // Nie Tabellen ohne Backup droppen; Schritte je Zielversion ergänzen.
        if (from < 2) {
          // v2 (Spezifikation §6.2/§9.2/§9.3, Spec-Patches 2026-12-25):
          // - boxes: globaler UNIQUE-Index auf qr_payload (Scanner-Lookup).
          await customStatement(createBoxQrIndexSql);
          // - handovers: previous_version_id wird zu supersedes_handover_id
          //   umbenannt; die Signatur-Hashes werden eigene Spalten.
          await m.renameColumn(
              handovers, 'previous_version_id', handovers.supersedesHandoverId);
          await m.addColumn(handovers, handovers.tenantSigSha256);
          await m.addColumn(handovers, handovers.landlordSigSha256);
          //   Tabellen-Rebuild, damit der FK auf supersedes_handover_id
          //   (ON DELETE SET NULL) auch in migrierten Beständen als echte
          //   SQL-Constraint existiert — SQLite kann FKs nicht per ALTER
          //   an eine bestehende Spalte hängen. TableMigration ist in
          //   Drift als experimentell markiert, aber der dokumentierte
          //   Weg für genau diesen Rebuild (Drift-Migrationsdoku).
          // ignore: experimental_member_use
          await m.alterTable(TableMigration(handovers));
          // - vault_documents: status (Default active) + cancelled_at,
          //   damit gekündigte Verträge keine Erinnerungen auslösen.
          await m.addColumn(vaultDocuments, vaultDocuments.status);
          await m.addColumn(vaultDocuments, vaultDocuments.cancelledAt);
        }
        if (from < 3) {
          // v3 (Erweiterung v1.2, Spezifikation §3.6/§6.4):
          // - Neue Tabellen saved_signatures und template_documents.
          await m.createTable(savedSignatures);
          await m.createTable(templateDocuments);
          // - notice_period_unit (Default days) an vault_documents und
          //   subscriptions für die Kündigungsfrist-Engine (§12).
          await m.addColumn(vaultDocuments, vaultDocuments.noticePeriodUnit);
          await m.addColumn(subscriptions, subscriptions.noticePeriodUnit);
          // - repair_cost_cents (nullable) an handover_defects für die
          //   Kautionsabrechnung (§10.1).
          await m.addColumn(handoverDefects, handoverDefects.repairCostCents);
        }
        if (from < 4) {
          // v4 (Paket B, Spezifikation §12): benutzerdefinierte
          // Erinnerungen für Abos und Dokumente — eine neue Tabelle,
          // keine Bestandsdaten betroffen.
          await m.createTable(customReminders);
        }
      },
      beforeOpen: (details) async {
        // Fremdschlüssel erzwingen (SQLite-Standard ist AUS).
        await customStatement('PRAGMA foreign_keys = ON');
        await customStatement(createSearchIndexSql);
      },
    );
  }
}
