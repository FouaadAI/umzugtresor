/// CSV-Export im deutschen Excel-Format (Spezifikation §8.4):
/// UTF-8 mit BOM, Semikolon als Trenner, RFC-4180-Quoting.
library;

import 'dart:convert';

/// Escaped ein einzelnes CSV-Feld: Felder mit Semikolon, Anführungszeichen
/// oder Zeilenumbruch werden in Anführungszeichen gesetzt, enthaltene
/// Anführungszeichen verdoppelt.
String escapeCsvField(String value) {
  if (value.contains(';') ||
      value.contains('"') ||
      value.contains('\n') ||
      value.contains('\r')) {
    return '"${value.replaceAll('"', '""')}"';
  }
  return value;
}

/// Baut ein vollständiges CSV-Dokument (mit BOM und CRLF-Zeilenenden).
String buildCsv(List<List<String>> rows) {
  final buffer = StringBuffer('\uFEFF');
  for (final row in rows) {
    buffer.write(row.map(escapeCsvField).join(';'));
    buffer.write('\r\n');
  }
  return buffer.toString();
}

/// Kodiert ein CSV-Dokument als UTF-8-Bytes (inkl. BOM aus [buildCsv]).
List<int> buildCsvBytes(List<List<String>> rows) => utf8.encode(buildCsv(rows));
