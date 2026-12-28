/// Gemeinsame Fachgebiete der Vorlagen-Galerie (v1.8.1,
/// Spezifikation §10.18): Klassische Vorlagen (§10.10) und Pakete der
/// HTML-Engine (§10.12) erscheinen in DERSELBEN Sortierung. Die
/// Engine-Herkunft eines Eintrags zeigt ein HTML-Badge an der Karte,
/// nicht mehr eine getrennte Sektion. Alles, was sich keinem
/// Fachgebiet zuordnen lässt (z. B. importierte Pakete mit fremder
/// Kategorie), landet ehrlich in „Sonstiges".
///
/// Reines Dart ohne Flutter-Imports, damit die Zuordnung im Harness
/// unit-getestet wird.
library;

/// Die Fachgebiete der Galerie in Anzeige-Reihenfolge.
/// „Sonstiges" steht immer zuletzt.
const List<String> galleryCategories = [
  'Beruf & Bewerbung',
  'Wohnen & Übergabe',
  'Umzug',
  'Kündigungen',
  'Recht & Vollmachten',
  'Geld & Geschäft',
  'Privat & Feiern',
  'Arbeit & Organisation',
  'Sonstiges',
];

/// Auffang-Fachgebiet für alles ohne klare Zuordnung.
const String galleryFallbackCategory = 'Sonstiges';

/// Fachgebiet einer klassischen Vorlage (§10.10): Ihre Kategorie ist
/// bereits ein Fachgebiet; Unbekanntes fällt auf „Sonstiges".
String galleryCategoryForClassic(String category) =>
    galleryCategories.contains(category) ? category : galleryFallbackCategory;

/// Fachgebiet eines Engine-Pakets (§10.12) aus Paket-ID und der
/// Kategorie seiner schema.json. Die Paket-Kategorien des Katalogs
/// („Bewerbung & Beruf", „Wohnen & Übergabe", „Verträge & Kündigung",
/// „Finanzen & Alltag", „Umzug", „Übergabe", „Briefe") werden auf die
/// gemeinsamen Fachgebiete abgebildet; innerhalb gemischter
/// Paket-Kategorien entscheidet die Paket-ID. Importierte Pakete mit
/// unbekannter Kategorie landen in „Sonstiges".
String galleryCategoryForPackage({
  required String id,
  required String category,
}) {
  switch (category) {
    case 'Bewerbung & Beruf':
      return 'Beruf & Bewerbung';
    case 'Wohnen & Übergabe':
    case 'Übergabe':
      return 'Wohnen & Übergabe';
    case 'Umzug':
      return 'Umzug';
    case 'Verträge & Kündigung':
      // Gemischte Kategorie: Vollmachten und der Widerruf gehören zu
      // Recht & Vollmachten, alle Kündigungen zu Kündigungen.
      if (id == 'vollmacht_allgemein' ||
          id == 'vorsorgevollmacht' ||
          id == 'widerruf') {
        return 'Recht & Vollmachten';
      }
      return 'Kündigungen';
    case 'Finanzen & Alltag':
      // Gemischte Kategorie: Das Protokoll ist Arbeit & Organisation,
      // die Einladung Privat & Feiern, der Rest Geld & Geschäft.
      if (id == 'besprechungsprotokoll') return 'Arbeit & Organisation';
      if (id == 'einladung') return 'Privat & Feiern';
      return 'Geld & Geschäft';
    case 'Briefe':
      // Einziger Vertreter ist das Kündigungsschreiben.
      if (id == 'kuendigungsschreiben') return 'Kündigungen';
      return galleryFallbackCategory;
    default:
      return galleryFallbackCategory;
  }
}
