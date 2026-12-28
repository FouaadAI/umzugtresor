/// DAO für Übergaben: Räume, Mängel, Fotos, Zähler, Schlüssel.
/// Gesperrte (unterschriebene) Übergaben sind read-only — Schreibmethoden
/// werfen dann eine StateError; Korrekturen laufen über neue Versionen.
library;

import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../l10n/generated/app_localizations_de.dart';
import '../database.dart';
import '../seed.dart';
import '../seed_text.dart';

class HandoverDao {
  HandoverDao(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  int _now() => DateTime.now().millisecondsSinceEpoch;

  void _ensureEditable(HandoverRow handover) {
    if (handover.signedAt != null) {
      throw StateError(
          'Diese Übergabe ist unterschrieben und gesperrt. '
          'Bitte eine neue Version erstellen.');
    }
  }

  // -------------------------------------------------------------- Übergaben

  Stream<List<HandoverRow>> watchHandovers() {
    return (_db.select(_db.handovers)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Future<HandoverRow?> getHandover(String id) {
    return (_db.select(_db.handovers)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Legt eine Übergabe an und sät die Standardräume ein.
  Future<HandoverRow> createHandover({
    required String type,
    required String propertyAddress,
    required DateTime handoverDate,
    String landlordName = '',
    String tenantName = '',
    String? moveId,
    String notes = '',
    AppLocalizations? seedL10n,
  }) async {
    final l10n = seedL10n ?? AppLocalizationsDe();
    final now = _now();
    final id = _uuid.v4();
    await _db.transaction(() async {
      await _db.into(_db.handovers).insert(HandoversCompanion.insert(
            id: id,
            moveId: Value(moveId),
            type: type,
            propertyAddress: Value(propertyAddress),
            handoverDate: handoverDate.millisecondsSinceEpoch,
            landlordName: Value(landlordName),
            tenantName: Value(tenantName),
            notes: Value(notes),
            createdAt: now,
            updatedAt: now,
          ));
      var order = 0;
      for (final roomKey in standardRoomKeys) {
        await _db.into(_db.handoverRooms).insert(
              HandoverRoomsCompanion.insert(
                id: _uuid.v4(),
                handoverId: id,
                name: seedText(l10n, roomKey),
                sortOrder: Value(order++),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }
    });
    return (await getHandover(id))!;
  }

  Future<void> updateHandover(HandoverRow handover) async {
    _ensureEditable(handover);
    await _db
        .update(_db.handovers)
        .replace(handover.copyWith(updatedAt: _now()));
  }

  Future<void> deleteHandover(String id) async {
    await (_db.delete(_db.handovers)..where((t) => t.id.equals(id))).go();
  }

  /// Markiert die Übergabe als unterschrieben und friert Hash + Zeitpunkt ein.
  /// Die SHA-256-Werte der Signatur-Dateien werden als eigene Spalten
  /// mit eingefroren (Spezifikation §9.2), analog zu den Foto-Hashes.
  Future<void> markSigned({
    required HandoverRow handover,
    required String prevHashHex,
    required String chainHashHex,
    required int signedAtMillis,
    String? tenantSigPath,
    String? landlordSigPath,
    String? tenantSigSha256,
    String? landlordSigSha256,
  }) async {
    _ensureEditable(handover);
    await _db.update(_db.handovers).replace(handover.copyWith(
          prevHash: Value(prevHashHex),
          chainHash: Value(chainHashHex),
          signedAt: Value(signedAtMillis),
          tenantSigPath: tenantSigPath != null
              ? Value(tenantSigPath)
              : const Value.absent(),
          landlordSigPath: landlordSigPath != null
              ? Value(landlordSigPath)
              : const Value.absent(),
          tenantSigSha256: tenantSigSha256 != null
              ? Value(tenantSigSha256)
              : const Value.absent(),
          landlordSigSha256: landlordSigSha256 != null
              ? Value(landlordSigSha256)
              : const Value.absent(),
          updatedAt: _now(),
        ));
  }

  /// Erstellt eine neue, bearbeitbare Version einer gesperrten Übergabe:
  /// Inhalte werden kopiert, supersedesHandoverId verweist auf den Vorgänger,
  /// dessen chain_hash als prev_hash der neuen Kette dient (Spezifikation §9.3).
  Future<HandoverRow> createNewVersion(HandoverRow source) async {
    final now = _now();
    final newId = _uuid.v4();
    await _db.transaction(() async {
      await _db.into(_db.handovers).insert(HandoversCompanion.insert(
            id: newId,
            moveId: Value(source.moveId),
            type: source.type,
            propertyAddress: Value(source.propertyAddress),
            handoverDate: source.handoverDate,
            landlordName: Value(source.landlordName),
            tenantName: Value(source.tenantName),
            prevHash: Value(source.chainHash),
            supersedesHandoverId: Value(source.id),
            notes: Value(source.notes),
            createdAt: now,
            updatedAt: now,
          ));
      final rooms = await roomsOf(source.id);
      final roomIdMap = <String, String>{};
      for (final room in rooms) {
        final newRoomId = _uuid.v4();
        roomIdMap[room.id] = newRoomId;
        await _db.into(_db.handoverRooms).insert(HandoverRoomsCompanion.insert(
              id: newRoomId,
              handoverId: newId,
              name: room.name,
              condition: Value(room.condition),
              notes: Value(room.notes),
              sortOrder: Value(room.sortOrder),
              createdAt: now,
              updatedAt: now,
            ));
        final defects = await defectsOf(room.id);
        for (final defect in defects) {
          final newDefectId = _uuid.v4();
          await _db
              .into(_db.handoverDefects)
              .insert(HandoverDefectsCompanion.insert(
                id: newDefectId,
                roomId: newRoomId,
                title: defect.title,
                description: Value(defect.description),
                severity: Value(defect.severity),
                repairCostCents: Value(defect.repairCostCents),
                createdAt: now,
                updatedAt: now,
              ));
          final photos = await photosOf(defect.id);
          for (final photo in photos) {
            await _db.into(_db.defectPhotos).insert(
                  DefectPhotosCompanion.insert(
                    id: _uuid.v4(),
                    defectId: newDefectId,
                    photoPath: photo.photoPath,
                    photoSha256: photo.photoSha256,
                    caption: Value(photo.caption),
                    sortOrder: Value(photo.sortOrder),
                    createdAt: now,
                  ),
                );
          }
        }
      }
      final meters = await metersOf(source.id);
      for (final meter in meters) {
        await _db.into(_db.meterReadings).insert(MeterReadingsCompanion.insert(
              id: _uuid.v4(),
              handoverId: newId,
              type: meter.type,
              meterNumber: Value(meter.meterNumber),
              previousValue: Value(meter.previousValue),
              currentValue: meter.currentValue,
              unit: Value(meter.unit),
              photoPath: Value(meter.photoPath),
              photoSha256: Value(meter.photoSha256),
              warningAcknowledged: Value(meter.warningAcknowledged),
              notes: Value(meter.notes),
              createdAt: now,
              updatedAt: now,
            ));
      }
      final keys = await keysOf(source.id);
      for (final key in keys) {
        await _db.into(_db.keysInventory).insert(KeysInventoryCompanion.insert(
              id: _uuid.v4(),
              handoverId: newId,
              keyType: key.keyType,
              quantity: Value(key.quantity),
              label: Value(key.label),
              handedOver: Value(key.handedOver),
              createdAt: now,
              updatedAt: now,
            ));
      }
    });
    return (await getHandover(newId))!;
  }

  // ------------------------------------------------------------------ Räume

  Stream<List<HandoverRoomRow>> watchRooms(String handoverId) {
    return (_db.select(_db.handoverRooms)
          ..where((t) => t.handoverId.equals(handoverId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .watch();
  }

  Future<List<HandoverRoomRow>> roomsOf(String handoverId) {
    return (_db.select(_db.handoverRooms)
          ..where((t) => t.handoverId.equals(handoverId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }

  Future<HandoverRoomRow> addRoom({
    required HandoverRow handover,
    required String name,
  }) async {
    _ensureEditable(handover);
    final now = _now();
    final existing = await roomsOf(handover.id);
    final id = _uuid.v4();
    await _db.into(_db.handoverRooms).insert(HandoverRoomsCompanion.insert(
          id: id,
          handoverId: handover.id,
          name: name,
          sortOrder: Value(existing.length),
          createdAt: now,
          updatedAt: now,
        ));
    return (await (_db.select(_db.handoverRooms)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull())!;
  }

  Future<void> updateRoom(HandoverRoomRow room) async {
    await _db
        .update(_db.handoverRooms)
        .replace(room.copyWith(updatedAt: _now()));
  }

  Future<void> deleteRoom(String id) async {
    await (_db.delete(_db.handoverRooms)..where((t) => t.id.equals(id))).go();
  }

  // ----------------------------------------------------------------- Mängel

  Future<List<HandoverDefectRow>> defectsOf(String roomId) {
    return (_db.select(_db.handoverDefects)
          ..where((t) => t.roomId.equals(roomId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  Stream<List<HandoverDefectRow>> watchDefects(String roomId) {
    return (_db.select(_db.handoverDefects)
          ..where((t) => t.roomId.equals(roomId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch();
  }

  Future<HandoverDefectRow> addDefect({
    required String roomId,
    required String title,
    String description = '',
    String severity = 'minor',
    int? repairCostCents,
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db.into(_db.handoverDefects).insert(HandoverDefectsCompanion.insert(
          id: id,
          roomId: roomId,
          title: title,
          description: Value(description),
          severity: Value(severity),
          repairCostCents: Value(repairCostCents),
          createdAt: now,
          updatedAt: now,
        ));
    return (await (_db.select(_db.handoverDefects)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull())!;
  }

  Future<void> updateDefect(HandoverDefectRow defect) async {
    await _db
        .update(_db.handoverDefects)
        .replace(defect.copyWith(updatedAt: _now()));
  }

  Future<void> deleteDefect(String id) async {
    await (_db.delete(_db.handoverDefects)..where((t) => t.id.equals(id))).go();
  }

  // ------------------------------------------------------------------ Fotos

  Future<List<DefectPhotoRow>> photosOf(String defectId) {
    return (_db.select(_db.defectPhotos)
          ..where((t) => t.defectId.equals(defectId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }

  Stream<List<DefectPhotoRow>> watchPhotos(String defectId) {
    return (_db.select(_db.defectPhotos)
          ..where((t) => t.defectId.equals(defectId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .watch();
  }

  Future<DefectPhotoRow> addPhoto({
    required String defectId,
    required String photoPath,
    required String photoSha256,
    String caption = '',
  }) async {
    final existing = await photosOf(defectId);
    final id = _uuid.v4();
    await _db.into(_db.defectPhotos).insert(DefectPhotosCompanion.insert(
          id: id,
          defectId: defectId,
          photoPath: photoPath,
          photoSha256: photoSha256,
          caption: Value(caption),
          sortOrder: Value(existing.length),
          createdAt: _now(),
        ));
    return (await (_db.select(_db.defectPhotos)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull())!;
  }

  Future<void> deletePhoto(String id) async {
    await (_db.delete(_db.defectPhotos)..where((t) => t.id.equals(id))).go();
  }

  // ----------------------------------------------------------------- Zähler

  Future<List<MeterReadingRow>> metersOf(String handoverId) {
    return (_db.select(_db.meterReadings)
          ..where((t) => t.handoverId.equals(handoverId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  Stream<List<MeterReadingRow>> watchMeters(String handoverId) {
    return (_db.select(_db.meterReadings)
          ..where((t) => t.handoverId.equals(handoverId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch();
  }

  Future<MeterReadingRow> addMeter({
    required String handoverId,
    required String type,
    required double currentValue,
    String meterNumber = '',
    double? previousValue,
    String unit = 'kWh',
    String? photoPath,
    String? photoSha256,
    bool warningAcknowledged = false,
    String notes = '',
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db.into(_db.meterReadings).insert(MeterReadingsCompanion.insert(
          id: id,
          handoverId: handoverId,
          type: type,
          meterNumber: Value(meterNumber),
          previousValue: Value(previousValue),
          currentValue: currentValue,
          unit: Value(unit),
          photoPath: Value(photoPath),
          photoSha256: Value(photoSha256),
          warningAcknowledged: Value(warningAcknowledged),
          notes: Value(notes),
          createdAt: now,
          updatedAt: now,
        ));
    return (await (_db.select(_db.meterReadings)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull())!;
  }

  Future<void> updateMeter(MeterReadingRow meter) async {
    await _db
        .update(_db.meterReadings)
        .replace(meter.copyWith(updatedAt: _now()));
  }

  Future<void> deleteMeter(String id) async {
    await (_db.delete(_db.meterReadings)..where((t) => t.id.equals(id))).go();
  }

  // --------------------------------------------------------------- Schlüssel

  Future<List<KeyInventoryRow>> keysOf(String handoverId) {
    return (_db.select(_db.keysInventory)
          ..where((t) => t.handoverId.equals(handoverId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  Stream<List<KeyInventoryRow>> watchKeys(String handoverId) {
    return (_db.select(_db.keysInventory)
          ..where((t) => t.handoverId.equals(handoverId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch();
  }

  Future<KeyInventoryRow> addKey({
    required String handoverId,
    required String keyType,
    int quantity = 1,
    String label = '',
    bool handedOver = false,
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db.into(_db.keysInventory).insert(KeysInventoryCompanion.insert(
          id: id,
          handoverId: handoverId,
          keyType: keyType,
          quantity: Value(quantity),
          label: Value(label),
          handedOver: Value(handedOver),
          createdAt: now,
          updatedAt: now,
        ));
    return (await (_db.select(_db.keysInventory)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull())!;
  }

  Future<void> updateKey(KeyInventoryRow key) async {
    await _db
        .update(_db.keysInventory)
        .replace(key.copyWith(updatedAt: _now()));
  }

  Future<void> deleteKey(String id) async {
    await (_db.delete(_db.keysInventory)..where((t) => t.id.equals(id))).go();
  }

  // ------------------------------------------------------- Zusammengehörige

  /// Alle Übergaben, die zu derselben Wohnung gehören wie [handover]:
  /// gleiche `move_id` oder gleiche Adresse (getrimmt, case-insensitiv —
  /// dieselbe Heuristik wie `HandoverService.findMoveInFor`), erweitert
  /// um die Versionskette (`supersedesHandoverId` in beide Richtungen,
  /// iterativ geschlossen). Sortiert nach Übergabedatum, dann Anlagezeit.
  Future<List<HandoverRow>> relatedHandovers(HandoverRow handover) async {
    final all = await watchHandovers().first;
    bool sameFlat(HandoverRow a, HandoverRow b) {
      if (a.moveId != null && a.moveId == b.moveId) return true;
      final addrA = a.propertyAddress.trim().toLowerCase();
      final addrB = b.propertyAddress.trim().toLowerCase();
      return addrA.isNotEmpty && addrA == addrB;
    }

    final result = <String, HandoverRow>{handover.id: handover};
    var changed = true;
    while (changed) {
      changed = false;
      for (final candidate in all) {
        if (result.containsKey(candidate.id)) continue;
        final linked = result.values.any((r) =>
            sameFlat(r, candidate) ||
            candidate.supersedesHandoverId == r.id ||
            r.supersedesHandoverId == candidate.id);
        if (linked) {
          result[candidate.id] = candidate;
          changed = true;
        }
      }
    }
    final list = result.values.toList()
      ..sort((a, b) {
        final byDate = a.handoverDate.compareTo(b.handoverDate);
        return byDate != 0 ? byDate : a.createdAt.compareTo(b.createdAt);
      });
    return list;
  }

  // ---------------------------------------------------------- Kautions-Safe

  Stream<List<DepositRow>> watchDeposits(String handoverId) {
    return (_db.select(_db.deposits)
          ..where((t) => t.handoverId.equals(handoverId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch();
  }

  Future<List<DepositRow>> depositsOf(String handoverId) {
    return (_db.select(_db.deposits)
          ..where((t) => t.handoverId.equals(handoverId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  /// Alle Kautionen (Merkposten in der Übergabe-Liste).
  Stream<List<DepositRow>> watchAllDeposits() {
    return (_db.select(_db.deposits)
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch();
  }

  Future<DepositRow?> getDeposit(String id) {
    return (_db.select(_db.deposits)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<DepositRow> createDeposit({
    required String handoverId,
    required int amountCents,
    String paymentStatus = 'open',
    int? paidCents,
    String returnStatus = 'open',
    int? returnedCents,
    DateTime? returnDueDate,
    DateTime? utilitiesDueDate,
    String notes = '',
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db.into(_db.deposits).insert(DepositsCompanion.insert(
          id: id,
          handoverId: handoverId,
          amountCents: amountCents,
          paymentStatus: Value(paymentStatus),
          paidCents: Value(paidCents),
          returnStatus: Value(returnStatus),
          returnedCents: Value(returnedCents),
          returnDueDate: Value(returnDueDate?.millisecondsSinceEpoch),
          utilitiesDueDate: Value(utilitiesDueDate?.millisecondsSinceEpoch),
          notes: Value(notes),
          createdAt: now,
          updatedAt: now,
        ));
    return (await getDeposit(id))!;
  }

  Future<void> updateDeposit(DepositRow deposit) async {
    await _db
        .update(_db.deposits)
        .replace(deposit.copyWith(updatedAt: _now()));
  }

  Future<void> deleteDeposit(String id) async {
    await (_db.delete(_db.deposits)..where((t) => t.id.equals(id))).go();
  }

  Future<List<DepositDocumentRow>> depositDocumentsOf(String depositId) {
    return (_db.select(_db.depositDocuments)
          ..where((t) => t.depositId.equals(depositId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  Future<List<String>> linkedDocumentIds(String depositId) async {
    final rows = await depositDocumentsOf(depositId);
    return rows.map((r) => r.documentId).toList();
  }

  Stream<List<DepositDocumentRow>> watchDepositDocuments(String depositId) {
    return (_db.select(_db.depositDocuments)
          ..where((t) => t.depositId.equals(depositId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch();
  }

  /// Ersetzt die Dokument-Verknüpfungen einer Kaution vollständig
  /// (transaktional; Duplikate werden verworfen).
  Future<void> setDepositDocuments(
    String depositId,
    List<String> documentIds,
  ) async {
    final now = _now();
    final unique = documentIds.toSet().toList();
    await _db.transaction(() async {
      await (_db.delete(_db.depositDocuments)
            ..where((t) => t.depositId.equals(depositId)))
          .go();
      for (final docId in unique) {
        await _db.into(_db.depositDocuments).insert(
              DepositDocumentsCompanion.insert(
                id: _uuid.v4(),
                depositId: depositId,
                documentId: docId,
                createdAt: now,
              ),
            );
      }
    });
  }

  Future<void> linkDepositDocument(String depositId, String documentId) async {
    final existing = await linkedDocumentIds(depositId);
    if (existing.contains(documentId)) return;
    await _db.into(_db.depositDocuments).insert(
          DepositDocumentsCompanion.insert(
            id: _uuid.v4(),
            depositId: depositId,
            documentId: documentId,
            createdAt: _now(),
          ),
        );
  }

  Future<void> unlinkDepositDocument(
      String depositId, String documentId) async {
    await (_db.delete(_db.depositDocuments)
          ..where((t) =>
              t.depositId.equals(depositId) &
              t.documentId.equals(documentId)))
        .go();
  }

  // --------------------------------------------------------- Wohnungs-Presets

  Stream<List<HandoverPresetRow>> watchPresets() {
    return (_db.select(_db.handoverPresets)
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch();
  }

  Future<List<HandoverPresetRow>> presetsOf() {
    return (_db.select(_db.handoverPresets)
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
  }

  Future<HandoverPresetRow?> getPreset(String id) {
    return (_db.select(_db.handoverPresets)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<HandoverPresetRow> createPreset({
    required String name,
    String roomsJson = '[]',
    String metersJson = '[]',
  }) async {
    final now = _now();
    final id = _uuid.v4();
    await _db.into(_db.handoverPresets).insert(HandoverPresetsCompanion.insert(
          id: id,
          name: name,
          roomsJson: Value(roomsJson),
          metersJson: Value(metersJson),
          createdAt: now,
          updatedAt: now,
        ));
    return (await getPreset(id))!;
  }

  Future<void> updatePreset(HandoverPresetRow preset) async {
    await _db
        .update(_db.handoverPresets)
        .replace(preset.copyWith(updatedAt: _now()));
  }

  Future<void> deletePreset(String id) async {
    await (_db.delete(_db.handoverPresets)..where((t) => t.id.equals(id)))
        .go();
  }

  /// Erstellt ein Preset aus den Räumen und Zählern einer bestehenden
  /// Übergabe (Räume als Namensliste, Zähler als {type, meterNumber,
  /// unit}-Objekte — Format wie `HandoverPresets.roomsJson/metersJson`).
  Future<HandoverPresetRow> createPresetFromHandover({
    required String handoverId,
    required String name,
  }) async {
    final rooms = await roomsOf(handoverId);
    final meters = await metersOf(handoverId);
    return createPreset(
      name: name,
      roomsJson: jsonEncode([for (final r in rooms) r.name]),
      metersJson: jsonEncode([
        for (final m in meters)
          {'type': m.type, 'meterNumber': m.meterNumber, 'unit': m.unit},
      ]),
    );
  }

  /// Wendet ein Preset auf eine (neue, ungesperrte) Übergabe an: die
  /// vorgesäten Standardräume werden durch die Preset-Räume ersetzt und
  /// die Preset-Zähler als Ablesungen mit Stand 0 angelegt (der echte
  /// Stand wird danach im Zähler-Screen erfasst).
  Future<void> applyPresetToHandover({
    required HandoverRow handover,
    required HandoverPresetRow preset,
  }) async {
    _ensureEditable(handover);
    final roomNames = _decodePresetRooms(preset.roomsJson);
    final presetMeters = _decodePresetMeters(preset.metersJson);
    final now = _now();
    await _db.transaction(() async {
      await (_db.delete(_db.handoverRooms)
            ..where((t) => t.handoverId.equals(handover.id)))
          .go();
      var order = 0;
      for (final name in roomNames) {
        await _db.into(_db.handoverRooms).insert(
              HandoverRoomsCompanion.insert(
                id: _uuid.v4(),
                handoverId: handover.id,
                name: name,
                sortOrder: Value(order++),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }
      for (final meter in presetMeters) {
        await _db.into(_db.meterReadings).insert(MeterReadingsCompanion.insert(
              id: _uuid.v4(),
              handoverId: handover.id,
              type: meter['type'] ?? 'other',
              meterNumber: Value(meter['meterNumber'] ?? ''),
              currentValue: 0,
              unit: Value(meter['unit'] ?? ''),
              createdAt: now,
              updatedAt: now,
            ));
      }
    });
  }

  static List<String> _decodePresetRooms(String json) {
    try {
      final decoded = jsonDecode(json);
      if (decoded is List) {
        return decoded.map((e) => e.toString()).toList();
      }
    } catch (_) {
      // Defektes Preset-JSON ergibt eine leere Raumliste statt eines Absturzes.
    }
    return const [];
  }

  static List<Map<String, String>> _decodePresetMeters(String json) {
    try {
      final decoded = jsonDecode(json);
      if (decoded is List) {
        return [
          for (final e in decoded)
            if (e is Map)
              {
                'type': e['type']?.toString() ?? 'other',
                'meterNumber': e['meterNumber']?.toString() ?? '',
                'unit': e['unit']?.toString() ?? '',
              },
        ];
      }
    } catch (_) {
      // Wie oben: leer statt Absturz.
    }
    return const [];
  }

  // --------------------------------------------------- Komponenten-Hashes

  Future<List<HandoverComponentHashRow>> componentHashesOf(
      String handoverId) {
    return (_db.select(_db.handoverComponentHashes)
          ..where((t) => t.handoverId.equals(handoverId))
          ..orderBy([(t) => OrderingTerm.asc(t.componentKey)]))
        .get();
  }

  /// Ersetzt alle Komponenten-Hashes einer Übergabe (beim Signieren).
  Future<void> replaceComponentHashes(
    String handoverId,
    Map<String, String> hashesByKey,
  ) async {
    final now = _now();
    await _db.transaction(() async {
      await (_db.delete(_db.handoverComponentHashes)
            ..where((t) => t.handoverId.equals(handoverId)))
          .go();
      for (final entry in hashesByKey.entries) {
        await _db
            .into(_db.handoverComponentHashes)
            .insert(HandoverComponentHashesCompanion.insert(
              id: _uuid.v4(),
              handoverId: handoverId,
              componentKey: entry.key,
              hashHex: entry.value,
              createdAt: now,
            ));
      }
    });
  }
}
