/// Vorlagen-Registry, CV-Datenmodell, Rechnungs-Summenlogik und
/// Text-Generatoren (Spezifikation §10.10, Paket E). Reines Dart ohne
/// Flutter-Imports, damit die Logik im Harness unit-getestet wird.
///
/// Prinzip: erst Design wählen, dann Formular, bei Brief-Typen danach den
/// erzeugten Text frei editieren. Formulardaten sind ein
/// `Map<String, dynamic>` (JSON-fähig) und werden als `data_json` in
/// `template_documents` gespeichert.
library;

import '../../../core/utils/money.dart';

// ---------------------------------------------------------------------------
// Feld- und Design-Definitionen
// ---------------------------------------------------------------------------

enum TemplateFieldType { text, multiline, date, number, select, items, entries }

/// Ein Formularfeld. Bei [TemplateFieldType.entries] beschreiben
/// [entryFields] die Teilfelder jedes wiederholbaren Eintrags; bei
/// [TemplateFieldType.items] gilt das feste Positions-Schema der Rechnung
/// (Beschreibung, Menge, Einzelpreis).
class TemplateFieldDef {
  const TemplateFieldDef({
    required this.key,
    required this.label,
    this.type = TemplateFieldType.text,
    this.required = false,
    this.hint,
    this.options = const [],
    this.entryFields = const [],
  });

  final String key;
  final String label;
  final TemplateFieldType type;
  final bool required;
  final String? hint;
  final List<String> options;
  final List<TemplateFieldDef> entryFields;
}

/// Ein wählbares Design eines Dokumenttyps.
class TemplateDesign {
  const TemplateDesign({
    required this.id,
    required this.name,
    required this.description,
    required this.accentHex,
  });

  final String id;
  final String name;
  final String description;

  /// Farb-Akzent als Hex-Wert ohne `#`, z. B. `1B5E7B` (App-Seedfarbe).
  final String accentHex;
}

/// Render-Art eines Dokumenttyps.
enum TemplateKind { letter, cv, invoice, receipt, invitation, protocol }

class TemplateDefinition {
  const TemplateDefinition({
    required this.id,
    required this.title,
    required this.iconName,
    required this.category,
    required this.description,
    required this.kind,
    required this.fields,
    required this.designs,
    this.legalHint = false,
  });

  final String id;
  final String title;

  /// Name eines Material-Icons; die UI bildet ihn auf ein Icon ab.
  final String iconName;
  final String category;
  final String description;
  final TemplateKind kind;
  final List<TemplateFieldDef> fields;
  final List<TemplateDesign> designs;

  /// Kündigung/Vollmacht: Ein-Satz-Hinweis „Formulierungshilfe, keine
  /// Rechtsberatung" anzeigen (Spezifikation §10.10).
  final bool legalHint;

  TemplateDesign designById(String id) =>
      designs.firstWhere((d) => d.id == id, orElse: () => designs.first);

  TemplateFieldDef? fieldByKey(String key) {
    for (final f in fields) {
      if (f.key == key) return f;
    }
    return null;
  }
}

/// Gemeinsame Brief-Designs (Kopfzeile/Typografie/Farbakzent verschieden).
const List<TemplateDesign> letterDesigns = [
  TemplateDesign(
    id: 'brief_klassisch',
    name: 'Klassisch',
    description: 'Serifenlose Kopfzeile mit Linie, ruhige Typografie, Tiefblau.',
    accentHex: '1B5E7B',
  ),
  TemplateDesign(
    id: 'brief_modern',
    name: 'Modern',
    description: 'Farbiger Kopfbalken, große Titel, Petrol-Akzent.',
    accentHex: '00838F',
  ),
  TemplateDesign(
    id: 'brief_kompakt',
    name: 'Kompakt',
    description: 'Enge Abstände, kleine Kopfzeile, Bernstein-Akzent.',
    accentHex: 'B26A00',
  ),
];

const List<TemplateDesign> cvDesigns = [
  TemplateDesign(
    id: 'cv_klassisch',
    name: 'Klassisch',
    description: 'Einspaltig mit Trennlinien, zeitlos und übersichtlich.',
    accentHex: '1B5E7B',
  ),
  TemplateDesign(
    id: 'cv_modern',
    name: 'Modern',
    description: 'Farbige Sidebar mit Foto, Kontakt, Skills und Sprachen.',
    accentHex: '00838F',
  ),
  TemplateDesign(
    id: 'cv_kompakt',
    name: 'Kompakt',
    description: 'Zweispaltig und dicht — viel Inhalt auf einer Seite.',
    accentHex: '455A64',
  ),
  TemplateDesign(
    id: 'cv_kreativ',
    name: 'Kreativ',
    description: 'Großer Akzent-Kopfbereich mit Name und Beruf.',
    accentHex: '6A1B9A',
  ),
  TemplateDesign(
    id: 'cv_zweispaltig_dunkel',
    name: 'Zweispaltig Dunkel',
    description:
        'Dunkles Kopfband mit rundem Foto und Titel, zwei Spalten mit '
        'Trennlinie und Rauten, Kopfband auf jeder Seite.',
    accentHex: '37474F',
  ),
  TemplateDesign(
    id: 'cv_sidebar_hell',
    name: 'Sidebar Hell',
    description: 'Helle Sidebar mit rundem Foto, Kontakt, Skills und Sprachen.',
    accentHex: '607D8B',
  ),
  TemplateDesign(
    id: 'cv_serif',
    name: 'Serif Klassisch',
    description: 'Einspaltig in Serifenschrift, gesperrte Überschriften.',
    accentHex: '5D4037',
  ),
  TemplateDesign(
    id: 'cv_zeitstrahl',
    name: 'Zeitstrahl',
    description: 'Erfahrung und Ausbildung an einer Zeitlinie mit Rauten.',
    accentHex: '00695C',
  ),
  TemplateDesign(
    id: 'cv_zentriert',
    name: 'Zentriert',
    description: 'Zentrierter Kopf mit rundem Foto und mittigen Überschriften.',
    accentHex: '283593',
  ),
];

const List<TemplateDesign> invoiceDesigns = [
  TemplateDesign(
    id: 'rechnung_klassisch',
    name: 'Klassisch',
    description: 'Tabellenlayout mit Linien und ruhiger Kopfzeile.',
    accentHex: '1B5E7B',
  ),
  TemplateDesign(
    id: 'rechnung_modern',
    name: 'Modern',
    description: 'Farbiger Kopfbalken und hervorgehobene Gesamtsumme.',
    accentHex: '00838F',
  ),
  TemplateDesign(
    id: 'rechnung_kompakt',
    name: 'Kompakt',
    description: 'Dichtes Tabellenlayout für viele Positionen.',
    accentHex: 'B26A00',
  ),
];

const List<TemplateDesign> receiptDesigns = [
  TemplateDesign(
    id: 'quittung_klassisch',
    name: 'Klassisch',
    description: 'Klassischer Quittungsblock mit Unterschriftszeile.',
    accentHex: '1B5E7B',
  ),
  TemplateDesign(
    id: 'quittung_modern',
    name: 'Modern',
    description: 'Farbiger Kopfbereich, Betrag groß hervorgehoben.',
    accentHex: '00838F',
  ),
  TemplateDesign(
    id: 'quittung_kompakt',
    name: 'Kompakt',
    description: 'Kleines Format, alle Angaben auf einen Blick.',
    accentHex: '455A64',
  ),
];

const List<TemplateDesign> invitationDesigns = [
  TemplateDesign(
    id: 'einladung_festlich',
    name: 'Festlich',
    description: 'Große Titel-Typografie mit Rahmen und Gold-Akzent.',
    accentHex: '8D6E00',
  ),
  TemplateDesign(
    id: 'einladung_modern',
    name: 'Modern',
    description: 'Farbblock oben, klare große Schrift, Petrol-Akzent.',
    accentHex: '00838F',
  ),
  TemplateDesign(
    id: 'einladung_minimal',
    name: 'Minimal',
    description: 'Viel Weißraum, schmale Linie, ruhige Typografie.',
    accentHex: '455A64',
  ),
];

// ---------------------------------------------------------------------------
// Wiederverwendete Feldgruppen
// ---------------------------------------------------------------------------

const List<TemplateFieldDef> _senderFields = [
  TemplateFieldDef(key: 'absender_name', label: 'Dein Name (Absender)', required: true),
  TemplateFieldDef(key: 'absender_adresse', label: 'Deine Adresse', type: TemplateFieldType.multiline, required: true),
  TemplateFieldDef(key: 'empfaenger_name', label: 'Empfänger (Name/Firma)', required: true),
  TemplateFieldDef(key: 'empfaenger_adresse', label: 'Empfänger-Adresse', type: TemplateFieldType.multiline, required: true),
  TemplateFieldDef(key: 'ort_datum', label: 'Ort und Datum', hint: 'z. B. Berlin, 26.12.2026', required: true),
];

const List<TemplateFieldDef> _invoiceItemField = [
  TemplateFieldDef(key: 'positionen', label: 'Positionen', type: TemplateFieldType.items, required: true),
];

// ---------------------------------------------------------------------------
// Registry aller Dokumenttypen (§10.10-Mindestmenge + eigenständig ergänzt:
// Angebot und Kündigung Arbeitsvertrag — per Web-Recherche belegt)
// ---------------------------------------------------------------------------

final List<TemplateDefinition> templateDefinitions = [
  TemplateDefinition(
    id: 'cv',
    title: 'Lebenslauf',
    iconName: 'contact_page',
    category: 'Beruf & Bewerbung',
    description: 'Tabellarischer Lebenslauf mit 9 Designs, Foto optional.',
    kind: TemplateKind.cv,
    designs: cvDesigns,
    fields: const [
      TemplateFieldDef(key: 'name', label: 'Vollständiger Name', required: true),
      TemplateFieldDef(key: 'beruf', label: 'Beruf / Titel', required: true),
      TemplateFieldDef(key: 'email', label: 'E-Mail'),
      TemplateFieldDef(key: 'telefon', label: 'Telefon'),
      TemplateFieldDef(key: 'adresse', label: 'Adresse', type: TemplateFieldType.multiline),
      TemplateFieldDef(key: 'geburtsdatum', label: 'Geburtsdatum (optional)', type: TemplateFieldType.date),
      TemplateFieldDef(key: 'profil', label: 'Profiltext', type: TemplateFieldType.multiline),
      TemplateFieldDef(key: 'foto_pfad', label: 'Foto (relativer Medienpfad, optional)'),
      TemplateFieldDef(
        key: 'erfahrung',
        label: 'Berufserfahrung',
        type: TemplateFieldType.entries,
        entryFields: [
          TemplateFieldDef(key: 'firma', label: 'Firma'),
          TemplateFieldDef(key: 'position', label: 'Position'),
          TemplateFieldDef(key: 'von', label: 'Von (z. B. 01/2022)'),
          TemplateFieldDef(key: 'bis', label: 'Bis (z. B. heute)'),
          TemplateFieldDef(key: 'beschreibung', label: 'Beschreibung', type: TemplateFieldType.multiline),
        ],
      ),
      TemplateFieldDef(
        key: 'ausbildung',
        label: 'Ausbildung & Studium',
        type: TemplateFieldType.entries,
        entryFields: [
          TemplateFieldDef(key: 'einrichtung', label: 'Einrichtung'),
          TemplateFieldDef(key: 'abschluss', label: 'Abschluss'),
          TemplateFieldDef(key: 'von', label: 'Von'),
          TemplateFieldDef(key: 'bis', label: 'Bis'),
        ],
      ),
      TemplateFieldDef(
        key: 'skills',
        label: 'Kenntnisse (eine pro Zeile, optional „: Stufe")',
        type: TemplateFieldType.multiline,
        hint: 'z. B. Flutter: sehr gut',
      ),
      TemplateFieldDef(
        key: 'sprachen',
        label: 'Sprachen (eine pro Zeile, mit Stufe)',
        type: TemplateFieldType.multiline,
        hint: 'z. B. Deutsch: B2',
      ),
      TemplateFieldDef(
        key: 'ort_datum',
        label: 'Ort und Datum (Abschlusszeile, optional)',
        hint: 'z. B. Berlin, Dezember 2026',
      ),
    ],
  ),
  TemplateDefinition(
    id: 'bewerbung',
    title: 'Bewerbungsanschreiben',
    iconName: 'mail',
    category: 'Beruf & Bewerbung',
    description: 'Anschreiben für eine konkrete Stelle.',
    kind: TemplateKind.letter,
    designs: letterDesigns,
    fields: const [
      ..._senderFields,
      TemplateFieldDef(key: 'stelle', label: 'Stellenbezeichnung', required: true),
      TemplateFieldDef(key: 'firma', label: 'Firma (aus der Anzeige)'),
      TemplateFieldDef(key: 'quelle', label: 'Wo hast du die Stelle gefunden?'),
      TemplateFieldDef(key: 'staerken', label: 'Deine Stärken / Erfahrung', type: TemplateFieldType.multiline, required: true),
      TemplateFieldDef(key: 'motivation', label: 'Warum diese Firma?', type: TemplateFieldType.multiline),
    ],
  ),
  TemplateDefinition(
    id: 'kuendigung_wohnung',
    title: 'Kündigung Wohnung',
    iconName: 'home',
    category: 'Kündigungen',
    description: 'Mietvertrag schriftlich kündigen.',
    kind: TemplateKind.letter,
    designs: letterDesigns,
    legalHint: true,
    fields: const [
      ..._senderFields,
      TemplateFieldDef(key: 'wohnungs_adresse', label: 'Adresse der Wohnung', type: TemplateFieldType.multiline, required: true),
      TemplateFieldDef(key: 'kuendigungs_datum', label: 'Kündigung zum Datum', type: TemplateFieldType.date, required: true),
      TemplateFieldDef(key: 'vertragsnummer', label: 'Mietvertrags-/Kundennummer (optional)'),
    ],
  ),
  TemplateDefinition(
    id: 'kuendigung_vertrag',
    title: 'Kündigung Vertrag (allgemein)',
    iconName: 'description',
    category: 'Kündigungen',
    description: 'Für Strom, Internet, Versicherung und andere Verträge.',
    kind: TemplateKind.letter,
    designs: letterDesigns,
    legalHint: true,
    fields: const [
      ..._senderFields,
      TemplateFieldDef(key: 'vertragsart', label: 'Vertragsart (z. B. Stromvertrag)', required: true),
      TemplateFieldDef(key: 'vertragsnummer', label: 'Vertrags-/Kundennummer', required: true),
      TemplateFieldDef(key: 'kuendigungs_datum', label: 'Kündigung zum Datum', type: TemplateFieldType.date, required: true),
    ],
  ),
  TemplateDefinition(
    id: 'kuendigung_mitgliedschaft',
    title: 'Kündigung Mitgliedschaft / Verein',
    iconName: 'groups',
    category: 'Kündigungen',
    description: 'Fitnessstudio, Verein, Verband oder Club.',
    kind: TemplateKind.letter,
    designs: letterDesigns,
    legalHint: true,
    fields: const [
      ..._senderFields,
      TemplateFieldDef(key: 'organisation', label: 'Verein / Studio / Organisation', required: true),
      TemplateFieldDef(key: 'mitgliedsnummer', label: 'Mitgliedsnummer'),
      TemplateFieldDef(key: 'kuendigungs_datum', label: 'Kündigung zum Datum', type: TemplateFieldType.date, required: true),
    ],
  ),
  TemplateDefinition(
    id: 'kuendigung_arbeit',
    title: 'Kündigung Arbeitsvertrag',
    iconName: 'work',
    category: 'Kündigungen',
    description: 'Eigenständig ergänzt: Arbeitsvertrag als Arbeitnehmer kündigen.',
    kind: TemplateKind.letter,
    designs: letterDesigns,
    legalHint: true,
    fields: const [
      ..._senderFields,
      TemplateFieldDef(key: 'position', label: 'Deine Position', required: true),
      TemplateFieldDef(key: 'kuendigungs_datum', label: 'Kündigung zum Datum', type: TemplateFieldType.date, required: true),
      TemplateFieldDef(key: 'resturlaub', label: 'Resturlaub / Überstunden erwähnen?', type: TemplateFieldType.select, options: ['Ja', 'Nein']),
    ],
  ),
  TemplateDefinition(
    id: 'vollmacht',
    title: 'Vollmacht',
    iconName: 'assignment_ind',
    category: 'Recht & Vollmachten',
    description: 'Eine Vertrauensperson für eine Angelegenheit bevollmächtigen.',
    kind: TemplateKind.letter,
    designs: letterDesigns,
    legalHint: true,
    fields: const [
      TemplateFieldDef(key: 'vollmachtgeber_name', label: 'Vollmachtgeber (dein Name)', required: true),
      TemplateFieldDef(key: 'vollmachtgeber_adresse', label: 'Deine Adresse', type: TemplateFieldType.multiline, required: true),
      TemplateFieldDef(key: 'bevollmaechtigter_name', label: 'Bevollmächtigte Person', required: true),
      TemplateFieldDef(key: 'bevollmaechtigter_adresse', label: 'Adresse der bevollmächtigten Person', type: TemplateFieldType.multiline),
      TemplateFieldDef(key: 'angelegenheit', label: 'Angelegenheit / Umfang', type: TemplateFieldType.multiline, required: true),
      TemplateFieldDef(key: 'gueltig_bis', label: 'Gültig bis (optional)', type: TemplateFieldType.date),
      TemplateFieldDef(key: 'ort_datum', label: 'Ort und Datum', required: true),
    ],
  ),
  TemplateDefinition(
    id: 'rechnung',
    title: 'Rechnung',
    iconName: 'receipt_long',
    category: 'Geld & Geschäft',
    description: 'Rechnung mit Positionen, MwSt. oder Kleinunternehmer-Hinweis (§ 19 UStG). Keine Steuerberatung.',
    kind: TemplateKind.invoice,
    designs: invoiceDesigns,
    fields: const [
      TemplateFieldDef(key: 'absender_name', label: 'Dein Name / Firma (Rechnungssteller)', required: true),
      TemplateFieldDef(key: 'absender_adresse', label: 'Deine Adresse', type: TemplateFieldType.multiline, required: true),
      TemplateFieldDef(key: 'empfaenger_name', label: 'Rechnungsempfänger', required: true),
      TemplateFieldDef(key: 'empfaenger_adresse', label: 'Empfänger-Adresse', type: TemplateFieldType.multiline),
      TemplateFieldDef(key: 'rechnungsnummer', label: 'Rechnungsnummer', required: true),
      TemplateFieldDef(key: 'rechnungsdatum', label: 'Rechnungsdatum', type: TemplateFieldType.date, required: true),
      TemplateFieldDef(key: 'leistungsdatum', label: 'Leistungsdatum', type: TemplateFieldType.date),
      TemplateFieldDef(key: 'steuernummer', label: 'Steuer-/USt-IdNr. (Pflichtangabe auf Rechnungen)'),
      ..._invoiceItemField,
      TemplateFieldDef(key: 'mwst_satz', label: 'MwSt.-Satz', type: TemplateFieldType.select, options: ['19', '16', '7', '0', vatCustomOption], required: true),
      TemplateFieldDef(key: 'kleinunternehmer', label: 'Kleinunternehmer (§ 19 UStG, keine MwSt.)', type: TemplateFieldType.select, options: ['Nein', 'Ja'], required: true),
      TemplateFieldDef(key: 'zahlungsziel', label: 'Zahlungsziel / Hinweise', type: TemplateFieldType.multiline),
    ],
  ),
  TemplateDefinition(
    id: 'angebot',
    title: 'Angebot',
    iconName: 'request_quote',
    category: 'Geld & Geschäft',
    description: 'Eigenständig ergänzt: Angebot mit Positionen und Summen — wird später oft zur Rechnung.',
    kind: TemplateKind.invoice,
    designs: invoiceDesigns,
    fields: const [
      TemplateFieldDef(key: 'absender_name', label: 'Dein Name / Firma', required: true),
      TemplateFieldDef(key: 'absender_adresse', label: 'Deine Adresse', type: TemplateFieldType.multiline, required: true),
      TemplateFieldDef(key: 'empfaenger_name', label: 'Empfänger', required: true),
      TemplateFieldDef(key: 'empfaenger_adresse', label: 'Empfänger-Adresse', type: TemplateFieldType.multiline),
      TemplateFieldDef(key: 'rechnungsnummer', label: 'Angebotsnummer', required: true),
      TemplateFieldDef(key: 'rechnungsdatum', label: 'Angebotsdatum', type: TemplateFieldType.date, required: true),
      TemplateFieldDef(key: 'gueltig_bis', label: 'Gültig bis', type: TemplateFieldType.date),
      ..._invoiceItemField,
      TemplateFieldDef(key: 'mwst_satz', label: 'MwSt.-Satz', type: TemplateFieldType.select, options: ['19', '16', '7', '0', vatCustomOption], required: true),
      TemplateFieldDef(key: 'kleinunternehmer', label: 'Kleinunternehmer (§ 19 UStG, keine MwSt.)', type: TemplateFieldType.select, options: ['Nein', 'Ja'], required: true),
      TemplateFieldDef(key: 'zahlungsziel', label: 'Hinweise zum Angebot', type: TemplateFieldType.multiline),
    ],
  ),
  TemplateDefinition(
    id: 'quittung',
    title: 'Quittung',
    iconName: 'receipt',
    category: 'Geld & Geschäft',
    description: 'Erhalt eines Betrags schriftlich bestätigen.',
    kind: TemplateKind.receipt,
    designs: receiptDesigns,
    fields: const [
      TemplateFieldDef(key: 'empfaenger_betrag_von', label: 'Erhalten von', required: true),
      TemplateFieldDef(key: 'betrag', label: 'Betrag in Euro (z. B. 250,00)', required: true),
      TemplateFieldDef(key: 'zweck', label: 'Für / Zweck', type: TemplateFieldType.multiline, required: true),
      TemplateFieldDef(key: 'mwst_satz', label: 'Darin enthaltene MwSt. (%)', type: TemplateFieldType.select, options: ['0', '7', '16', '19', vatCustomOption]),
      TemplateFieldDef(key: 'ort_datum', label: 'Ort und Datum', required: true),
      TemplateFieldDef(key: 'aussteller', label: 'Aussteller (Name, Unterschriftszeile)', required: true),
    ],
  ),
  TemplateDefinition(
    id: 'einladung',
    title: 'Einladung',
    iconName: 'celebration',
    category: 'Privat & Feiern',
    description: 'Einladung zu Feier, Treffen oder Veranstaltung.',
    kind: TemplateKind.invitation,
    designs: invitationDesigns,
    fields: const [
      TemplateFieldDef(key: 'anlass', label: 'Anlass (großer Titel)', required: true),
      TemplateFieldDef(key: 'gastgeber', label: 'Gastgeber / Einladende', required: true),
      TemplateFieldDef(key: 'datum_uhrzeit', label: 'Datum und Uhrzeit', required: true),
      TemplateFieldDef(key: 'ort', label: 'Ort / Adresse', type: TemplateFieldType.multiline, required: true),
      TemplateFieldDef(key: 'beschreibung', label: 'Einladungstext', type: TemplateFieldType.multiline),
      TemplateFieldDef(key: 'rueckmeldung', label: 'Rückmeldung an (Kontakt)'),
    ],
  ),
  TemplateDefinition(
    id: 'protokoll',
    title: 'Besprechungsprotokoll',
    iconName: 'fact_check',
    category: 'Arbeit & Organisation',
    description: 'Sitzungsprotokoll mit Teilnehmenden, Beschlüssen und Aufgaben.',
    kind: TemplateKind.protocol,
    designs: letterDesigns,
    fields: const [
      TemplateFieldDef(key: 'titel', label: 'Titel der Besprechung', required: true),
      TemplateFieldDef(key: 'datum_uhrzeit', label: 'Datum und Uhrzeit', required: true),
      TemplateFieldDef(key: 'ort', label: 'Ort'),
      TemplateFieldDef(key: 'leitung', label: 'Leitung / Protokollführung'),
      TemplateFieldDef(key: 'teilnehmer', label: 'Teilnehmende (eine Person pro Zeile)', type: TemplateFieldType.multiline, required: true),
      TemplateFieldDef(key: 'tagesordnung', label: 'Tagesordnung / Themen', type: TemplateFieldType.multiline),
      TemplateFieldDef(
        key: 'beschluesse',
        label: 'Beschlüsse und Aufgaben',
        type: TemplateFieldType.entries,
        entryFields: [
          TemplateFieldDef(key: 'text', label: 'Beschluss / Aufgabe'),
          TemplateFieldDef(key: 'verantwortlich', label: 'Verantwortlich'),
          TemplateFieldDef(key: 'frist', label: 'Frist'),
        ],
      ),
      TemplateFieldDef(key: 'naechster_termin', label: 'Nächster Termin'),
    ],
  ),
];

TemplateDefinition templateById(String id) =>
    templateDefinitions.firstWhere((d) => d.id == id,
        orElse: () => throw ArgumentError('Unbekannter Vorlagentyp: $id'));

// ---------------------------------------------------------------------------
// Daten-Zugriffshelfer
// ---------------------------------------------------------------------------

String dataString(Map<String, dynamic> data, String key) {
  final v = data[key];
  if (v == null) return '';
  return v.toString().trim();
}

List<Map<String, String>> dataEntries(Map<String, dynamic> data, String key) {
  final v = data[key];
  if (v is! List) return const [];
  return [
    for (final e in v)
      if (e is Map)
        e.map((k, val) => MapEntry(k.toString(), val?.toString() ?? '')),
  ];
}

/// Datum aus ISO (`2026-12-26`) oder Freitext ins deutsche Format bringen.
String germanDate(String raw) {
  final s = raw.trim();
  final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})').firstMatch(s);
  if (m != null) return '${m.group(3)}.${m.group(2)}.${m.group(1)}';
  return s;
}

// ---------------------------------------------------------------------------
// CV-Datenmodell (JSON-rundreisefähig)
// ---------------------------------------------------------------------------

class CvExperience {
  const CvExperience({this.company = '', this.position = '', this.from = '', this.to = '', this.description = ''});
  final String company;
  final String position;
  final String from;
  final String to;
  final String description;

  factory CvExperience.fromJson(Map<String, dynamic> j) => CvExperience(
        company: j['firma']?.toString() ?? '',
        position: j['position']?.toString() ?? '',
        from: j['von']?.toString() ?? '',
        to: j['bis']?.toString() ?? '',
        description: j['beschreibung']?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
        'firma': company,
        'position': position,
        'von': from,
        'bis': to,
        'beschreibung': description,
      };
}

class CvEducation {
  const CvEducation({this.institution = '', this.degree = '', this.from = '', this.to = ''});
  final String institution;
  final String degree;
  final String from;
  final String to;

  factory CvEducation.fromJson(Map<String, dynamic> j) => CvEducation(
        institution: j['einrichtung']?.toString() ?? '',
        degree: j['abschluss']?.toString() ?? '',
        from: j['von']?.toString() ?? '',
        to: j['bis']?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
        'einrichtung': institution,
        'abschluss': degree,
        'von': from,
        'bis': to,
      };
}

class CvNamedLevel {
  const CvNamedLevel({required this.name, this.level = ''});
  final String name;
  final String level;

  Map<String, dynamic> toJson() => {'name': name, 'stufe': level};

  /// Zeile „Name: Stufe" oder nur „Name" parsen.
  factory CvNamedLevel.parseLine(String line) {
    final idx = line.indexOf(':');
    if (idx < 0) return CvNamedLevel(name: line.trim());
    return CvNamedLevel(
      name: line.substring(0, idx).trim(),
      level: line.substring(idx + 1).trim(),
    );
  }

  String toLine() => level.isEmpty ? name : '$name: $level';
}

class CvData {
  const CvData({
    this.name = '',
    this.profession = '',
    this.email = '',
    this.phone = '',
    this.address = '',
    this.birthDate = '',
    this.profile = '',
    this.photoPath,
    this.experience = const [],
    this.education = const [],
    this.skills = const [],
    this.languages = const [],
    this.ortDatum = '',
  });

  final String name;
  final String profession;
  final String email;
  final String phone;
  final String address;
  final String birthDate;
  final String profile;
  final String? photoPath;
  final List<CvExperience> experience;
  final List<CvEducation> education;
  final List<CvNamedLevel> skills;
  final List<CvNamedLevel> languages;

  /// Abschlusszeile „Ort, Datum" (optional, z. B. Kopfband-Design).
  final String ortDatum;

  factory CvData.fromDataMap(Map<String, dynamic> data) {
    List<CvNamedLevel> parseLines(String key) => [
          for (final line in dataString(data, key).split('\n'))
            if (line.trim().isNotEmpty) CvNamedLevel.parseLine(line.trim()),
        ];
    return CvData(
      name: dataString(data, 'name'),
      profession: dataString(data, 'beruf'),
      email: dataString(data, 'email'),
      phone: dataString(data, 'telefon'),
      address: dataString(data, 'adresse'),
      birthDate: dataString(data, 'geburtsdatum'),
      profile: dataString(data, 'profil'),
      photoPath: dataString(data, 'foto_pfad').isEmpty ? null : dataString(data, 'foto_pfad'),
      experience: [for (final e in dataEntries(data, 'erfahrung')) CvExperience.fromJson(e)],
      education: [for (final e in dataEntries(data, 'ausbildung')) CvEducation.fromJson(e)],
      skills: parseLines('skills'),
      languages: parseLines('sprachen'),
      ortDatum: dataString(data, 'ort_datum'),
    );
  }

  Map<String, dynamic> toDataMap() => {
        'name': name,
        'beruf': profession,
        'email': email,
        'telefon': phone,
        'adresse': address,
        'geburtsdatum': birthDate,
        'profil': profile,
        'foto_pfad': photoPath ?? '',
        'erfahrung': [for (final e in experience) e.toJson()],
        'ausbildung': [for (final e in education) e.toJson()],
        'skills': [for (final s in skills) s.toLine()].join('\n'),
        'sprachen': [for (final s in languages) s.toLine()].join('\n'),
        'ort_datum': ortDatum,
      };

  Map<String, dynamic> toJson() => toDataMap();

  factory CvData.fromJson(Map<String, dynamic> json) => CvData.fromDataMap(json);
}

// ---------------------------------------------------------------------------
// Rechnung: Positionen und Summen (Cent-genau, §4.5/money.dart)
// ---------------------------------------------------------------------------

class InvoiceItem {
  const InvoiceItem({required this.description, required this.quantity, required this.unitPriceCents});
  final String description;

  /// Menge als Zahl (Stück/Stunden, auch 1,5 möglich).
  final double quantity;
  final int unitPriceCents;

  int get lineTotalCents => (quantity * unitPriceCents).round();

  factory InvoiceItem.fromJson(Map<String, dynamic> j) => InvoiceItem(
        description: j['beschreibung']?.toString() ?? '',
        quantity: (j['menge'] is num)
            ? (j['menge'] as num).toDouble()
            : double.tryParse((j['menge']?.toString() ?? '1').replaceAll(',', '.')) ?? 1,
        unitPriceCents: (j['einzelpreis_cents'] is num)
            ? (j['einzelpreis_cents'] as num).toInt()
            : int.tryParse(j['einzelpreis_cents']?.toString() ?? '') ??
                parseGermanAmountToCents(j['einzelpreis']?.toString() ?? '') ??
                0,
      );

  Map<String, dynamic> toJson() => {
        'beschreibung': description,
        'menge': quantity,
        'einzelpreis_cents': unitPriceCents,
      };
}

/// Auswahl-Eintrag „Eigener Satz" in den MwSt.-Auswahlfeldern: Wählt der
/// Nutzer ihn, erscheint ein Zahlenfeld, und der dort eingegebene Wert
/// wird als `mwst_satz` gespeichert und unverändert verwendet.
const String vatCustomOption = 'Eigener Satz';

/// Parst einen MwSt.-Satz in Prozent: ganze und dezimale Angaben mit
/// Komma oder Punkt als Trennzeichen (z. B. '19', '16', '8,5').
/// Gültig sind 0 bis 100; alles andere ergibt null.
double? parseVatRatePercent(String raw) {
  final s = raw.trim().replaceAll(',', '.');
  if (s.isEmpty) return null;
  final v = double.tryParse(s);
  if (v == null || v.isNaN || v.isInfinite || v < 0 || v > 100) return null;
  return v;
}

/// Anzeigeform eines MwSt.-Satzes: ohne Nachkommastellen, wenn ganzzahlig
/// ('19'), sonst mit Komma ('8,5').
String formatVatRate(double rate) => formatQuantity(rate);

class InvoiceTotals {
  const InvoiceTotals({required this.netCents, required this.vatCents, required this.grossCents, required this.vatRatePercent, required this.smallBusiness});
  final int netCents;
  final int vatCents;
  final int grossCents;
  final double vatRatePercent;
  final bool smallBusiness;
}

List<InvoiceItem> invoiceItemsFromData(Map<String, dynamic> data) => [
      for (final e in dataEntries(data, 'positionen'))
        InvoiceItem.fromJson(e),
    ];

/// Summenlogik: Netto = Summe der Positionen; MwSt. auf Netto (gerundet);
/// Kleinunternehmer (§ 19 UStG) → MwSt. 0, Brutto = Netto.
InvoiceTotals calculateInvoiceTotals({
  required List<InvoiceItem> items,
  required double vatRatePercent,
  required bool smallBusiness,
}) {
  final net = items.fold<int>(0, (sum, i) => sum + i.lineTotalCents);
  final rate = smallBusiness ? 0.0 : vatRatePercent;
  final vat = (net * rate / 100).round();
  return InvoiceTotals(
    netCents: net,
    vatCents: vat,
    grossCents: net + vat,
    vatRatePercent: rate,
    smallBusiness: smallBusiness,
  );
}

InvoiceTotals invoiceTotalsFromData(Map<String, dynamic> data) {
  return calculateInvoiceTotals(
    items: invoiceItemsFromData(data),
    vatRatePercent: parseVatRatePercent(dataString(data, 'mwst_satz')) ?? 19,
    smallBusiness: dataString(data, 'kleinunternehmer') == 'Ja',
  );
}

String formatQuantity(double q) =>
    q == q.roundToDouble() ? q.toInt().toString() : q.toString().replaceAll('.', ',');

// ---------------------------------------------------------------------------
// Text-Generatoren: Daten → editierbarer Dokumenttext (Brief-Typen,
// Protokoll, Einladung). CV/Rechnung/Quittung rendern strukturiert im PDF;
// ihr Text ist eine lesbare Vorschau desselben Inhalts.
// ---------------------------------------------------------------------------

String _letterHead(Map<String, dynamic> d) {
  final lines = <String>[
    dataString(d, 'absender_name'),
    dataString(d, 'absender_adresse'),
    '',
    dataString(d, 'empfaenger_name'),
    dataString(d, 'empfaenger_adresse'),
    '',
    dataString(d, 'ort_datum'),
    '',
  ];
  return lines.where((l) => l.isNotEmpty || true).join('\n');
}

String generateDocumentText(TemplateDefinition def, Map<String, dynamic> d) {
  switch (def.id) {
    case 'bewerbung':
      return '${_letterHead(d)}\n'
          'Bewerbung als ${dataString(d, 'stelle')}\n\n'
          'Sehr geehrte Damen und Herren,\n\n'
          'mit großem Interesse habe ich Ihre Stellenanzeige'
          '${dataString(d, 'quelle').isEmpty ? '' : ' (${dataString(d, 'quelle')})'} '
          'gelesen und bewerbe mich als ${dataString(d, 'stelle')}.\n\n'
          '${dataString(d, 'staerken')}\n\n'
          '${dataString(d, 'motivation')}\n\n'
          'Über eine Einladung zu einem persönlichen Gespräch freue ich mich sehr.\n\n'
          'Mit freundlichen Grüßen\n${dataString(d, 'absender_name')}';
    case 'kuendigung_wohnung':
      return '${_letterHead(d)}\n'
          'Kündigung des Mietvertrags${dataString(d, 'vertragsnummer').isEmpty ? '' : ' (Vertragsnummer: ${dataString(d, 'vertragsnummer')})'}\n\n'
          'Sehr geehrte Damen und Herren,\n\n'
          'hiermit kündige ich den Mietvertrag für die Wohnung\n'
          '${dataString(d, 'wohnungs_adresse')}\n'
          'fristgerecht zum ${germanDate(dataString(d, 'kuendigungs_datum'))}.\n\n'
          'Bitte bestätigen Sie mir den Erhalt dieser Kündigung und das '
          'Vertragsende schriftlich. Für die Wohnungsübergabe schlage ich '
          'einen Termin kurz vor dem Auszug vor.\n\n'
          'Mit freundlichen Grüßen\n${dataString(d, 'absender_name')}';
    case 'kuendigung_vertrag':
      return '${_letterHead(d)}\n'
          'Kündigung des Vertrags: ${dataString(d, 'vertragsart')}\n'
          'Vertrags-/Kundennummer: ${dataString(d, 'vertragsnummer')}\n\n'
          'Sehr geehrte Damen und Herren,\n\n'
          'hiermit kündige ich den oben genannten Vertrag '
          '(${dataString(d, 'vertragsart')}, Vertrags-/Kundennummer '
          '${dataString(d, 'vertragsnummer')}) fristgerecht zum '
          '${germanDate(dataString(d, 'kuendigungs_datum'))}, hilfsweise zum '
          'nächstmöglichen Zeitpunkt.\n\n'
          'Bitte bestätigen Sie mir die Kündigung und das Vertragsende '
          'schriftlich. Eine erteilte Einzugsermächtigung widerrufe ich zum '
          'Vertragsende.\n\n'
          'Mit freundlichen Grüßen\n${dataString(d, 'absender_name')}';
    case 'kuendigung_mitgliedschaft':
      return '${_letterHead(d)}\n'
          'Kündigung der Mitgliedschaft bei ${dataString(d, 'organisation')}'
          '${dataString(d, 'mitgliedsnummer').isEmpty ? '' : '\nMitgliedsnummer: ${dataString(d, 'mitgliedsnummer')}'}'
          '\n\nSehr geehrte Damen und Herren,\n\n'
          'hiermit kündige ich meine Mitgliedschaft bei '
          '${dataString(d, 'organisation')} fristgerecht zum '
          '${germanDate(dataString(d, 'kuendigungs_datum'))}, hilfsweise zum '
          'nächstmöglichen Zeitpunkt.\n\n'
          'Bitte bestätigen Sie mir die Kündigung und das Ende der '
          'Mitgliedschaft schriftlich.\n\n'
          'Mit freundlichen Grüßen\n${dataString(d, 'absender_name')}';
    case 'kuendigung_arbeit':
      return '${_letterHead(d)}\n'
          'Kündigung meines Arbeitsvertrags\n\n'
          'Sehr geehrte Damen und Herren,\n\n'
          'hiermit kündige ich meinen Arbeitsvertrag als '
          '${dataString(d, 'position')} ordentlich und fristgerecht zum '
          '${germanDate(dataString(d, 'kuendigungs_datum'))}.'
          '${dataString(d, 'resturlaub') == 'Ja' ? '\n\nMeinen Resturlaub und etwaige Überstunden möchte ich bis zum Vertragsende nehmen bzw. nach Ihrer Rückmeldung abstimmen.' : ''}'
          '\n\nIch bedanke mich für die Zusammenarbeit und bitte um ein '
          'qualifiziertes Arbeitszeugnis sowie eine schriftliche '
          'Kündigungsbestätigung.\n\n'
          'Mit freundlichen Grüßen\n${dataString(d, 'absender_name')}';
    case 'vollmacht':
      return 'Vollmacht\n\n'
          'Ich, ${dataString(d, 'vollmachtgeber_name')},\n'
          '${dataString(d, 'vollmachtgeber_adresse')},\n\n'
          'bevollmächtige hiermit\n\n'
          '${dataString(d, 'bevollmaechtigter_name')}'
          '${dataString(d, 'bevollmaechtigter_adresse').isEmpty ? '' : '\n${dataString(d, 'bevollmaechtigter_adresse')}'}'
          ',\n\nmich in folgender Angelegenheit zu vertreten:\n\n'
          '${dataString(d, 'angelegenheit')}\n\n'
          'Diese Vollmacht ist bis zum Widerruf gültig'
          '${dataString(d, 'gueltig_bis').isEmpty ? '.' : ', längstens bis zum ${germanDate(dataString(d, 'gueltig_bis'))}.'}'
          '\n\n${dataString(d, 'ort_datum')}\n\n'
          '_________________________\n'
          'Unterschrift ${dataString(d, 'vollmachtgeber_name')}';
    case 'einladung':
      return '${dataString(d, 'anlass')}\n\n'
          '${dataString(d, 'beschreibung')}\n\n'
          'Wann: ${dataString(d, 'datum_uhrzeit')}\n'
          'Wo: ${dataString(d, 'ort')}\n'
          'Gastgeber: ${dataString(d, 'gastgeber')}'
          '${dataString(d, 'rueckmeldung').isEmpty ? '' : '\nRückmeldung an: ${dataString(d, 'rueckmeldung')}'}';
    case 'protokoll':
      final decisions = dataEntries(d, 'beschluesse');
      final buffer = StringBuffer()
        ..writeln('Protokoll: ${dataString(d, 'titel')}')
        ..writeln('Datum und Uhrzeit: ${dataString(d, 'datum_uhrzeit')}')
        ..writeln('Ort: ${dataString(d, 'ort')}')
        ..writeln('Leitung / Protokoll: ${dataString(d, 'leitung')}')
        ..writeln()
        ..writeln('Teilnehmende:')
        ..writeln(dataString(d, 'teilnehmer'))
        ..writeln()
        ..writeln('Tagesordnung / Themen:')
        ..writeln(dataString(d, 'tagesordnung'))
        ..writeln()
        ..writeln('Beschlüsse und Aufgaben:');
      if (decisions.isEmpty) {
        buffer.writeln('keine Einträge');
      } else {
        for (final e in decisions) {
          buffer.writeln('- ${e['text'] ?? ''}'
              '${(e['verantwortlich'] ?? '').isEmpty ? '' : ' (Verantwortlich: ${e['verantwortlich']})'}'
              '${(e['frist'] ?? '').isEmpty ? '' : ' — Frist: ${e['frist']}'}');
        }
      }
      if (dataString(d, 'naechster_termin').isNotEmpty) {
        buffer
          ..writeln()
          ..writeln('Nächster Termin: ${dataString(d, 'naechster_termin')}');
      }
      return buffer.toString().trim();
    case 'quittung':
      final amount = parseGermanAmountToCents(dataString(d, 'betrag'));
      return 'Quittung\n\n'
          'Erhalten von: ${dataString(d, 'empfaenger_betrag_von')}\n'
          'Betrag: ${amount == null ? dataString(d, 'betrag') : formatCentsDeWithCurrency(amount)}'
          '${dataString(d, 'mwst_satz') == '0' || dataString(d, 'mwst_satz').isEmpty ? '' : ' (inkl. ${dataString(d, 'mwst_satz')} % MwSt.)'}'
          '\nFür: ${dataString(d, 'zweck')}\n\n'
          '${dataString(d, 'ort_datum')}\n\n'
          '_________________________\n${dataString(d, 'aussteller')}';
    case 'rechnung':
    case 'angebot':
      final totals = invoiceTotalsFromData(d);
      final isOffer = def.id == 'angebot';
      final buffer = StringBuffer()
        ..writeln(isOffer ? 'Angebot ${dataString(d, 'rechnungsnummer')}' : 'Rechnung ${dataString(d, 'rechnungsnummer')}')
        ..writeln(dataString(d, 'absender_name'))
        ..writeln(dataString(d, 'absender_adresse'))
        ..writeln()
        ..writeln('An: ${dataString(d, 'empfaenger_name')}')
        ..writeln(dataString(d, 'empfaenger_adresse'))
        ..writeln()
        ..writeln('Datum: ${germanDate(dataString(d, 'rechnungsdatum'))}')
        ..writeln();
      for (final item in invoiceItemsFromData(d)) {
        buffer.writeln('${item.description} — ${formatQuantity(item.quantity)} × '
            '${formatCentsDeWithCurrency(item.unitPriceCents)} = '
            '${formatCentsDeWithCurrency(item.lineTotalCents)}');
      }
      buffer
        ..writeln()
        ..writeln('Netto: ${formatCentsDeWithCurrency(totals.netCents)}')
        ..writeln(totals.smallBusiness
            ? 'Kein MwSt.-Ausweis (Kleinunternehmer, § 19 UStG).'
            : 'MwSt. ${formatVatRate(totals.vatRatePercent)} %: ${formatCentsDeWithCurrency(totals.vatCents)}')
        ..writeln('Gesamt: ${formatCentsDeWithCurrency(totals.grossCents)}');
      return buffer.toString().trim();
    case 'cv':
      final cv = CvData.fromDataMap(d);
      final buffer = StringBuffer()
        ..writeln(cv.name)
        ..writeln(cv.profession)
        ..writeln()
        ..writeln(cv.profile);
      for (final e in cv.experience) {
        buffer.writeln('${e.position}, ${e.company} (${e.from} – ${e.to})');
      }
      return buffer.toString().trim();
    default:
      return dataString(d, 'dokumenttext');
  }
}

/// Beispieldaten je Typ (für Tests und PDF-Smoke-Tests).
Map<String, dynamic> templateExampleData(String templateId) {
  const sender = {
    'absender_name': 'Max Mustermann',
    'absender_adresse': 'Musterstraße 1\n10115 Berlin',
    'empfaenger_name': 'Beispiel GmbH',
    'empfaenger_adresse': 'Beispielweg 2\n10117 Berlin',
    'ort_datum': 'Berlin, 26.12.2026',
  };
  switch (templateId) {
    case 'cv':
      return {
        'name': 'Max Mustermann',
        'beruf': 'Softwareentwickler',
        'email': 'max@example.com',
        'telefon': '030 123456',
        'adresse': 'Musterstraße 1\n10115 Berlin',
        'geburtsdatum': '1990-05-12',
        'profil': 'Entwickler mit Erfahrung in Flutter und Python.',
        'erfahrung': [
          {'firma': 'Beispiel GmbH', 'position': 'Entwickler', 'von': '01/2022', 'bis': 'heute', 'beschreibung': 'App-Entwicklung.'},
        ],
        'ausbildung': [
          {'einrichtung': 'TU Berlin', 'abschluss': 'B.Sc. Informatik', 'von': '2015', 'bis': '2019'},
        ],
        'skills': 'Dart: sehr gut\nPython: gut',
        'sprachen': 'Deutsch: Muttersprache\nEnglisch: B2',
      };
    case 'bewerbung':
      return {...sender, 'stelle': 'Flutter-Entwickler', 'staerken': 'Drei Jahre Flutter-Erfahrung.', 'motivation': 'Ihr Produkt überzeugt mich.', 'quelle': 'Ihre Website', 'firma': 'Beispiel GmbH'};
    case 'kuendigung_wohnung':
      return {...sender, 'wohnungs_adresse': 'Musterstraße 1\n10115 Berlin', 'kuendigungs_datum': '2027-03-31', 'vertragsnummer': 'MV-123'};
    case 'kuendigung_vertrag':
      return {...sender, 'vertragsart': 'Stromvertrag', 'vertragsnummer': 'KD-987', 'kuendigungs_datum': '2027-01-31'};
    case 'kuendigung_mitgliedschaft':
      return {...sender, 'organisation': 'FitStudio Berlin', 'mitgliedsnummer': 'M-42', 'kuendigungs_datum': '2027-02-28'};
    case 'kuendigung_arbeit':
      return {...sender, 'position': 'Sachbearbeiter', 'kuendigungs_datum': '2027-01-31', 'resturlaub': 'Ja'};
    case 'vollmacht':
      return {
        'vollmachtgeber_name': 'Max Mustermann',
        'vollmachtgeber_adresse': 'Musterstraße 1\n10115 Berlin',
        'bevollmaechtigter_name': 'Erika Mustermann',
        'bevollmaechtigter_adresse': 'Musterstraße 2\n10115 Berlin',
        'angelegenheit': 'Abholung eines Pakets bei der Post',
        'gueltig_bis': '2027-01-31',
        'ort_datum': 'Berlin, 26.12.2026',
      };
    case 'rechnung':
    case 'angebot':
      return {
        ...sender,
        'rechnungsnummer': templateId == 'angebot' ? 'ANG-2026-01' : 'RE-2026-01',
        'rechnungsdatum': '2026-12-26',
        'leistungsdatum': '2026-12-20',
        'steuernummer': 'St.-Nr. 123/456/78901',
        'positionen': [
          {'beschreibung': 'Beratung', 'menge': 2.0, 'einzelpreis_cents': 5000},
          {'beschreibung': 'Material', 'menge': 1.0, 'einzelpreis_cents': 1999},
        ],
        'mwst_satz': '19',
        'kleinunternehmer': 'Nein',
        'zahlungsziel': 'Zahlbar innerhalb von 14 Tagen.',
        'gueltig_bis': '2027-01-26',
      };
    case 'quittung':
      return {
        'empfaenger_betrag_von': 'Erika Mustermann',
        'betrag': '250,00',
        'zweck': 'Kaution für die Garage',
        'mwst_satz': '0',
        'ort_datum': 'Berlin, 26.12.2026',
        'aussteller': 'Max Mustermann',
      };
    case 'einladung':
      return {
        'anlass': 'Geburtstagsfeier',
        'gastgeber': 'Max Mustermann',
        'datum_uhrzeit': 'Samstag, 10.01.2027, 18 Uhr',
        'ort': 'Musterstraße 1\n10115 Berlin',
        'beschreibung': 'Ich lade dich herzlich zu meiner Feier ein.',
        'rueckmeldung': 'max@example.com',
      };
    case 'protokoll':
      return {
        'titel': 'Teamrunde',
        'datum_uhrzeit': '26.12.2026, 10 Uhr',
        'ort': 'Büro Berlin',
        'leitung': 'Max Mustermann',
        'teilnehmer': 'Max Mustermann\nErika Mustermann',
        'tagesordnung': 'Status und nächste Schritte',
        'beschluesse': [
          {'text': 'Bericht fertigstellen', 'verantwortlich': 'Erika', 'frist': '30.12.2026'},
        ],
        'naechster_termin': '02.01.2027',
      };
    default:
      return {...sender};
  }
}
