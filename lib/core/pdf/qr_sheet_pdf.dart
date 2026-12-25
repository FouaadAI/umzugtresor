/// A4-QR-Etikettenbogen (Spezifikation §10.2): Raster 3 × 7 Etiketten
/// (ca. 70 × 40 mm) mit Schneidemarkierungen, QR-Fehlerkorrekturstufe M,
/// großer Kartonnummer, Label und Zielraum.
library;

import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'pdf_common.dart';

class QrLabelData {
  const QrLabelData({
    required this.qrPayload,
    required this.boxNumber,
    required this.label,
    required this.targetRoom,
  });
  final String qrPayload;
  final int boxNumber;
  final String label;
  final String targetRoom;
}

const int _cols = 3;
const int _rows = 7;

/// Erzeugt den Etikettenbogen für die übergebenen Kartons.
Future<Uint8List> buildQrLabelSheetPdf(List<QrLabelData> labels) async {
  final doc = pw.Document(
    title: 'UmzugTresor — QR-Etiketten',
    author: 'UmzugTresor',
    creator: 'UmzugTresor (lokal)',
  );
  if (labels.isEmpty) {
    doc.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (context) => pw.Center(
        child: pw.Text('Keine Kartons ausgewählt.',
            style: const pw.TextStyle(fontSize: 12)),
      ),
    ));
    return doc.save();
  }
  final pages = <List<QrLabelData>>[];
  final perPage = _cols * _rows;
  for (var i = 0; i < labels.length; i += perPage) {
    pages.add(labels.sublist(
        i, i + perPage > labels.length ? labels.length : i + perPage));
  }
  for (final pageLabels in pages) {
    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        build: (context) {
          final rows = <pw.Widget>[];
          for (var r = 0; r < _rows; r++) {
            final cells = <pw.Widget>[];
            for (var c = 0; c < _cols; c++) {
              final idx = r * _cols + c;
              cells.add(pw.Expanded(
                child: idx < pageLabels.length
                    ? _labelCell(pageLabels[idx])
                    : pw.SizedBox(),
              ));
            }
            rows.add(pw.Expanded(child: pw.Row(children: cells)));
          }
          return pw.Column(children: rows);
        },
      ),
    );
  }
  return doc.save();
}

pw.Widget _labelCell(QrLabelData label) {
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
                  errorCorrectLevel: pw.BarcodeQRCorrectionLevel.medium),
              data: label.qrPayload,
              width: 62,
              height: 62,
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
                        fontSize: 15, fontWeight: pw.FontWeight.bold),
                  ),
                  if (label.label.isNotEmpty)
                    pw.Text(label.label,
                        style: const pw.TextStyle(fontSize: 10),
                        maxLines: 2),
                  if (label.targetRoom.isNotEmpty)
                    pw.Text('Ziel: ${label.targetRoom}',
                        style: const pw.TextStyle(
                            fontSize: 9, color: PdfColors.grey700)),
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
