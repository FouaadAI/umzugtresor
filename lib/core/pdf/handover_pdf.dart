/// Übergabeprotokoll-PDF (Spezifikation §10.1): Deckblatt, Räume mit
/// Mängeln und Fotos, Foto-Beweisregister (Aufnahmezeit + SHA-256 je
/// Foto, Paket D6), Zählertabelle, Schlüsselverzeichnis, Ledger-Auszug,
/// Signaturseite und letzte Seite mit Hashkette, Hash-QR und Rechtshinweis.
/// Leere Bereiche werden als "keine Einträge" ausgewiesen, nie weggelassen.
library;

import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../utils/money.dart';
import 'pdf_common.dart';
import 'pdf_fonts.dart';

class HandoverPdfDefect {
  const HandoverPdfDefect({
    required this.title,
    required this.description,
    required this.severityLabel,
    required this.photoBytes,
  });
  final String title;
  final String description;
  final String severityLabel; // "gering" | "erheblich"
  final List<Uint8List> photoBytes;
}

class HandoverPdfRoom {
  const HandoverPdfRoom({
    required this.name,
    required this.conditionLabel,
    required this.notes,
    required this.defects,
  });
  final String name;
  final String conditionLabel; // "in Ordnung" | "Mängel" | "nicht geprüft"
  final String notes;
  final List<HandoverPdfDefect> defects;
}

class HandoverPdfMeter {
  const HandoverPdfMeter({
    required this.typeLabel,
    required this.meterNumber,
    required this.previousValue,
    required this.currentValue,
    required this.unit,
    required this.warningAcknowledged,
    required this.photoBytes,
  });
  final String typeLabel;
  final String meterNumber;
  final String? previousValue;
  final String currentValue;
  final String unit;
  final bool warningAcknowledged;
  final Uint8List? photoBytes;
}

class HandoverPdfKey {
  const HandoverPdfKey({
    required this.keyType,
    required this.quantity,
    required this.label,
    required this.handedOver,
  });
  final String keyType;
  final int quantity;
  final String label;
  final bool handedOver;
}

class HandoverPdfLedgerEntry {
  const HandoverPdfLedgerEntry({
    required this.title,
    required this.amountCents,
    required this.dateLabel,
  });
  final String title;
  final int amountCents;
  final String dateLabel;
}

/// Ein Eintrag des Foto-Beweisregisters (Paket D6): Aufnahmezeit,
/// SHA-256 und Zuordnung (Raum/Mangel bzw. Zähler) je Beweisfoto.
class HandoverPdfEvidenceEntry {
  const HandoverPdfEvidenceEntry({
    required this.capturedAt,
    required this.sha256,
    required this.assignment,
    required this.kindLabel,
  });

  /// Aufnahmezeit des Fotos (`created_at` des Datensatzes).
  final DateTime capturedAt;

  /// SHA-256 des Fotos (voller Hex-Wert; im PDF gekürzt dargestellt).
  final String sha256;

  /// Zuordnung, z. B. „Raum Küche — Mangel Riss in der Wand" oder
  /// „Zähler Strom (Nr. 12345)".
  final String assignment;

  /// „Mangelfoto" | „Zählerfoto"
  final String kindLabel;
}

/// Kürzt einen SHA-256-Hex-Wert für die Register-Darstellung
/// (erste 16 Zeichen + „…"); kurze Werte bleiben unverändert.
String shortenSha256(String sha256) {
  final value = sha256.trim();
  if (value.length <= 16) return value;
  return '${value.substring(0, 16)}…';
}

class HandoverPdfData {
  const HandoverPdfData({
    required this.typeLabel, // "Einzug" | "Auszug"
    required this.propertyAddress,
    required this.handoverDate,
    required this.landlordName,
    required this.tenantName,
    required this.rooms,
    required this.meters,
    required this.keys,
    required this.ledgerEntries,
    required this.tenantSignaturePng,
    required this.landlordSignaturePng,
    required this.signedAt,
    required this.prevHashHex,
    required this.chainHashHex,
    required this.createdAt,
    this.notes = '',
    this.evidenceRegister = const [],
  });
  final String typeLabel;
  final String propertyAddress;
  final DateTime handoverDate;
  final String landlordName;
  final String tenantName;
  final List<HandoverPdfRoom> rooms;
  final List<HandoverPdfMeter> meters;
  final List<HandoverPdfKey> keys;
  final List<HandoverPdfLedgerEntry> ledgerEntries;
  final Uint8List? tenantSignaturePng;
  final Uint8List? landlordSignaturePng;
  final DateTime? signedAt;
  final String prevHashHex;
  final String chainHashHex;
  final DateTime createdAt;
  final String notes;

  /// Foto-Beweisregister (Paket D6); leer = Abschnitt weist
  /// „keine Einträge" aus.
  final List<HandoverPdfEvidenceEntry> evidenceRegister;
}

/// Erzeugt das vollständige Übergabeprotokoll als PDF-Bytes.
Future<Uint8List> buildHandoverPdf(HandoverPdfData data) async {
  final fonts = await PdfFonts.load();
  final monoFont = fonts.resolve(PdfFontFamily.dejavuMono);
  final doc = pw.Document(
    theme: fonts.theme,
    title: 'Übergabeprotokoll ${data.typeLabel} — ${data.propertyAddress}',
    author: 'UmzugTresor',
    creator: 'UmzugTresor (lokal)',
  );

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(36),
      footer: pdfFooter,
      build: (context) => [
        pw.Text(
          'Übergabeprotokoll — ${data.typeLabel}',
          style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 10),
        pw.Table(
          columnWidths: const {
            0: pw.FixedColumnWidth(130),
            1: pw.FlexColumnWidth(),
          },
          children: [
            _infoRow('Adresse', data.propertyAddress),
            _infoRow('Datum der Übergabe', formatDateDe(data.handoverDate)),
            _infoRow('Mieter/in', data.tenantName),
            _infoRow('Vermieter/in', data.landlordName),
            _infoRow('Erstellt am', formatDateTimeDe(data.createdAt)),
            if (data.signedAt != null)
              _infoRow('Unterschrieben am', formatDateTimeDe(data.signedAt!)),
          ],
        ),
        if (data.notes.isNotEmpty) ...[
          sectionTitle('Anmerkungen'),
          pw.Text(data.notes, style: const pw.TextStyle(fontSize: 10)),
        ],
        sectionTitle('Räume im Überblick'),
        if (data.rooms.isEmpty)
          pw.Text('keine Einträge', style: const pw.TextStyle(fontSize: 10))
        else
          pw.Table(
            border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
            columnWidths: const {
              0: pw.FlexColumnWidth(2),
              1: pw.FlexColumnWidth(2),
              2: pw.FlexColumnWidth(1),
            },
            children: [
              pw.TableRow(
                decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                children: [
                  headerCell('Raum'),
                  headerCell('Zustand'),
                  headerCell('Mängel'),
                ],
              ),
              for (final room in data.rooms)
                pw.TableRow(children: [
                  bodyCell(room.name),
                  bodyCell(room.conditionLabel),
                  bodyCell('${room.defects.length}'),
                ]),
            ],
          ),
        for (final room in data.rooms) ...[
          sectionTitle('Raum: ${room.name}'),
          pw.Text('Zustand: ${room.conditionLabel}',
              style: const pw.TextStyle(fontSize: 10)),
          if (room.notes.isNotEmpty)
            pw.Text('Notizen: ${room.notes}',
                style: const pw.TextStyle(fontSize: 10)),
          if (room.defects.isEmpty)
            pw.Text('Keine Mängel erfasst.',
                style: const pw.TextStyle(fontSize: 10))
          else
            for (final defect in room.defects) ...[
              pw.Padding(
                padding: const pw.EdgeInsets.only(top: 6, bottom: 2),
                child: pw.Text(
                  'Mangel: ${defect.title} (Schweregrad: ${defect.severityLabel})',
                  style: pw.TextStyle(
                      fontSize: 10, fontWeight: pw.FontWeight.bold),
                ),
              ),
              if (defect.description.isNotEmpty)
                pw.Text(defect.description,
                    style: const pw.TextStyle(fontSize: 10)),
              if (defect.photoBytes.isNotEmpty)
                pw.Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final photo in defect.photoBytes)
                      pw.Container(
                        width: 150,
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Image(pw.MemoryImage(photo),
                                width: 150, height: 110, fit: pw.BoxFit.cover),
                            pw.Text('${room.name} — ${defect.title}',
                                style: const pw.TextStyle(fontSize: 7)),
                          ],
                        ),
                      ),
                  ],
                ),
            ],
        ],
        sectionTitle('Foto-Beweisregister'),
        pw.Text(
          'Jedes Beweisfoto mit Aufnahmezeit und SHA-256-Fingerabdruck, '
          'damit Zeit und Unverändertheit im Dokument selbst prüfbar sind.',
          style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
        ),
        pw.SizedBox(height: 4),
        if (data.evidenceRegister.isEmpty)
          pw.Text('keine Einträge', style: const pw.TextStyle(fontSize: 10))
        else
          pw.Table(
            border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
            columnWidths: const {
              0: pw.FlexColumnWidth(2),
              1: pw.FlexColumnWidth(1),
              2: pw.FlexColumnWidth(3),
              3: pw.FlexColumnWidth(2),
            },
            children: [
              pw.TableRow(
                decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                children: [
                  headerCell('Aufnahmezeit'),
                  headerCell('Art'),
                  headerCell('Zuordnung'),
                  headerCell('SHA-256 (gekürzt)'),
                ],
              ),
              for (final e in data.evidenceRegister)
                pw.TableRow(children: [
                  bodyCell(formatDateTimeDe(e.capturedAt)),
                  bodyCell(e.kindLabel),
                  bodyCell(e.assignment),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child: pw.Text(
                      shortenSha256(e.sha256),
                      style: pw.TextStyle(
                          fontSize: 8, font: monoFont),
                    ),
                  ),
                ]),
            ],
          ),
        sectionTitle('Zählerstände'),
        if (data.meters.isEmpty)
          pw.Text('keine Einträge', style: const pw.TextStyle(fontSize: 10))
        else
          pw.Table(
            border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
            columnWidths: const {
              0: pw.FlexColumnWidth(2),
              1: pw.FlexColumnWidth(2),
              2: pw.FlexColumnWidth(1),
              3: pw.FlexColumnWidth(1),
              4: pw.FlexColumnWidth(1),
            },
            children: [
              pw.TableRow(
                decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                children: [
                  headerCell('Zähler'),
                  headerCell('Zählernummer'),
                  headerCell('Alt'),
                  headerCell('Neu'),
                  headerCell('Einheit'),
                ],
              ),
              for (final m in data.meters)
                pw.TableRow(children: [
                  bodyCell(m.typeLabel),
                  bodyCell(m.meterNumber),
                  bodyCell(m.previousValue ?? '—'),
                  bodyCell(m.currentValue),
                  bodyCell(m.unit),
                ]),
            ],
          ),
        for (final m in data.meters)
          if (m.warningAcknowledged)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 4),
              child: pw.Text(
                'Hinweis: Beim Zähler ${m.typeLabel} (${m.meterNumber}) war der '
                'neue Stand niedriger als der alte. Diese Plausibilitätswarnung '
                'wurde bei der Erfassung ausdrücklich bestätigt.',
                style: const pw.TextStyle(fontSize: 9, color: PdfColors.red800),
              ),
            ),
        sectionTitle('Schlüsselverzeichnis'),
        if (data.keys.isEmpty)
          pw.Text('keine Einträge', style: const pw.TextStyle(fontSize: 10))
        else
          pw.Table(
            border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
            columnWidths: const {
              0: pw.FlexColumnWidth(2),
              1: pw.FlexColumnWidth(1),
              2: pw.FlexColumnWidth(2),
              3: pw.FlexColumnWidth(1),
            },
            children: [
              pw.TableRow(
                decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                children: [
                  headerCell('Typ'),
                  headerCell('Anzahl'),
                  headerCell('Beschriftung'),
                  headerCell('Übergeben'),
                ],
              ),
              for (final k in data.keys)
                pw.TableRow(children: [
                  bodyCell(k.keyType),
                  bodyCell('${k.quantity}'),
                  bodyCell(k.label),
                  bodyCell(k.handedOver ? 'ja' : 'nein'),
                ]),
            ],
          ),
        sectionTitle('Kaution & Miete (Auszug)'),
        if (data.ledgerEntries.isEmpty)
          pw.Text('keine Einträge', style: const pw.TextStyle(fontSize: 10))
        else
          pw.Table(
            border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
            columnWidths: const {
              0: pw.FlexColumnWidth(3),
              1: pw.FlexColumnWidth(1),
              2: pw.FlexColumnWidth(1),
            },
            children: [
              pw.TableRow(
                decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                children: [
                  headerCell('Eintrag'),
                  headerCell('Datum'),
                  headerCell('Betrag'),
                ],
              ),
              for (final e in data.ledgerEntries)
                pw.TableRow(children: [
                  bodyCell(e.title),
                  bodyCell(e.dateLabel),
                  bodyCell(formatCentsDeWithCurrency(e.amountCents)),
                ]),
            ],
          ),
        sectionTitle('Unterschriften'),
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Expanded(child: _signatureBlock('Mieter/in', data.tenantName, data.tenantSignaturePng)),
            pw.SizedBox(width: 24),
            pw.Expanded(child: _signatureBlock('Vermieter/in', data.landlordName, data.landlordSignaturePng)),
          ],
        ),
        sectionTitle('Hashkette & Rechtshinweis'),
        pw.Text('Vorheriger Hash (prev_hash):',
            style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
        pw.Text(data.prevHashHex,
            style: pw.TextStyle(fontSize: 8, font: monoFont)),
        pw.SizedBox(height: 4),
        pw.Text('Protokoll-Hash (chain_hash):',
            style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
        pw.Text(data.chainHashHex,
            style: pw.TextStyle(fontSize: 8, font: monoFont)),
        pw.SizedBox(height: 8),
        pw.Row(children: [
          pw.BarcodeWidget(
            barcode: pw.Barcode.qrCode(),
            data: 'UT-HASH:${data.chainHashHex}',
            width: 84,
            height: 84,
            textStyle: pw.TextStyle(
              font: monoFont,
              fontNormal: monoFont,
              fontBold: fonts.resolve(PdfFontFamily.dejavuMono,
                  weight: PdfFontWeightLevel.bold),
            ),
          ),
          pw.SizedBox(width: 12),
          pw.Expanded(
            child: pw.Text(
              'QR-Code mit dem Protokoll-Hash: Ein Ausdruck kann damit in der '
              'App gegen das gespeicherte Protokoll geprüft werden.',
              style: const pw.TextStyle(fontSize: 9),
            ),
          ),
        ]),
        pw.SizedBox(height: 10),
        pw.Container(
          padding: const pw.EdgeInsets.all(8),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: PdfColors.grey500, width: 0.7),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(legalDisclaimerHandover,
                  style: pw.TextStyle(
                      fontSize: 9, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 4),
              pw.Text(legalDisclaimerLong,
                  style: const pw.TextStyle(fontSize: 9)),
            ],
          ),
        ),
      ],
    ),
  );
  return doc.save();
}

pw.TableRow _infoRow(String label, String value) {
  return pw.TableRow(children: [
    pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Text(label,
          style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
    ),
    pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Text(value, style: const pw.TextStyle(fontSize: 10)),
    ),
  ]);
}

pw.Widget _signatureBlock(String role, String name, Uint8List? png) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Container(
        height: 70,
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: PdfColors.grey400, width: 0.5),
        ),
        child: png != null
            ? pw.Image(pw.MemoryImage(png), fit: pw.BoxFit.contain)
            : pw.Center(
                child: pw.Text('nicht unterschrieben',
                    style: const pw.TextStyle(
                        fontSize: 9, color: PdfColors.grey600))),
      ),
      pw.SizedBox(height: 4),
      pw.Text('$role: $name', style: const pw.TextStyle(fontSize: 9)),
    ],
  );
}
