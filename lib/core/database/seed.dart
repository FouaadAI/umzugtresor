/// Seed-Daten (Spezifikation Anhang A/B): DE-Umzugscheckliste mit Offsets
/// relativ zum Umzugstag und Standardräume. Der Seed ist Code, wird einmal
/// je Umzug/Übergabe eingefügt und gehört danach dem Nutzer (änder- und
/// löschbar, kein Re-Seed bei App-Updates, Spezifikation §6.5).
library;

/// Ein Checklisten-Vorlageneintrag.
class ChecklistTemplateItem {
  const ChecklistTemplateItem({
    required this.daysOffset,
    required this.category,
    required this.title,
    this.description = '',
  });

  final int daysOffset;

  /// admin | contracts | home | finance | other
  final String category;
  final String title;
  final String description;
}

/// DE-Umzugscheckliste (Anhang A). Fristen sind Orientierung und örtlich
/// zu prüfen — die App gibt keine Rechtsgarantie (Spezifikation §18.3).
const List<ChecklistTemplateItem> checklistTemplate = [
  ChecklistTemplateItem(
    daysOffset: -90,
    category: 'contracts',
    title: 'Mietvertrag neue Wohnung unterschrieben, Kaution geklärt',
  ),
  ChecklistTemplateItem(
    daysOffset: -90,
    category: 'admin',
    title: 'Alte Wohnung fristgerecht kündigen',
    description: 'Frist im eigenen Mietvertrag prüfen.',
  ),
  ChecklistTemplateItem(
    daysOffset: -60,
    category: 'contracts',
    title: 'Umzugsfirma/Transport buchen oder Helfer organisieren',
  ),
  ChecklistTemplateItem(
    daysOffset: -30,
    category: 'contracts',
    title: 'Strom/Gas: Abmeldung alt, Anmeldung neu',
    description: 'Zählerstände am Übergabetag notieren (Übergabe-Modul).',
  ),
  ChecklistTemplateItem(
    daysOffset: -30,
    category: 'contracts',
    title: 'Internet/Telefon ummelden oder neu abschließen',
  ),
  ChecklistTemplateItem(
    daysOffset: -30,
    category: 'admin',
    title: 'Nachsendeauftrag bei der Post einrichten',
  ),
  ChecklistTemplateItem(
    daysOffset: -21,
    category: 'home',
    title: 'Kartons, Verpackung, Etiketten besorgen; ausmisten',
  ),
  ChecklistTemplateItem(
    daysOffset: -14,
    category: 'admin',
    title: 'Arbeitgeber, Krankenkasse, Bank über neue Adresse informieren',
  ),
  ChecklistTemplateItem(
    daysOffset: -14,
    category: 'finance',
    title: 'Daueraufträge und Abos auf neue Adresse/Kosten prüfen',
  ),
  ChecklistTemplateItem(
    daysOffset: -7,
    category: 'home',
    title: 'Schlüsselübergabe-Termine alt/neu vereinbaren',
  ),
  ChecklistTemplateItem(
    daysOffset: -7,
    category: 'home',
    title: 'Kühlschrank abtauen, Gefriergut verbrauchen',
  ),
  ChecklistTemplateItem(
    daysOffset: -1,
    category: 'home',
    title: 'Zählerstände alte Wohnung fotografieren',
    description: 'Am besten direkt im Übergabe-Modul erfassen.',
  ),
  ChecklistTemplateItem(
    daysOffset: 0,
    category: 'home',
    title: 'Umzugstag: Kartons zählen, QR-Scan beim Ein-/Ausladen',
  ),
  ChecklistTemplateItem(
    daysOffset: 0,
    category: 'home',
    title: 'Übergabeprotokoll alte und neue Wohnung mit Fotos + Signatur',
  ),
  ChecklistTemplateItem(
    daysOffset: 3,
    category: 'home',
    title: 'Namensschilder Klingel/Briefkasten, Wohnung auf Mängel prüfen',
  ),
  ChecklistTemplateItem(
    daysOffset: 7,
    category: 'admin',
    title: 'Ummeldung beim Bürgeramt',
    description: 'Übliche Frist: 14 Tage nach Einzug — bitte örtlich prüfen.',
  ),
  ChecklistTemplateItem(
    daysOffset: 7,
    category: 'admin',
    title: 'Rundfunkbeitrag ummelden',
  ),
  ChecklistTemplateItem(
    daysOffset: 14,
    category: 'admin',
    title: 'Kfz ummelden (falls vorhanden), Versicherungen Adresse ändern',
  ),
  ChecklistTemplateItem(
    daysOffset: 30,
    category: 'finance',
    title: 'Kautionsrückzahlung alte Wohnung verfolgen',
    description: 'Im Kautions-Ledger der Übergabe dokumentieren.',
  ),
  ChecklistTemplateItem(
    daysOffset: 30,
    category: 'home',
    title: 'Alle Kartons ausgepackt? Inventar für Hausratversicherung exportieren',
  ),
];

/// Standardräume für Übergaben (Anhang B) — Vorschläge, Freitext möglich.
const List<String> standardRooms = [
  'Flur',
  'Wohnzimmer',
  'Schlafzimmer',
  'Kinderzimmer',
  'Küche',
  'Bad',
  'WC',
  'Balkon/Terrasse',
  'Keller',
  'Abstellraum',
  'Garage/Stellplatz',
];

/// Vorschläge für Schlüsseltypen (Anhang B).
const List<String> keyTypeSuggestions = [
  'Wohnung',
  'Haustür',
  'Briefkasten',
  'Keller',
  'Garage',
  'Sonstige',
];

/// Vorschläge für Zielräume von Kartons.
const List<String> targetRoomSuggestions = [
  'Wohnzimmer',
  'Schlafzimmer',
  'Kinderzimmer',
  'Küche',
  'Bad',
  'Flur',
  'Keller',
  'Büro',
  'Abstellraum',
];
