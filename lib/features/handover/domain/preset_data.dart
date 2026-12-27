/// Wohnungs-Presets (Paket 3): Kodierung der Raumliste und der
/// Standard-Zähler eines Presets als JSON — passend zu
/// `handover_presets.rooms_json` / `meters_json`. Reine Funktionen,
/// damit die Rundreise (schreiben → lesen) ohne Datenbank testbar ist.
library;

import 'dart:convert';

/// Ein Zähler eines Presets (noch ohne Ablesewert).
class PresetMeter {
  const PresetMeter({
    required this.type,
    this.meterNumber = '',
    this.unit = '',
  });

  final String type;
  final String meterNumber;
  final String unit;

  Map<String, Object?> toJson() => {
        'type': type,
        'meterNumber': meterNumber,
        'unit': unit,
      };

  @override
  bool operator ==(Object other) =>
      other is PresetMeter &&
      other.type == type &&
      other.meterNumber == meterNumber &&
      other.unit == unit;

  @override
  int get hashCode => Object.hash(type, meterNumber, unit);
}

String encodePresetRooms(List<String> rooms) => jsonEncode(rooms);

/// Liest die Raumliste eines Presets; defektes JSON ergibt eine leere
/// Liste statt einer Ausnahme (Preset bleibt lösch-/überschreibbar).
List<String> decodePresetRooms(String json) {
  try {
    final decoded = jsonDecode(json);
    if (decoded is List) return decoded.map((e) => e.toString()).toList();
  } catch (_) {
    // Fallthrough: leere Liste.
  }
  return const [];
}

String encodePresetMeters(List<PresetMeter> meters) =>
    jsonEncode([for (final m in meters) m.toJson()]);

List<PresetMeter> decodePresetMeters(String json) {
  try {
    final decoded = jsonDecode(json);
    if (decoded is List) {
      return [
        for (final e in decoded)
          if (e is Map)
            PresetMeter(
              type: e['type']?.toString() ?? 'other',
              meterNumber: e['meterNumber']?.toString() ?? '',
              unit: e['unit']?.toString() ?? '',
            ),
      ];
    }
  } catch (_) {
    // Fallthrough: leere Liste.
  }
  return const [];
}
