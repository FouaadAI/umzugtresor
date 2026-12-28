/// Verschlüsseltes Backup-Format `.utvault` (Spezifikation §8).
///
/// Aufbau: [Magic "UTV1"][4 Byte Big-Endian Headerlänge][Header-JSON]
///         [AES-256-GCM-Ciphertext || 16-Byte-GCM-Tag]
/// Der Header ist zugleich AAD: Metadaten-Manipulation lässt die
/// Entschlüsselung fehlschlagen. KDF: PBKDF2-HMAC-SHA256, 210.000
/// Iterationen, 16-Byte-Salt; Nonce 12 Byte, beides aus Random.secure().
/// Das Passwort wird nirgends gespeichert; Passwortverlust = Datenverlust.
library;

import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto_hash;
import 'package:cryptography/cryptography.dart';

/// Formatversion des .utvault-Containers.
const int vaultFormatVersion = 1;

/// PBKDF2-Iterationen (Spezifikation §8.2: mindestens 210.000).
const int vaultPbkdf2Iterations = 210000;

/// Salt-Länge in Bytes.
const int vaultSaltLength = 16;

/// Nonce-Länge in Bytes (AES-GCM-Standard).
const int vaultNonceLength = 12;

/// Schlüssellänge in Bytes (AES-256).
const int vaultKeyLength = 32;

const _magic = [0x55, 0x54, 0x56, 0x31]; // "UTV1"

/// Basisfehler des Vault-Formats.
class VaultException implements Exception {
  VaultException(this.message, {this.messageKey, this.messageArgs = const {}});
  final String message;

  /// Optionaler l10n-Meldungsschlüssel (§10.20); [userErrorText] löst
  /// ihn in der aktiven Sprache auf, wenn gesetzt.
  final String? messageKey;
  final Map<String, Object> messageArgs;
  @override
  String toString() => 'VaultException: $message';
}

/// Passwort falsch oder Datei beschädigt (bewusst nicht unterscheidbar,
/// um kein Entschlüsselungs-Orakel zu bieten, Spezifikation §8.4).
class VaultAuthenticationException extends VaultException {
  VaultAuthenticationException()
      : super(
          'Passwort falsch oder Datei beschädigt.',
          messageKey: 'errVaultAuth',
        );
}

/// Das Backup wurde mit einer neueren App-/Schema-Version erstellt.
class VaultSchemaTooNewException extends VaultException {
  VaultSchemaTooNewException(this.backupSchemaVersion, this.supportedVersion)
      : super(
          'Das Backup stammt aus einer neueren App-Version '
          '(Schema $backupSchemaVersion, unterstützt: $supportedVersion). '
          'Bitte zuerst die App aktualisieren.',
          messageKey: 'errBackupFromNewerVersion',
          messageArgs: {
            'backupVersion': backupSchemaVersion,
            'supportedVersion': supportedVersion,
          },
        );
  final int backupSchemaVersion;
  final int supportedVersion;
}

/// Die Datei ist kein gültiges .utvault oder intern inkonsistent.
class VaultCorruptedException extends VaultException {
  VaultCorruptedException(super.message, {super.messageKey, super.messageArgs});
}

/// Geparster, noch unverschlüsselter Header eines .utvault-Backups.
class VaultHeader {
  const VaultHeader({
    required this.formatVersion,
    required this.schemaVersion,
    required this.appVersion,
    required this.createdAtIso,
    required this.kdfType,
    required this.kdfIterations,
    required this.salt,
    required this.nonce,
    required this.payloadSha256,
  });

  final int formatVersion;
  final int schemaVersion;
  final String appVersion;
  final String createdAtIso;
  final String kdfType;
  final int kdfIterations;
  final Uint8List salt;
  final Uint8List nonce;
  final String payloadSha256;

  Map<String, Object?> toJson() => <String, Object?>{
        'magic': 'UTV1',
        'format_version': formatVersion,
        'schema_version': schemaVersion,
        'app_version': appVersion,
        'created_at': createdAtIso,
        'kdf': <String, Object?>{
          'type': kdfType,
          'iterations': kdfIterations,
          'salt_b64': base64Encode(salt),
        },
        'nonce_b64': base64Encode(nonce),
        'payload_sha256': payloadSha256,
      };

  static VaultHeader fromJson(Map<String, dynamic> json) {
    try {
      final kdf = json['kdf'] as Map<String, dynamic>;
      return VaultHeader(
        formatVersion: json['format_version'] as int,
        schemaVersion: json['schema_version'] as int,
        appVersion: json['app_version'] as String,
        createdAtIso: json['created_at'] as String,
        kdfType: kdf['type'] as String,
        kdfIterations: kdf['iterations'] as int,
        salt: base64Decode(kdf['salt_b64'] as String),
        nonce: base64Decode(json['nonce_b64'] as String),
        payloadSha256: json['payload_sha256'] as String,
      );
    } catch (e) {
      throw VaultCorruptedException(
        'Backup-Header ist beschädigt.',
        messageKey: 'errVaultHeaderDamaged',
      );
    }
  }
}

Uint8List _secureRandomBytes(int length) {
  final random = Random.secure();
  return Uint8List.fromList(List<int>.generate(length, (_) => random.nextInt(256)));
}

Future<SecretKey> _deriveKey(String password, Uint8List salt, int iterations) {
  final pbkdf2 = Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: iterations,
    bits: vaultKeyLength * 8,
  );
  return pbkdf2.deriveKey(
    secretKey: SecretKey(utf8.encode(password)),
    nonce: salt,
  );
}

/// Packt einen ZIP-Payload in ein verschlüsseltes .utvault.
Future<Uint8List> packVault({
  required String password,
  required List<int> zipPayload,
  required int schemaVersion,
  required String appVersion,
  DateTime? createdAt,
}) async {
  if (password.length < 10) {
    throw VaultException(
        'Das Passwort muss mindestens 10 Zeichen lang sein.',
        messageKey: 'errPasswordTooShort',
      );
  }
  final salt = _secureRandomBytes(vaultSaltLength);
  final nonce = _secureRandomBytes(vaultNonceLength);
  final payloadHash = crypto_hash.sha256.convert(zipPayload).toString();
  final header = VaultHeader(
    formatVersion: vaultFormatVersion,
    schemaVersion: schemaVersion,
    appVersion: appVersion,
    createdAtIso: (createdAt ?? DateTime.now().toUtc()).toIso8601String(),
    kdfType: 'pbkdf2-sha256',
    kdfIterations: vaultPbkdf2Iterations,
    salt: salt,
    nonce: nonce,
    payloadSha256: payloadHash,
  );
  final headerBytes = utf8.encode(jsonEncode(header.toJson()));
  final key = await _deriveKey(password, salt, vaultPbkdf2Iterations);
  final algorithm = AesGcm.with256bits();
  final secretBox = await algorithm.encrypt(
    zipPayload,
    secretKey: key,
    nonce: nonce,
    aad: headerBytes,
  );
  final out = BytesBuilder();
  out.add(_magic);
  final lengthBytes = ByteData(4)..setUint32(0, headerBytes.length, Endian.big);
  out.add(lengthBytes.buffer.asUint8List());
  out.add(headerBytes);
  out.add(secretBox.cipherText);
  out.add(secretBox.mac.bytes);
  return out.toBytes();
}

/// Liest nur den Header (ohne Entschlüsselung), z. B. für die Restore-Vorschau.
VaultHeader readVaultHeader(List<int> fileBytes) {
  final parsed = _parseContainer(fileBytes);
  return parsed.header;
}

class _ParsedContainer {
  _ParsedContainer(this.header, this.headerBytes, this.cipherText, this.mac);
  final VaultHeader header;
  final Uint8List headerBytes;
  final Uint8List cipherText;
  final Uint8List mac;
}

_ParsedContainer _parseContainer(List<int> fileBytes) {
  if (fileBytes.length < 8) {
    throw VaultCorruptedException(
      'Datei ist zu kurz für ein .utvault-Backup.',
      messageKey: 'errVaultFileTooShort',
    );
  }
  for (var i = 0; i < 4; i++) {
    if (fileBytes[i] != _magic[i]) {
      throw VaultCorruptedException(
      'Keine gültige .utvault-Datei.',
      messageKey: 'errVaultInvalidFile',
    );
    }
  }
  final headerLength =
      ByteData.sublistView(Uint8List.fromList(fileBytes.sublist(4, 8)))
          .getUint32(0, Endian.big);
  if (headerLength <= 0 || 8 + headerLength + 16 > fileBytes.length) {
    throw VaultCorruptedException(
        'Backup-Header ist beschädigt.',
        messageKey: 'errVaultHeaderDamaged',
      );
  }
  final headerBytes = Uint8List.fromList(fileBytes.sublist(8, 8 + headerLength));
  final Map<String, dynamic> headerJson;
  try {
    headerJson = jsonDecode(utf8.decode(headerBytes)) as Map<String, dynamic>;
  } catch (_) {
    throw VaultCorruptedException(
        'Backup-Header ist beschädigt.',
        messageKey: 'errVaultHeaderDamaged',
      );
  }
  final header = VaultHeader.fromJson(headerJson);
  if (header.formatVersion != vaultFormatVersion) {
    throw VaultCorruptedException(
      'Unbekannte Formatversion ${header.formatVersion}.',
      messageKey: 'errVaultUnknownFormatVersion',
      messageArgs: {'version': header.formatVersion},
    );
  }
  if (header.salt.length != vaultSaltLength ||
      header.nonce.length != vaultNonceLength) {
    throw VaultCorruptedException(
        'Backup-Header ist beschädigt.',
        messageKey: 'errVaultHeaderDamaged',
      );
  }
  final body = fileBytes.sublist(8 + headerLength);
  if (body.length < 16) {
    throw VaultCorruptedException(
    'Backup-Inhalt ist beschädigt.',
    messageKey: 'errVaultContentDamaged',
  );
  }
  final cipherText = Uint8List.fromList(body.sublist(0, body.length - 16));
  final mac = Uint8List.fromList(body.sublist(body.length - 16));
  return _ParsedContainer(header, headerBytes, cipherText, mac);
}

/// Entschlüsselt ein .utvault und verifiziert dabei:
/// 1. Schema-Version (neuer als unterstützt -> Abbruch, Bestand bleibt),
/// 2. GCM-Authentifizierung (Passwort/Manipulation),
/// 3. payload_sha256 über dem entschlüsselten ZIP.
Future<Uint8List> unpackVault({
  required List<int> fileBytes,
  required String password,
  required int maxSupportedSchemaVersion,
}) async {
  final parsed = _parseContainer(fileBytes);
  final header = parsed.header;
  if (header.schemaVersion > maxSupportedSchemaVersion) {
    throw VaultSchemaTooNewException(
        header.schemaVersion, maxSupportedSchemaVersion);
  }
  if (header.kdfType != 'pbkdf2-sha256') {
    throw VaultCorruptedException(
      'Unbekanntes KDF-Verfahren: ${header.kdfType}',
      messageKey: 'errVaultUnknownKdf',
      messageArgs: {'kdfType': header.kdfType},
    );
  }
  final key = await _deriveKey(password, header.salt, header.kdfIterations);
  final algorithm = AesGcm.with256bits();
  final List<int> plain;
  try {
    plain = await algorithm.decrypt(
      SecretBox(parsed.cipherText, nonce: header.nonce, mac: Mac(parsed.mac)),
      secretKey: key,
      aad: parsed.headerBytes,
    );
  } on SecretBoxAuthenticationError {
    throw VaultAuthenticationException();
  }
  final actualHash = crypto_hash.sha256.convert(plain).toString();
  if (actualHash != header.payloadSha256) {
    throw VaultCorruptedException(
      'Prüfsumme des Backup-Inhalts stimmt nicht überein.',
      messageKey: 'errVaultChecksumMismatch',
    );
  }
  return Uint8List.fromList(plain);
}
