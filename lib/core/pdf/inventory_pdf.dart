/// Versicherungsinventar-PDF (Spezifikation §10.3): je Karton Gegenstände
/// mit Menge und Schätzwert, Summen je Karton und gesamt, mit ehrlichem
/// Hinweis, dass die Werte Schätzwerte des Nutzers sind.
library;

import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../utils/money.dart';
import 'pdf_common.dart';
import 'pdf_fonts.dart';

class InventoryItemData {
  const InventoryItemData({
    required this.name,
    required this.quantity,
    required this.estimatedValueCents,
  });
  final String name;
  final int quantity;
  final int? estimatedValueCents;

  int get lineTotalCents => (estimatedValueCents ?? 0) * quantity;
}

class InventoryBoxData {
  const InventoryBoxData({
    required this.boxNumber,
    required this.label,
    required this.targetRoom,
    required this.items,
  });
  final int boxNumber;
  final String label;
  final String targetRoom;
  final List<InventoryItemData> items;

  int get totalCents =>
      items.fold(0, (sum, item) => sum + item.lineTotalCents);
}

class InventoryData {
  const InventoryData({
    required this.moveTitle,
    required this.boxes,
    required this.createdAt,
  });
  final String moveTitle;
  final List<InventoryBoxData> boxes;
  final DateTime createdAt;

  int get grandTotalCents =>
      boxes.fold(0, (sum, box) => sum + box.totalCents);
}

Future<Uint8List> buildInventoryPdf(InventoryData data) async {
  final fonts = await PdfFonts.load();
  final doc = pw.Document(
    theme: fonts.theme,
    title: 'Inventar — ${data.moveTitle}',
    author: 'UmzugTresor',
    creator: 'UmzugTresor (lokal)',
  );
  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(36),
      footer: pdfFooter,
      build: (context) => [
        pw.Text('Inventar für Hausrat-/Umzugsversicherung',
            style: pw.TextStyle(fontSize: 17, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 4),
        pw.Text('Umzug: ${data.moveTitle} · Erstellt am ${formatDateDe(data.createdAt)}',
            style: const pw.TextStyle(fontSize: 10)),
        pw.Text(
          'Die Werte sind Schätzwerte des Nutzers und keine Bewertung durch '
          'die App oder einen Sachverständigen.',
          style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
        ),
        for (final box in data.boxes) ...[
          sectionTitle(
              'Karton ${box.boxNumber}${box.label.isNotEmpty ? ' — ${box.label}' : ''}'
              '${box.targetRoom.isNotEmpty ? ' (Ziel: ${box.targetRoom})' : ''}'),
          if (box.items.isEmpty)
            pw.Text('keine Einträge', style: const pw.TextStyle(fontSize: 10))
          else
            pw.Table(
              border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
              columnWidths: const {
                0: pw.FlexColumnWidth(4),
                1: pw.FlexColumnWidth(1),
                2: pw.FlexColumnWidth(2),
                3: pw.FlexColumnWidth(2),
              },
              children: [
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                  children: [
                    headerCell('Gegenstand'),
                    headerCell('Menge'),
                    headerCell('Schätzwert'),
                    headerCell('Summe'),
                  ],
                ),
                for (final item in box.items)
                  pw.TableRow(children: [
                    bodyCell(item.name),
                    bodyCell('${item.quantity}'),
                    bodyCell(item.estimatedValueCents != null
                        ? formatCentsDeWithCurrency(item.estimatedValueCents!)
                        : '—'),
                    bodyCell(formatCentsDeWithCurrency(item.lineTotalCents)),
                  ]),
              ],
            ),
          pw.Padding(
            padding: const pw.EdgeInsets.only(top: 4),
            child: pw.Text(
              'Summe Karton ${box.boxNumber}: ${formatCentsDeWithCurrency(box.totalCents)}',
              style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
            ),
          ),
        ],
        pw.SizedBox(height: 16),
        pw.Text(
          'Gesamtsumme aller Kartons: ${formatCentsDeWithCurrency(data.grandTotalCents)}',
          style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
        ),
      ],
    ),
  );
  return doc.save();
}
