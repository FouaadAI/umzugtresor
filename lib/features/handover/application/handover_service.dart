/// Anwendungslogik Übergabe: Hashkette zusammenstellen, unterschreiben,
/// verifizieren und PDF-Daten bauen (Spezifikation §9 und §10.1).
/// Vor der PDF-Erzeugung werden die Foto-Hashes gegen die Dateien geprüft;
/// eine Abweichung ist eine deutliche Warnung, kein stilles Weiterarbeiten.
library;

import 'dart:convert';
import 'dart:typed_data';

import '../../../core/crypto/hash_chain.dart';
import '../../../core/database/daos/handover_dao.dart';
import '../../../core/database/daos/ledger_dao.dart';
import '../../../core/database/database.dart';
import '../../../core/media/media_store.dart';
import '../../../core/pdf/comparison_pdf.dart';
import '../../../core/pdf/handover_pdf.dart';
import '../../../core/utils/validation.dart';
import '../domain/handover_comparison.dart';
import '../domain/handover_completeness.dart';

/// Eine bei der Verifikation als abweichend erkannte Komponente
/// (Paket 3, Hash-Siegel): Schlüssel wie in `handover_component_hashes`,
/// lesbares Label und Ziel für den Sprung zur Stelle in der UI.
class DeviatingComponent {
  const DeviatingComponent({
    required this.componentKey,
    required this.label,
    this.targetId,
    this.roomId,
  });

  /// header | room:[id] | defect:[id] | meter:[id] | keys | signatures
  final String componentKey;

  /// Lesbare Bezeichnung, z. B. „Mangel ‚Kratzer‘ (Küche)".
  final String label;

  /// ID des betroffenen Datensatzes (Raum/Mangel/Zähler), sonst null.
  final String? targetId;

  /// Bei Mängeln: ID des Raums, zu dem der Mangel gehört.
  final String? roomId;
}

/// Ergebnis der erweiterten Verifikation (Paket 3): Gesamtergebnis der
/// Hashkette plus — wenn Komponenten-Hashes vorliegen — die Liste der
/// abweichenden Komponenten. Ohne Komponenten-Hashes (Altbestand) ist
/// [hasComponentHashes] false und [deviatingComponents] leer; dann gilt
/// ehrlich nur das Gesamtergebnis.
class ComponentVerification {
  const ComponentVerification({
    required this.chain,
    required this.hasComponentHashes,
    required this.deviatingComponents,
  });

  final ChainVerification chain;
  final bool hasComponentHashes;
  final List<DeviatingComponent> deviatingComponents;

  bool get matches => chain.matches && deviatingComponents.isEmpty;
}

/// Ergebnis der Integritätsprüfung vor PDF/Signatur.
class IntegrityReport {
  const IntegrityReport({required this.mismatchedPaths});

  /// Relativen Pfade, deren Datei-Hash nicht zum DB-Eintrag passt
  /// (oder deren Datei fehlt).
  final List<String> mismatchedPaths;

  bool get isClean => mismatchedPaths.isEmpty;
}

class HandoverService {
  HandoverService({
    required this.dao,
    required this.ledgerDao,
    required this.mediaStore,
  });

  final HandoverDao dao;
  final LedgerDao ledgerDao;
  final MediaStore mediaStore;

  /// Baut die kanonischen Hash-Daten einer Übergabe aus dem DB-Stand.
  /// [signedAt] und Signatur-Hashes werden beim Unterschreiben gesetzt.
  Future<HandoverChainData> buildChainData(
    HandoverRow handover, {
    String? tenantSignatureSha256,
    String? landlordSignatureSha256,
    DateTime? signedAt,
  }) async {
    final rooms = await dao.roomsOf(handover.id);
    final roomMaps = <Map<String, Object?>>[];
    for (final room in rooms) {
      final defects = await dao.defectsOf(room.id);
      final defectMaps = <Map<String, Object?>>[];
      for (final defect in defects) {
        final photos = await dao.photosOf(defect.id);
        defectMaps.add(<String, Object?>{
          'title': defect.title,
          'description': defect.description,
          'severity': defect.severity,
          'photo_sha256': photos.map((p) => p.photoSha256).toList(),
        });
      }
      roomMaps.add(<String, Object?>{
        'name': room.name,
        'condition': room.condition,
        'notes': room.notes,
        'defects': defectMaps,
      });
    }
    final meters = await dao.metersOf(handover.id);
    final meterMaps = meters
        .map((m) => <String, Object?>{
              'type': m.type,
              'meter_number': m.meterNumber,
              'previous': m.previousValue,
              'current': m.currentValue,
              'unit': m.unit,
              'photo_sha256': m.photoSha256,
            })
        .toList();
    final keys = await dao.keysOf(handover.id);
    final keyMaps = keys
        .map((k) => <String, Object?>{
              'key_type': k.keyType,
              'quantity': k.quantity,
              'label': k.label,
              'handed_over': k.handedOver,
            })
        .toList();

    // Gespeicherte Signatur-Hashes (Spalten, §9.2) haben Vorrang; nur
    // Altbestand ohne Spaltenwerte wird aus der Datei nachberechnet.
    String? tenantHash = tenantSignatureSha256 ?? handover.tenantSigSha256;
    String? landlordHash =
        landlordSignatureSha256 ?? handover.landlordSigSha256;
    if (tenantHash == null && handover.tenantSigPath != null) {
      tenantHash = await mediaStore.sha256OfFile(handover.tenantSigPath!);
    }
    if (landlordHash == null && handover.landlordSigPath != null) {
      landlordHash = await mediaStore.sha256OfFile(handover.landlordSigPath!);
    }
    final effectiveSignedAt = signedAt ??
        (handover.signedAt != null
            ? DateTime.fromMillisecondsSinceEpoch(handover.signedAt!,
                isUtc: true)
            : null);
    return HandoverChainData(
      id: handover.id,
      type: handover.type,
      propertyAddress: handover.propertyAddress,
      handoverDateIso: DateTime.fromMillisecondsSinceEpoch(
        handover.handoverDate,
        isUtc: true,
      ).toIso8601String(),
      landlordName: handover.landlordName,
      tenantName: handover.tenantName,
      rooms: roomMaps,
      meters: meterMaps,
      keys: keyMaps,
      tenantSignatureSha256: tenantHash,
      landlordSignatureSha256: landlordHash,
      signedAtIso: effectiveSignedAt?.toIso8601String(),
    );
  }

  /// Berechnet die Komponenten-Hashes einer Übergabe (Paket 3):
  /// je Komponente ein SHA-256 über deren kanonische Daten — aus
  /// denselben Bausteinen wie [HandoverChainData.toCanonicalMap],
  /// damit Komponenten- und Ketten-Hash nie auseinanderlaufen.
  /// Schlüssel-Schema: `header`, `room:<Raum-ID>`, `defect:<Mangel-ID>`,
  /// `meter:<Zähler-ID>`, `keys`, `signatures`.
  Future<Map<String, String>> computeComponentHashes(
    HandoverRow handover, {
    String? tenantSignatureSha256,
    String? landlordSignatureSha256,
    DateTime? signedAt,
  }) async {
    final chainData = await buildChainData(
      handover,
      tenantSignatureSha256: tenantSignatureSha256,
      landlordSignatureSha256: landlordSignatureSha256,
      signedAt: signedAt,
    );
    final canonical = chainData.toCanonicalMap();
    String hashOf(Object? value) =>
        sha256HexOfBytes(utf8.encode(canonicalJson(value)));

    final result = <String, String>{};
    result['header'] = hashOf({
      'id': canonical['id'],
      'type': canonical['type'],
      'property_address': canonical['property_address'],
      'handover_date': canonical['handover_date'],
      'landlord_name': canonical['landlord_name'],
      'tenant_name': canonical['tenant_name'],
    });
    final rooms = await dao.roomsOf(handover.id);
    final canonicalRooms = (canonical['rooms'] as List).cast<Map>();
    for (var i = 0; i < rooms.length && i < canonicalRooms.length; i++) {
      final roomMap = canonicalRooms[i];
      // Raum-Komponente = nur die Raumdaten selbst (ohne Mängel): die
      // Mängel sind eigene Komponenten, damit eine Mangel-Änderung
      // genau eine Komponente als abweichend meldet, nicht zwei.
      result['room:${rooms[i].id}'] = hashOf({
        'name': roomMap['name'],
        'condition': roomMap['condition'],
        'notes': roomMap['notes'],
      });
      final defects = await dao.defectsOf(rooms[i].id);
      final canonicalDefects =
          ((roomMap['defects'] as List?) ?? const []).cast<Map>();
      for (var j = 0; j < defects.length && j < canonicalDefects.length; j++) {
        result['defect:${defects[j].id}'] = hashOf(canonicalDefects[j]);
      }
    }
    final meters = await dao.metersOf(handover.id);
    final canonicalMeters = (canonical['meters'] as List).cast<Map>();
    for (var i = 0; i < meters.length && i < canonicalMeters.length; i++) {
      result['meter:${meters[i].id}'] = hashOf(canonicalMeters[i]);
    }
    result['keys'] = hashOf(canonical['keys']);
    result['signatures'] = hashOf({
      'tenant_signature_sha256': canonical['tenant_signature_sha256'],
      'landlord_signature_sha256': canonical['landlord_signature_sha256'],
      'signed_at': canonical['signed_at'],
    });
    return result;
  }

  /// Prüft alle Foto-Dateien der Übergabe gegen ihre DB-Hashes.
  Future<IntegrityReport> checkIntegrity(HandoverRow handover) async {
    final mismatched = <String>[];
    final rooms = await dao.roomsOf(handover.id);
    for (final room in rooms) {
      final defects = await dao.defectsOf(room.id);
      for (final defect in defects) {
        final photos = await dao.photosOf(defect.id);
        for (final photo in photos) {
          if (!await mediaStore.exists(photo.photoPath) ||
              await mediaStore.sha256OfFile(photo.photoPath) !=
                  photo.photoSha256) {
            mismatched.add(photo.photoPath);
          }
        }
      }
    }
    final meters = await dao.metersOf(handover.id);
    for (final meter in meters) {
      if (meter.photoPath != null && meter.photoSha256 != null) {
        if (!await mediaStore.exists(meter.photoPath!) ||
            await mediaStore.sha256OfFile(meter.photoPath!) !=
                meter.photoSha256) {
          mismatched.add(meter.photoPath!);
        }
      }
    }
    return IntegrityReport(mismatchedPaths: mismatched);
  }

  /// Vollständigkeits-Check vor dem Unterschreiben (Paket D3): lädt die
  /// Übergabe vollständig und gibt die Warnliste der reinen Prüflogik
  /// zurück (leer = vollständig). Blockiert nicht — die Entscheidung
  /// trifft der Nutzer im Dialog.
  Future<List<CompletenessWarning>> checkCompleteness(
    HandoverRow handover,
  ) async {
    final rooms = await dao.roomsOf(handover.id);
    final roomInputs = <CompletenessRoomInput>[];
    for (final room in rooms) {
      final defects = await dao.defectsOf(room.id);
      final defectInputs = <CompletenessDefectInput>[];
      for (final defect in defects) {
        final photos = await dao.photosOf(defect.id);
        defectInputs.add(CompletenessDefectInput(
          title: defect.title,
          photoCount: photos.length,
        ));
      }
      roomInputs.add(CompletenessRoomInput(
        name: room.name,
        condition: room.condition,
        defects: defectInputs,
      ));
    }
    final meters = await dao.metersOf(handover.id);
    final keys = await dao.keysOf(handover.id);
    return checkHandoverCompleteness(CompletenessHandoverInput(
      tenantName: handover.tenantName,
      landlordName: handover.landlordName,
      rooms: roomInputs,
      meters: meters
          .map((m) => CompletenessMeterInput(
                typeLabel: meterTypeLabel(m.type),
                meterNumber: m.meterNumber,
                // Der Stand ist in der DB Pflichtfeld der Erfassung;
                // ein Datensatz existiert nur mit erfasstem Stand.
                hasReading: true,
              ))
          .toList(),
      keyCount: keys.length,
    ));
  }

  /// Findet die Einzugs-Übergabe zu einer Auszugs-Übergabe: zuerst über
  /// denselben Umzug (`move_id`), sonst über die gleiche Adresse.
  Future<HandoverRow?> findMoveInFor(HandoverRow moveOut) async {
    final all = await dao.watchHandovers().first;
    final candidates = all
        .where((h) => h.type == 'move_in' && h.id != moveOut.id)
        .toList();
    if (moveOut.moveId != null) {
      final sameMove =
          candidates.where((h) => h.moveId == moveOut.moveId).toList()
            ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
      if (sameMove.isNotEmpty) return sameMove.last;
    }
    final sameAddress = candidates
        .where((h) =>
            h.propertyAddress.trim().toLowerCase() ==
            moveOut.propertyAddress.trim().toLowerCase())
        .toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    if (sameAddress.isNotEmpty) return sameAddress.last;
    return null;
  }

  /// Baut die PDF-Daten des Vergleichsberichts (Paket D2) für eine
  /// Auszugs-Übergabe; null, wenn keine Einzugs-Übergabe gefunden wird.
  /// Die Kaution wird aus dem Ledger (scope `deposit`) beider Übergaben
  /// summiert — die Kaution wird typischerweise beim Einzug erfasst.
  Future<ComparisonPdfData?> buildComparisonPdfData(
    HandoverRow moveOut,
  ) async {
    final moveIn = await findMoveInFor(moveOut);
    if (moveIn == null) return null;
    final comparison = buildHandoverComparison(
      moveIn: await _comparisonInput(moveIn),
      moveOut: await _comparisonInput(moveOut),
      depositCents: await _depositCents([moveIn.id, moveOut.id]),
    );
    return ComparisonPdfData(
      propertyAddress: moveOut.propertyAddress,
      tenantName: moveOut.tenantName,
      landlordName: moveOut.landlordName,
      moveInDate:
          DateTime.fromMillisecondsSinceEpoch(moveIn.handoverDate),
      moveOutDate:
          DateTime.fromMillisecondsSinceEpoch(moveOut.handoverDate),
      comparison: comparison,
      createdAt: DateTime.now(),
    );
  }

  Future<ComparisonHandoverInput> _comparisonInput(
    HandoverRow handover,
  ) async {
    final rooms = await dao.roomsOf(handover.id);
    final roomInputs = <ComparisonRoomInput>[];
    for (final room in rooms) {
      final defects = await dao.defectsOf(room.id);
      roomInputs.add(ComparisonRoomInput(
        name: room.name,
        condition: room.condition,
        defects: defects
            .map((d) => ComparisonDefectInput(
                  title: d.title,
                  description: d.description,
                  severity: d.severity,
                  repairCostCents: d.repairCostCents,
                ))
            .toList(),
      ));
    }
    return ComparisonHandoverInput(rooms: roomInputs);
  }

  Future<int> _depositCents(List<String> handoverIds) async {
    var sum = 0;
    final seen = <String>{};
    for (final id in handoverIds) {
      final entries = await ledgerDao.entries(scope: 'deposit', refId: id);
      for (final entry in entries) {
        if (seen.add(entry.id)) sum += entry.amountCents;
      }
    }
    return sum;
  }

  /// Unterschreibt die Übergabe: berechnet die Hashkette und sperrt den
  /// Datensatz. prev_hash ist der chain_hash der vorherigen unterschriebenen
  /// Übergabe desselben Umzugs bzw. der Vorgängerversion, sonst Genesis.
  Future<HandoverRow> sign({
    required HandoverRow handover,
    required String tenantSignatureSvg,
    required String landlordSignatureSvg,
    Uint8List? tenantSignaturePng,
    Uint8List? landlordSignaturePng,
  }) async {
    final integrity = await checkIntegrity(handover);
    if (!integrity.isClean) {
      throw StateError(
        'Integritätsprüfung fehlgeschlagen: ${integrity.mismatchedPaths.length} '
        'Foto(s) stimmen nicht mit dem gespeicherten Hash überein. '
        'Das Protokoll wird nicht unterschrieben.',
      );
    }
    final now = DateTime.now();
    final tenantRelPath =
        mediaStore.mediaRelativePath('${handover.id}-sig-tenant', 'svg');
    final landlordRelPath =
        mediaStore.mediaRelativePath('${handover.id}-sig-landlord', 'svg');
    await mediaStore.writeAtomic(
        tenantRelPath, utf8.encode(tenantSignatureSvg));
    await mediaStore.writeAtomic(
        landlordRelPath, utf8.encode(landlordSignatureSvg));
    // PNG-Renderings daneben ablegen (das Protokoll-PDF bettet sie ein).
    if (tenantSignaturePng != null) {
      await mediaStore.writeAtomic(
        tenantRelPath.replaceAll('.svg', '.png'),
        tenantSignaturePng,
      );
    }
    if (landlordSignaturePng != null) {
      await mediaStore.writeAtomic(
        landlordRelPath.replaceAll('.svg', '.png'),
        landlordSignaturePng,
      );
    }
    final tenantHash = await mediaStore.sha256OfFile(tenantRelPath);
    final landlordHash = await mediaStore.sha256OfFile(landlordRelPath);

    final prevHashBytes = await _resolvePrevHash(handover);
    // signedAt wird in der DB als Millisekunden gespeichert; die
    // Verifikation baut die ISO-Zeichenkette daraus neu auf. Deshalb
    // hier auf Millisekunden runden — sonst trügen Mikrosekunden von
    // DateTime.now() einen anderen Hash ein, als verify() je
    // reproduzieren kann (Kette ließe sich nie verifizieren).
    final signedAtUtc = DateTime.fromMillisecondsSinceEpoch(
      now.millisecondsSinceEpoch,
      isUtc: true,
    );
    final chainData = await buildChainData(
      handover,
      tenantSignatureSha256: tenantHash,
      landlordSignatureSha256: landlordHash,
      signedAt: signedAtUtc,
    );
    final chainHash =
        computeChainHash(prevHash: prevHashBytes, data: chainData);
    // Komponenten-Hashes (Paket 3) aus denselben signierten Daten —
    // vor dem Sperren berechnet, danach zusammen mit der Übergabe
    // gespeichert, damit verifyDetailed() Abweichungen lokalisieren kann.
    final componentHashes = await computeComponentHashes(
      handover,
      tenantSignatureSha256: tenantHash,
      landlordSignatureSha256: landlordHash,
      signedAt: signedAtUtc,
    );
    await dao.markSigned(
      handover: handover,
      prevHashHex: hashToHex(prevHashBytes),
      chainHashHex: hashToHex(chainHash),
      signedAtMillis: now.millisecondsSinceEpoch,
      tenantSigPath: tenantRelPath,
      landlordSigPath: landlordRelPath,
      tenantSigSha256: tenantHash,
      landlordSigSha256: landlordHash,
    );
    await dao.replaceComponentHashes(handover.id, componentHashes);
    return (await dao.getHandover(handover.id))!;
  }

  Future<Uint8List> _resolvePrevHash(HandoverRow handover) async {
    if (handover.supersedesHandoverId != null) {
      final previous = await dao.getHandover(handover.supersedesHandoverId!);
      final hex = previous?.chainHash;
      if (hex != null) {
        final parsed = hashFromHex(hex);
        if (parsed != null) return parsed;
      }
    }
    if (handover.moveId != null) {
      final all = await dao.watchHandovers().first;
      final signedSiblings = all
          .where((h) =>
              h.moveId == handover.moveId &&
              h.id != handover.id &&
              h.chainHash != null &&
              h.createdAt <= handover.createdAt)
          .toList()
        ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
      if (signedSiblings.isNotEmpty) {
        final parsed = hashFromHex(signedSiblings.last.chainHash!);
        if (parsed != null) return parsed;
      }
    }
    return genesisHash;
  }

  /// Verifiziert die gespeicherte Kette einer unterschriebenen Übergabe neu.
  Future<ChainVerification> verify(HandoverRow handover) async {
    if (handover.chainHash == null || handover.prevHash == null) {
      throw StateError('Diese Übergabe ist nicht unterschrieben.');
    }
    final prevBytes = hashFromHex(handover.prevHash!) ?? genesisHash;
    final data = await buildChainData(handover);
    return verifyChain(
      prevHash: prevBytes,
      data: data,
      storedChainHashHex: handover.chainHash!,
    );
  }

  /// Erweiterte Verifikation (Paket 3): wie [verify], vergleicht aber
  /// zusätzlich die gespeicherten Komponenten-Hashes mit neu
  /// berechneten und meldet jede abweichende Komponente mit Label und
  /// Ziel-ID. Liegen keine Komponenten-Hashes vor (Altbestand), bleibt
  /// es beim Gesamtergebnis der Kette.
  Future<ComponentVerification> verifyDetailed(HandoverRow handover) async {
    final chain = await verify(handover);
    final storedRows = await dao.componentHashesOf(handover.id);
    if (storedRows.isEmpty) {
      return ComponentVerification(
        chain: chain,
        hasComponentHashes: false,
        deviatingComponents: const [],
      );
    }
    final stored = {for (final r in storedRows) r.componentKey: r.hashHex};
    final recomputed = await computeComponentHashes(handover);
    final rooms = await dao.roomsOf(handover.id);
    final roomNameById = {for (final r in rooms) r.id: r.name};
    final defectInfoById = <String, ({String title, String roomId})>{};
    for (final room in rooms) {
      for (final defect in await dao.defectsOf(room.id)) {
        defectInfoById[defect.id] = (title: defect.title, roomId: room.id);
      }
    }
    final meters = await dao.metersOf(handover.id);
    final meterLabelById = {
      for (final m in meters)
        m.id:
            '${meterTypeLabel(m.type)}${m.meterNumber.isNotEmpty ? ' Nr. ${m.meterNumber}' : ''}',
    };

    DeviatingComponent describe(String key) {
      if (key == 'header') {
        return const DeviatingComponent(
          componentKey: 'header',
          label: 'Kopfdaten (Adresse, Datum, Beteiligte)',
        );
      }
      if (key == 'keys') {
        return const DeviatingComponent(
          componentKey: 'keys',
          label: 'Schlüsselverzeichnis',
        );
      }
      if (key == 'signatures') {
        return const DeviatingComponent(
          componentKey: 'signatures',
          label: 'Unterschriften / Signaturzeitpunkt',
        );
      }
      if (key.startsWith('room:')) {
        final id = key.substring('room:'.length);
        final name = roomNameById[id];
        return DeviatingComponent(
          componentKey: key,
          label: name != null ? 'Raum „$name“' : 'Raum (entfernt)',
          targetId: id,
        );
      }
      if (key.startsWith('defect:')) {
        final id = key.substring('defect:'.length);
        final info = defectInfoById[id];
        return DeviatingComponent(
          componentKey: key,
          label: info != null
              ? 'Mangel „${info.title}“ (${roomNameById[info.roomId] ?? 'Raum'})'
              : 'Mangel (entfernt)',
          targetId: id,
          roomId: info?.roomId,
        );
      }
      if (key.startsWith('meter:')) {
        final id = key.substring('meter:'.length);
        final label = meterLabelById[id];
        return DeviatingComponent(
          componentKey: key,
          label: label != null ? 'Zähler $label' : 'Zähler (entfernt)',
          targetId: id,
        );
      }
      return DeviatingComponent(componentKey: key, label: key);
    }

    final deviating = <DeviatingComponent>[];
    final allKeys = {...stored.keys, ...recomputed.keys}.toList()..sort();
    for (final key in allKeys) {
      if (stored[key] != recomputed[key]) deviating.add(describe(key));
    }
    return ComponentVerification(
      chain: chain,
      hasComponentHashes: true,
      deviatingComponents: deviating,
    );
  }

  /// Baut die PDF-Daten inkl. Foto-Bytes und Signatur-PNGs.
  /// Signatur-PNGs werden vom Aufrufer aus den SVG/PNG-Dateien bereitgestellt,
  /// wenn vorhanden; das PDF zeigt sonst "nicht unterschrieben".
  Future<HandoverPdfData> buildPdfData(
    HandoverRow handover, {
    Uint8List? tenantSignaturePng,
    Uint8List? landlordSignaturePng,
  }) async {
    tenantSignaturePng ??=
        await _loadSignaturePng(handover.tenantSigPath);
    landlordSignaturePng ??=
        await _loadSignaturePng(handover.landlordSigPath);
    final rooms = await dao.roomsOf(handover.id);
    final pdfRooms = <HandoverPdfRoom>[];
    final evidence = <HandoverPdfEvidenceEntry>[];
    for (final room in rooms) {
      final defects = await dao.defectsOf(room.id);
      final pdfDefects = <HandoverPdfDefect>[];
      for (final defect in defects) {
        final photos = await dao.photosOf(defect.id);
        final photoBytes = <Uint8List>[];
        for (final photo in photos) {
          evidence.add(HandoverPdfEvidenceEntry(
            capturedAt:
                DateTime.fromMillisecondsSinceEpoch(photo.createdAt),
            sha256: photo.photoSha256,
            assignment: 'Raum ${room.name} — Mangel ${defect.title}',
            kindLabel: 'Mangelfoto',
          ));
          if (await mediaStore.exists(photo.photoPath)) {
            photoBytes.add(
                Uint8List.fromList(await mediaStore.readBytes(photo.photoPath)));
          }
        }
        pdfDefects.add(HandoverPdfDefect(
          title: defect.title,
          description: defect.description,
          severityLabel: defect.severity == 'major' ? 'erheblich' : 'gering',
          photoBytes: photoBytes,
        ));
      }
      pdfRooms.add(HandoverPdfRoom(
        name: room.name,
        conditionLabel: _conditionLabel(room.condition),
        notes: room.notes,
        defects: pdfDefects,
      ));
    }
    final meters = await dao.metersOf(handover.id);
    final pdfMeters = <HandoverPdfMeter>[];
    for (final meter in meters) {
      if (meter.photoPath != null && meter.photoSha256 != null) {
        evidence.add(HandoverPdfEvidenceEntry(
          capturedAt: DateTime.fromMillisecondsSinceEpoch(meter.createdAt),
          sha256: meter.photoSha256!,
          assignment:
              'Zähler ${meterTypeLabel(meter.type)} (Nr. ${meter.meterNumber})',
          kindLabel: 'Zählerfoto',
        ));
      }
      Uint8List? photo;
      if (meter.photoPath != null && await mediaStore.exists(meter.photoPath!)) {
        photo =
            Uint8List.fromList(await mediaStore.readBytes(meter.photoPath!));
      }
      pdfMeters.add(HandoverPdfMeter(
        typeLabel: meterTypeLabel(meter.type),
        meterNumber: meter.meterNumber,
        previousValue:
            meter.previousValue != null ? canonicalNumber(meter.previousValue!) : null,
        currentValue: canonicalNumber(meter.currentValue),
        unit: meter.unit,
        warningAcknowledged: meter.warningAcknowledged,
        photoBytes: photo,
      ));
    }
    final keys = await dao.keysOf(handover.id);
    final ledger = await ledgerDao.entries(
      scope: 'deposit',
      refId: handover.id,
    );
    final rentLedger = await ledgerDao.entries(
      scope: 'rent',
      refId: handover.id,
    );
    final allLedger = [...ledger, ...rentLedger]
      ..sort((a, b) => a.entryDate.compareTo(b.entryDate));
    return HandoverPdfData(
      typeLabel: handover.type == 'move_in' ? 'Einzug' : 'Auszug',
      propertyAddress: handover.propertyAddress,
      handoverDate: DateTime.fromMillisecondsSinceEpoch(handover.handoverDate),
      landlordName: handover.landlordName,
      tenantName: handover.tenantName,
      rooms: pdfRooms,
      meters: pdfMeters,
      keys: keys
          .map((k) => HandoverPdfKey(
                keyType: k.keyType,
                quantity: k.quantity,
                label: k.label,
                handedOver: k.handedOver,
              ))
          .toList(),
      ledgerEntries: allLedger
          .map((e) => HandoverPdfLedgerEntry(
                title: e.title,
                amountCents: e.amountCents,
                dateLabel: _dateLabel(e.entryDate),
              ))
          .toList(),
      tenantSignaturePng: tenantSignaturePng,
      landlordSignaturePng: landlordSignaturePng,
      signedAt: handover.signedAt != null
          ? DateTime.fromMillisecondsSinceEpoch(handover.signedAt!)
          : null,
      prevHashHex: handover.prevHash ?? hashToHex(genesisHash),
      chainHashHex: handover.chainHash ?? '— (nicht unterschrieben)',
      createdAt: DateTime.now(),
      notes: handover.notes,
      evidenceRegister: evidence
        ..sort((a, b) => a.capturedAt.compareTo(b.capturedAt)),
    );
  }

  Future<Uint8List?> _loadSignaturePng(String? svgRelativePath) async {
    if (svgRelativePath == null) return null;
    final pngPath = svgRelativePath.replaceAll('.svg', '.png');
    if (!await mediaStore.exists(pngPath)) return null;
    return Uint8List.fromList(await mediaStore.readBytes(pngPath));
  }

  String _conditionLabel(String condition) {
    switch (condition) {
      case 'ok':
        return 'in Ordnung';
      case 'defect':
        return 'Mängel';
      default:
        return 'nicht geprüft';
    }
  }

  String _dateLabel(int millis) {
    final d = DateTime.fromMillisecondsSinceEpoch(millis);
    return '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';
  }
}

/// Deutsche Bezeichnung eines Zählertyps.
String meterTypeLabel(String type) {
  switch (type) {
    case 'electricity':
      return 'Strom';
    case 'gas':
      return 'Gas';
    case 'water_cold':
      return 'Kaltwasser';
    case 'water_warm':
      return 'Warmwasser';
    case 'heating':
      return 'Heizung';
    case 'other':
      return 'Sonstiger';
    default:
      return type;
  }
}

/// Standard-Einheit eines Zählertyps.
String meterDefaultUnit(String type) {
  switch (type) {
    case 'electricity':
      return 'kWh';
    case 'gas':
    case 'water_cold':
    case 'water_warm':
      return 'm³';
    case 'heating':
      return 'Einheiten';
    default:
      return '';
  }
}
