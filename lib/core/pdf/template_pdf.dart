/// PDF-Builder für Vorlagen-Dokumente (Spezifikation §10.10, Paket E):
/// rendert je Dokumenttyp + Design auf A4 mit Fußzeile aus [pdf_common].
/// Brief-/Protokoll-/Einladungs-Typen nutzen den (ggf. editierten) Text,
/// CV/Rechnung/Angebot/Quittung rendern aus den strukturierten Daten.
library;

import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../utils/money.dart';
import '../../features/templates/domain/cv_typography.dart';
import '../../features/templates/domain/template_definitions.dart';
import 'pdf_common.dart';
import 'pdf_fonts.dart';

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
/// [typography] sind die Nutzer-Typografie-Einstellungen des CV-Builders
/// (§10.13); ohne Angabe werden sie aus `data['typografie']` gelesen
/// bzw. auf die Design-Voreinstellungen zurückgefallen. Alle Dokumente
/// nutzen die eingebetteten Schriften des zentralen Font-Service
/// ([PdfFonts]) statt der WinAnsi-Standardschriften.
Future<Uint8List> buildTemplatePdf({
  required TemplateDefinition definition,
  required String designId,
  required Map<String, dynamic> data,
  String? editedText,
  Uint8List? photoBytes,
  CvTypography? typography,
}) async {
  final design = definition.designById(designId);
  final fonts = await PdfFonts.load();
  final doc = pw.Document(
    title: '${definition.title} — UmzugTresor',
    author: 'UmzugTresor',
    creator: 'UmzugTresor (lokal)',
    theme: fonts.theme,
  );
  final text = editedText ?? generateDocumentText(definition, data);

  switch (definition.kind) {
    case TemplateKind.cv:
      final typo = typography ??
          CvTypography.fromJson(data['typografie'], design: design);
      _buildCv(doc, _CvStyle(fonts: fonts, typo: typo, design: design),
          CvData.fromDataMap(data), photoBytes);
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
// CV-Layouts (9 Designs, §10.10/§10.13)
// ---------------------------------------------------------------------------

/// Stil-Kontext eines CV-Designs: eingebettete Schriften + die vom
/// Nutzer gespeicherte Typografie (§10.13). Alle Größen laufen über
/// [size]/[text], damit Skalen, Gewichte, Familie, Farben, Zeilenabstand
/// und Laufweite überall gleich wirken.
class _CvStyle {
  const _CvStyle({required this.fonts, required this.typo, required this.design});

  final PdfFontSet fonts;
  final CvTypography typo;
  final TemplateDesign design;

  PdfColor get accent =>
      PdfColor.fromHex('#${typo.accentHex ?? design.accentHex}');

  PdfColor get textColor => PdfColor.fromHex('#${typo.textHex ?? '212121'}');

  PdfFontFamily get family => typo.family == CvFontFamily.serif
      ? PdfFontFamily.dejavuSerif
      : PdfFontFamily.notoSans;

  static PdfFontWeightLevel _level(CvFontWeight w) => switch (w) {
        CvFontWeight.thin => PdfFontWeightLevel.thin,
        CvFontWeight.light => PdfFontWeightLevel.light,
        CvFontWeight.regular => PdfFontWeightLevel.regular,
        CvFontWeight.medium => PdfFontWeightLevel.medium,
        CvFontWeight.bold => PdfFontWeightLevel.bold,
      };

  /// Effektive Punktgröße: Design-Basis × globale Skala × Bereichs-Skala.
  double size(double base, {bool heading = false}) =>
      base * typo.fontScale * (heading ? typo.headingScale : typo.bodyScale);

  /// Textstil aus den Typografie-Einstellungen. Überschriften erhalten
  /// das Überschriften-Gewicht und die eingestellte Laufweite (die
  /// Kapitälchen-Näherung entsteht durch Großschreibung an den
  /// Verwendungsstellen, §10.13).
  pw.TextStyle text(
    double base, {
    bool heading = false,
    bool italic = false,
    PdfColor? color,
    double? letterSpacing,
  }) {
    final sz = size(base, heading: heading);
    return pw.TextStyle(
      font: fonts.resolve(
        family,
        weight: _level(heading ? typo.headingWeight : typo.bodyWeight),
        italic: italic,
      ),
      fontFallback: fonts.fallbackFonts,
      fontSize: sz,
      color: color ?? textColor,
      lineSpacing: (typo.lineSpacing - 1) * sz,
      letterSpacing: letterSpacing ?? (heading ? typo.headingLetterSpacing : 0),
    );
  }

  /// Stil für Eintrags-Titel (Position/Abschluss): strukturelle
  /// Hervorhebung, folgt dem Überschriften-Gewicht.
  pw.TextStyle entryTitle(double base, {PdfColor? color}) =>
      text(base, heading: true, color: color, letterSpacing: 0);

  bool get headerCentered => typo.headerAlign == CvHeaderAlign.center;
}

pw.Widget _cvSection(_CvStyle s, String title, List<pw.Widget> children) {
  if (children.isEmpty) return pw.SizedBox();
  return pw.Column(
    crossAxisAlignment: s.headerCentered
        ? pw.CrossAxisAlignment.center
        : pw.CrossAxisAlignment.start,
    children: [
      pw.Padding(
        padding: const pw.EdgeInsets.only(top: 12, bottom: 4),
        child: pw.Text(title.toUpperCase(),
            textAlign:
                s.headerCentered ? pw.TextAlign.center : pw.TextAlign.left,
            style: s.text(11, heading: true, color: s.accent)),
      ),
      pw.Container(height: 1, color: s.accent),
      pw.SizedBox(height: 5),
      pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: children,
      ),
    ],
  );
}

/// Abschnittsüberschrift ohne Trennlinie (Sidebar-/Kopfband-Designs).
pw.Widget _cvSectionPlain(_CvStyle s, String title, List<pw.Widget> children,
    {PdfColor? color}) {
  if (children.isEmpty) return pw.SizedBox();
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Padding(
        padding: const pw.EdgeInsets.only(top: 12, bottom: 5),
        child: pw.Text(title.toUpperCase(),
            style: s.text(11, heading: true, color: color)),
      ),
      ...children,
    ],
  );
}

List<pw.Widget> _cvExperienceWidgets(_CvStyle s, CvData cv,
        {double fontSize = 10}) =>
    [
      for (final e in cv.experience) ...[
        pw.Text('${e.position}${e.company.isEmpty ? '' : ' — ${e.company}'}',
            style: s.entryTitle(fontSize)),
        pw.Text('${e.from} – ${e.to}',
            style: s.text(fontSize - 1, color: PdfColors.grey700)),
        if (e.description.isNotEmpty)
          pw.Text(e.description, style: s.text(fontSize)),
        pw.SizedBox(height: 5),
      ],
    ];

List<pw.Widget> _cvEducationWidgets(_CvStyle s, CvData cv,
        {double fontSize = 10}) =>
    [
      for (final e in cv.education) ...[
        pw.Text(
            '${e.degree}${e.institution.isEmpty ? '' : ' — ${e.institution}'}',
            style: s.entryTitle(fontSize)),
        pw.Text('${e.from} – ${e.to}',
            style: s.text(fontSize - 1, color: PdfColors.grey700)),
        pw.SizedBox(height: 5),
      ],
    ];

List<pw.Widget> _cvNamedWidgets(_CvStyle s, List<CvNamedLevel> items,
        {double fontSize = 10, PdfColor? color}) =>
    [
      for (final item in items)
        pw.Text(item.level.isEmpty ? item.name : '${item.name} — ${item.level}',
            style: s.text(fontSize, color: color)),
    ];

/// Beschreibungszeilen einer Erfahrung als Bullet-Liste („•").
List<pw.Widget> _cvBullets(_CvStyle s, String description,
    {double fontSize = 10, PdfColor? color}) {
  final lines = [
    for (final line in description.split('\n'))
      if (line.trim().isNotEmpty) line.trim(),
  ];
  if (lines.isEmpty) return const [];
  if (lines.length == 1) {
    return [pw.Text(lines.single, style: s.text(fontSize, color: color))];
  }
  return [
    for (final line in lines)
      pw.Bullet(text: line, style: s.text(fontSize, color: color)),
  ];
}

List<String> _cvContactLines(CvData cv) => [
      if (cv.email.isNotEmpty) cv.email,
      if (cv.phone.isNotEmpty) cv.phone,
      if (cv.address.isNotEmpty) cv.address.replaceAll('\n', ', '),
      if (cv.birthDate.isNotEmpty) 'Geboren: ${germanDate(cv.birthDate)}',
    ];

/// Kontaktzeilen mit Beschriftung (Kopfband-Design, Vorbild-Layout).
List<String> _cvLabeledContactLines(CvData cv) => [
      if (cv.email.isNotEmpty) 'E-Mail: ${cv.email}',
      if (cv.phone.isNotEmpty) 'Telefon: ${cv.phone}',
      if (cv.address.isNotEmpty)
        'Adresse: ${cv.address.replaceAll('\n', ', ')}',
      if (cv.birthDate.isNotEmpty) 'Geboren: ${germanDate(cv.birthDate)}',
    ];

pw.Widget? _cvPhoto(Uint8List? photoBytes, double w, double h) {
  if (photoBytes == null || photoBytes.isEmpty) return null;
  try {
    return pw.Image(pw.MemoryImage(photoBytes),
        width: w, height: h, fit: pw.BoxFit.cover);
  } catch (_) {
    return null; // Defektes Bild darf den Export nicht verhindern.
  }
}

/// Rundes Foto (Kopfband-/Sidebar-/Zentriert-Design).
pw.Widget? _cvRoundPhoto(Uint8List? photoBytes, double size) {
  if (photoBytes == null || photoBytes.isEmpty) return null;
  try {
    return pw.Container(
      width: size,
      height: size,
      decoration: pw.BoxDecoration(
        shape: pw.BoxShape.circle,
        image: pw.DecorationImage(
          image: pw.MemoryImage(photoBytes),
          fit: pw.BoxFit.cover,
        ),
      ),
    );
  } catch (_) {
    return null;
  }
}

void _buildCv(
    pw.Document doc, _CvStyle s, CvData cv, Uint8List? photoBytes) {
  switch (s.design.id) {
    case 'cv_zweispaltig_dunkel':
      _buildCvKopfband(doc, s, cv, photoBytes);
    case 'cv_modern':
      _buildCvModern(doc, s, cv, photoBytes);
    case 'cv_sidebar_hell':
      _buildCvSidebarHell(doc, s, cv, photoBytes);
    case 'cv_kompakt':
      _buildCvKompakt(doc, s, cv, photoBytes);
    case 'cv_kreativ':
      _buildCvKreativ(doc, s, cv, photoBytes);
    case 'cv_zeitstrahl':
      _buildCvZeitstrahl(doc, s, cv, photoBytes);
    case 'cv_zentriert':
      _buildCvZentriert(doc, s, cv, photoBytes);
    default: // cv_klassisch + cv_serif
      _buildCvKlassisch(doc, s, cv, photoBytes);
  }
}

void _buildCvKlassisch(
    pw.Document doc, _CvStyle s, CvData cv, Uint8List? photoBytes) {
  final photo = _cvPhoto(photoBytes, 84, 112);
  final align =
      s.headerCentered ? pw.CrossAxisAlignment.center : pw.CrossAxisAlignment.start;
  _page(doc, children: [
    pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: align,
            children: [
              pw.Text(cv.name,
                  textAlign:
                      s.headerCentered ? pw.TextAlign.center : pw.TextAlign.left,
                  style: s.text(22, heading: true)),
              pw.Text(cv.profession,
                  textAlign:
                      s.headerCentered ? pw.TextAlign.center : pw.TextAlign.left,
                  style: s.text(12, color: s.accent)),
              pw.SizedBox(height: 6),
              for (final line in _cvContactLines(cv))
                pw.Text(line,
                    textAlign: s.headerCentered
                        ? pw.TextAlign.center
                        : pw.TextAlign.left,
                    style: s.text(9.5, color: PdfColors.grey700)),
            ],
          ),
        ),
        if (photo != null) photo,
      ],
    ),
    if (cv.profile.isNotEmpty)
      _cvSection(s, 'Profil', [pw.Text(cv.profile, style: s.text(10))]),
    _cvSection(s, 'Berufserfahrung', _cvExperienceWidgets(s, cv)),
    _cvSection(s, 'Ausbildung', _cvEducationWidgets(s, cv)),
    _cvSection(s, 'Kenntnisse', _cvNamedWidgets(s, cv.skills)),
    _cvSection(s, 'Sprachen', _cvNamedWidgets(s, cv.languages)),
  ]);
}

void _buildCvModern(
    pw.Document doc, _CvStyle s, CvData cv, Uint8List? photoBytes) {
  final photo = _cvPhoto(photoBytes, 84, 112);
  final accent = s.accent;
  pw.TextStyle side(double base, {bool heading = false}) =>
      s.text(base, heading: heading, color: PdfColors.white);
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
              pw.Text('KONTAKT', style: side(10, heading: true)),
              for (final line in _cvContactLines(cv))
                pw.Text(line, style: side(9)),
              pw.SizedBox(height: 12),
              pw.Text('KENNTNISSE', style: side(10, heading: true)),
              ..._cvNamedWidgets(s, cv.skills,
                  fontSize: 9, color: PdfColors.white),
              pw.SizedBox(height: 12),
              pw.Text('SPRACHEN', style: side(10, heading: true)),
              ..._cvNamedWidgets(s, cv.languages,
                  fontSize: 9, color: PdfColors.white),
            ],
          ),
        ),
        pw.Expanded(
          child: pw.Padding(
            padding: const pw.EdgeInsets.all(18),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(cv.name, style: s.text(22, heading: true)),
                pw.Text(cv.profession, style: s.text(12, color: accent)),
                if (cv.profile.isNotEmpty)
                  _cvSection(
                      s, 'Profil', [pw.Text(cv.profile, style: s.text(10))]),
                _cvSection(s, 'Berufserfahrung', _cvExperienceWidgets(s, cv)),
                _cvSection(s, 'Ausbildung', _cvEducationWidgets(s, cv)),
              ],
            ),
          ),
        ),
      ],
    ),
  ]);
}

void _buildCvSidebarHell(
    pw.Document doc, _CvStyle s, CvData cv, Uint8List? photoBytes) {
  final photo = _cvRoundPhoto(photoBytes, 96);
  final accent = s.accent;
  _page(doc, margin: 0, children: [
    pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          width: 176,
          color: PdfColors.grey200,
          padding: const pw.EdgeInsets.all(16),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              if (photo != null) ...[
                pw.Center(child: photo),
                pw.SizedBox(height: 12),
              ],
              _cvSectionPlain(s, 'Kontakt', [
                for (final line in _cvContactLines(cv))
                  pw.Text(line, style: s.text(9)),
              ], color: accent),
              _cvSectionPlain(s, 'Kenntnisse',
                  _cvNamedWidgets(s, cv.skills, fontSize: 9),
                  color: accent),
              _cvSectionPlain(s, 'Sprachen',
                  _cvNamedWidgets(s, cv.languages, fontSize: 9),
                  color: accent),
            ],
          ),
        ),
        pw.Expanded(
          child: pw.Padding(
            padding: const pw.EdgeInsets.all(18),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(cv.name, style: s.text(22, heading: true)),
                pw.Text(cv.profession, style: s.text(12, color: accent)),
                if (cv.profile.isNotEmpty)
                  _cvSection(
                      s, 'Profil', [pw.Text(cv.profile, style: s.text(10))]),
                _cvSection(s, 'Berufserfahrung', _cvExperienceWidgets(s, cv)),
                _cvSection(s, 'Ausbildung', _cvEducationWidgets(s, cv)),
              ],
            ),
          ),
        ),
      ],
    ),
  ]);
}

void _buildCvKompakt(
    pw.Document doc, _CvStyle s, CvData cv, Uint8List? photoBytes) {
  final photo = _cvPhoto(photoBytes, 84, 112);
  final accent = s.accent;
  _page(doc, margin: 28, children: [
    pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(cv.name, style: s.text(19, heading: true)),
            pw.Text(cv.profession, style: s.text(11, color: accent)),
            for (final line in _cvContactLines(cv))
              pw.Text(line, style: s.text(8.5, color: PdfColors.grey700)),
          ],
        ),
        if (photo != null) photo,
      ],
    ),
    if (cv.profile.isNotEmpty)
      _cvSection(s, 'Profil', [pw.Text(cv.profile, style: s.text(9))]),
    pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              _cvSection(s, 'Berufserfahrung', _cvExperienceWidgets(s, cv, fontSize: 9)),
              _cvSection(s, 'Ausbildung', _cvEducationWidgets(s, cv, fontSize: 9)),
            ],
          ),
        ),
        pw.SizedBox(width: 14),
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              _cvSection(s, 'Kenntnisse', _cvNamedWidgets(s, cv.skills, fontSize: 9)),
              _cvSection(s, 'Sprachen', _cvNamedWidgets(s, cv.languages, fontSize: 9)),
            ],
          ),
        ),
      ],
    ),
  ]);
}

void _buildCvKreativ(
    pw.Document doc, _CvStyle s, CvData cv, Uint8List? photoBytes) {
  final photo = _cvPhoto(photoBytes, 84, 112);
  final accent = s.accent;
  _page(doc, children: [
    pw.Container(
      color: accent,
      padding: const pw.EdgeInsets.all(18),
      child: pw.Row(
        children: [
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: s.headerCentered
                  ? pw.CrossAxisAlignment.center
                  : pw.CrossAxisAlignment.start,
              children: [
                pw.Text(cv.name,
                    textAlign: s.headerCentered
                        ? pw.TextAlign.center
                        : pw.TextAlign.left,
                    style:
                        s.text(24, heading: true, color: PdfColors.white)),
                pw.Text(cv.profession,
                    textAlign: s.headerCentered
                        ? pw.TextAlign.center
                        : pw.TextAlign.left,
                    style: s.text(13, color: PdfColors.white)),
                for (final line in _cvContactLines(cv))
                  pw.Text(line,
                      textAlign: s.headerCentered
                          ? pw.TextAlign.center
                          : pw.TextAlign.left,
                      style: s.text(9, color: PdfColors.white)),
              ],
            ),
          ),
          if (photo != null) photo,
        ],
      ),
    ),
    if (cv.profile.isNotEmpty)
      _cvSection(s, 'Profil', [pw.Text(cv.profile, style: s.text(10))]),
    _cvSection(s, 'Berufserfahrung', _cvExperienceWidgets(s, cv)),
    _cvSection(s, 'Ausbildung', _cvEducationWidgets(s, cv)),
    _cvSection(s, 'Kenntnisse', _cvNamedWidgets(s, cv.skills)),
    _cvSection(s, 'Sprachen', _cvNamedWidgets(s, cv.languages)),
  ]);
}

void _buildCvZentriert(
    pw.Document doc, _CvStyle s, CvData cv, Uint8List? photoBytes) {
  final photo = _cvRoundPhoto(photoBytes, 92);
  final accent = s.accent;
  final contactLine = _cvContactLines(cv).join(' · ');
  _page(doc, children: [
    pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.center,
      children: [
        if (photo != null) ...[photo, pw.SizedBox(height: 10)],
        pw.Text(cv.name.toUpperCase(),
            textAlign: pw.TextAlign.center,
            style: s.text(22, heading: true)),
        pw.Text(cv.profession.toUpperCase(),
            textAlign: pw.TextAlign.center,
            style: s.text(11.5, color: accent)),
        if (contactLine.isNotEmpty) ...[
          pw.SizedBox(height: 6),
          pw.Text(contactLine,
              textAlign: pw.TextAlign.center,
              style: s.text(9.5, color: PdfColors.grey700)),
        ],
        pw.SizedBox(height: 8),
        pw.Container(height: 2, color: accent),
      ],
    ),
    if (cv.profile.isNotEmpty)
      _cvSection(s, 'Profil', [pw.Text(cv.profile, style: s.text(10))]),
    _cvSection(s, 'Berufserfahrung', _cvExperienceWidgets(s, cv)),
    _cvSection(s, 'Ausbildung', _cvEducationWidgets(s, cv)),
    _cvSection(s, 'Kenntnisse', _cvNamedWidgets(s, cv.skills)),
    _cvSection(s, 'Sprachen', _cvNamedWidgets(s, cv.languages)),
  ]);
}

/// Zeitstrahl-Design: Einträge an einer vertikalen Linie mit
/// Rauten-Markern; Datumsangaben links, Inhalte rechts.
void _buildCvZeitstrahl(
    pw.Document doc, _CvStyle s, CvData cv, Uint8List? photoBytes) {
  final accent = s.accent;

  List<pw.Widget> timeline(
      List<({String date, String title, String body})> entries) {
    return [
      for (final e in entries)
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.SizedBox(
              width: 86,
              child: pw.Text(e.date,
                  textAlign: pw.TextAlign.right,
                  style: s.text(9, color: PdfColors.grey700)),
            ),
            pw.SizedBox(
              width: 16,
              child: pw.Text('◆',
                  textAlign: pw.TextAlign.center,
                  style: pw.TextStyle(
                      font: s.fonts.fallbackRegular,
                      fontSize: 7,
                      color: accent)),
            ),
            pw.Expanded(
              child: pw.Container(
                decoration: const pw.BoxDecoration(
                  border: pw.Border(
                    left: pw.BorderSide(color: PdfColors.grey400, width: 1),
                  ),
                ),
                padding: const pw.EdgeInsets.only(left: 10),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(e.title, style: s.entryTitle(10.5)),
                    if (e.body.isNotEmpty)
                      pw.Text(e.body, style: s.text(10)),
                    pw.SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
    ];
  }

  _page(doc, children: [
    pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(cv.name, style: s.text(22, heading: true)),
              pw.Text(cv.profession, style: s.text(12, color: accent)),
              pw.SizedBox(height: 6),
              for (final line in _cvContactLines(cv))
                pw.Text(line, style: s.text(9.5, color: PdfColors.grey700)),
            ],
          ),
        ),
        if (_cvPhoto(photoBytes, 84, 112) case final photo?) photo,
      ],
    ),
    if (cv.profile.isNotEmpty)
      _cvSection(s, 'Profil', [pw.Text(cv.profile, style: s.text(10))]),
    _cvSection(
        s,
        'Berufserfahrung',
        timeline([
          for (final e in cv.experience)
            (
              date: '${e.from} – ${e.to}',
              title:
                  '${e.position}${e.company.isEmpty ? '' : ' — ${e.company}'}',
              body: e.description,
            ),
        ])),
    _cvSection(
        s,
        'Ausbildung',
        timeline([
          for (final e in cv.education)
            (
              date: '${e.from} – ${e.to}',
              title:
                  '${e.degree}${e.institution.isEmpty ? '' : ' — ${e.institution}'}',
              body: '',
            ),
        ])),
    _cvSection(s, 'Kenntnisse', _cvNamedWidgets(s, cv.skills)),
    _cvSection(s, 'Sprachen', _cvNamedWidgets(s, cv.languages)),
  ]);
}

/// Referenz-Design „Zweispaltig Dunkel" (§10.13): dunkles Kopfband über
/// die volle Breite auf jeder Seite; auf Seite 1 rundes Foto links im
/// Band und Titel rechts, Name darunter; zweispaltiger Körper mit
/// Trennlinie und Rauten; Abschlusszeile mit Ort/Datum links und
/// Unterschriftslinie rechts.
void _buildCvKopfband(
    pw.Document doc, _CvStyle s, CvData cv, Uint8List? photoBytes) {
  final band = s.accent;
  final roundPhoto = _cvRoundPhoto(photoBytes, 92);

  pw.Widget header(int pageNumber) {
    final first = pageNumber == 1;
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.stretch,
      children: [
        pw.Container(
          color: band,
          padding: const pw.EdgeInsets.fromLTRB(36, 16, 36, 16),
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              if (first && roundPhoto != null) ...[
                roundPhoto,
                pw.SizedBox(width: 18),
              ],
              pw.Expanded(
                child: pw.Text(cv.profession.toUpperCase(),
                    textAlign: pw.TextAlign.right,
                    style: s.text(12.5,
                        heading: true, color: PdfColors.white)),
              ),
            ],
          ),
        ),
        if (first)
          pw.Padding(
            padding: pw.EdgeInsets.fromLTRB(
                roundPhoto != null ? 146 : 36, 12, 36, 2),
            child: pw.Text(cv.name.toUpperCase(),
                textAlign:
                    s.headerCentered ? pw.TextAlign.center : pw.TextAlign.left,
                style: s.text(20, heading: true)),
          ),
      ],
    );
  }

  // Trennlinie als linker Rand der rechten Spalte (läuft sicher über
  // die volle Segmenthöhe mit) plus Rauten-Marker ober- und unterhalb
  // der Linie. Stretch-/Expanded-Tricks scheitern im MultiPage-Fluss
  // an der unbegrenzten Messhöhe — Rand + Marker sind der robuste Weg.
  pw.Widget segment(List<pw.Widget> left, List<pw.Widget> right) {
    pw.Widget diamond() => pw.Text('◆',
        style: pw.TextStyle(
            font: s.fonts.fallbackRegular,
            fontSize: 7,
            color: PdfColors.grey600));
    return pw.Padding(
      padding: const pw.EdgeInsets.fromLTRB(36, 6, 36, 0),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Padding(
            padding: const pw.EdgeInsets.only(left: 177),
            child: diamond(),
          ),
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.SizedBox(
                width: 168,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: left,
                ),
              ),
              pw.SizedBox(width: 12),
              pw.Expanded(
                child: pw.Container(
                  decoration: const pw.BoxDecoration(
                    border: pw.Border(
                      left: pw.BorderSide(
                          color: PdfColors.grey400, width: 1),
                    ),
                  ),
                  padding: const pw.EdgeInsets.only(left: 12),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: right,
                  ),
                ),
              ),
            ],
          ),
          pw.Padding(
            padding: const pw.EdgeInsets.only(left: 177),
            child: diamond(),
          ),
        ],
      ),
    );
  }

  List<pw.Widget> kbExperience(List<CvExperience> entries) => [
        for (final e in entries) ...[
          pw.Text(
              '${e.position}${e.company.isEmpty ? '' : ' — ${e.company}'}',
              style: s.entryTitle(10.5)),
          pw.Text('${e.from} – ${e.to}',
              style: s.text(9, color: PdfColors.grey700)),
          ..._cvBullets(s, e.description),
          pw.SizedBox(height: 6),
        ],
      ];

  List<pw.Widget> kbEducation() => [
        for (final e in cv.education) ...[
          pw.Text(
              '${e.degree}${e.institution.isEmpty ? '' : ' — ${e.institution}'}',
              style: s.entryTitle(10.5)),
          pw.Text('${e.from} – ${e.to}',
              style: s.text(9, color: PdfColors.grey700)),
          pw.SizedBox(height: 6),
        ],
      ];

  // Die Erfahrung wird in Zweier-Gruppen auf Segmente verteilt, damit
  // kein einzelnes Segment die Seitenhöhe sprengt; die linken
  // Abschnitte laufen daneben in ihrer Reihenfolge. Ein einzelner
  // extrem langer Eintrag bleibt die dokumentierte Grenze fester
  // Spalten-Layouts (§10.13).
  final expChunks = <List<CvExperience>>[];
  for (var i = 0; i < cv.experience.length; i += 2) {
    final end =
        i + 2 > cv.experience.length ? cv.experience.length : i + 2;
    expChunks.add(cv.experience.sublist(i, end));
  }
  if (expChunks.isEmpty) expChunks.add(const []);
  final leftQueue = <List<pw.Widget>>[
    [
      _cvSectionPlain(s, 'Kontakt', [
        for (final line in _cvLabeledContactLines(cv))
          pw.Text(line, style: s.text(9.5)),
      ]),
      if (cv.profile.isNotEmpty)
        _cvSectionPlain(s, 'Mein Profil', [
          pw.Text(cv.profile, style: s.text(9.5)),
        ]),
    ],
    [
      _cvSectionPlain(s, 'Kenntnisse', [
        for (final item in cv.skills)
          pw.Bullet(
              text: item.level.isEmpty
                  ? item.name
                  : '${item.name} — ${item.level}',
              style: s.text(9.5)),
      ]),
    ],
    [
      _cvSectionPlain(s, 'Sprachen', [
        for (final item in cv.languages)
          pw.Text(
              item.level.isEmpty
                  ? item.name
                  : '${item.name} — ${item.level}',
              style: s.text(9.5)),
      ]),
    ],
  ];
  final segmentPairs = <(List<pw.Widget>, List<pw.Widget>)>[
    for (var i = 0; i < expChunks.length; i++)
      (
        i < leftQueue.length ? leftQueue[i] : <pw.Widget>[],
        [
          _cvSectionPlain(s, 'Berufserfahrung', kbExperience(expChunks[i])),
          if (i == expChunks.length - 1)
            _cvSectionPlain(s, 'Ausbildung', kbEducation()),
        ],
      ),
    for (var i = expChunks.length; i < leftQueue.length; i++)
      (leftQueue[i], const <pw.Widget>[]),
  ];

  doc.addPage(pw.MultiPage(
    pageFormat: PdfPageFormat.a4,
    margin: pw.EdgeInsets.zero,
    header: (context) => header(context.pageNumber),
    footer: (context) => pw.Padding(
      padding: const pw.EdgeInsets.fromLTRB(36, 0, 36, 24),
      child: pdfFooter(context),
    ),
    build: (context) => [
      for (final pair in segmentPairs) segment(pair.$1, pair.$2),
      // Abschlusszeile: Ort/Datum links (wenn gepflegt), Unterschrift
      // mit Name rechts.
      pw.Padding(
        padding: const pw.EdgeInsets.fromLTRB(36, 18, 36, 0),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.end,
          children: [
            pw.Expanded(
              child: pw.Text(cv.ortDatum, style: s.text(10)),
            ),
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Container(
                  width: 190,
                  decoration: const pw.BoxDecoration(
                    border: pw.Border(
                      bottom: pw.BorderSide(
                          color: PdfColors.grey700, width: 0.8),
                    ),
                  ),
                  child: pw.SizedBox(height: 26),
                ),
                pw.SizedBox(height: 4),
                pw.Text(cv.name, style: s.text(9.5, color: PdfColors.grey700)),
              ],
            ),
          ],
        ),
      ),
    ],
  ));
}
