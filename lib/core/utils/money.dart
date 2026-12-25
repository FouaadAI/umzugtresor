/// Geldbeträge werden intern immer als Integer-Cent geführt, nie als double
/// (Spezifikation §4.5). Anzeige und Eingabe folgen dem deutschen Format.
library;

/// Formatiert Cent als deutschen Betrag ohne Währungszeichen, z. B. 123456 -> "1.234,56".
String formatCentsDe(int cents) {
  final negative = cents < 0;
  final absCents = cents.abs();
  final euros = absCents ~/ 100;
  final rest = absCents % 100;
  final euroStr = euros.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < euroStr.length; i++) {
    if (i > 0 && (euroStr.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(euroStr[i]);
  }
  final sign = negative ? '-' : '';
  return '$sign$buffer,${rest.toString().padLeft(2, '0')}';
}

/// Formatiert Cent als deutschen Betrag mit Euro-Zeichen, z. B. "1.234,56 €".
String formatCentsDeWithCurrency(int cents) => '${formatCentsDe(cents)} €';

/// Parst eine deutsche Betragseingabe in Cent.
/// Akzeptiert "1.234,56", "1234,56", "1234.56", "42", "-12,30", optional "€".
/// Gibt null zurück, wenn die Eingabe kein gültiger Betrag ist.
int? parseGermanAmountToCents(String input) {
  var s = input.trim().replaceAll('€', '').trim();
  if (s.isEmpty) return null;
  var negative = false;
  if (s.startsWith('-')) {
    negative = true;
    s = s.substring(1).trim();
  } else if (s.startsWith('+')) {
    s = s.substring(1).trim();
  }
  if (s.isEmpty) return null;
  // Tausenderpunkte entfernen, wenn ein Komma als Dezimaltrenner vorliegt,
  // oder wenn Punkte in Dreiergruppen stehen.
  String normalized;
  if (s.contains(',')) {
    normalized = s.replaceAll('.', '').replaceAll(',', '.');
  } else if (RegExp(r'^\d{1,3}(\.\d{3})+$').hasMatch(s)) {
    normalized = s.replaceAll('.', '');
  } else {
    normalized = s;
  }
  final value = double.tryParse(normalized);
  if (value == null || value.isNaN || value.isInfinite) return null;
  final cents = (value * 100).round();
  return negative ? -cents : cents;
}
