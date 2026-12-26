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
