/// Wohnungsgeberbestätigung (Spezifikation §10.9, Paket D7): einseitiges
/// PDF aus den Daten der Einzugs-Übergabe — Wohnungsgeber, Mieter,
/// Adresse und Einzugsdatum, vor dem Export editierbar. Gleicher
/// PDF-Stack wie das Übergabeprotokoll (§10.1).
library;

import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'pdf_common.dart';
import 'pdf_fonts.dart';

/// Die vier Angaben der Wohnungsgeberbestätigung.
class LandlordConfirmationData {
  const LandlordConfirmationData({
    required this.landlordName,
    required this.tenantName,
    required this.propertyAddress,
    required this.moveInDate,
  });

  /// Name des Wohnungsgebers / Vermieters.
  final String landlordName;

  /// Name des Mieters / der Mieterin (einziehende Person).
  final String tenantName;

  /// Adresse der Wohnung.
  final String propertyAddress;

  /// Datum des Einzugs.
  final DateTime moveInDate;
}

/// Erzeugt die Wohnungsgeberbestätigung als einseitiges PDF.
Future<Uint8List> buildLandlordConfirmationPdf(
  LandlordConfirmationData data,
) async {
  final fonts = await PdfFonts.load();
  final doc = pw.Document(
    theme: fonts.theme,
    title: 'Wohnungsgeberbestätigung — ${data.tenantName}',
    author: 'UmzugTresor',
    creator: 'UmzugTresor (lokal)',
  );
  doc.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(48),
      build: (context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Wohnungsgeberbestätigung',
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          pw.Text(
            'Bestätigung des Wohnungsgebers über den Einzug '
            '(§ 19 Bundesmeldegesetz)',
            style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
          ),
          pw.SizedBox(height: 28),
          pw.Text(
            'Ich bestätige als Wohnungsgeber, dass die nachfolgend genannte '
            'Person in die unten genannte Wohnung eingezogen ist:',
            style: const pw.TextStyle(fontSize: 11),
          ),
          pw.SizedBox(height: 20),
          pw.Table(
            columnWidths: const {
              0: pw.FixedColumnWidth(170),
              1: pw.FlexColumnWidth(),
            },
            children: [
              _row('Einziehende Person (Mieter/in)', data.tenantName),
              _row('Anschrift der Wohnung', data.propertyAddress),
              _row('Datum des Einzugs', formatDateDe(data.moveInDate)),
              _row('Wohnungsgeber / Vermieter/in', data.landlordName),
            ],
          ),
          pw.Spacer(),
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'Ort, Datum',
                      style: const pw.TextStyle(
                        fontSize: 9,
                        color: PdfColors.grey700,
                      ),
                    ),
                    pw.SizedBox(height: 34),
                    pw.Container(
                      decoration: const pw.BoxDecoration(
                        border: pw.Border(
                          top: pw.BorderSide(
                            color: PdfColors.grey600,
                            width: 0.6,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(width: 36),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'Unterschrift Wohnungsgeber (${data.landlordName})',
                      style: const pw.TextStyle(
                        fontSize: 9,
                        color: PdfColors.grey700,
                      ),
                    ),
                    pw.SizedBox(height: 34),
                    pw.Container(
                      decoration: const pw.BoxDecoration(
                        border: pw.Border(
                          top: pw.BorderSide(
                            color: PdfColors.grey600,
                            width: 0.6,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 24),
          pw.Text(
            'Erstellt mit UmzugTresor (lokal, ohne Server) am '
            '${formatDateDe(DateTime.now())}. Diese Bestätigung ist eine '
            'Formulierungshilfe und keine Rechtsberatung.',
            style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
          ),
        ],
      ),
    ),
  );
  return doc.save();
}

pw.TableRow _row(String label, String value) {
  return pw.TableRow(
    children: [
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(vertical: 5),
        child: pw.Text(
          label,
          style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
        ),
      ),
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(vertical: 5),
        child: pw.Text(value, style: const pw.TextStyle(fontSize: 11)),
      ),
    ],
  );
}
