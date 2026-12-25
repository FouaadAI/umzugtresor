/// Gemeinsame Bausteine aller PDFs (Spezifikation §10): A4, Fußzeile mit
/// App-Name und "Seite X von Y", Erstellungsdatum.
library;

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Rechtshinweis für das Übergabeprotokoll (Wortlaut aus Spezifikation §18.3
/// und Aufgabenbrief — keine falschen Rechtsversprechen).
const String legalDisclaimerHandover =
    'Lokale Geräteuhr — nicht fälschungssicher; keine qualifizierte '
    'elektronische Signatur nach eIDAS; keine Rechtsberatung';

/// Ausführlicher Rechtshinweis-Block für die letzte Protokollseite.
const String legalDisclaimerLong =
    'Dieses Protokoll wurde lokal auf dem Gerät erstellt. Zeitangaben '
    'stammen von der Geräteuhr und sind nicht fälschungssicher. Die '
    'Unterschriften sind einfache elektronische Signaturen und keine '
    'qualifizierte elektronische Signatur nach eIDAS. Die Hashkette macht '
    'nachträgliche Änderungen erkennbar, verhindert sie aber nicht. '
    'Diese App bietet keine Rechtsberatung.';

/// Standard-Fußzeile für MultiPage-Dokumente.
pw.Widget pdfFooter(pw.Context context) {
  return pw.Container(
    alignment: pw.Alignment.centerRight,
    margin: const pw.EdgeInsets.only(top: 12),
    child: pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text('UmzugTresor — lokal erstellt, ohne Server',
            style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600)),
        pw.Text('Seite ${context.pageNumber} von ${context.pagesCount}',
            style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600)),
      ],
    ),
  );
}

/// Überschrift eines PDF-Abschnitts.
pw.Widget sectionTitle(String text) {
  return pw.Padding(
    padding: const pw.EdgeInsets.only(top: 14, bottom: 6),
    child: pw.Text(
      text,
      style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
    ),
  );
}

/// Tabellen-Kopfzelle.
pw.Widget headerCell(String text) {
  return pw.Padding(
    padding: const pw.EdgeInsets.all(4),
    child: pw.Text(
      text,
      style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
    ),
  );
}

/// Tabellen-Zelle.
pw.Widget bodyCell(String text) {
  return pw.Padding(
    padding: const pw.EdgeInsets.all(4),
    child: pw.Text(text, style: const pw.TextStyle(fontSize: 9)),
  );
}

/// Datumsformat TT.MM.JJJJ aus einem DateTime (ohne intl, damit die
/// PDF-Erzeugung auch im Isolate ohne Locale-Daten funktioniert).
String formatDateDe(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';

/// Datums-/Zeitformat TT.MM.JJJJ, HH:MM Uhr.
String formatDateTimeDe(DateTime d) =>
    '${formatDateDe(d)}, ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')} Uhr';
