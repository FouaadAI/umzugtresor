import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/crypto/hash_chain.dart';

HandoverChainData sample({String photoHash = 'aaa'}) {
  return HandoverChainData(
    id: '11111111-1111-1111-1111-111111111111',
    type: 'move_in',
    propertyAddress: 'Musterstraße 1, 10115 Berlin',
    handoverDateIso: '2026-05-01T10:00:00.000',
    landlordName: 'Vermieter GmbH',
    tenantName: 'Max Mieter',
    rooms: [
      {
        'name': 'Küche',
        'condition': 'gut',
        'notes': '',
        'defects': [
          {
            'description': 'Kratzer',
            'severity': 'minor',
            'photo_sha256': [photoHash],
          }
        ],
      }
    ],
    meters: [
      {'type': 'electricity', 'meter_number': '123', 'value': 1234.5},
    ],
    keys: [
      {'type': 'Hausschlüssel', 'count': 2, 'handed_over': true},
    ],
    tenantSignatureSha256: 'bbb',
    landlordSignatureSha256: 'ccc',
    signedAtIso: '2026-05-01T10:30:00.000',
  );
}

void main() {
  group('hash chain', () {
    test('deterministisch: gleiche Daten, gleicher Hash', () {
      final a = computeChainHash(prevHash: genesisHash, data: sample());
      final b = computeChainHash(prevHash: genesisHash, data: sample());
      expect(hashToHex(a), hashToHex(b));
      expect(a.length, 32);
    });

    test('verifyChain akzeptiert unveränderte Daten', () {
      final hash = computeChainHash(prevHash: genesisHash, data: sample());
      final result = verifyChain(
        prevHash: genesisHash,
        data: sample(),
        storedChainHashHex: hashToHex(hash),
      );
      expect(result.matches, isTrue);
    });

    test('geänderter Foto-Hash bricht die Verifikation', () {
      final hash = computeChainHash(prevHash: genesisHash, data: sample());
      final result = verifyChain(
        prevHash: genesisHash,
        data: sample(photoHash: 'zzz'),
        storedChainHashHex: hashToHex(hash),
      );
      expect(result.matches, isFalse);
    });

    test('Einzug -> Auszug Verkettung: anderer prev_hash, anderer Hash',
        () {
      final moveIn = computeChainHash(prevHash: genesisHash, data: sample());
      final moveOut = computeChainHash(prevHash: moveIn, data: sample());
      expect(hashToHex(moveOut), isNot(hashToHex(moveIn)));
      // Verifikation mit Genesis statt Vorgänger-Hash schlägt fehl.
      final wrong = verifyChain(
        prevHash: genesisHash,
        data: sample(),
        storedChainHashHex: hashToHex(moveOut),
      );
      expect(wrong.matches, isFalse);
    });

    test('falsche prev_hash-Länge wird abgelehnt', () {
      expect(
        () => computeChainHash(prevHash: const [1, 2, 3], data: sample()),
        throwsArgumentError,
      );
    });

    test('Foto-Hash-Reihenfolge ist egal (Sortierung im kanonischen JSON)',
        () {
      HandoverChainData withPhotos(List<String> hashes) {
        return HandoverChainData(
          id: 'x',
          type: 'move_in',
          propertyAddress: 'a',
          handoverDateIso: '2026-05-01T10:00:00.000',
          landlordName: 'l',
          tenantName: 't',
          rooms: [
            {
              'name': 'Bad',
              'condition': '',
              'notes': '',
              'defects': [
                {'description': 'd', 'photo_sha256': hashes}
              ],
            }
          ],
          meters: const [],
          keys: const [],
          tenantSignatureSha256: null,
          landlordSignatureSha256: null,
          signedAtIso: null,
        );
      }

      final a = computeChainHash(
          prevHash: genesisHash, data: withPhotos(['1', '2', '3']));
      final b = computeChainHash(
          prevHash: genesisHash, data: withPhotos(['3', '1', '2']));
      expect(hashToHex(a), hashToHex(b));
    });
  });
}
