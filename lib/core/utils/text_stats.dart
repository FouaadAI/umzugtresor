/// Text-Kennzahlen für lange Freitexte (v1.8.1, Spezifikation §10.18).
///
/// Hintergrund: Lange eingefügte Texte wirkten in Eingabefeldern und
/// Element-Listen abgeschnitten, obwohl sie vollständig gespeichert
/// und exportiert wurden (reine Anzeige-Illusion, kein Datenverlust).
/// Diese Helfer liefern die Kennzahlen, mit denen die UI an jeder
/// langen Textfläche ehrlich zeigt, wie viel Text wirklich da ist:
/// Zeichen, Wörter, Zeilen — und eine als Schätzung gekennzeichnete
/// Seitenzahl. Reines Dart, ohne Flutter-Abhängigkeit.
library;

/// Anzahl der Zeichen (Unicode-Codepoints; ein „ß" oder ein Emoji
/// zählt als ein Zeichen).
int countCharacters(String text) => text.runes.length;

/// Anzahl der Wörter: durch Whitespace getrennte, nicht-leere
/// Abschnitte. Leerzeichen, Tabs und Zeilenumbrüche trennen gleich.
int countWords(String text) {
  var count = 0;
  var inWord = false;
  for (final rune in text.runes) {
    final isSpace = rune == 0x20 || rune == 0x09 || rune == 0x0A ||
        rune == 0x0D || rune == 0x0B || rune == 0x0C;
    if (isSpace) {
      inWord = false;
    } else if (!inWord) {
      inWord = true;
      count++;
    }
  }
  return count;
}

/// Anzahl der Zeilen (Umbruch-getrennt). Leerer Text hat 0 Zeilen.
int countLines(String text) {
  if (text.isEmpty) return 0;
  return '\n'.allMatches(text).length + 1;
}

/// Deutsche Tausender-Gruppierung mit Punkt (1.234.567), ohne
/// intl-Abhängigkeit.
String formatCountDe(int value) {
  final digits = value.abs().toString();
  final buffer = StringBuffer(value < 0 ? '-' : '');
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}

/// Kompakte Kennzahlen-Zeile, z. B. „1.234 Zeichen · 210 Wörter ·
/// 12 Zeilen". Leerer Text ergibt „0 Zeichen".
String formatTextStats(String text) {
  final chars = countCharacters(text);
  if (chars == 0) return '0 Zeichen';
  final words = countWords(text);
  final lines = countLines(text);
  final parts = <String>[
    '${formatCountDe(chars)} Zeichen',
    '${formatCountDe(words)} ${words == 1 ? 'Wort' : 'Wörter'}',
    '${formatCountDe(lines)} ${lines == 1 ? 'Zeile' : 'Zeilen'}',
  ];
  return parts.join(' · ');
}

/// Geschätzte Seitenzahl für bereits umbrochenen Text: Wie viele
/// volle Seiten à [linesPerPage] Zeilen füllt ein Text mit
/// [wrappedLines] umbrochenen Zeilen? Reine Verhältnis-Schätzung —
/// die UI kennzeichnet sie mit „ca.". 0 Zeilen ergeben 0 Seiten.
int estimatePageCount({required int wrappedLines, required int linesPerPage}) {
  if (wrappedLines <= 0) return 0;
  if (linesPerPage <= 0) return wrappedLines;
  return (wrappedLines / linesPerPage).ceil();
}
