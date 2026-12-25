/// SHA-256-Hashkette des Übergabeprotokolls (Spezifikation §9).
///
/// Die Kette macht nachträgliche Änderungen ERKENNBAR. Sie ist nicht
/// fälschungssicher und ersetzt keine qualifizierte elektronische Signatur
/// nach eIDAS. Zeitstempel stammen von der Geräteuhr.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

import '../utils/validation.dart';

/// Länge eines SHA-256-Hashes in Bytes.
const int hashChainHashLength = 32;

/// Der prev_hash einer ersten Übergabe: 32 Nullbytes.
Uint8List get genesisHash => Uint8List(hashChainHashLength);

/// Wandelt einen Hash in Kleinbuchstaben-Hex um.
String hashToHex(List<int> bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

/// Parst einen Hex-Hash (64 Zeichen) zurück in Bytes; null bei Fehler.
Uint8List? hashFromHex(String hex) {
  final s = hex.trim().toLowerCase();
  if (s.length != hashChainHashLength * 2) return null;
  final out = Uint8List(hashChainHashLength);
  for (var i = 0; i < hashChainHashLength; i++) {
    final v = int.tryParse(s.substring(i * 2, i * 2 + 2), radix: 16);
    if (v == null) return null;
    out[i] = v;
  }
  return out;
}

/// Kanonisches JSON: Schlüssel rekursiv sortiert, keine Leerzeichen,
/// Zahlen über [canonicalNumber], null explizit. Damit ist der Hash-Input
/// byte-stabil reproduzierbar (Spezifikation §9.2).
String canonicalJson(Object? value) {
  if (value == null) return 'null';
  if (value is bool) return value ? 'true' : 'false';
  if (value is num) return canonicalNumber(value);
  if (value is String) return jsonEncode(value);
  if (value is List) {
    return '[${value.map(canonicalJson).join(',')}]';
  }
  if (value is Map) {
    final keys = value.keys.map((k) => k.toString()).toList()..sort();
    final parts = <String>[];
    for (final k in keys) {
      parts.add('${jsonEncode(k)}:${canonicalJson(value[k])}');
    }
    return '{${parts.join(',')}}';
  }
  throw ArgumentError('Nicht unterstützter Typ im Hash-Input: ${value.runtimeType}');
}

/// Daten einer Übergabe, die in die Hashkette eingehen (Spezifikation §9.2).
/// Foto- und Signatur-Hashes sind SHA-256-Hex der gespeicherten Dateien.
class HandoverChainData {
  const HandoverChainData({
    required this.id,
    required this.type,
    required this.propertyAddress,
    required this.handoverDateIso,
    required this.landlordName,
    required this.tenantName,
    required this.rooms,
    required this.meters,
    required this.keys,
    required this.tenantSignatureSha256,
    required this.landlordSignatureSha256,
    required this.signedAtIso,
  });

  final String id;
  final String type; // move_in | move_out
  final String propertyAddress;
  final String handoverDateIso;
  final String landlordName;
  final String tenantName;
  final List<Map<String, Object?>> rooms;
  final List<Map<String, Object?>> meters;
  final List<Map<String, Object?>> keys;
  final String? tenantSignatureSha256;
  final String? landlordSignatureSha256;
  final String? signedAtIso;

  Map<String, Object?> toCanonicalMap() {
    final sortedRooms = rooms.map((room) {
      final defects = (room['defects'] as List? ?? const [])
          .map((d) => Map<String, Object?>.from(d as Map))
          .toList();
      for (final d in defects) {
        final photos = (d['photo_sha256'] as List? ?? const [])
            .map((e) => e.toString())
            .toList()
          ..sort();
        d['photo_sha256'] = photos;
      }
      return <String, Object?>{
        'name': room['name'],
        'condition': room['condition'],
        'notes': room['notes'],
        'defects': defects,
      };
    }).toList();
    return <String, Object?>{
      'id': id,
      'type': type,
      'property_address': propertyAddress,
      'handover_date': handoverDateIso,
      'landlord_name': landlordName,
      'tenant_name': tenantName,
      'rooms': sortedRooms,
      'meters': meters,
      'keys': keys,
      'tenant_signature_sha256': tenantSignatureSha256,
      'landlord_signature_sha256': landlordSignatureSha256,
      'signed_at': signedAtIso,
    };
  }
}

/// Berechnet chain_hash = SHA-256(prev_hash_bytes || UTF-8(kanonisches JSON)).
Uint8List computeChainHash({
  required List<int> prevHash,
  required HandoverChainData data,
}) {
  if (prevHash.length != hashChainHashLength) {
    throw ArgumentError('prev_hash muss 32 Bytes lang sein');
  }
  final canonical = canonicalJson(data.toCanonicalMap());
  final input = <int>[...prevHash, ...utf8.encode(canonical)];
  return Uint8List.fromList(sha256.convert(input).bytes);
}

/// Ergebnis der Protokoll-Verifikation: Gesamtstatus plus betroffene Bereiche,
/// damit die App eine Abweichung erklären kann statt nur rot zu markieren.
class ChainVerification {
  const ChainVerification({
    required this.matches,
    required this.recomputedHex,
    required this.storedHex,
  });

  final bool matches;
  final String recomputedHex;
  final String storedHex;
}

/// Verifiziert eine gespeicherte Kette gegen neu berechnete Daten.
ChainVerification verifyChain({
  required List<int> prevHash,
  required HandoverChainData data,
  required String storedChainHashHex,
}) {
  final recomputed = computeChainHash(prevHash: prevHash, data: data);
  final recomputedHex = hashToHex(recomputed);
  return ChainVerification(
    matches: recomputedHex == storedChainHashHex.trim().toLowerCase(),
    recomputedHex: recomputedHex,
    storedHex: storedChainHashHex,
  );
}

/// SHA-256 einer Datei/eines Byteinhalts als Hex (Medien-Integrität).
String sha256HexOfBytes(List<int> bytes) => sha256.convert(bytes).toString();
