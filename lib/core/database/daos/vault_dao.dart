/// DAO für Tresor: Dokumente, Abos/Verträge und die Notfallkarte.
library;

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';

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

  /// Dokumente mit aktivierter Erinnerung und gesetztem Vertragsende.
  /// Nur aktive Dokumente: gekündigte/archivierte Verträge erinnern nicht.
  Future<List<VaultDocumentRow>> documentsWithReminders() {
    return (_db.select(_db.vaultDocuments)
          ..where((t) =>
              t.reminderEnabled.equals(true) &
              t.contractEndDate.isNotNull() &
              t.status.equals('active')))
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
