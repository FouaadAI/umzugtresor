/// Drift-Tabellen (Spezifikation §6.2).
/// Konventionen: UUID-Text als Primärschlüssel, Zeitstempel als Unix-Millis
/// (Integer), Geldbeträge als Integer-Cent, Dateien nie als BLOB, sondern
/// als relativer Pfad + SHA-256 im Medienordner.
library;

import 'package:drift/drift.dart';

/// Umzüge (Moves).
@DataClassName('MoveRow')
class Moves extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  IntColumn get targetDate => integer().nullable()();
  TextColumn get oldAddress => text().withDefault(const Constant(''))();
  TextColumn get newAddress => text().withDefault(const Constant(''))();
  IntColumn get budgetCents => integer().nullable()();
  TextColumn get currency => text().withDefault(const Constant('EUR'))();

  /// planning | active | done | archived
  TextColumn get status => text().withDefault(const Constant('planning'))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Kartons eines Umzugs. box_number ist je Umzug eindeutig und wird nie
/// wiederverwendet (max + 1, Spezifikation Anhang C7).
@DataClassName('BoxRow')
class Boxes extends Table {
  TextColumn get id => text()();
  TextColumn get moveId =>
      text().references(Moves, #id, onDelete: KeyAction.cascade)();
  IntColumn get boxNumber => integer()();
  TextColumn get label => text().withDefault(const Constant(''))();
  TextColumn get room => text().withDefault(const Constant(''))();

  /// packing | sealed | transit | unpacked
  TextColumn get status => text().withDefault(const Constant('packing'))();

  /// Weltweit eindeutiger Etiketten-Code (`UT1:<uuid>:<box_number>`).
  /// Auf der Spalte liegt ein globaler UNIQUE-Index
  /// (`idx_boxes_qr_payload`, angelegt in database.dart analog zum
  /// FTS5-Index), damit der Offline-QR-Scanner einen Karton sofort und
  /// ohne vorherige Umzugsauswahl findet (Spezifikation §6.2).
  TextColumn get qrPayload => text()();
  TextColumn get notes => text().withDefault(const Constant(''))();

  /// „Sofort öffnen"-Markierung (Paket 3, Schema v5): Der Karton wird
  /// am Ziel zuerst gebraucht; UI zeigt ein Badge und bietet einen
  /// Filter. Reine Nutzer-Markierung ohne weitere Logik.
  BoolColumn get openFirst => boolean().withDefault(const Constant(false))();
  IntColumn get labelPrintedAt => integer().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  /// Echte SQL-Fremdschlüssel: Drift erzeugt aus `.references()` nur
  /// die typisierte Referenz-API, keine FK-Constraints in der DDL —
  /// CASCADE/SET NULL müssen daher hier stehen (mit PRAGMA
  /// foreign_keys = ON in database.dart).
  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (move_id) REFERENCES moves (id) ON DELETE CASCADE',
      ];

  @override
  List<Set<Column>> get uniqueKeys => [
        {moveId, boxNumber},
      ];
}

/// Gegenstände in einem Karton.
@DataClassName('BoxItemRow')
class BoxItems extends Table {
  TextColumn get id => text()();
  TextColumn get boxId =>
      text().references(Boxes, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  IntColumn get quantity => integer().withDefault(const Constant(1))();
  IntColumn get estimatedValueCents => integer().nullable()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();

  /// Eigener Status des Gegenstands (Paket 3, Schema v5):
  /// packed | unpacked | damaged | missing. Änderungen werden in
  /// `status_history` protokolliert („Wo ist X?"-Historie).
  TextColumn get status => text().withDefault(const Constant('packed'))();

  /// Zugangsnotizen (Paket 3, Schema v5): Türbreite in cm (nullable =
  /// nicht gemessen) sowie Freitext zu Treppenhaus/Zugang und
  /// Demontage. Alle drei Felder sind durchsuchbar (FTS-Pflege im
  /// Box-Detail wie bei notes).
  IntColumn get doorWidthCm => integer().nullable()();
  TextColumn get stairsNote => text().withDefault(const Constant(''))();
  TextColumn get disassemblyNote => text().withDefault(const Constant(''))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  /// Echte SQL-Fremdschlüssel: Drift erzeugt aus `.references()` nur
  /// die typisierte Referenz-API, keine FK-Constraints in der DDL —
  /// CASCADE/SET NULL müssen daher hier stehen (mit PRAGMA
  /// foreign_keys = ON in database.dart).
  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (box_id) REFERENCES boxes (id) ON DELETE CASCADE',
      ];
}

/// Checklistenpunkte eines Umzugs (Seed + eigene Aufgaben).
@DataClassName('ChecklistItemRow')
class ChecklistItems extends Table {
  TextColumn get id => text()();
  TextColumn get moveId =>
      text().references(Moves, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  TextColumn get description => text().withDefault(const Constant(''))();

  /// admin | contracts | home | finance | other
  TextColumn get category => text().withDefault(const Constant('other'))();
  IntColumn get daysOffset => integer().withDefault(const Constant(0))();
  IntColumn get dueDateOverride => integer().nullable()();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();
  IntColumn get doneAt => integer().nullable()();
  BoolColumn get isCustom => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  /// Echte SQL-Fremdschlüssel: Drift erzeugt aus `.references()` nur
  /// die typisierte Referenz-API, keine FK-Constraints in der DDL —
  /// CASCADE/SET NULL müssen daher hier stehen (mit PRAGMA
  /// foreign_keys = ON in database.dart).
  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (move_id) REFERENCES moves (id) ON DELETE CASCADE',
      ];
}

/// Übergaben (Einzug/Auszug). Nach dem Unterschreiben gesperrt (read-only);
/// Korrekturen erzeugen eine neue Version, deren prev_hash auf den
/// chain_hash des Vorgängers zeigt und deren supersedes_handover_id auf
/// die ersetzte Version verweist (Spezifikation §9.3).
@DataClassName('HandoverRow')
class Handovers extends Table {
  TextColumn get id => text()();
  TextColumn get moveId =>
      text().nullable().references(Moves, #id, onDelete: KeyAction.setNull)();

  /// move_in | move_out
  TextColumn get type => text()();
  TextColumn get propertyAddress => text().withDefault(const Constant(''))();
  IntColumn get handoverDate => integer()();
  TextColumn get landlordName => text().withDefault(const Constant(''))();
  TextColumn get tenantName => text().withDefault(const Constant(''))();
  TextColumn get tenantSigPath => text().nullable()();
  TextColumn get landlordSigPath => text().nullable()();

  /// SHA-256 der Signatur-Dateien (SVG), beim Unterschreiben berechnet
  /// und eingefroren — analog zu photo_sha256 bei defect_photos und
  /// meter_readings (Spezifikation §9.2). Die Hashkette nutzt diese
  /// gespeicherten Werte; nur solange sie fehlen (Altbestand), wird der
  /// Hash aus der Datei nachberechnet.
  TextColumn get tenantSigSha256 => text().nullable()();
  TextColumn get landlordSigSha256 => text().nullable()();
  IntColumn get signedAt => integer().nullable()();
  TextColumn get prevHash => text().nullable()();
  TextColumn get chainHash => text().nullable()();

  /// ID der Version, die dieser Datensatz ersetzt (Versionierung statt
  /// Überschreiben, „Ersetzt Version vom …“). Echter Fremdschlüssel auf
  /// handovers.id mit ON DELETE SET NULL (customConstraints unten).
  TextColumn get supersedesHandoverId => text()
      .nullable()
      .references(Handovers, #id, onDelete: KeyAction.setNull)();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  /// Echte SQL-Fremdschlüssel: Drift erzeugt aus `.references()` nur
  /// die typisierte Referenz-API, keine FK-Constraints in der DDL —
  /// CASCADE/SET NULL müssen daher hier stehen (mit PRAGMA
  /// foreign_keys = ON in database.dart).
  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (move_id) REFERENCES moves (id) ON DELETE SET NULL',
        'FOREIGN KEY (supersedes_handover_id) REFERENCES handovers (id) ON DELETE SET NULL',
      ];
}

/// Räume einer Übergabe.
@DataClassName('HandoverRoomRow')
class HandoverRooms extends Table {
  TextColumn get id => text()();
  TextColumn get handoverId =>
      text().references(Handovers, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();

  /// ok | defect | uninspected
  TextColumn get condition => text().withDefault(const Constant('uninspected'))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  /// Echte SQL-Fremdschlüssel: Drift erzeugt aus `.references()` nur
  /// die typisierte Referenz-API, keine FK-Constraints in der DDL —
  /// CASCADE/SET NULL müssen daher hier stehen (mit PRAGMA
  /// foreign_keys = ON in database.dart).
  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (handover_id) REFERENCES handovers (id) ON DELETE CASCADE',
      ];
}

/// Mängel in einem Raum.
@DataClassName('HandoverDefectRow')
class HandoverDefects extends Table {
  TextColumn get id => text()();
  TextColumn get roomId =>
      text().references(HandoverRooms, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  TextColumn get description => text().withDefault(const Constant(''))();

  /// minor | major
  TextColumn get severity => text().withDefault(const Constant('minor'))();

  /// Geschätzte Reparaturkosten in Cent für die Kautionsabrechnung
  /// (v1.2, Spezifikation §10.1). Null = noch nicht beziffert; die
  /// Abrechnung weist das als „nicht beziffert" aus statt still 0 €.
  IntColumn get repairCostCents => integer().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  /// Echte SQL-Fremdschlüssel: Drift erzeugt aus `.references()` nur
  /// die typisierte Referenz-API, keine FK-Constraints in der DDL —
  /// CASCADE/SET NULL müssen daher hier stehen (mit PRAGMA
  /// foreign_keys = ON in database.dart).
  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (room_id) REFERENCES handover_rooms (id) ON DELETE CASCADE',
      ];
}

/// Fotos zu einem Mangel (eigene Tabelle statt JSON-Liste: abfragbar,
/// löschbar, integritätsprüfbar — Spezifikation §6.2).
@DataClassName('DefectPhotoRow')
class DefectPhotos extends Table {
  TextColumn get id => text()();
  TextColumn get defectId =>
      text().references(HandoverDefects, #id, onDelete: KeyAction.cascade)();
  TextColumn get photoPath => text()();
  TextColumn get photoSha256 => text()();
  TextColumn get caption => text().withDefault(const Constant(''))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  /// Echte SQL-Fremdschlüssel: Drift erzeugt aus `.references()` nur
  /// die typisierte Referenz-API, keine FK-Constraints in der DDL —
  /// CASCADE/SET NULL müssen daher hier stehen (mit PRAGMA
  /// foreign_keys = ON in database.dart).
  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (defect_id) REFERENCES handover_defects (id) ON DELETE CASCADE',
      ];
}

/// Zählerstände einer Übergabe.
@DataClassName('MeterReadingRow')
class MeterReadings extends Table {
  TextColumn get id => text()();
  TextColumn get handoverId =>
      text().references(Handovers, #id, onDelete: KeyAction.cascade)();

  /// electricity | gas | water_cold | water_warm | heating
  TextColumn get type => text()();
  TextColumn get meterNumber => text().withDefault(const Constant(''))();
  RealColumn get previousValue => real().nullable()();
  RealColumn get currentValue => real()();
  TextColumn get unit => text().withDefault(const Constant('kWh'))();
  TextColumn get photoPath => text().nullable()();
  TextColumn get photoSha256 => text().nullable()();
  BoolColumn get warningAcknowledged =>
      boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  /// Echte SQL-Fremdschlüssel: Drift erzeugt aus `.references()` nur
  /// die typisierte Referenz-API, keine FK-Constraints in der DDL —
  /// CASCADE/SET NULL müssen daher hier stehen (mit PRAGMA
  /// foreign_keys = ON in database.dart).
  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (handover_id) REFERENCES handovers (id) ON DELETE CASCADE',
      ];
}

/// Schlüsselverzeichnis einer Übergabe.
@DataClassName('KeyInventoryRow')
class KeysInventory extends Table {
  TextColumn get id => text()();
  TextColumn get handoverId =>
      text().references(Handovers, #id, onDelete: KeyAction.cascade)();
  TextColumn get keyType => text()();
  IntColumn get quantity => integer().withDefault(const Constant(1))();
  TextColumn get label => text().withDefault(const Constant(''))();
  BoolColumn get handedOver => boolean().withDefault(const Constant(false))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  /// Echte SQL-Fremdschlüssel: Drift erzeugt aus `.references()` nur
  /// die typisierte Referenz-API, keine FK-Constraints in der DDL —
  /// CASCADE/SET NULL müssen daher hier stehen (mit PRAGMA
  /// foreign_keys = ON in database.dart).
  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (handover_id) REFERENCES handovers (id) ON DELETE CASCADE',
      ];
}

/// Ledger-Einträge (Kaution, Miete, Umzugskosten, Abos). amount_cents:
/// negativ = Ausgabe, positiv = Eingang. Rein lokal, keine IBAN, kein
/// Zahlungsdienst (Spezifikation §2.5).
@DataClassName('LedgerEntryRow')
class LedgerEntries extends Table {
  TextColumn get id => text()();

  /// move | deposit | rent | subscription | other
  TextColumn get scope => text()();

  /// Lose Referenz auf das verknüpfte Objekt (polymorph, daher ohne FK).
  TextColumn get refId => text().nullable()();
  TextColumn get title => text()();
  IntColumn get amountCents => integer()();
  IntColumn get entryDate => integer()();
  TextColumn get receiptPath => text().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Dokumente im Tresor.
@DataClassName('VaultDocumentRow')
class VaultDocuments extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();

  /// contract | insurance | id_copy | invoice | warranty | other
  TextColumn get category => text().withDefault(const Constant('other'))();
  TextColumn get filePath => text().nullable()();
  TextColumn get fileSha256 => text().nullable()();
  TextColumn get mimeType => text().withDefault(const Constant(''))();
  IntColumn get fileSizeBytes => integer().withDefault(const Constant(0))();

  /// v1 immer false; Feld für eine mögliche v2-Verschlüsselung at rest
  /// reserviert. Die UI verspricht daraus nichts (Spezifikation §6.2).
  BoolColumn get isEncrypted => boolean().withDefault(const Constant(false))();
  TextColumn get ocrText => text().nullable()();

  /// active | cancelled | archived — nur aktive Dokumente lösen
  /// Erinnerungen aus; gekündigte/archivierte bleiben ohne weitere
  /// Benachrichtigungen (Spezifikation §6.2/§12).
  TextColumn get status => text().withDefault(const Constant('active'))();

  /// Zeitpunkt der Kündigung (Unix-Millis), nur bei status = cancelled.
  IntColumn get cancelledAt => integer().nullable()();
  IntColumn get contractEndDate => integer().nullable()();
  IntColumn get noticePeriodDays => integer().nullable()();

  /// Einheit zu notice_period_days: days | weeks | months
  /// (v1.2, Spezifikation §12). Default days wie bisheriges Verhalten.
  TextColumn get noticePeriodUnit =>
      text().withDefault(const Constant('days'))();

  /// Garantieende (Hersteller-/Händlergarantie, Paket 3, Schema v5) und
  /// Gewährleistungsende als reine Nutzer-Angabe: Die App kennt die
  /// rechtliche Lage des Einzelfalls nicht und behauptet keine Fristen;
  /// die Felder dienen nur der Erinnerung an selbst eingetragene Daten
  /// (UI kennzeichnet die Gewährleistung als eigene Angabe/Schätzung).
  IntColumn get warrantyUntil => integer().nullable()();
  IntColumn get guaranteeUntil => integer().nullable()();
  BoolColumn get reminderEnabled =>
      boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Abos und Verträge mit Hochrechnung und Kündigungsfristen.
@DataClassName('SubscriptionRow')
class Subscriptions extends Table {
  TextColumn get id => text()();
  TextColumn get provider => text().withDefault(const Constant(''))();
  TextColumn get title => text()();
  IntColumn get amountCents => integer()();

  /// weekly | monthly | quarterly | halfyearly | yearly
  TextColumn get billingCycle => text().withDefault(const Constant('monthly'))();
  IntColumn get nextRenewalDate => integer().nullable()();
  IntColumn get noticePeriodDays => integer().nullable()();

  /// Einheit zu notice_period_days: days | weeks | months (v1.2, §12).
  TextColumn get noticePeriodUnit =>
      text().withDefault(const Constant('days'))();
  TextColumn get linkedDocumentId => text()
      .nullable()
      .references(VaultDocuments, #id, onDelete: KeyAction.setNull)();
  BoolColumn get isCancelled => boolean().withDefault(const Constant(false))();
  IntColumn get cancelledAt => integer().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  /// Echte SQL-Fremdschlüssel: Drift erzeugt aus `.references()` nur
  /// die typisierte Referenz-API, keine FK-Constraints in der DDL —
  /// CASCADE/SET NULL müssen daher hier stehen (mit PRAGMA
  /// foreign_keys = ON in database.dart).
  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (linked_document_id) REFERENCES vault_documents (id) ON DELETE SET NULL',
      ];
}

/// Gespeicherte, wiederverwendbare Signaturen des Nutzers (v1.2,
/// Spezifikation §6.2/§10.5). Die Signatur liegt als SVG-Datei plus
/// transparentem Strich-PNG im Medienordner; die DB hält nur Pfade und
/// den SHA-256 der SVG-Datei. Das Übergabeprotokoll nutzt weiterhin
/// seine eigenen, an die Übergabe gebundenen Signaturen (§10.6).
@DataClassName('SavedSignatureRow')
class SavedSignatures extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get svgPath => text()();
  TextColumn get pngPath => text()();
  TextColumn get sha256 => text()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Dokumente aus dem Vorlagen-System (v1.2, Spezifikation §6.2/§10.10).
/// data_json hält die Formulardaten, damit das Dokument jederzeit
/// weiterbearbeitet werden kann; vault_document_id verweist optional
/// auf das erzeugte PDF im Tresor (SET NULL, wenn das Dokument gelöscht
/// wird — der Vorlagen-Datensatz bleibt als Entwurf bestehen).
@DataClassName('TemplateDocumentRow')
class TemplateDocuments extends Table {
  TextColumn get id => text()();

  /// Kennung der Vorlage, z. B. cv | kuendigung_wohnung.
  TextColumn get templateId => text()();

  /// Gewähltes Design der Vorlage.
  TextColumn get designId => text()();
  TextColumn get title => text()();
  TextColumn get dataJson => text().withDefault(const Constant('{}'))();
  TextColumn get vaultDocumentId => text()
      .nullable()
      .references(VaultDocuments, #id, onDelete: KeyAction.setNull)();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  /// Echte SQL-Fremdschlüssel: Drift erzeugt aus `.references()` nur
  /// die typisierte Referenz-API, keine FK-Constraints in der DDL —
  /// CASCADE/SET NULL müssen daher hier stehen (mit PRAGMA
  /// foreign_keys = ON in database.dart).
  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (vault_document_id) REFERENCES vault_documents (id) ON DELETE SET NULL',
      ];
}

/// Benutzerdefinierte Erinnerungen zu einem Abo oder Dokument
/// (Schema v4, Spezifikation §12). entity_type/entity_id sind eine lose
/// (polymorphe) Referenz wie bei ledger_entries.ref_id — daher ohne FK:
/// Abos und Dokumente leben in verschiedenen Tabellen. Die festen
/// Dokument-Reihen (Enddatum-Reihe aus den Einstellungen und die
/// Kündigungstag-Staffel) laufen weiterhin ohne Einträge hier; nur die
/// vom Nutzer angelegten Erinnerungen stehen in dieser Tabelle.
@DataClassName('CustomReminderRow')
class CustomReminders extends Table {
  TextColumn get id => text()();

  /// subscription | document
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  IntColumn get offsetValue => integer()();

  /// days | weeks | months (Einheiten wie notice_period_unit, §12).
  TextColumn get offsetUnit => text().withDefault(const Constant('days'))();

  /// notice_deadline | contract_end — Bezugspunkt des Offsets:
  /// letzter Kündigungstag oder Vertragsende/Verlängerung.
  TextColumn get anchor =>
      text().withDefault(const Constant('notice_deadline'))();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Notfallkarte (Singleton, id = 'singleton').
@DataClassName('EmergencyCardRow')
class EmergencyCards extends Table {
  TextColumn get id => text()();
  TextColumn get fullName => text().withDefault(const Constant(''))();
  TextColumn get bloodType => text().withDefault(const Constant(''))();
  TextColumn get allergies => text().withDefault(const Constant(''))();
  TextColumn get medications => text().withDefault(const Constant(''))();
  TextColumn get emergencyContact1 => text().withDefault(const Constant(''))();
  TextColumn get emergencyContact2 => text().withDefault(const Constant(''))();
  TextColumn get healthInsurance => text().withDefault(const Constant(''))();
  TextColumn get policyNumber => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// App-Einstellungen als Schlüssel/Wert. Keine Secrets hier ablegen.
@DataClassName('AppSettingRow')
class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

// =====================================================================
// Paket 3 (Schema v5): Modul-Erweiterungen. Neue Tabellen sind reine
// Ergänzungen — keine Bestandsdaten werden angefasst.
// =====================================================================

/// Kautions-Safe je Übergabe (Paket 3): Betrag, Zahlungs- und
/// Rückzahlungsstatus sowie die beiden Fristen, an die das
/// Reminder-System erinnert (Kaution-Rückzahlung und
/// Nebenkostenabrechnung). Beträge wie überall in Integer-Cent.
/// Die Fristen sind Nutzer-Angaben; die App behauptet keine
/// gesetzlichen Rückzahlungsfristen.
@DataClassName('DepositRow')
class Deposits extends Table {
  TextColumn get id => text()();
  TextColumn get handoverId =>
      text().references(Handovers, #id, onDelete: KeyAction.cascade)();

  /// Vereinbarte Kaution in Cent.
  IntColumn get amountCents => integer()();

  /// open | partial | paid — Zahlungsstand der Kaution.
  TextColumn get paymentStatus => text().withDefault(const Constant('open'))();
  IntColumn get paidCents => integer().nullable()();

  /// open | partial | returned | withheld — Rückzahlungsstand.
  TextColumn get returnStatus => text().withDefault(const Constant('open'))();
  IntColumn get returnedCents => integer().nullable()();

  /// Selbst gesetzte Frist für die Rückzahlung (Unix-Millis).
  IntColumn get returnDueDate => integer().nullable()();

  /// Selbst gesetzte Frist für die Nebenkostenabrechnung.
  IntColumn get utilitiesDueDate => integer().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (handover_id) REFERENCES handovers (id) ON DELETE CASCADE',
      ];
}

/// Verknüpfte Tresor-Dokumente eines Kautions-Safe-Eintrags
/// (z. B. Kautionsquittung, Abrechnung) — reine Zuordnung.
@DataClassName('DepositDocumentRow')
class DepositDocuments extends Table {
  TextColumn get id => text()();
  TextColumn get depositId =>
      text().references(Deposits, #id, onDelete: KeyAction.cascade)();
  TextColumn get documentId =>
      text().references(VaultDocuments, #id, onDelete: KeyAction.cascade)();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (deposit_id) REFERENCES deposits (id) ON DELETE CASCADE',
        'FOREIGN KEY (document_id) REFERENCES vault_documents (id) ON DELETE CASCADE',
      ];

  @override
  List<Set<Column>> get uniqueKeys => [
        {depositId, documentId},
      ];
}

/// Wiederverwendbare Wohnungs-Presets (Paket 3): Raumliste und
/// Standard-Zähler als JSON, damit eine neue Übergabe mit einem Tipp
/// vorbefüllt werden kann. JSON statt Einzeltabellen, weil ein Preset
/// immer als Ganzes gelesen/geschrieben wird (Präzedenzfall
/// template_documents.data_json).
@DataClassName('HandoverPresetRow')
class HandoverPresets extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();

  /// JSON-Liste von Raumnamen, z. B. ["Küche", "Bad"].
  TextColumn get roomsJson => text().withDefault(const Constant('[]'))();

  /// JSON-Liste von Zähler-Objekten {type, meterNumber, unit}.
  TextColumn get metersJson => text().withDefault(const Constant('[]'))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Komponenten-Hashes einer signierten Übergabe (Paket 3): Beim
/// Unterschreiben speichert die App zusätzlich zum Ketten-Hash je
/// Komponente (Kopf, je Raum/Mangel/Zähler, Schlüssel, Signaturen)
/// einen eigenen SHA-256 über deren kanonische Daten. Schlägt die
/// Ketten-Verifikation fehl, zeigt der Vergleich so die abweichende
/// Komponente, und die UI springt direkt dorthin. Altbestand ohne
/// Einträge hier erhält nur das Gesamtergebnis (ehrlicher Hinweis).
@DataClassName('HandoverComponentHashRow')
class HandoverComponentHashes extends Table {
  TextColumn get id => text()();
  TextColumn get handoverId =>
      text().references(Handovers, #id, onDelete: KeyAction.cascade)();

  /// room:[Raum-ID] | defect:[Mangel-ID] | meter:[Zähler-ID] | keys |
  /// signatures | header
  TextColumn get componentKey => text()();
  TextColumn get hashHex => text()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (handover_id) REFERENCES handovers (id) ON DELETE CASCADE',
      ];

  @override
  List<Set<Column>> get uniqueKeys => [
        {handoverId, componentKey},
      ];
}

/// Status-Historie für Kartons und Gegenstände (Paket 3, „Wo ist X?"):
/// jede Statusänderung wird lokal mit Zeitstempel protokolliert.
/// entity_id ist eine lose (polymorphe) Referenz wie bei
/// ledger_entries.ref_id — Kartons und Gegenstände leben in
/// verschiedenen Tabellen, daher kein FK; move_id steht lose daneben,
/// damit die Historie je Umzug abfragbar ist.
@DataClassName('StatusHistoryRow')
class StatusHistory extends Table {
  TextColumn get id => text()();

  /// box | box_item
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get moveId => text().nullable()();
  TextColumn get fromStatus => text().nullable()();
  TextColumn get toStatus => text()();
  TextColumn get note => text().withDefault(const Constant(''))();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Retouren-/Schadensakte eines Umzugs (Paket 3): eigener Vorgang mit
/// Fotos, Status und optional verknüpftem Kaufbeleg aus dem Tresor.
@DataClassName('MoveCaseRow')
class MoveCases extends Table {
  TextColumn get id => text()();
  TextColumn get moveId =>
      text().references(Moves, #id, onDelete: KeyAction.cascade)();

  /// return | damage
  TextColumn get type => text()();

  /// open | in_progress | resolved | closed
  TextColumn get status => text().withDefault(const Constant('open'))();
  TextColumn get title => text()();
  TextColumn get description => text().withDefault(const Constant(''))();

  /// Kaufbeleg/Beleg aus dem Tresor (SET NULL beim Löschen).
  TextColumn get linkedDocumentId => text()
      .nullable()
      .references(VaultDocuments, #id, onDelete: KeyAction.setNull)();

  /// Betroffener Betrag in Cent (Warenwert/Erstattung), optional.
  IntColumn get amountCents => integer().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (move_id) REFERENCES moves (id) ON DELETE CASCADE',
        'FOREIGN KEY (linked_document_id) REFERENCES vault_documents (id) ON DELETE SET NULL',
      ];
}

/// Fotos einer Retouren-/Schadensakte (Aufbau wie defect_photos).
@DataClassName('MoveCasePhotoRow')
class MoveCasePhotos extends Table {
  TextColumn get id => text()();
  TextColumn get caseId =>
      text().references(MoveCases, #id, onDelete: KeyAction.cascade)();
  TextColumn get photoPath => text()();
  TextColumn get photoSha256 => text()();
  TextColumn get caption => text().withDefault(const Constant(''))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (case_id) REFERENCES move_cases (id) ON DELETE CASCADE',
      ];
}

/// Kosten-Szenario eines Umzugs (Paket 3): Kostenvoranschlag, Rechnung
/// oder Alternativ-Szenario mit eigenen Positionen; zwei Szenarien
/// lassen sich gegenüberstellen (Summen + Differenz je Position).
@DataClassName('CostScenarioRow')
class CostScenarios extends Table {
  TextColumn get id => text()();
  TextColumn get moveId =>
      text().references(Moves, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();

  /// estimate | invoice | alternative
  TextColumn get kind => text().withDefault(const Constant('alternative'))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (move_id) REFERENCES moves (id) ON DELETE CASCADE',
      ];
}

/// Position eines Kosten-Szenarios (Betrag in Integer-Cent).
@DataClassName('CostScenarioItemRow')
class CostScenarioItems extends Table {
  TextColumn get id => text()();
  TextColumn get scenarioId =>
      text().references(CostScenarios, #id, onDelete: KeyAction.cascade)();
  TextColumn get label => text()();
  IntColumn get amountCents => integer()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (scenario_id) REFERENCES cost_scenarios (id) ON DELETE CASCADE',
      ];
}

/// Verknüpfung zwischen Tresor-Dokumenten (Paket 3, Vertrags-
/// Stammbaum): gerichtete Kante von → nach, z. B. Hauptvertrag →
/// Zusatzvereinbarung oder Vertrag → Kündigung.
@DataClassName('DocumentLinkRow')
class DocumentLinks extends Table {
  TextColumn get id => text()();
  TextColumn get fromDocumentId =>
      text().references(VaultDocuments, #id, onDelete: KeyAction.cascade)();
  TextColumn get toDocumentId =>
      text().references(VaultDocuments, #id, onDelete: KeyAction.cascade)();

  /// supplement | cancellation | invoice | related
  TextColumn get relation => text().withDefault(const Constant('related'))();
  TextColumn get label => text().withDefault(const Constant(''))();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (from_document_id) REFERENCES vault_documents (id) ON DELETE CASCADE',
        'FOREIGN KEY (to_document_id) REFERENCES vault_documents (id) ON DELETE CASCADE',
      ];

  @override
  List<Set<Column>> get uniqueKeys => [
        {fromDocumentId, toDocumentId, relation},
      ];
}

/// Kündigungs-Paket zu einem Vertrag (Paket 3): schnürt Kündigung
/// (Vorlagen-Dokument), Vertrag und Versandnachweis zu einem Vorgang.
/// Der Versandnachweis ist eine reine Nutzer-Dokumentation (Datum,
/// Weg, Sendungsnummer als Freitext) — die App versendet nichts.
@DataClassName('CancellationPackageRow')
class CancellationPackages extends Table {
  TextColumn get id => text()();
  TextColumn get documentId =>
      text().references(VaultDocuments, #id, onDelete: KeyAction.cascade)();

  /// Erzeugte Kündigung aus dem Vorlagen-System (SET NULL).
  TextColumn get templateDocumentId => text()
      .nullable()
      .references(TemplateDocuments, #id, onDelete: KeyAction.setNull)();

  /// draft | sent | acknowledged | cancelled
  TextColumn get status => text().withDefault(const Constant('draft'))();
  IntColumn get sentDate => integer().nullable()();

  /// post | email | portal | personal | '' (noch nicht versendet)
  TextColumn get sentVia => text().withDefault(const Constant(''))();
  TextColumn get trackingNumber => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'FOREIGN KEY (document_id) REFERENCES vault_documents (id) ON DELETE CASCADE',
        'FOREIGN KEY (template_document_id) REFERENCES template_documents (id) ON DELETE SET NULL',
      ];
}

/// Gespeichertes Schwärzungs-Profil (Paket 3, PDF-Studio): benannte
/// Menge relativer Rechtecke (0..1) mit Bezeichnung, z. B.
/// „Ausweiskopie". Anwenden bleibt immer nutzerbestätigt; ein Profil
/// schwärzt nie von selbst.
@DataClassName('RedactionProfileRow')
class RedactionProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();

  /// JSON-Liste von {left, top, width, height, label} (relativ 0..1).
  TextColumn get regionsJson => text().withDefault(const Constant('[]'))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Stempel-Favorit im PDF-Studio (Paket 3): eigener Stempeltext mit
/// Farbe, wiederverwendbar statt jedes Mal neu getippt.
@DataClassName('StampFavoriteRow')
class StampFavorites extends Table {
  TextColumn get id => text()();

  /// Getter heißt stampText, weil `text` mit der Drift-Builder-Methode
  /// kollidiert (Spaltenname in der DB: stamp_text).
  TextColumn get stampText => text()();

  /// ARGB-Farbwert (Color.value) des Stempeltexts.
  IntColumn get colorValue => integer()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Herkunfts-Metadaten eines extern geöffneten Dokuments (Dokument- &
/// Tabellen-Paket, Spezifikation §10.21): Das Dokument selbst liegt als
/// normale Zeile in `vault_documents` (Datei im App-Ordner); diese
/// Tabelle hält Herkunft (Quell-URI aus „Öffnen mit…"), Format und
/// Schreibstatus. Wird das Tresor-Dokument gelöscht, verschwindet die
/// Herkunft per CASCADE mit.
@DataClassName('ExternalDocumentRow')
class ExternalDocuments extends Table {
  TextColumn get id => text()();

  /// FK auf das Tresor-Dokument (die eigentliche Datei).
  TextColumn get documentId =>
      text().references(VaultDocuments, #id, onDelete: KeyAction.cascade)();

  /// Original-URI (content:// …) der übergebenden App — Herkunftsnachweis,
  /// wird nie erneut aufgelöst, außer beim ausdrücklichen Zurückschreiben.
  TextColumn get sourceUri => text()();

  /// Anzeigename aus dem Content-Resolver (kann leer sein).
  TextColumn get displayName => text().withDefault(const Constant(''))();
  TextColumn get mimeType => text().withDefault(const Constant(''))();

  /// txt | md | csv | docx | pdf | legacy | other
  TextColumn get format => text().withDefault(const Constant('other'))();
  IntColumn get sizeBytes => integer().withDefault(const Constant(0))();
  TextColumn get sha256 => text().withDefault(const Constant(''))();

  /// Ob ein dauerhaftes Schreibrecht auf die Quell-URI besteht
  /// (persistierter SAF-Grant) — nur dann bietet die UI „Im Original
  /// speichern" an.
  BoolColumn get canWriteBack =>
      boolean().withDefault(const Constant(false))();

  /// Laufende Versionsnummer (1 = Import, +1 je Speichern).
  IntColumn get currentVersion => integer().withDefault(const Constant(1))();
  IntColumn get importedAt => integer()();
  IntColumn get lastEditedAt => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Versions-Metadaten zu einem externen Dokument (§10.21): je Stand
/// Hash, Größe, Herkunft der Änderung und Zeitpunkt — bewusst nur
/// Metadaten, keine Inhaltskopien (die Datei selbst bleibt die eine
/// Wahrheit im Tresor).
@DataClassName('ExternalDocumentVersionRow')
class ExternalDocumentVersions extends Table {
  TextColumn get id => text()();
  TextColumn get externalDocumentId => text()
      .references(ExternalDocuments, #id, onDelete: KeyAction.cascade)();

  /// Versionsnummer (passend zu external_documents.current_version).
  IntColumn get version => integer()();

  /// imported | edited | saved_back
  TextColumn get origin => text().withDefault(const Constant('imported'))();
  TextColumn get sha256 => text().withDefault(const Constant(''))();
  IntColumn get sizeBytes => integer().withDefault(const Constant(0))();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
