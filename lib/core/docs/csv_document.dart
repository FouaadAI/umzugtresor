/// CSV-Dokumente (Spezifikation §10.8, Dokument- & Tabellen-System):
/// Parsen und Schreiben von CSV unter Erhalt von Trenner, Kodierung,
/// BOM und Zeilenende — reines Dart, ohne Flutter/IO, damit die Logik
/// im Harness unit-testbar ist. Die Kodierung übernimmt [TextCodec],
/// das Parsen folgt RFC 4180 (Quote-Felder, `""`-Escape, eingebettete
/// Zeilenumbrüche in Quotes).
///
/// Formel-Neutralisierung (OWASP CSV Injection): Beim Schreiben
/// erhalten Zellen, die eine Tabellenkalkulation als Formel lesen
/// könnte, ein führendes `'` — ausgenommen echte negative Zahlen.
/// Round-Trip-Eigenschaft: Für Tabellen ohne Formel-Zellen gilt
/// `parseCsvBytes(serializeCsvBytes(t)).rows == t.rows`; Formel-
/// Zellen tragen nach dem Schreiben dokumentiert das `'`-Präfix.
library;

import 'text_codec.dart';

/// Fehler beim Parsen eines CSV-Dokuments.
class CsvException implements Exception {
  CsvException(this.message, {this.messageKey, this.messageArgs = const {}});
  final String message;

  /// Optionaler l10n-Meldungsschlüssel (§10.20).
  final String? messageKey;
  final Map<String, Object> messageArgs;
  @override
  String toString() => 'CsvException: $message';
}

/// Eine geparste CSV-Tabelle samt den Formatangaben der Quelle, damit
/// sie im selben Format wieder geschrieben werden kann.
class CsvTable {
  CsvTable({
    required this.rows,
    required this.delimiter,
    required this.encoding,
    required this.hadBom,
    required this.lineEnding,
  });

  /// Zeilen der Tabelle; Zeilen dürfen unterschiedlich lang sein.
  List<List<String>> rows;

  /// Erkanntes Trennzeichen: ',', ';', '\t' oder '|'.
  final String delimiter;

  /// Kodierung der Ausgangs-Bytes.
  final TextEncoding encoding;

  /// Ob die Ausgangs-Bytes mit einer Byte Order Mark begannen.
  final bool hadBom;

  /// Erkanntes Zeilenende: '\n' oder '\r\n'.
  final String lineEnding;

  /// Spaltenzahl der längsten Zeile (0 bei leerer Tabelle).
  int get columnCount {
    var max = 0;
    for (final row in rows) {
      if (row.length > max) max = row.length;
    }
    return max;
  }
}

/// Kandidaten für die Trenner-Erkennung, in Prüfreihenfolge.
const List<String> _delimiterCandidates = [',', ';', '\t', '|'];

/// Zahl-Regex für die Formel-Ausnahme: reine Zahl mit optionalem
/// Dezimalteil (Punkt oder Komma), z. B. `5`, `3.14`, `3,14`.
final RegExp _plainNumber = RegExp(r'^\d+([.,]\d+)?$');

/// Parst CSV-[bytes]: dekodiert den Text über [TextCodec.decode],
/// erkennt das Trennzeichen und parst den Text nach RFC 4180.
CsvTable parseCsvBytes(List<int> bytes) {
  final decoded = TextCodec.decode(bytes);
  final delimiter = detectCsvDelimiter(decoded.text);
  return CsvTable(
    rows: parseCsvText(decoded.text, delimiter),
    delimiter: delimiter,
    encoding: decoded.encoding,
    hadBom: decoded.hadBom,
    lineEnding: decoded.lineEnding,
  );
}

/// Zählt die Felder einer einzelnen Zeile quote-aware (ohne
/// Mehrzeilen-Quotes — für die Trenner-Erkennung genügt die
/// zeilenweise Betrachtung).
int _countFieldsInLine(String line, String delimiter) {
  var fields = 1;
  var inQuotes = false;
  var i = 0;
  while (i < line.length) {
    final c = line[i];
    if (inQuotes) {
      if (c == '"') {
        if (i + 1 < line.length && line[i + 1] == '"') {
          i += 2;
          continue;
        }
        inQuotes = false;
      }
      i++;
      continue;
    }
    if (c == '"') {
      inQuotes = true;
    } else if (c == delimiter) {
      fields++;
    }
    i++;
  }
  return fields;
}

/// Score eines Trenners über den gegebenen Zeilen: (Modus > 1
/// bevorzugt, Anzahl der Zeilen mit der Modus-Spaltenzahl,
/// Modus-Spaltenzahl). Die >1-Bevorzugung steht vorn, weil die
/// Ein-Spalten-Deutung sonst bei uneinheitlichen Zeilen (z. B. aus
/// eingebetteten Umbrüchen in Quote-Feldern) trivial gewänne und die
/// Round-Trip-Eigenschaft des Formats bräche.
(int, int, int) _delimiterScore(List<String> lines, String delimiter) {
  final frequencies = <int, int>{};
  for (final line in lines) {
    final count = _countFieldsInLine(line, delimiter);
    frequencies[count] = (frequencies[count] ?? 0) + 1;
  }
  var mode = 0;
  var modeFrequency = -1;
  frequencies.forEach((count, frequency) {
    if (frequency > modeFrequency ||
        (frequency == modeFrequency && count > mode)) {
      mode = count;
      modeFrequency = frequency;
    }
  });
  return (mode > 1 ? 1 : 0, modeFrequency, mode);
}

/// Vergleicht zwei Trenner-Scores lexikografisch.
int _compareScore((int, int, int) a, (int, int, int) b) {
  if (a.$1 != b.$1) return a.$1.compareTo(b.$1);
  if (a.$2 != b.$2) return a.$2.compareTo(b.$2);
  return a.$3.compareTo(b.$3);
}

/// Erkennt das Trennzeichen eines CSV-Texts.
///
/// Für jeden Kandidaten (Reihenfolge ',', ';', '\t', '|') werden die
/// ersten höchstens 25 nichtleeren Zeilen quote-aware geteilt und ein
/// Score aus Übereinstimmung mit der Modus-Spaltenzahl gebildet. Bei
/// Gleichstand gewinnt die frühere Kandidaten-Reihenfolge — außer
/// Semikolon gegen Komma: Dort gewinnt das Semikolon (deutsches
/// Excel-Format, Konsistenz mit dem CSV-Export). Findet kein Kandidat
/// mehr als eine Spalte, ist ',' der Rückfall.
String detectCsvDelimiter(String text) {
  final lines = <String>[];
  for (final rawLine in text.split('\n')) {
    final line = rawLine.endsWith('\r')
        ? rawLine.substring(0, rawLine.length - 1)
        : rawLine;
    if (line.trim().isEmpty) continue;
    lines.add(line);
    if (lines.length >= 25) break;
  }
  if (lines.isEmpty) return ',';
  String? bestDelimiter;
  (int, int, int)? bestScore;
  var bestMode = 0;
  for (final candidate in _delimiterCandidates) {
    final score = _delimiterScore(lines, candidate);
    if (bestScore == null || _compareScore(score, bestScore) > 0) {
      bestDelimiter = candidate;
      bestScore = score;
      bestMode = score.$3;
    } else if (_compareScore(score, bestScore) == 0 &&
        candidate == ';' &&
        bestDelimiter == ',') {
      // Exakter Gleichstand: Semikolon schlägt Komma.
      bestDelimiter = candidate;
      bestMode = score.$3;
    }
  }
  if (bestDelimiter == null || bestMode <= 1) return ',';
  return bestDelimiter;
}

/// Parst CSV-Text nach RFC 4180: Quote-Felder mit `""`-Escape und
/// eingebetteten Zeilenumbrüchen, CRLF/LF/einsames CR als Zeilenende.
///
/// Leere Eingabe ergibt null Zeilen. Ein abschließender Zeilenumbruch
/// erzeugt keine Extra-Zeile; komplett leere Zeilen in der Mitte
/// bleiben als Zeile mit einem leeren Feld erhalten. Ein nicht
/// geschlossenes Quote wirft eine [CsvException].
List<List<String>> parseCsvText(String text, String delimiter) {
  if (text.isEmpty) return [];
  final rows = <List<String>>[];
  var row = <String>[];
  final field = StringBuffer();
  var inQuotes = false;
  var fieldStarted = false;
  var rowPending = false;

  void endField() {
    row.add(field.toString());
    field.clear();
    fieldStarted = false;
  }

  void endRow() {
    endField();
    rows.add(row);
    row = <String>[];
    rowPending = false;
  }

  var i = 0;
  while (i < text.length) {
    final c = text[i];
    if (inQuotes) {
      if (c == '"') {
        if (i + 1 < text.length && text[i + 1] == '"') {
          field.write('"');
          i += 2;
          continue;
        }
        inQuotes = false;
        i++;
        continue;
      }
      field.write(c);
      i++;
      continue;
    }
    if (c == '"' && !fieldStarted && field.isEmpty) {
      inQuotes = true;
      fieldStarted = true;
      rowPending = true;
      i++;
    } else if (c == delimiter) {
      endField();
      rowPending = true;
      i++;
    } else if (c == '\r' || c == '\n') {
      endRow();
      if (c == '\r' && i + 1 < text.length && text[i + 1] == '\n') {
        i += 2;
      } else {
        i++;
      }
    } else {
      field.write(c);
      fieldStarted = true;
      rowPending = true;
      i++;
    }
  }
  if (inQuotes) {
    throw CsvException(
      'Das CSV-Dokument enthält ein nicht geschlossenes Anführungszeichen.',
      messageKey: 'errCsvUnclosedQuote',
    );
  }
  if (rowPending || row.isNotEmpty) {
    endRow();
  }
  return rows;
}

/// Ob eine Zelle von einer Tabellenkalkulation als Formel gelesen
/// werden könnte (OWASP CSV Injection): Sie beginnt — nach führenden
/// Leerzeichen/Tabs — mit einem von `=`, `+`, `-`, `@`, oder sie
/// beginnt mit Tab/CR gefolgt von einem dieser Zeichen. Ausnahme:
/// Negative Zahlen (`-5`, `-3,14`) sind keine Formeln; `+49 170 …`
/// (Telefonnummer, keine reine Zahl) ist dagegen eine Formel-Zelle.
bool isFormulaCell(String cell) {
  if (cell.isEmpty) return false;
  var start = 0;
  if ((cell[0] == '\t' || cell[0] == '\r') && cell.length >= 2) {
    start = 1;
  } else {
    while (start < cell.length && (cell[start] == ' ' || cell[start] == '\t')) {
      start++;
    }
  }
  if (start >= cell.length) return false;
  final first = cell[start];
  if (first != '=' && first != '+' && first != '-' && first != '@') {
    return false;
  }
  if (first == '-') {
    final rest = cell.substring(start + 1).trim();
    if (_plainNumber.hasMatch(rest)) return false;
  }
  return true;
}

/// Neutralisiert eine Formel-Zelle durch ein führendes `'`. Zellen,
/// die keine Formeln sind, bleiben unverändert.
String neutralizeFormulaCell(String cell) {
  if (!isFormulaCell(cell)) return cell;
  return "'$cell";
}

/// Quotet ein Feld für [delimiter] nach RFC 4180, wenn es das
/// Trennzeichen, ein Anführungszeichen oder einen Zeilenumbruch
/// enthält (wie `escapeCsvField` im CSV-Export, aber für das
/// jeweilige Trennzeichen der Tabelle).
String _escapeField(String value, String delimiter) {
  if (value.contains(delimiter) ||
      value.contains('"') ||
      value.contains('\n') ||
      value.contains('\r')) {
    return '"${value.replaceAll('"', '""')}"';
  }
  return value;
}

/// Schreibt [table] als CSV-Bytes: Formel-Zellen werden (sofern
/// [neutralizeFormulas] nicht abgeschaltet ist) neutralisiert, die
/// Felder für das Tabellen-Trennzeichen gequotet, Zeilenende,
/// Kodierung und BOM stammen aus der Tabelle (über [TextCodec.encode]).
List<int> serializeCsvBytes(CsvTable table, {bool neutralizeFormulas = true}) {
  final buffer = StringBuffer();
  for (final row in table.rows) {
    for (var c = 0; c < row.length; c++) {
      if (c > 0) buffer.write(table.delimiter);
      final cell = neutralizeFormulas
          ? neutralizeFormulaCell(row[c])
          : row[c];
      buffer.write(_escapeField(cell, table.delimiter));
    }
    // Zeilenende nach jeder Zeile (wie im CSV-Export): Der Parser
    // zählt den abschließenden Umbruch nicht als Extra-Zeile, und
    // eine einzelne Leerzeile bleibt so von einer leeren Tabelle
    // unterscheidbar.
    buffer.write('\n');
  }
  // Das Zeilenende trägt TextCodec.encode aus dem Gerüst bei: Der
  // Text wird hier mit '\n' gebaut, die Kodierung setzt ihn auf das
  // Zeilenende der Tabelle um — auch für Umbrüche in Quote-Feldern.
  final scaffold = DecodedText(
    text: '',
    encoding: table.encoding,
    hadBom: table.hadBom,
    lineEnding: table.lineEnding,
  );
  return TextCodec.encode(scaffold, buffer.toString());
}
