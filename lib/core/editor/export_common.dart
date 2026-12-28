/// Gemeinsame Helfer der `.utdoc`-Exporte (Paket F): Dateinamen,
/// Farb- und Schriftgrößen-Normalisierung für die Zielformate.
///
/// Die Exporte (PDF/DOCX/Markdown) teilen sich diese Zuordnungen,
/// damit ein Dokument in allen Formaten gleich aussieht, soweit das
/// Zielformat die jeweilige Eigenschaft überhaupt kennt.
library;

import '../contracts/editor/rich_document.dart';

/// Löst die Bytes einer Bilddatei zu einem MediaStore-relativen Pfad
/// auf (für PDF-/DOCX-Export). `null` = Datei nicht vorhanden; die
/// Exporte werfen dann einen verständlichen Fehler statt das Bild
/// still zu unterschlagen.
typedef UtdocImageBytesResolver =
    Future<List<int>?> Function(String relativePath);

/// Vorgeschlagener Dateiname (ohne Endung) für einen Export: der
/// Dokumenttitel, von dateisystem-feindlichen Zeichen befreit.
String utdocSuggestedBaseName(RichDocument document) {
  final cleaned = document.title
      .replaceAll(RegExp(r'[\\/:*?"<>|]'), '-')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  return cleaned.isEmpty ? 'dokument' : cleaned;
}

/// Normalisiert eine Delta-Farbangabe (`#rrggbb`, `rrggbb`,
/// `#aarrggbb`, `rgb(r, g, b)`) auf sechs Hex-Zeichen ohne `#`.
/// Gibt `null` zurück, wenn die Angabe nicht lesbar ist — die Exporte
/// lassen die Farbe dann weg statt eine falsche zu erfinden.
String? normalizeHexColor(Object? value) {
  if (value is! String) return null;
  var v = value.trim().toLowerCase();
  final rgb = RegExp(
    r'^rgb\(\s*(\d{1,3})\s*,\s*(\d{1,3})\s*,\s*(\d{1,3})\s*\)$',
  ).firstMatch(v);
  if (rgb != null) {
    String hex(int i) =>
        int.parse(rgb.group(i)!).toRadixString(16).padLeft(2, '0');
    return '${hex(1)}${hex(2)}${hex(3)}';
  }
  if (v.startsWith('#')) v = v.substring(1);
  if (v.length == 8) v = v.substring(2); // Alpha-Kanal abtrennen.
  if (RegExp(r'^[0-9a-f]{6}$').hasMatch(v)) return v;
  return null;
}

/// Schriftgröße eines `size`-Attributs in Punkt. Die benannten Stufen
/// des Editors werden fest zugeordnet, Zahlenwerte (als String oder
/// Zahl) direkt als Punkt gelesen. Ohne Angabe gilt [fallback].
double utdocFontSizePoints(Object? value, {double fallback = 11}) {
  if (value is num) return value.toDouble();
  if (value is String) {
    switch (value) {
      case 'small':
        return 9;
      case 'large':
        return 13.5;
      case 'huge':
        return 16;
      default:
        final parsed = double.tryParse(value.replaceAll('px', ''));
        if (parsed != null && parsed > 0) return parsed;
    }
  }
  return fallback;
}

/// Überschriften-Ebene eines Textblocks (1–3) oder `null`.
int? utdocHeaderLevel(TextBlock block) {
  final header = block.blockAttributes['header'];
  if (header is num && header >= 1 && header <= 3) return header.toInt();
  return null;
}

/// Listen-Art eines Textblocks: 'bullet' | 'ordered' | 'checked' |
/// 'unchecked' oder `null`, wenn der Block keine Liste ist.
String? utdocListKind(TextBlock block) {
  final list = block.blockAttributes['list'];
  if (list is String &&
      const {'bullet', 'ordered', 'checked', 'unchecked'}.contains(list)) {
    return list;
  }
  return null;
}

/// Einrückungs-Stufe eines Textblocks (0 = keine).
int utdocIndentLevel(TextBlock block) {
  final indent = block.blockAttributes['indent'];
  if (indent is num && indent > 0) return indent.toInt();
  return 0;
}
