/// PDF-Builder für Vorlagen-Dokumente (Spezifikation §10.10, Paket E):
/// rendert je Dokumenttyp + Design auf A4 mit Fußzeile aus [pdf_common].
/// Brief-/Protokoll-/Einladungs-Typen nutzen den (ggf. editierten) Text,
/// CV/Rechnung/Angebot/Quittung rendern aus den strukturierten Daten.
library;

import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../utils/money.dart';
import '../../features/templates/domain/template_definitions.dart';
import 'pdf_common.dart';

const String templateLegalHintText =
    'Formulierungshilfe, keine Rechtsberatung.';

PdfColor _accent(TemplateDesign design) =>
    PdfColor.fromHex('#${design.accentHex}');

bool _isModern(String designId) =>
    designId.contains('modern') || designId == 'cv_kreativ';
bool _isCompact(String designId) => designId.contains('kompakt');

/// Erzeugt das PDF für ein Vorlagen-Dokument.
///
/// [editedText] ist der im Editor angepasste Text (Brief-Typen); ohne ihn
/// wird der Text aus den Daten generiert. [photoBytes] ist das CV-Foto.
Future<Uint8List> buildTemplatePdf({
  required TemplateDefinition definition,
  required String designId,
  required Map<String, dynamic> data,
  String? editedText,
  Uint8List? photoBytes,
}) async {
  final design = definition.designById(designId);
  final doc = pw.Document(
    title: '${definition.title} — UmzugTresor',
    author: 'UmzugTresor',
    creator: 'UmzugTresor (lokal)',
  );
  final text = editedText ?? generateDocumentText(definition, data);

  switch (definition.kind) {
    case TemplateKind.cv:
      _buildCv(doc, design, CvData.fromDataMap(data), photoBytes);
    case TemplateKind.invoice:
      _buildInvoice(doc, definition, design, data);
    case TemplateKind.receipt:
      _buildReceipt(doc, design, data, text);
    case TemplateKind.invitation:
      _buildInvitation(doc, design, data, text);
    case TemplateKind.letter:
    case TemplateKind.protocol:
      _buildLetter(doc, definition, design, data, text);
  }
  return doc.save();
}

void _page(
  pw.Document doc, {
  required List<pw.Widget> children,
  double margin = 36,
}) {
  doc.addPage(pw.MultiPage(
    pageFormat: PdfPageFormat.a4,
    margin: pw.EdgeInsets.all(margin),
    footer: pdfFooter,
    build: (context) => children,
  ));
}

pw.Widget _headerBand(TemplateDefinition def, TemplateDesign design,
    {String? subtitle}) {
  if (_isModern(design.id)) {
    return pw.Container(
      color: _accent(design),
      padding: const pw.EdgeInsets.all(14),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(def.title,
              style: pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.white)),
          if (subtitle != null)
            pw.Text(subtitle,
                style: const pw.TextStyle(fontSize: 10, color: PdfColors.white)),
        ],
      ),
    );
  }
  if (_isCompact(design.id)) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(def.title,
            style: pw.TextStyle(
                fontSize: 15,
                fontWeight: pw.FontWeight.bold,
                color: _accent(design))),
        pw.SizedBox(height: 4),
        pw.Container(height: 1, color: _accent(design)),
      ],
    );
  }
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text(def.title,
          style: pw.TextStyle(fontSize: 19, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 6),
      pw.Container(height: 2, color: _accent(design)),
    ],
  );
}

List<pw.Widget> _paragraphs(String text, {double fontSize = 10.5}) {
  return [
    for (final block in text.split('\n'))
      if (block.trim().isEmpty)
        pw.SizedBox(height: 6)
      else
        pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 2),
          child: pw.Text(block, style: pw.TextStyle(fontSize: fontSize)),
        ),
  ];
}

void _buildLetter(pw.Document doc, TemplateDefinition def,
    TemplateDesign design, Map<String, dynamic> data, String text) {
  _page(doc, children: [
    _headerBand(def, design),
    pw.SizedBox(height: 16),
    ..._paragraphs(text, fontSize: _isCompact(design.id) ? 10 : 10.5),
    if (def.legalHint) ...[
      pw.SizedBox(height: 18),
      pw.Text(templateLegalHintText,
          style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600)),
    ],
  ]);
}

void _buildInvitation(pw.Document doc, TemplateDesign design,
    Map<String, dynamic> data, String text) {
  final festive = design.id == 'einladung_festlich';
  final content = pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.center,
    children: [
      pw.SizedBox(height: 30),
      pw.Text(dataString(data, 'anlass'),
          textAlign: pw.TextAlign.center,
          style: pw.TextStyle(
              fontSize: festive ? 30 : 26,
              fontWeight: pw.FontWeight.bold,
              color: _accent(design))),
      pw.SizedBox(height: 10),
      pw.Container(width: 120, height: festive ? 2 : 1, color: _accent(design)),
      pw.SizedBox(height: 16),
      if (dataString(data, 'beschreibung').isNotEmpty)
        pw.Text(dataString(data, 'beschreibung'),
            textAlign: pw.TextAlign.center,
            style: const pw.TextStyle(fontSize: 12)),
      pw.SizedBox(height: 20),
      pw.Text('Wann: ${dataString(data, 'datum_uhrzeit')}',
          style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold)),
      pw.Text('Wo: ${dataString(data, 'ort')}',
          textAlign: pw.TextAlign.center,
          style: const pw.TextStyle(fontSize: 12)),
      pw.SizedBox(height: 14),
      pw.Text('Gastgeber: ${dataString(data, 'gastgeber')}',
          style: const pw.TextStyle(fontSize: 11)),
      if (dataString(data, 'rueckmeldung').isNotEmpty)
        pw.Text('Rückmeldung an: ${dataString(data, 'rueckmeldung')}',
            style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700)),
    ],
  );
  _page(doc, children: [
    if (festive)
      pw.Container(
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: _accent(design), width: 1.5),
        ),
        padding: const pw.EdgeInsets.all(18),
        child: content,
      )
    else
      content,
  ]);
}

void _buildReceipt(pw.Document doc, TemplateDesign design,
    Map<String, dynamic> data, String text) {
  final amount = parseGermanAmountToCents(dataString(data, 'betrag'));
  _page(doc, children: [
    _headerBand(
        const TemplateDefinition(
          id: 'quittung',
          title: 'Quittung',
          iconName: 'receipt',
          category: '',
          description: '',
          kind: TemplateKind.receipt,
          fields: [],
          designs: receiptDesigns,
        ),
        design),
    pw.SizedBox(height: 18),
    if (amount != null)
      pw.Text(formatCentsDeWithCurrency(amount),
          style: pw.TextStyle(
              fontSize: _isModern(design.id) ? 24 : 18,
              fontWeight: pw.FontWeight.bold,
              color: _accent(design))),
    pw.SizedBox(height: 12),
    ..._paragraphs(text),
  ]);
}

void _buildInvoice(pw.Document doc, TemplateDefinition def,
    TemplateDesign design, Map<String, dynamic> data) {
  final items = invoiceItemsFromData(data);
  final totals = invoiceTotalsFromData(data);
  final isOffer = def.id == 'angebot';
  final numberLabel = isOffer ? 'Angebotsnummer' : 'Rechnungsnummer';
  final dateLabel = isOffer ? 'Angebotsdatum' : 'Rechnungsdatum';
  _page(doc, children: [
    _headerBand(def, design,
        subtitle:
            '$numberLabel: ${dataString(data, 'rechnungsnummer')} · $dateLabel: ${germanDate(dataString(data, 'rechnungsdatum'))}'),
    pw.SizedBox(height: 14),
    pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Von:', style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
              pw.Text(dataString(data, 'absender_name'), style: const pw.TextStyle(fontSize: 10)),
              pw.Text(dataString(data, 'absender_adresse'), style: const pw.TextStyle(fontSize: 10)),
              if (dataString(data, 'steuernummer').isNotEmpty)
                pw.Text(dataString(data, 'steuernummer'), style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
            ],
          ),
        ),
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('An:', style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
              pw.Text(dataString(data, 'empfaenger_name'), style: const pw.TextStyle(fontSize: 10)),
              pw.Text(dataString(data, 'empfaenger_adresse'), style: const pw.TextStyle(fontSize: 10)),
            ],
          ),
        ),
      ],
    ),
    if (!isOffer && dataString(data, 'leistungsdatum').isNotEmpty)
      pw.Padding(
        padding: const pw.EdgeInsets.only(top: 8),
        child: pw.Text('Leistungsdatum: ${germanDate(dataString(data, 'leistungsdatum'))}',
            style: const pw.TextStyle(fontSize: 9)),
      ),
    if (isOffer && dataString(data, 'gueltig_bis').isNotEmpty)
      pw.Padding(
        padding: const pw.EdgeInsets.only(top: 8),
        child: pw.Text('Gültig bis: ${germanDate(dataString(data, 'gueltig_bis'))}',
            style: const pw.TextStyle(fontSize: 9)),
      ),
    pw.SizedBox(height: 12),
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
          decoration: pw.BoxDecoration(color: _accent(design).shade(0.85)),
          children: [
            headerCell('Beschreibung'),
            headerCell('Menge'),
            headerCell('Einzelpreis'),
            headerCell('Gesamt'),
          ],
        ),
        for (final item in items)
          pw.TableRow(children: [
            bodyCell(item.description),
            bodyCell(formatQuantity(item.quantity)),
            bodyCell(formatCentsDeWithCurrency(item.unitPriceCents)),
            bodyCell(formatCentsDeWithCurrency(item.lineTotalCents)),
          ]),
      ],
    ),
    pw.SizedBox(height: 10),
    pw.Align(
      alignment: pw.Alignment.centerRight,
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.end,
        children: [
          pw.Text('Netto: ${formatCentsDeWithCurrency(totals.netCents)}',
              style: const pw.TextStyle(fontSize: 10)),
          pw.Text(
            totals.smallBusiness
                ? 'Kein MwSt.-Ausweis: Es wird gemäß § 19 UStG keine Umsatzsteuer berechnet.'
                : 'MwSt. ${formatVatRate(totals.vatRatePercent)} %: ${formatCentsDeWithCurrency(totals.vatCents)}',
            style: const pw.TextStyle(fontSize: 10),
          ),
          pw.Text('Gesamtbetrag: ${formatCentsDeWithCurrency(totals.grossCents)}',
              style: pw.TextStyle(
                  fontSize: 12,
                  fontWeight: pw.FontWeight.bold,
                  color: _accent(design))),
        ],
      ),
    ),
    if (dataString(data, 'zahlungsziel').isNotEmpty) ...[
      pw.SizedBox(height: 14),
      pw.Text(dataString(data, 'zahlungsziel'),
          style: const pw.TextStyle(fontSize: 9.5)),
    ],
  ]);
}

// ---------------------------------------------------------------------------
// CV-Layouts (4 Designs)
// ---------------------------------------------------------------------------

pw.Widget _cvSection(String title, PdfColor accent, List<pw.Widget> children,
    {double fontSize = 10}) {
  if (children.isEmpty) return pw.SizedBox();
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Padding(
        padding: const pw.EdgeInsets.only(top: 12, bottom: 4),
        child: pw.Text(title.toUpperCase(),
            style: pw.TextStyle(
                fontSize: 11,
                fontWeight: pw.FontWeight.bold,
                color: accent)),
      ),
      pw.Container(height: 1, color: accent),
      pw.SizedBox(height: 5),
      ...children,
    ],
  );
}

List<pw.Widget> _cvExperienceWidgets(CvData cv, {double fontSize = 10}) => [
      for (final e in cv.experience) ...[
        pw.Text('${e.position}${e.company.isEmpty ? '' : ' — ${e.company}'}',
            style: pw.TextStyle(fontSize: fontSize, fontWeight: pw.FontWeight.bold)),
        pw.Text('${e.from} – ${e.to}',
            style: pw.TextStyle(fontSize: fontSize - 1, color: PdfColors.grey700)),
        if (e.description.isNotEmpty)
          pw.Text(e.description, style: pw.TextStyle(fontSize: fontSize)),
        pw.SizedBox(height: 5),
      ],
    ];

List<pw.Widget> _cvEducationWidgets(CvData cv, {double fontSize = 10}) => [
      for (final e in cv.education) ...[
        pw.Text('${e.degree}${e.institution.isEmpty ? '' : ' — ${e.institution}'}',
            style: pw.TextStyle(fontSize: fontSize, fontWeight: pw.FontWeight.bold)),
        pw.Text('${e.from} – ${e.to}',
            style: pw.TextStyle(fontSize: fontSize - 1, color: PdfColors.grey700)),
        pw.SizedBox(height: 5),
      ],
    ];

List<pw.Widget> _cvNamedWidgets(List<CvNamedLevel> items,
        {double fontSize = 10, PdfColor? color}) =>
    [
      for (final s in items)
        pw.Text(s.level.isEmpty ? s.name : '${s.name} — ${s.level}',
            style: pw.TextStyle(fontSize: fontSize, color: color)),
    ];

List<String> _cvContactLines(CvData cv) => [
      if (cv.email.isNotEmpty) cv.email,
      if (cv.phone.isNotEmpty) cv.phone,
      if (cv.address.isNotEmpty) cv.address.replaceAll('\n', ', '),
      if (cv.birthDate.isNotEmpty) 'Geboren: ${germanDate(cv.birthDate)}',
    ];

void _buildCv(pw.Document doc, TemplateDesign design, CvData cv,
    Uint8List? photoBytes) {
  final accent = _accent(design);
  pw.Widget? photo;
  if (photoBytes != null && photoBytes.isNotEmpty) {
    try {
      photo = pw.Image(pw.MemoryImage(photoBytes), width: 84, height: 112, fit: pw.BoxFit.cover);
    } catch (_) {
      photo = null; // Defektes Bild darf den Export nicht verhindern.
    }
  }

  switch (design.id) {
    case 'cv_modern':
      _page(doc, margin: 0, children: [
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Container(
              width: 170,
              color: accent,
              padding: const pw.EdgeInsets.all(16),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  if (photo != null) ...[photo, pw.SizedBox(height: 12)],
                  pw.Text('KONTAKT',
                      style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
                  for (final line in _cvContactLines(cv))
                    pw.Text(line, style: const pw.TextStyle(fontSize: 9, color: PdfColors.white)),
                  pw.SizedBox(height: 12),
                  pw.Text('KENNTNISSE',
                      style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
                  ..._cvNamedWidgets(cv.skills, fontSize: 9, color: PdfColors.white),
                  pw.SizedBox(height: 12),
                  pw.Text('SPRACHEN',
                      style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
                  ..._cvNamedWidgets(cv.languages, fontSize: 9, color: PdfColors.white),
                ],
              ),
            ),
            pw.Expanded(
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(18),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(cv.name, style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
                    pw.Text(cv.profession, style: pw.TextStyle(fontSize: 12, color: accent)),
                    if (cv.profile.isNotEmpty)
                      _cvSection('Profil', accent, [pw.Text(cv.profile, style: const pw.TextStyle(fontSize: 10))]),
                    _cvSection('Berufserfahrung', accent, _cvExperienceWidgets(cv)),
                    _cvSection('Ausbildung', accent, _cvEducationWidgets(cv)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ]);
    case 'cv_kompakt':
      _page(doc, margin: 28, children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(cv.name, style: pw.TextStyle(fontSize: 19, fontWeight: pw.FontWeight.bold)),
                pw.Text(cv.profession, style: pw.TextStyle(fontSize: 11, color: accent)),
                for (final line in _cvContactLines(cv))
                  pw.Text(line, style: const pw.TextStyle(fontSize: 8.5, color: PdfColors.grey700)),
              ],
            ),
            if (photo != null) photo,
          ],
        ),
        if (cv.profile.isNotEmpty)
          _cvSection('Profil', accent, [pw.Text(cv.profile, style: const pw.TextStyle(fontSize: 9))], fontSize: 9),
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  _cvSection('Berufserfahrung', accent, _cvExperienceWidgets(cv, fontSize: 9), fontSize: 9),
                  _cvSection('Ausbildung', accent, _cvEducationWidgets(cv, fontSize: 9), fontSize: 9),
                ],
              ),
            ),
            pw.SizedBox(width: 14),
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  _cvSection('Kenntnisse', accent, _cvNamedWidgets(cv.skills, fontSize: 9), fontSize: 9),
                  _cvSection('Sprachen', accent, _cvNamedWidgets(cv.languages, fontSize: 9), fontSize: 9),
                ],
              ),
            ),
          ],
        ),
      ]);
    case 'cv_kreativ':
      _page(doc, children: [
        pw.Container(
          color: accent,
          padding: const pw.EdgeInsets.all(18),
          child: pw.Row(
            children: [
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(cv.name,
                        style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
                    pw.Text(cv.profession,
                        style: const pw.TextStyle(fontSize: 13, color: PdfColors.white)),
                    for (final line in _cvContactLines(cv))
                      pw.Text(line, style: const pw.TextStyle(fontSize: 9, color: PdfColors.white)),
                  ],
                ),
              ),
              if (photo != null) photo,
            ],
          ),
        ),
        if (cv.profile.isNotEmpty)
          _cvSection('Profil', accent, [pw.Text(cv.profile, style: const pw.TextStyle(fontSize: 10))]),
        _cvSection('Berufserfahrung', accent, _cvExperienceWidgets(cv)),
        _cvSection('Ausbildung', accent, _cvEducationWidgets(cv)),
        _cvSection('Kenntnisse', accent, _cvNamedWidgets(cv.skills)),
        _cvSection('Sprachen', accent, _cvNamedWidgets(cv.languages)),
      ]);
    default: // cv_klassisch
      _page(doc, children: [
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(cv.name, style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
                  pw.Text(cv.profession, style: pw.TextStyle(fontSize: 12, color: accent)),
                  pw.SizedBox(height: 6),
                  for (final line in _cvContactLines(cv))
                    pw.Text(line, style: const pw.TextStyle(fontSize: 9.5, color: PdfColors.grey700)),
                ],
              ),
            ),
            if (photo != null) photo,
          ],
        ),
        if (cv.profile.isNotEmpty)
          _cvSection('Profil', accent, [pw.Text(cv.profile, style: const pw.TextStyle(fontSize: 10))]),
        _cvSection('Berufserfahrung', accent, _cvExperienceWidgets(cv)),
        _cvSection('Ausbildung', accent, _cvEducationWidgets(cv)),
        _cvSection('Kenntnisse', accent, _cvNamedWidgets(cv.skills)),
        _cvSection('Sprachen', accent, _cvNamedWidgets(cv.languages)),
      ]);
  }
}
