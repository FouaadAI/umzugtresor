/// Vergleichsbericht Einzug vs. Auszug mit Kautionsabrechnung
/// (Spezifikation §10.1, Paket D2): Gegenüberstellung je Raum,
/// Differenzliste der Mängel und Abrechnungstabelle. Gleicher PDF-Stack
/// wie das Übergabeprotokoll (§10.1).
library;

import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../features/handover/domain/handover_comparison.dart';
import '../utils/money.dart';
import 'pdf_common.dart';
import 'pdf_fonts.dart';

/// Alle Angaben für den Vergleichsbericht.
class ComparisonPdfData {
  const ComparisonPdfData({
    required this.propertyAddress,
    required this.tenantName,
    required this.landlordName,
    required this.moveInDate,
    required this.moveOutDate,
    required this.comparison,
    required this.createdAt,
  });

  final String propertyAddress;
  final String tenantName;
  final String landlordName;
  final DateTime moveInDate;
  final DateTime moveOutDate;
  final HandoverComparison comparison;
  final DateTime createdAt;
}

/// Erzeugt den Vergleichsbericht als PDF-Bytes.
Future<Uint8List> buildComparisonPdf(ComparisonPdfData data) async {
  final fonts = await PdfFonts.load();
  final doc = pw.Document(
    theme: fonts.theme,
    title: 'Vergleich Einzug/Auszug — ${data.propertyAddress}',
    author: 'UmzugTresor',
    creator: 'UmzugTresor (lokal)',
  );
  final comparison = data.comparison;
  final settlement = comparison.settlement;

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(36),
      footer: pdfFooter,
      build: (context) => [
        pw.Text(
          'Vergleich Einzug / Auszug mit Kautionsabrechnung',
          style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 10),
        pw.Table(
          columnWidths: const {
            0: pw.FixedColumnWidth(130),
            1: pw.FlexColumnWidth(),
          },
          children: [
            _infoRow('Adresse', data.propertyAddress),
            _infoRow('Mieter/in', data.tenantName),
            _infoRow('Vermieter/in', data.landlordName),
            _infoRow('Einzug', formatDateDe(data.moveInDate)),
            _infoRow('Auszug', formatDateDe(data.moveOutDate)),
            _infoRow('Erstellt am', formatDateTimeDe(data.createdAt)),
          ],
        ),
        sectionTitle('Gegenüberstellung je Raum'),
        if (comparison.rooms.isEmpty)
          pw.Text('keine Einträge', style: const pw.TextStyle(fontSize: 10))
        else
          pw.Table(
            border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
            columnWidths: const {
              0: pw.FlexColumnWidth(2),
              1: pw.FlexColumnWidth(2),
              2: pw.FlexColumnWidth(2),
              3: pw.FlexColumnWidth(1),
              4: pw.FlexColumnWidth(1),
              5: pw.FlexColumnWidth(1),
            },
            children: [
              pw.TableRow(
                decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                children: [
                  headerCell('Raum'),
                  headerCell('Zustand Einzug'),
                  headerCell('Zustand Auszug'),
                  headerCell('Neu'),
                  headerCell('Behoben'),
                  headerCell('Unverändert'),
                ],
              ),
              for (final room in comparison.rooms)
                pw.TableRow(
                  children: [
                    bodyCell(room.name),
                    bodyCell(roomConditionLabel(room.moveInCondition)),
                    bodyCell(roomConditionLabel(room.moveOutCondition)),
                    bodyCell('${room.newDefects.length}'),
                    bodyCell('${room.resolvedDefects.length}'),
                    bodyCell('${room.unchangedDefects.length}'),
                  ],
                ),
            ],
          ),
        sectionTitle('Differenzliste der Mängel'),
        if (comparison.rooms.every((r) => r.defects.isEmpty))
          pw.Text(
            'Keine Mängel in beiden Protokollen erfasst.',
            style: const pw.TextStyle(fontSize: 10),
          )
        else
          for (final room in comparison.rooms)
            if (room.defects.isNotEmpty) ...[
              pw.Padding(
                padding: const pw.EdgeInsets.only(top: 6, bottom: 2),
                child: pw.Text(
                  'Raum: ${room.name}',
                  style: pw.TextStyle(
                    fontSize: 10,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.Table(
                border: pw.TableBorder.all(
                  color: PdfColors.grey400,
                  width: 0.5,
                ),
                columnWidths: const {
                  0: pw.FlexColumnWidth(3),
                  1: pw.FlexColumnWidth(2),
                  2: pw.FlexColumnWidth(1),
                },
                children: [
                  for (final defect in room.defects)
                    pw.TableRow(
                      children: [
                        bodyCell(defect.title),
                        bodyCell(defectStatusLabel(defect.status)),
                        bodyCell(
                          defect.status == 'new'
                              ? (defect.repairCostCents != null
                                    ? formatCentsDeWithCurrency(
                                        defect.repairCostCents!,
                                      )
                                    : 'nicht beziffert')
                              : '—',
                        ),
                      ],
                    ),
                ],
              ),
            ],
        sectionTitle('Kautionsabrechnung'),
        pw.Table(
          border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
          columnWidths: const {
            0: pw.FlexColumnWidth(3),
            1: pw.FlexColumnWidth(1),
          },
          children: [
            pw.TableRow(
              children: [
                bodyCell('Hinterlegte Kaution (laut Kaution & Miete)'),
                bodyCell(formatCentsDeWithCurrency(settlement.depositCents)),
              ],
            ),
            pw.TableRow(
              children: [
                bodyCell(
                  'Reparaturkosten neuer Mängel (${settlement.newDefectCount} '
                  'Mängel, davon ${settlement.unpricedNewDefects} nicht '
                  'beziffert)',
                ),
                bodyCell(
                  formatCentsDeWithCurrency(settlement.totalRepairCents),
                ),
              ],
            ),
            pw.TableRow(
              decoration: const pw.BoxDecoration(color: PdfColors.grey200),
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.all(4),
                  child: pw.Text(
                    settlement.isShortfall
                        ? 'Nachforderung (Kosten übersteigen die Kaution)'
                        : 'Restbetrag zugunsten des Mieters / der Mieterin',
                    style: pw.TextStyle(
                      fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(4),
                  child: pw.Text(
                    formatCentsDeWithCurrency(settlement.remainingCents),
                    style: pw.TextStyle(
                      fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        if (settlement.unpricedNewDefects > 0)
          pw.Padding(
            padding: const pw.EdgeInsets.only(top: 6),
            child: pw.Text(
              'Hinweis: ${settlement.unpricedNewDefects} neue Mängel sind '
              'nicht beziffert und in der Summe nicht enthalten.',
              style: const pw.TextStyle(fontSize: 9, color: PdfColors.red800),
            ),
          ),
        pw.SizedBox(height: 12),
        pw.Text(
          'Diese Abrechnung ist eine rechnerische Gegenüberstellung der in '
          'der App erfassten Angaben und keine Rechtsberatung.',
          style: const pw.TextStyle(fontSize: 9),
        ),
      ],
    ),
  );
  return doc.save();
}

pw.TableRow _infoRow(String label, String value) {
  return pw.TableRow(
    children: [
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(vertical: 2),
        child: pw.Text(
          label,
          style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
        ),
      ),
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(vertical: 2),
        child: pw.Text(value, style: const pw.TextStyle(fontSize: 10)),
      ),
    ],
  );
}
