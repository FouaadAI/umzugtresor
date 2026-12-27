/// A4-QR-Etikettenbogen (Spezifikation §10.2): drei Layouts — kompakt
/// 3 × 7 (ca. 70 × 40 mm), groß 2 × 4 und Liste A4 (eine Zeile je
/// Karton). Jedes Etikett trägt zusätzlich Klartext ohne App: große
/// Kartonnummer, Label, Zielraum und die ersten Inhalte (gekürzt).
/// QR-Fehlerkorrekturstufe M, Schneidemarkierungen im Raster-Layout.
library;

import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'pdf_fonts.dart';

class QrLabelData {
  const QrLabelData({
    required this.qrPayload,
    required this.boxNumber,
    required this.label,
    required this.targetRoom,
    this.contents = const [],
  });
  final String qrPayload;
  final int boxNumber;
  final String label;
  final String targetRoom;

  /// Namen der ersten Gegenstände im Karton (Klartext, Paket D5).
  final List<String> contents;
}

/// Wählbare Bogen-Layouts (Spezifikation §10.2).
enum QrSheetLayout {
  /// Kompakt: 3 × 7 Etiketten je A4-Seite (Bestand).
  compact,

  /// Groß: 2 × 4 Etiketten je A4-Seite (Bestand).
  large,

  /// Liste: eine Zeile je Karton mit Inhalts-Klartext.
  list,
}

/// Deutsche Bezeichnung eines Layouts für die Auswahl in der UI.
String qrSheetLayoutLabel(QrSheetLayout layout) {
  switch (layout) {
    case QrSheetLayout.compact:
      return 'Kompakt (3 × 7)';
    case QrSheetLayout.large:
      return 'Groß (2 × 4)';
    case QrSheetLayout.list:
      return 'Liste A4';
  }
}

/// Baut den Klartext der ersten Inhalte eines Kartons: höchstens
/// [maxItems] Namen, als Komma-Liste auf [maxLength] Zeichen gekürzt;
/// weitere Gegenstände werden als „+N weitere" ausgewiesen.
String labelContentsPreview(
  List<String> contents, {
  int maxItems = 3,
  int maxLength = 60,
}) {
  final names = contents
      .map((c) => c.trim())
      .where((c) => c.isNotEmpty)
      .toList();
  if (names.isEmpty) return '';
  final shown = names.take(maxItems).toList();
  var text = shown.join(', ');
  final remaining = names.length - shown.length;
  if (remaining > 0) text = '$text +$remaining weitere';
  if (text.length > maxLength) {
    text = '${text.substring(0, maxLength - 1).trimRight()}…';
  }
  return text;
}

/// Erzeugt den Etikettenbogen für die übergebenen Kartons im gewählten
/// [layout] (Standard: kompakt wie bisher).
Future<Uint8List> buildQrLabelSheetPdf(
  List<QrLabelData> labels, {
  QrSheetLayout layout = QrSheetLayout.compact,
}) async {
  final fonts = await PdfFonts.load();
  final doc = pw.Document(
    theme: fonts.theme,
    title: 'UmzugTresor — QR-Etiketten',
    author: 'UmzugTresor',
    creator: 'UmzugTresor (lokal)',
  );
  if (labels.isEmpty) {
    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) => pw.Center(
          child: pw.Text(
            'Keine Kartons ausgewählt.',
            style: const pw.TextStyle(fontSize: 12),
          ),
        ),
      ),
    );
    return doc.save();
  }
  if (layout == QrSheetLayout.list) {
    doc.addPage(_listPage(labels, fonts));
    return doc.save();
  }
  final cols = layout == QrSheetLayout.large ? 2 : 3;
  final rows = layout == QrSheetLayout.large ? 4 : 7;
  final perPage = cols * rows;
  for (var i = 0; i < labels.length; i += perPage) {
    final pageLabels = labels.sublist(
      i,
      i + perPage > labels.length ? labels.length : i + perPage,
    );
    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        build: (context) {
          final rowWidgets = <pw.Widget>[];
          for (var r = 0; r < rows; r++) {
            final cells = <pw.Widget>[];
            for (var c = 0; c < cols; c++) {
              final idx = r * cols + c;
              cells.add(
                pw.Expanded(
                  child: idx < pageLabels.length
                      ? _labelCell(
                          pageLabels[idx],
                          fonts,
                          large: layout == QrSheetLayout.large,
                        )
                      : pw.SizedBox(),
                ),
              );
            }
            rowWidgets.add(pw.Expanded(child: pw.Row(children: cells)));
          }
          return pw.Column(children: rowWidgets);
        },
      ),
    );
  }
  return doc.save();
}

/// Listenlayout: eine Zeile je Karton (Nummer, Raum, Label, Inhalte).
pw.MultiPage _listPage(List<QrLabelData> labels, PdfFontSet fonts) {
  return pw.MultiPage(
    pageFormat: PdfPageFormat.a4,
    margin: const pw.EdgeInsets.all(36),
    build: (context) => [
      pw.Text(
        'Kartonliste mit QR-Codes',
        style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
      ),
      pw.SizedBox(height: 10),
      pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
        columnWidths: const {
          0: pw.FixedColumnWidth(52),
          1: pw.FixedColumnWidth(52),
          2: pw.FlexColumnWidth(2),
          3: pw.FlexColumnWidth(3),
        },
        children: [
          pw.TableRow(
            decoration: const pw.BoxDecoration(color: PdfColors.grey200),
            children: [
              _listHeaderCell('QR'),
              _listHeaderCell('Nr.'),
              _listHeaderCell('Raum / Label'),
              _listHeaderCell('Inhalte'),
            ],
          ),
          for (final label in labels)
            pw.TableRow(
              verticalAlignment: pw.TableCellVerticalAlignment.middle,
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.all(4),
                  child: pw.BarcodeWidget(
                    barcode: pw.Barcode.qrCode(
                      errorCorrectLevel: pw.BarcodeQRCorrectionLevel.medium,
                    ),
                    data: label.qrPayload,
                    width: 42,
                    height: 42,
                    textStyle: pw.TextStyle(
                      font: fonts.resolve(PdfFontFamily.dejavuMono),
                      fontNormal: fonts.resolve(PdfFontFamily.dejavuMono),
                      fontBold: fonts.resolve(PdfFontFamily.dejavuMono,
                          weight: PdfFontWeightLevel.bold),
                    ),
                  ),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(4),
                  child: pw.Text(
                    '${label.boxNumber}',
                    style: pw.TextStyle(
                      fontSize: 14,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(4),
                  child: pw.Text(
                    [
                      if (label.targetRoom.isNotEmpty) label.targetRoom,
                      if (label.label.isNotEmpty) label.label,
                    ].join(' · '),
                    style: const pw.TextStyle(fontSize: 9),
                  ),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(4),
                  child: pw.Text(
                    labelContentsPreview(
                      label.contents,
                      maxItems: 5,
                      maxLength: 90,
                    ),
                    style: const pw.TextStyle(fontSize: 9),
                  ),
                ),
              ],
            ),
        ],
      ),
    ],
  );
}

pw.Widget _listHeaderCell(String text) {
  return pw.Padding(
    padding: const pw.EdgeInsets.all(4),
    child: pw.Text(
      text,
      style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
    ),
  );
}

pw.Widget _labelCell(QrLabelData label, PdfFontSet fonts,
    {bool large = false}) {
  final qrSize = large ? 96.0 : 62.0;
  final contents = labelContentsPreview(label.contents);
  return pw.Container(
    margin: const pw.EdgeInsets.all(3),
    padding: const pw.EdgeInsets.all(6),
    decoration: pw.BoxDecoration(
      border: pw.Border.all(color: PdfColors.grey300, width: 0.4),
    ),
    child: pw.Stack(
      children: [
        // Schneidemarkierungen an den Ecken
        pw.Positioned(left: 0, top: 0, child: _cropMark()),
        pw.Positioned(right: 0, top: 0, child: _cropMark()),
        pw.Positioned(left: 0, bottom: 0, child: _cropMark()),
        pw.Positioned(right: 0, bottom: 0, child: _cropMark()),
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          children: [
            pw.BarcodeWidget(
              barcode: pw.Barcode.qrCode(
                errorCorrectLevel: pw.BarcodeQRCorrectionLevel.medium,
              ),
              data: label.qrPayload,
              width: qrSize,
              height: qrSize,
              textStyle: pw.TextStyle(
                font: fonts.resolve(PdfFontFamily.dejavuMono),
                fontNormal: fonts.resolve(PdfFontFamily.dejavuMono),
                fontBold: fonts.resolve(PdfFontFamily.dejavuMono,
                    weight: PdfFontWeightLevel.bold),
              ),
            ),
            pw.SizedBox(width: 8),
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                mainAxisAlignment: pw.MainAxisAlignment.center,
                children: [
                  pw.Text(
                    'Karton ${label.boxNumber}',
                    style: pw.TextStyle(
                      fontSize: large ? 19 : 15,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  if (label.label.isNotEmpty)
                    pw.Text(
                      label.label,
                      style: pw.TextStyle(fontSize: large ? 12 : 10),
                      maxLines: 2,
                    ),
                  if (label.targetRoom.isNotEmpty)
                    pw.Text(
                      'Ziel: ${label.targetRoom}',
                      style: pw.TextStyle(
                        fontSize: large ? 11 : 9,
                        color: PdfColors.grey700,
                      ),
                    ),
                  if (contents.isNotEmpty)
                    pw.Text(
                      'Inhalt: $contents',
                      style: pw.TextStyle(
                        fontSize: large ? 10 : 8,
                        color: PdfColors.grey800,
                      ),
                      maxLines: 2,
                    ),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

pw.Widget _cropMark() {
  return pw.Container(
    width: 7,
    height: 7,
    decoration: const pw.BoxDecoration(
      border: pw.Border(
        left: pw.BorderSide(color: PdfColors.grey500, width: 0.6),
        top: pw.BorderSide(color: PdfColors.grey500, width: 0.6),
      ),
    ),
  );
}
