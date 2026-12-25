import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/crypto/vault_archive.dart';
import 'package:umzugtresor/core/crypto/vault_packer.dart';

void main() {
  const password = 'test-passwort-123';
  final payload = Uint8List.fromList(utf8.encode('Hallo UmzugTresor'));

  group('vault packer', () {
    test('roundtrip: packen und entpacken liefert das Payload', () async {
      final packed = await packVault(
        password: password,
        zipPayload: payload,
        schemaVersion: 1,
        appVersion: '1.0.0',
      );
      final header = readVaultHeader(packed);
      expect(header.schemaVersion, 1);
      expect(header.appVersion, '1.0.0');
      final unpacked = await unpackVault(
        fileBytes: packed,
        password: password,
        maxSupportedSchemaVersion: 1,
      );
      expect(unpacked, payload);
    });

    test('zwei Packvorgänge erzeugen unterschiedliche Bytes (Salt/Nonce)',
        () async {
      final a = await packVault(
        password: password,
        zipPayload: payload,
        schemaVersion: 1,
        appVersion: '1.0.0',
      );
      final b = await packVault(
        password: password,
        zipPayload: payload,
        schemaVersion: 1,
        appVersion: '1.0.0',
      );
      expect(a, isNot(equals(b)));
    });

    test('falsches Passwort wird abgelehnt', () async {
      final packed = await packVault(
        password: password,
        zipPayload: payload,
        schemaVersion: 1,
        appVersion: '1.0.0',
      );
      await expectLater(
        unpackVault(
          fileBytes: packed,
          password: 'falsches-passwort',
          maxSupportedSchemaVersion: 1,
        ),
        throwsA(isA<VaultAuthenticationException>()),
      );
    });

    test('manipuliertes Byte im Ciphertext wird erkannt', () async {
      final packed = await packVault(
        password: password,
        zipPayload: payload,
        schemaVersion: 1,
        appVersion: '1.0.0',
      );
      final tampered = Uint8List.fromList(packed);
      tampered[tampered.length - 1] = tampered[tampered.length - 1] ^ 0xFF;
      await expectLater(
        unpackVault(
          fileBytes: tampered,
          password: password,
          maxSupportedSchemaVersion: 1,
        ),
        throwsA(isA<VaultException>()),
      );
    });

    test('manipulierter Header wird erkannt (Header ist AAD)', () async {
      final packed = await packVault(
        password: password,
        zipPayload: payload,
        schemaVersion: 1,
        appVersion: '1.0.0',
      );
      final text = utf8.decode(packed, allowMalformed: true);
      final idx = text.indexOf('1.0.0');
      expect(idx, greaterThan(0));
      final tampered = Uint8List.fromList(packed);
      tampered[idx] = '9'.codeUnitAt(0);
      await expectLater(
        unpackVault(
          fileBytes: tampered,
          password: password,
          maxSupportedSchemaVersion: 9,
        ),
        throwsA(isA<VaultException>()),
      );
    });

    test('zu neue Schema-Version wird vor dem Entschlüsseln abgelehnt',
        () async {
      final packed = await packVault(
        password: password,
        zipPayload: payload,
        schemaVersion: 99,
        appVersion: '9.9.9',
      );
      await expectLater(
        unpackVault(
          fileBytes: packed,
          password: password,
          maxSupportedSchemaVersion: 1,
        ),
        throwsA(isA<VaultSchemaTooNewException>()),
      );
    });

    test('kurzes Passwort wird beim Packen abgelehnt', () async {
      await expectLater(
        packVault(
          password: 'kurz',
          zipPayload: payload,
          schemaVersion: 1,
          appVersion: '1.0.0',
        ),
        throwsA(isA<VaultException>()),
      );
    });
  });

  group('vault archive (zip)', () {
    test('roundtrip mit Manifest', () {
      final zip = buildPayloadZip({
        'database.sqlite': [1, 2, 3],
        'manifest.json': utf8.encode('{"schema_version":1}'),
        'media/a.jpg': [9, 9],
      });
      final entries = extractPayloadZip(zip);
      expect(entries['database.sqlite'], [1, 2, 3]);
      expect(readPayloadManifest(entries)['schema_version'], 1);
    });

    test('Zip-Slip-Pfade werden abgelehnt', () {
      expect(() => validateZipEntryPath('../evil.txt'),
          throwsA(isA<VaultCorruptedException>()));
      expect(() => validateZipEntryPath('/abs.txt'),
          throwsA(isA<VaultCorruptedException>()));
      expect(() => validateZipEntryPath('media/../../evil'),
          throwsA(isA<VaultCorruptedException>()));
      expect(() => validateZipEntryPath('media/ok.jpg'), returnsNormally);
    });
  });
}
