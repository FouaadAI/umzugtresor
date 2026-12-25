/// QR-Payloads der App (Spezifikation §10.2 und §9.2).
/// Fremde QR-Codes werden nur angezeigt, nie ausgeführt.
library;

final _uuidPattern = RegExp(
  r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
);

/// Erzeugt die Payload eines Karton-Etiketts: `UT1:<uuid>:<box_number>`.
String buildBoxQrPayload({required String boxId, required int boxNumber}) {
  if (!_uuidPattern.hasMatch(boxId)) {
    throw ArgumentError.value(boxId, 'boxId', 'Keine gültige UUID');
  }
  if (boxNumber < 1) {
    throw ArgumentError.value(boxNumber, 'boxNumber', 'Muss >= 1 sein');
  }
  return 'UT1:$boxId:$boxNumber';
}

/// Geparste Karton-Payload.
class BoxQrPayload {
  const BoxQrPayload({required this.boxId, required this.boxNumber});

  final String boxId;
  final int boxNumber;
}

/// Parst eine Karton-Payload. Gibt null zurück, wenn das Format nicht passt.
BoxQrPayload? parseBoxQrPayload(String raw) {
  final s = raw.trim();
  if (!s.startsWith('UT1:')) return null;
  final parts = s.split(':');
  if (parts.length != 3) return null;
  final id = parts[1];
  final number = int.tryParse(parts[2]);
  if (!_uuidPattern.hasMatch(id) || number == null || number < 1) return null;
  return BoxQrPayload(boxId: id.toLowerCase(), boxNumber: number);
}

/// Payload des Hash-QR-Codes auf dem Übergabeprotokoll: `UT-HASH:<hex>`.
String buildHashQrPayload(String chainHashHex) => 'UT-HASH:$chainHashHex';

/// Ob eine gescannte Payload ein UmzugTresor-Hash-Code ist.
bool isHashQrPayload(String raw) => raw.trim().startsWith('UT-HASH:');
