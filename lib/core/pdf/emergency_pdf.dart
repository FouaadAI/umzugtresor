/// Notfallkarte als druckbares PDF (Spezifikation §10.3): eine Seite,
/// große Schrift, nur ausgefüllte Felder, Warnhinweis zu sensiblen Daten.
library;

import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'pdf_common.dart';
import 'pdf_fonts.dart';

class EmergencyCardData {
  const EmergencyCardData({
    required this.fullName,
    this.bloodType = '',
    this.allergies = '',
    this.medications = '',
    this.emergencyContact1 = '',
    this.emergencyContact2 = '',
    this.healthInsurance = '',
    this.policyNumber = '',
    this.notes = '',
  });
  final String fullName;
  final String bloodType;
  final String allergies;
  final String medications;
  final String emergencyContact1;
  final String emergencyContact2;
  final String healthInsurance;
  final String policyNumber;
  final String notes;

  bool get isEmpty =>
      fullName.isEmpty &&
      bloodType.isEmpty &&
      allergies.isEmpty &&
      medications.isEmpty &&
      emergencyContact1.isEmpty &&
      emergencyContact2.isEmpty &&
      healthInsurance.isEmpty &&
      policyNumber.isEmpty &&
      notes.isEmpty;
}

/// Reduzierte Notfallkarte „Nur Notkontakte" (Paket 3): enthält
/// AUSSCHLIESSLICH den Namen und die hinterlegten Notkontakte
/// (emergencyContact1/2) — keine Blutgruppe, keine Medikamente,
/// keine Allergien, keine Versicherungsdaten. Gedacht zum Teilen mit
/// Personen, die nur wissen müssen, wen sie im Notfall anrufen.
Future<Uint8List> buildEmergencyContactsPdf(EmergencyCardData data) async {
  final fonts = await PdfFonts.load();
  final doc = pw.Document(
    theme: fonts.theme,
    title: 'Notfallkarte — Nur Notkontakte — UmzugTresor',
    author: 'UmzugTresor',
    creator: 'UmzugTresor (lokal)',
  );
  doc.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(40),
      build: (context) {
        final rows = <pw.Widget>[];
        void addRow(String label, String value) {
          if (value.trim().isEmpty) return;
          rows.add(pw.Padding(
            padding: const pw.EdgeInsets.symmetric(vertical: 5),
            child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.SizedBox(
                  width: 170,
                  child: pw.Text(label,
                      style: pw.TextStyle(
                          fontSize: 12, fontWeight: pw.FontWeight.bold)),
                ),
                pw.Expanded(
                    child: pw.Text(value,
                        style: const pw.TextStyle(fontSize: 12))),
              ],
            ),
          ));
          rows.add(pw.Divider(color: PdfColors.grey300, height: 1));
        }

        // Bewusst nur diese drei Angaben — nichts sonst aus der
        // vollständigen Notfallkarte.
        addRow('Name', data.fullName);
        addRow('Notfallkontakt 1', data.emergencyContact1);
        addRow('Notfallkontakt 2', data.emergencyContact2);

        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('NOTFALLKARTE',
                style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.red800)),
            pw.SizedBox(height: 4),
            pw.Text('Nur Notkontakte — reduzierte Karte zum Teilen',
                style: pw.TextStyle(
                    fontSize: 13, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 4),
            pw.Text('Erstellt mit UmzugTresor am ${formatDateDe(DateTime.now())}',
                style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700)),
            pw.SizedBox(height: 16),
            if (rows.isEmpty)
              pw.Text('Keine Angaben hinterlegt.',
                  style: const pw.TextStyle(fontSize: 12))
            else
              ...rows,
            pw.SizedBox(height: 20),
            pw.Container(
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey500, width: 0.7),
              ),
              child: pw.Text(
                'Nur Notkontakte — reduzierte Karte zum Teilen. Diese '
                'Karte enthält bewusst keine Gesundheits- oder '
                'Versicherungsdaten.',
                style: const pw.TextStyle(fontSize: 10),
              ),
            ),
          ],
        );
      },
    ),
  );
  return doc.save();
}

Future<Uint8List> buildEmergencyCardPdf(EmergencyCardData data) async {
  final fonts = await PdfFonts.load();
  final doc = pw.Document(
    theme: fonts.theme,
    title: 'Notfallkarte — UmzugTresor',
    author: 'UmzugTresor',
    creator: 'UmzugTresor (lokal)',
  );
  doc.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(40),
      build: (context) {
        final rows = <pw.Widget>[];
        void addRow(String label, String value) {
          if (value.trim().isEmpty) return;
          rows.add(pw.Padding(
            padding: const pw.EdgeInsets.symmetric(vertical: 5),
            child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.SizedBox(
                  width: 170,
                  child: pw.Text(label,
                      style: pw.TextStyle(
                          fontSize: 12, fontWeight: pw.FontWeight.bold)),
                ),
                pw.Expanded(
                    child: pw.Text(value,
                        style: const pw.TextStyle(fontSize: 12))),
              ],
            ),
          ));
          rows.add(pw.Divider(color: PdfColors.grey300, height: 1));
        }

        addRow('Name', data.fullName);
        addRow('Blutgruppe', data.bloodType);
        addRow('Allergien / Unverträglichkeiten', data.allergies);
        addRow('Medikamente', data.medications);
        addRow('Notfallkontakt 1', data.emergencyContact1);
        addRow('Notfallkontakt 2', data.emergencyContact2);
        addRow('Krankenversicherung', data.healthInsurance);
        addRow('Versichertennummer', data.policyNumber);
        addRow('Hinweise', data.notes);

        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('NOTFALLKARTE',
                style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.red800)),
            pw.SizedBox(height: 4),
            pw.Text('Erstellt mit UmzugTresor am ${formatDateDe(DateTime.now())}',
                style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700)),
            pw.SizedBox(height: 16),
            if (rows.isEmpty)
              pw.Text('Keine Angaben hinterlegt.',
                  style: const pw.TextStyle(fontSize: 12))
            else
              ...rows,
            pw.SizedBox(height: 20),
            pw.Container(
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.red300, width: 0.7),
              ),
              child: pw.Text(
                'Diese Karte enthält sensible Gesundheitsdaten. Nur bewusst '
                'und an vertrauenswürdige Personen weitergeben.',
                style: const pw.TextStyle(fontSize: 10),
              ),
            ),
          ],
        );
      },
    ),
  );
  return doc.save();
}
