/// DAO für Tresor: Dokumente, Abos/Verträge und die Notfallkarte.
library;

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../utils/user_message.dart';

import '../database.dart';
import '../../../features/vault/domain/document_links.dart';

class VaultDao {
  VaultDao(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  int _now() => DateTime.now().millisecondsSinceEpoch;

  // -------------------------------------------------------------- Dokumente

  Stream<List<VaultDocumentRow>> watchDocuments() {
    return (_db.select(_db.vaultDocuments)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Future<VaultDocumentRow?> getDocument(String id) {
    return (_db.select(_db.vaultDocuments)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<VaultDocumentRow> addDocument({
    required String title,
    String category = 'other',
    String? filePath,
    String? fileSha256,
    String mimeType = '',
    int fileSizeBytes = 0,
    String? ocrText,
    DateTime? contractEndDate,
    DateTime? warrantyUntil,
    DateTime? guaranteeUntil,
    int? noticePeriodDays,
    String noticePeriodUnit = 'days',
    bool reminderEnabled = false,
    String notes = '',
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db.into(_db.vaultDocuments).insert(VaultDocumentsCompanion.insert(
          id: id,
          title: title,
          category: Value(category),
          filePath: Value(filePath),
          fileSha256: Value(fileSha256),
          mimeType: Value(mimeType),
          fileSizeBytes: Value(fileSizeBytes),
          ocrText: Value(ocrText),
          contractEndDate: Value(contractEndDate?.millisecondsSinceEpoch),
          warrantyUntil: Value(warrantyUntil?.millisecondsSinceEpoch),
          guaranteeUntil: Value(guaranteeUntil?.millisecondsSinceEpoch),
          noticePeriodDays: Value(noticePeriodDays),
          noticePeriodUnit: Value(noticePeriodUnit),
          reminderEnabled: Value(reminderEnabled),
          notes: Value(notes),
          createdAt: now,
          updatedAt: now,
        ));
    return (await getDocument(id))!;
  }

  Future<void> updateDocument(VaultDocumentRow doc) async {
    await _db
        .update(_db.vaultDocuments)
        .replace(doc.copyWith(updatedAt: _now()));
  }

  Future<void> deleteDocument(String id) async {
    await (_db.delete(_db.vaultDocuments)..where((t) => t.id.equals(id))).go();
  }

  /// Markiert ein Dokument als gekündigt (status = cancelled,
  /// cancelled_at = jetzt). Gekündigte Dokumente lösen keine weiteren
  /// Erinnerungen aus (Spezifikation §6.2/§12); bereits geplante
  /// Erinnerungen storniert der Aufrufer über den ReminderScheduler.
  Future<void> cancelDocument(String id) async {
    final doc = await getDocument(id);
    if (doc == null) return;
    await _db.update(_db.vaultDocuments).replace(doc.copyWith(
          status: 'cancelled',
          cancelledAt: Value(_now()),
          updatedAt: _now(),
        ));
  }

  /// Dokumente mit aktivierter Erinnerung und mindestens einer
  /// erinnerbaren Frist: Vertragsende ODER Garantieende ODER
  /// Gewährleistungsende (Paket 3 — Dokumente, die nur ein Garantie-/
  /// Gewährleistungsdatum tragen, dürfen beim Neu-Planen nach
  /// App-Start nicht verloren gehen).
  /// Nur aktive Dokumente: gekündigte/archivierte Verträge erinnern nicht.
  Future<List<VaultDocumentRow>> documentsWithReminders() {
    return (_db.select(_db.vaultDocuments)
          ..where((t) =>
              t.reminderEnabled.equals(true) &
              (t.contractEndDate.isNotNull() |
                  t.warrantyUntil.isNotNull() |
                  t.guaranteeUntil.isNotNull()) &
              t.status.equals('active')))
        .get();
  }

  /// Kautionen mit mindestens einer gesetzten Frist (Paket 3, Schema
  /// v5) — Grundlage für den Erinnerungs-Abgleich in `ReminderSync`
  /// (rescheduleAll). Steht bewusst hier im VaultDao, weil ReminderSync
  /// nur diesen DAO kennt; die fachliche Pflege der Kautionen läuft
  /// über den HandoverDao.
  Future<List<DepositRow>> depositsWithDeadlines() {
    return (_db.select(_db.deposits)
          ..where((t) => t.returnDueDate.isNotNull() | t.utilitiesDueDate.isNotNull()))
        .get();
  }

  // ------------------------------------------------------------------- Abos

  Stream<List<SubscriptionRow>> watchSubscriptions() {
    return (_db.select(_db.subscriptions)
          ..where((t) => t.isCancelled.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.title)]))
        .watch();
  }

  Future<List<SubscriptionRow>> activeSubscriptions() {
    return (_db.select(_db.subscriptions)
          ..where((t) => t.isCancelled.equals(false)))
        .get();
  }

  Future<SubscriptionRow?> getSubscription(String id) {
    return (_db.select(_db.subscriptions)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<SubscriptionRow> addSubscription({
    required String title,
    required int amountCents,
    String provider = '',
    String billingCycle = 'monthly',
    DateTime? nextRenewalDate,
    int? noticePeriodDays,
    String noticePeriodUnit = 'days',
    String? linkedDocumentId,
    String notes = '',
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db.into(_db.subscriptions).insert(SubscriptionsCompanion.insert(
          id: id,
          provider: Value(provider),
          title: title,
          amountCents: amountCents,
          billingCycle: Value(billingCycle),
          nextRenewalDate: Value(nextRenewalDate?.millisecondsSinceEpoch),
          noticePeriodDays: Value(noticePeriodDays),
          noticePeriodUnit: Value(noticePeriodUnit),
          linkedDocumentId: Value(linkedDocumentId),
          notes: Value(notes),
          createdAt: now,
          updatedAt: now,
        ));
    return (await getSubscription(id))!;
  }

  Future<void> updateSubscription(SubscriptionRow sub) async {
    await _db
        .update(_db.subscriptions)
        .replace(sub.copyWith(updatedAt: _now()));
  }

  Future<void> cancelSubscription(String id) async {
    final sub = await getSubscription(id);
    if (sub == null) return;
    await _db.update(_db.subscriptions).replace(sub.copyWith(
          isCancelled: true,
          cancelledAt: Value(_now()),
          updatedAt: _now(),
        ));
  }

  Future<void> deleteSubscription(String id) async {
    await (_db.delete(_db.subscriptions)..where((t) => t.id.equals(id))).go();
  }

  // ------------------------------------------ Benutzerdefinierte Erinnerungen

  /// Alle benutzerdefinierten Erinnerungen einer Entität (Schema v4),
  /// in Anlege-Reihenfolge. [entityType]: 'document' | 'subscription'.
  Future<List<CustomReminderRow>> customRemindersFor(
    String entityType,
    String entityId,
  ) {
    return (_db.select(_db.customReminders)
          ..where((t) =>
              t.entityType.equals(entityType) & t.entityId.equals(entityId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  Future<CustomReminderRow> addCustomReminder({
    required String entityType,
    required String entityId,
    required int offsetValue,
    required String offsetUnit,
    required String anchor,
  }) async {
    final id = _uuid.v4();
    await _db.into(_db.customReminders).insert(CustomRemindersCompanion.insert(
          id: id,
          entityType: entityType,
          entityId: entityId,
          offsetValue: offsetValue,
          offsetUnit: Value(offsetUnit),
          anchor: Value(anchor),
          createdAt: _now(),
        ));
    return (await (_db.select(_db.customReminders)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull())!;
  }

  Future<void> deleteCustomReminder(String id) async {
    await (_db.delete(_db.customReminders)..where((t) => t.id.equals(id)))
        .go();
  }

  /// Ersetzt alle benutzerdefinierten Erinnerungen einer Entität durch
  /// [entries] (Formular-Speichern: die UI hält die volle Liste, die DB
  /// wird exakt auf diesen Stand gebracht — keine verwaisten Einträge).
  Future<void> replaceCustomReminders({
    required String entityType,
    required String entityId,
    required List<({int offsetValue, String offsetUnit, String anchor})>
        entries,
  }) async {
    await _db.transaction(() async {
      await (_db.delete(_db.customReminders)
            ..where((t) =>
                t.entityType.equals(entityType) &
                t.entityId.equals(entityId)))
          .go();
      for (final entry in entries) {
        await addCustomReminder(
          entityType: entityType,
          entityId: entityId,
          offsetValue: entry.offsetValue,
          offsetUnit: entry.offsetUnit,
          anchor: entry.anchor,
        );
      }
    });
  }

  /// Entfernt alle benutzerdefinierten Erinnerungen einer Entität
  /// (beim Löschen der Entität; geplante Benachrichtigungen storniert
  /// der Aufrufer über den ReminderSync).
  Future<void> deleteCustomRemindersFor(
    String entityType,
    String entityId,
  ) async {
    await (_db.delete(_db.customReminders)
          ..where((t) =>
              t.entityType.equals(entityType) & t.entityId.equals(entityId)))
        .go();
  }

  // ------------------------------------------- Vertrags-Stammbaum (Links)

  DocumentLinkEdge _edgeOf(DocumentLinkRow row) => DocumentLinkEdge(
        id: row.id,
        fromDocumentId: row.fromDocumentId,
        toDocumentId: row.toDocumentId,
        relation: row.relation,
        label: row.label,
      );

  /// Alle Verknüpfungen der Datenbank (Grundlage der Zyklus-Prüfung
  /// und der Stammbaum-Traversierung).
  Future<List<DocumentLinkRow>> allDocumentLinks() {
    return (_db.select(_db.documentLinks)
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  /// Alle Verknüpfungen, die [documentId] berühren — beide Richtungen
  /// („verweist auf" und „wird verwiesen von").
  Future<List<DocumentLinkRow>> linksForDocument(String documentId) {
    return (_db.select(_db.documentLinks)
          ..where((t) =>
              t.fromDocumentId.equals(documentId) |
              t.toDocumentId.equals(documentId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  Stream<List<DocumentLinkRow>> watchLinksForDocument(String documentId) {
    return (_db.select(_db.documentLinks)
          ..where((t) =>
              t.fromDocumentId.equals(documentId) |
              t.toDocumentId.equals(documentId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch();
  }

  /// Legt eine Verknüpfung an. Selbstverweise, Dubletten und Zyklen
  /// werden über die Domain-Logik abgelehnt (ArgumentError mit
  /// deutscher Begründung); beide Dokumente müssen existieren.
  Future<DocumentLinkRow> addDocumentLink({
    required String fromDocumentId,
    required String toDocumentId,
    String relation = documentLinkRelationRelated,
    String label = '',
  }) async {
    if (await getDocument(fromDocumentId) == null ||
        await getDocument(toDocumentId) == null) {
      throw const UserMessageException('errLinkDocumentsMissing');
    }
    final existing = [for (final row in await allDocumentLinks()) _edgeOf(row)];
    final rejection = documentLinkRejection(
      fromDocumentId: fromDocumentId,
      toDocumentId: toDocumentId,
      relation: relation,
      existing: existing,
    );
    if (rejection != null) throw UserMessageException(rejection);
    final id = _uuid.v4();
    await _db.into(_db.documentLinks).insert(DocumentLinksCompanion.insert(
          id: id,
          fromDocumentId: fromDocumentId,
          toDocumentId: toDocumentId,
          relation: Value(relation),
          label: Value(label),
          createdAt: _now(),
        ));
    return (await (_db.select(_db.documentLinks)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull())!;
  }

  Future<void> deleteDocumentLink(String id) async {
    await (_db.delete(_db.documentLinks)..where((t) => t.id.equals(id)))
        .go();
  }

  // ------------------------------------------------- Kündigungs-Pakete

  /// Alle Kündigungs-Pakete zu einem Vertrag/Dokument, neueste zuerst.
  Future<List<CancellationPackageRow>> cancellationPackagesForDocument(
    String documentId,
  ) {
    return (_db.select(_db.cancellationPackages)
          ..where((t) => t.documentId.equals(documentId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  Stream<List<CancellationPackageRow>> watchCancellationPackagesForDocument(
    String documentId,
  ) {
    return (_db.select(_db.cancellationPackages)
          ..where((t) => t.documentId.equals(documentId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Future<CancellationPackageRow?> getCancellationPackage(String id) {
    return (_db.select(_db.cancellationPackages)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Legt ein Kündigungs-Paket zu [documentId] an. [templateDocumentId]
  /// verweist optional auf einen vorhandenen Kündigung-Entwurf aus dem
  /// Vorlagen-System (SET NULL, wenn der Entwurf gelöscht wird). Der
  /// Versandnachweis ist reine Nutzer-Dokumentation — die App
  /// versendet nichts.
  Future<CancellationPackageRow> addCancellationPackage({
    required String documentId,
    String? templateDocumentId,
    String status = 'draft',
    DateTime? sentDate,
    String sentVia = '',
    String trackingNumber = '',
    String notes = '',
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db
        .into(_db.cancellationPackages)
        .insert(CancellationPackagesCompanion.insert(
          id: id,
          documentId: documentId,
          templateDocumentId: Value(templateDocumentId),
          status: Value(status),
          sentDate: Value(sentDate?.millisecondsSinceEpoch),
          sentVia: Value(sentVia),
          trackingNumber: Value(trackingNumber),
          notes: Value(notes),
          createdAt: now,
          updatedAt: now,
        ));
    return (await getCancellationPackage(id))!;
  }

  Future<void> updateCancellationPackage(CancellationPackageRow pkg) async {
    await _db
        .update(_db.cancellationPackages)
        .replace(pkg.copyWith(updatedAt: _now()));
  }

  Future<void> deleteCancellationPackage(String id) async {
    await (_db.delete(_db.cancellationPackages)
          ..where((t) => t.id.equals(id)))
        .go();
  }

  // ------------------------------------------------------------ Notfallkarte

  /// Die Notfallkarte ist ein Singleton mit fester ID.
  static const String emergencyCardId = 'singleton';

  Future<EmergencyCardRow?> getEmergencyCard() {
    return (_db.select(_db.emergencyCards)
          ..where((t) => t.id.equals(emergencyCardId)))
        .getSingleOrNull();
  }

  Stream<EmergencyCardRow?> watchEmergencyCard() {
    return (_db.select(_db.emergencyCards)
          ..where((t) => t.id.equals(emergencyCardId)))
        .watchSingleOrNull();
  }

  Future<void> saveEmergencyCard({
    required String fullName,
    String bloodType = '',
    String allergies = '',
    String medications = '',
    String emergencyContact1 = '',
    String emergencyContact2 = '',
    String healthInsurance = '',
    String policyNumber = '',
    String notes = '',
  }) async {
    await _db.into(_db.emergencyCards).insertOnConflictUpdate(
          EmergencyCardsCompanion.insert(
            id: emergencyCardId,
            fullName: Value(fullName),
            bloodType: Value(bloodType),
            allergies: Value(allergies),
            medications: Value(medications),
            emergencyContact1: Value(emergencyContact1),
            emergencyContact2: Value(emergencyContact2),
            healthInsurance: Value(healthInsurance),
            policyNumber: Value(policyNumber),
            notes: Value(notes),
            updatedAt: _now(),
          ),
        );
  }
}
