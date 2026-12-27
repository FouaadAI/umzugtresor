/// Redaktions-Profile (Paket 3, PDF-Studio): benannte Mengen
/// relativer Schwärzungs-Rechtecke mit Bezeichnung je Bereich.
/// Die Regionen sind seitenunabhängig (relative Koordinaten 0..1) —
/// sie lassen sich auf jede Seite anwenden, decken auf Seiten mit
/// anderem Format aber ggf. andere Inhalte ab (die UI weist beim
/// Anwenden ehrlich darauf hin). JSON-Form entspricht der Spalte
/// `regionsJson` der Tabelle `redaction_profiles`:
/// Liste von {left, top, width, height, label}.
library;

import 'dart:convert';

/// Ein Bereich eines Redaktions-Profils (relativ 0..1 + Label).
class RedactionRegion {
  const RedactionRegion({
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    this.label = '',
  });

  final double left;
  final double top;
  final double width;
  final double height;

  /// Bezeichnung des Bereichs (z. B. „Name", „IBAN"); darf leer sein.
  final String label;

  Map<String, dynamic> toJson() => {
        'left': left,
        'top': top,
        'width': width,
        'height': height,
        'label': label,
      };

  factory RedactionRegion.fromJson(Map<String, dynamic> json) {
    double number(String key) {
      final value = json[key];
      if (value is num) return value.toDouble();
      throw FormatException('Region-Feld "$key" fehlt oder ist keine Zahl.');
    }

    final label = json['label'];
    return RedactionRegion(
      left: number('left'),
      top: number('top'),
      width: number('width'),
      height: number('height'),
      label: label is String ? label : '',
    );
  }

  @override
  bool operator ==(Object other) =>
      other is RedactionRegion &&
      other.left == left &&
      other.top == top &&
      other.width == width &&
      other.height == height &&
      other.label == label;

  @override
  int get hashCode => Object.hash(left, top, width, height, label);

  @override
  String toString() =>
      'RedactionRegion($left, $top, $width, $height, "$label")';
}

/// Kodiert die Regionen eines Profils als JSON-String für die
/// `regionsJson`-Spalte.
String encodeRedactionRegions(List<RedactionRegion> regions) =>
    jsonEncode([for (final region in regions) region.toJson()]);

/// Dekodiert die `regionsJson`-Spalte zurück in Regionen. Wirft eine
/// [FormatException] bei kaputtem JSON oder falscher Struktur —
/// Aufrufer zeigen das über `user_error.dart` an, statt still ein
/// leeres Profil vorzutäuschen.
List<RedactionRegion> decodeRedactionRegions(String regionsJson) {
  final decoded = jsonDecode(regionsJson);
  if (decoded is! List) {
    throw const FormatException('Profil-Regionen sind keine Liste.');
  }
  return [
    for (final entry in decoded)
      if (entry is Map<String, dynamic>)
        RedactionRegion.fromJson(entry)
      else
        throw const FormatException('Profil-Region ist kein Objekt.'),
  ];
}
