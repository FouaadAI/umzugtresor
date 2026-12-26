/// Hashketten-Tests zur Übergabe-Integration der HTML-Vorlagen-Engine
/// (Spezifikation §10.12 i. V. m. §9.3): Nach der Unterschrift ist das
/// Protokoll gesperrt; eine nachträgliche Änderung bricht die
/// Verifikation; Korrekturen laufen über eine neue Version, deren
/// prev_hash auf den chain_hash der signierten Version zeigt.
library;

import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/database/daos/handover_dao.dart';
import 'package:umzugtresor/core/database/daos/ledger_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/features/handover/application/handover_service.dart';

void main() {
  late Directory tempDir;
  late AppDatabase db;
  late HandoverDao dao;
  late HandoverService service;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('chain_test');
    db = AppDatabase(NativeDatabase.memory());
    dao = HandoverDao(db);
    service = HandoverService(
      dao: dao,
      ledgerDao: LedgerDao(db),
      mediaStore: MediaStore(tempDir),
    );
  });

  tearDown(() async {
    await db.close();
    await tempDir.delete(recursive: true);
  });

  test(
      'Signatur sperrt, Manipulation bricht die Kette, neue Version '
      'verkettet korrekt', () async {
    final handover = await dao.createHandover(
      type: 'move_out',
      propertyAddress: 'Kettenweg 3, 13585 Berlin',
      handoverDate: DateTime(2026, 2, 1),
      landlordName: 'Vermieter',
      tenantName: 'Mieter',
    );
    await dao.addRoom(handover: handover, name: 'Küche');
    await dao.addMeter(
      handoverId: handover.id,
      type: 'electricity',
      meterNumber: 'Z-1',
      currentValue: 1234,
      unit: 'kWh',
    );

    final signed = await service.sign(
      handover: handover,
      tenantSignatureSvg: '<svg xmlns="http://www.w3.org/2000/svg"/>',
      landlordSignatureSvg: '<svg xmlns="http://www.w3.org/2000/svg"/>',
    );
    expect(signed.signedAt, isNotNull);
    expect(signed.chainHash, isNotNull);
    expect(signed.prevHash, isNotNull);

    // Kette verifiziert im Auslieferungszustand.
    final ok = await service.verify(signed);
    expect(ok.matches, isTrue);

    // Nachträgliche Änderung über die DAO ist gesperrt.
    await expectLater(
      dao.updateHandover(signed.copyWith(notes: 'nachträglich geändert')),
      throwsStateError,
    );

    // Manipulation direkt an der Datenbank bricht die Hashkette
    // (die Adresse ist Teil der verketteten Protokolldaten; die
    // freie Notiz gehört bewusst nicht dazu).
    await (db.update(db.handovers)
          ..where((t) => t.id.equals(handover.id)))
        .write(const HandoversCompanion(
            propertyAddress: Value('Manipulierte Adresse 99')));
    final tampered = await dao.getHandover(handover.id);
    final broken = await service.verify(tampered!);
    expect(broken.matches, isFalse);
    expect(broken.recomputedHex, isNot(broken.storedHex));

    // Neue Version: prev_hash zeigt auf den chain_hash der signierten
    // Version, die neue Version ist unsigniert und wieder bearbeitbar.
    final version = await dao.createNewVersion(signed);
    expect(version.prevHash, signed.chainHash);
    expect(version.supersedesHandoverId, signed.id);
    expect(version.signedAt, isNull);
    expect(version.chainHash, isNull);
    await dao.updateHandover(version.copyWith(notes: 'Korrektur'));
    final updated = await dao.getHandover(version.id);
    expect(updated!.notes, 'Korrektur');
  });
}
