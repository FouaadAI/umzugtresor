/// Automatischer Katalog-Test (Paket 2, Spezifikation §10.12): läuft
/// über ALLE Pakete unter assets/templates/ und prüft Mindestanzahl
/// (≥ 50) und Kategorie-Mindestzahlen, Vollständigkeit der drei
/// Dateien, Schema-Validität, Sanitizer-/CSS-Sicherheitsgrenze,
/// Render- und Schwarz-Weiß-Pfad inkl. PDF-Erzeugung, den
/// Rechtsberatungs-Hinweis in rechts-nahen Paketen sowie die
/// Registrierung (bundledTemplatePackageIds + pubspec-Assets).
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/templates/block_model.dart';
import 'package:umzugtresor/core/templates/template_engine.dart';
import 'package:umzugtresor/core/templates/template_package_store.dart';
import 'package:umzugtresor/core/templates/template_pdf.dart';
import 'package:umzugtresor/core/templates/template_schema.dart';
import 'package:umzugtresor/features/html_templates/application/html_template_service.dart';

/// Kategorie-Zuordnung des Katalogs (Paket 2) mit Mindestzahlen.
const Map<String, List<String>> catalogCategories = {
  'CV & Bewerbung (min. 14)': [
    'lebenslauf_cv',
    'lebenslauf_cv_kopfband',
    'wohnungsbewerbung',
    'lebenslauf_klassisch',
    'lebenslauf_modern',
    'lebenslauf_kompakt',
    'lebenslauf_kreativ',
    'lebenslauf_tech',
    'lebenslauf_junior',
    'lebenslauf_akademisch',
    'lebenslauf_bilingual',
    'anschreiben_wohnung',
    'anschreiben_job',
    'initiativbewerbung',
    'selbstauskunft',
    'deckblatt_bewerbungsmappe',
  ],
  'Wohnen/Übergabe/Kaution (min. 12)': [
    'uebergabe_protokoll',
    'einzugsprotokoll',
    'auszugsprotokoll',
    'wohnungsgeberbestaetigung',
    'maengelanzeige',
    'fristsetzung_maengelbeseitigung',
    'uebergabe_vollmacht',
    'kautionsrueckforderung',
    'nebenkosten_pruefschreiben',
    'schluesselquittung',
    'schluessel_nachlieferung',
    'hausordnung_bestaetigung',
    'schoenheitsreparaturen_checkliste',
    'untermiet_anfrage',
    'nachmieter_vorschlag',
  ],
  'Verträge/Kündigungen/Vollmachten (min. 10)': [
    'kuendigungsschreiben',
    'kuendigung_mietvertrag',
    'sonderkuendigung',
    'kuendigung_abo',
    'kuendigung_mobilfunk_internet',
    'kuendigung_fitnessstudio',
    'kuendigung_versicherung',
    'kuendigung_mitgliedschaft',
    'widerruf',
    'vollmacht_allgemein',
    'vorsorgevollmacht',
  ],
  'Umzug/Logistik/Checklisten (min. 8)': [
    'umzug_inventar_checkliste',
    'inventar_wertliste',
    'karton_inhaltsblatt',
    'umzugshelfer_plan',
    'transport_checkliste',
    'halteverbot_antrag',
    'schadensprotokoll',
    'ummelde_checkliste',
    'nachsende_adressaenderung',
  ],
  'Finanzen/Nachweise/Alltag (min. 6)': [
    'rechnung_kleinunternehmer',
    'quittung',
    'zahlungserinnerung',
    'ratenzahlungsvereinbarung',
    'privatdarlehen_leihschein',
    'besprechungsprotokoll',
    'einladung',
  ],
};

const Map<String, int> catalogCategoryMinimums = {
  'CV & Bewerbung (min. 14)': 14,
  'Wohnen/Übergabe/Kaution (min. 12)': 12,
  'Verträge/Kündigungen/Vollmachten (min. 10)': 10,
  'Umzug/Logistik/Checklisten (min. 8)': 8,
  'Finanzen/Nachweise/Alltag (min. 6)': 6,
};

/// Rechts-nahe Pakete: Ihr HTML muss den ehrlichen Hinweis enthalten,
/// dass es sich um eine Formulierungshilfe ohne Rechtsberatung handelt.
const Set<String> legalDisclaimerPackages = {
  'kuendigungsschreiben',
  'kuendigung_mietvertrag',
  'sonderkuendigung',
  'kuendigung_abo',
  'kuendigung_mobilfunk_internet',
  'kuendigung_fitnessstudio',
  'kuendigung_versicherung',
  'kuendigung_mitgliedschaft',
  'widerruf',
  'vollmacht_allgemein',
  'vorsorgevollmacht',
  'wohnungsgeberbestaetigung',
  'maengelanzeige',
  'fristsetzung_maengelbeseitigung',
  'uebergabe_vollmacht',
  'kautionsrueckforderung',
  'nebenkosten_pruefschreiben',
  'untermiet_anfrage',
  'halteverbot_antrag',
  'schadensprotokoll',
  'zahlungserinnerung',
  'ratenzahlungsvereinbarung',
  'privatdarlehen_leihschein',
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final templateRoot = Directory('assets/templates');
  final packageIds = templateRoot
      .listSync()
      .whereType<Directory>()
      .map((d) => d.uri.pathSegments.where((s) => s.isNotEmpty).last)
      .toList()
    ..sort();

  group('Vorlagen-Katalog (Paket 2)', () {
    test(
        'Katalog enthält mindestens 50 Pakete (exakt: ${packageIds.length})',
        () {
      expect(packageIds.length, greaterThanOrEqualTo(50),
          reason:
              'Nur ${packageIds.length} Pakete gefunden — Paket 2 verlangt mindestens 50.');
    });

    test('jede Kategorie erreicht ihre Mindestzahl, keine unbekannten Pakete',
        () {
      final known = <String>{};
      for (final entry in catalogCategories.entries) {
        known.addAll(entry.value);
        final present =
            entry.value.where((id) => packageIds.contains(id)).length;
        expect(present, greaterThanOrEqualTo(catalogCategoryMinimums[entry.key]!),
            reason:
                'Kategorie ${entry.key}: nur $present von mindestens ${catalogCategoryMinimums[entry.key]} vorhanden.');
      }
      final unknown = packageIds.where((id) => !known.contains(id)).toList();
      expect(unknown, isEmpty,
          reason:
              'Pakete ohne Kategorie-Zuordnung im Katalog-Test: $unknown — bitte in catalogCategories aufnehmen.');
    });

    test('keine doppelten Pakete (alle HTML-Inhalte verschieden)', () {
      final contents = <String, String>{};
      for (final id in packageIds) {
        contents[id] =
            File('assets/templates/$id/template.html').readAsStringSync();
      }
      expect(contents.values.toSet().length, contents.length,
          reason: 'Zwei Pakete haben identische template.html-Inhalte.');
    });

    test(
        'jedes Paket: 3 Dateien, gültiges Schema, Sanitizer/CSS ok, '
        'Rendern + S/W-PDF fehlerfrei, Rechts-Hinweis wo nötig, '
        'Registrierung vollständig', () async {
      final pubspec = File('pubspec.yaml').readAsStringSync();
      const renderer = PwTemplatePdfRenderer();
      for (final id in packageIds) {
        final dir = 'assets/templates/$id';
        final htmlFile = File('$dir/template.html');
        final cssFile = File('$dir/style.css');
        final schemaFile = File('$dir/schema.json');
        expect(htmlFile.existsSync(), isTrue, reason: '$id: template.html fehlt');
        expect(cssFile.existsSync(), isTrue, reason: '$id: style.css fehlt');
        expect(schemaFile.existsSync(), isTrue,
            reason: '$id: schema.json fehlt');

        final schemaText = schemaFile.readAsStringSync();
        final schema = TemplateSchema.parse(schemaText);
        expect(schema.id, id, reason: '$id: Schema-ID ≠ Ordnername');
        expect(schema.fields, isNotEmpty, reason: '$id: keine Felder');

        // Lädt das Paket vollständig: Schema + HTML-Sanitizer + CSS —
        // jede verbotene Referenz/jedes verbotene Tag wirft hier.
        final package = loadPackageFromFiles(
          html: htmlFile.readAsStringSync(),
          css: cssFile.readAsStringSync(),
          schemaJson: schemaText,
          source: 'catalog-test',
        );

        // Rendern mit leeren Werten und im strikten S/W-Modus bis zur PDF.
        final values = schema.emptyValues();
        final rendered = renderTemplate(package, values);
        expect(rendered.blocks, isNotEmpty,
            reason: '$id: Rendering liefert keine Blöcke');
        final bwBlocks = applyBlackAndWhite(rendered.blocks);
        final pdf = await renderer.render(
          blocks: bwBlocks,
          options: const TemplateRenderOptions(blackAndWhite: true),
        );
        expect(pdf.length, greaterThan(0), reason: '$id: S/W-PDF ist leer');

        if (legalDisclaimerPackages.contains(id)) {
          expect(htmlFile.readAsStringSync(), contains('keine Rechtsberatung'),
              reason:
                  '$id: Rechts-nahes Paket ohne „keine Rechtsberatung"-Hinweis im HTML');
        }

        expect(bundledTemplatePackageIds, contains(id),
            reason: '$id: nicht in bundledTemplatePackageIds registriert');
        expect(pubspec, contains('- assets/templates/$id/'),
            reason: '$id: Asset-Verzeichnis fehlt in pubspec.yaml');
      }
    });
  });
}
