/// Reparatur-Runde v1.8.1 (Spezifikation §10.18): Unit-Tests für
/// die Text-Kennzahlen (Punkt a) und die Fachgebiet-Zuordnung der
/// zusammengeführten Vorlagen-Galerie (Punkt b) — inklusive des
/// echten Katalogs: Jedes der 58 gebündelten Pakete muss in ein
/// echtes Fachgebiet fallen (nicht „Sonstiges"), und die Duplikate
/// Einladung/Besprechungsprotokoll landen im selben Fachgebiet wie
/// ihre klassischen Gegenstücke.
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/templates/template_schema.dart';
import 'package:umzugtresor/app/labels.dart';
import 'package:umzugtresor/core/utils/text_stats.dart';
import 'package:umzugtresor/l10n/generated/app_localizations_de.dart';
import 'package:umzugtresor/features/templates/domain/gallery_categories.dart';
import 'package:umzugtresor/features/templates/domain/template_definitions.dart';

void main() {
  group('Text-Kennzahlen (§10.18a)', () {
    test('Zeichen zählen Codepoints (Umlaute/Emoji zählen einfach)', () {
      expect(countCharacters(''), 0);
      expect(countCharacters('Hallo'), 5);
      expect(countCharacters('Grüße!'), 6);
      expect(countCharacters('a🎉b'), 3);
    });

    test('Wörter zählen whitespace-getrennte Abschnitte', () {
      expect(countWords(''), 0);
      expect(countWords('   '), 0);
      expect(countWords('ein Wort'), 2);
      expect(countWords('  viele   Leerzeichen\nund\tTabs  '), 4);
      expect(countWords('eins'), 1);
    });

    test('Zeilen zählen Umbruch-getrennt, leer = 0', () {
      expect(countLines(''), 0);
      expect(countLines('eine Zeile'), 1);
      expect(countLines('a\nb\nc'), 3);
      expect(countLines('a\n'), 2);
    });

    test('Deutsche Tausender-Gruppierung', () {
      expect(formatCountDe(0), '0');
      expect(formatCountDe(999), '999');
      expect(formatCountDe(1234), '1.234');
      expect(formatCountDe(1234567), '1.234.567');
    });

    test('Kennzahlen-Zeile mit Singular/Plural', () {
      expect(textStatsLine(AppLocalizationsDe(), ''), '0 Zeichen');
      expect(textStatsLine(AppLocalizationsDe(), 'Wort'), '4 Zeichen · 1 Wort · 1 Zeile');
      expect(
        textStatsLine(AppLocalizationsDe(), 'eins zwei\ndrei'),
        '14 Zeichen · 3 Wörter · 2 Zeilen',
      );
      final long = 'Wort ' * 300; // 1500 Zeichen, 300 Wörter
      expect(textStatsLine(AppLocalizationsDe(), long), contains('1.500 Zeichen'));
      expect(textStatsLine(AppLocalizationsDe(), long), contains('300 Wörter'));
    });

    test('Seiten-Schätzung rundet auf und kennt die Ränder', () {
      expect(estimatePageCount(wrappedLines: 0, linesPerPage: 40), 0);
      expect(estimatePageCount(wrappedLines: 1, linesPerPage: 40), 1);
      expect(estimatePageCount(wrappedLines: 40, linesPerPage: 40), 1);
      expect(estimatePageCount(wrappedLines: 41, linesPerPage: 40), 2);
      expect(estimatePageCount(wrappedLines: 85, linesPerPage: 40), 3);
      // Entarteter Nenner: jede Zeile eine Seite (nie Division durch 0).
      expect(estimatePageCount(wrappedLines: 5, linesPerPage: 0), 5);
    });
  });

  group('Galerie-Fachgebiete (§10.18b)', () {
    test('„Sonstiges" ist immer das letzte Fachgebiet', () {
      expect(galleryCategories.last, galleryFallbackCategory);
      expect(galleryCategories.toSet().length, galleryCategories.length);
    });

    test('Klassische Kategorien bleiben, Unbekanntes fällt zurück', () {
      for (final def in templateDefinitions) {
        expect(
          galleryCategoryForClassic(def.category),
          def.category,
          reason: 'Klassische Vorlage ${def.id} verliert ihr Fachgebiet',
        );
      }
      expect(galleryCategoryForClassic('Irgendwas'), 'Sonstiges');
      expect(galleryCategoryForClassic(''), 'Sonstiges');
    });

    test('Paket-Kategorien werden auf die Fachgebiete abgebildet', () {
      String map(String id, String cat) =>
          galleryCategoryForPackage(id: id, category: cat);
      expect(map('lebenslauf_cv', 'Bewerbung & Beruf'), 'Beruf & Bewerbung');
      expect(map('uebergabe_protokoll', 'Übergabe'), 'Wohnen & Übergabe');
      expect(map('einzugsprotokoll', 'Wohnen & Übergabe'),
          'Wohnen & Übergabe');
      expect(map('ummelde_checkliste', 'Umzug'), 'Umzug');
      expect(map('kuendigungsschreiben', 'Briefe'), 'Kündigungen');
      expect(map('kuendigung_abo', 'Verträge & Kündigung'), 'Kündigungen');
      expect(map('sonderkuendigung', 'Verträge & Kündigung'), 'Kündigungen');
      expect(map('vollmacht_allgemein', 'Verträge & Kündigung'),
          'Recht & Vollmachten');
      expect(map('vorsorgevollmacht', 'Verträge & Kündigung'),
          'Recht & Vollmachten');
      expect(map('widerruf', 'Verträge & Kündigung'), 'Recht & Vollmachten');
      expect(map('quittung', 'Finanzen & Alltag'), 'Geld & Geschäft');
      expect(map('privatdarlehen_leihschein', 'Finanzen & Alltag'),
          'Geld & Geschäft');
      expect(map('besprechungsprotokoll', 'Finanzen & Alltag'),
          'Arbeit & Organisation');
      expect(map('einladung', 'Finanzen & Alltag'), 'Privat & Feiern');
    });

    test('Importierte Pakete mit fremder Kategorie landen in „Sonstiges"',
        () {
      expect(
        galleryCategoryForPackage(id: 'mein_paket', category: 'Exotisch'),
        'Sonstiges',
      );
      expect(
        galleryCategoryForPackage(id: 'mein_paket', category: ''),
        'Sonstiges',
      );
    });

    test('Echter Katalog: alle 58 Pakete sind einsortiert', () async {
      final dir = Directory('assets/templates');
      final packageDirs = dir
          .listSync()
          .whereType<Directory>()
          .where((d) => File('${d.path}/schema.json').existsSync())
          .toList();
      expect(packageDirs.length, 58,
          reason: 'Kataloggröße wie in §10.15 dokumentiert');
      for (final d in packageDirs) {
        final raw = await File('${d.path}/schema.json').readAsString();
        final schema = TemplateSchema.parse(raw);
        final category = galleryCategoryForPackage(
          id: schema.id,
          category: schema.category,
        );
        expect(
          galleryCategories.contains(category),
          isTrue,
          reason: '${schema.id}: kein gültiges Fachgebiet',
        );
        expect(
          category,
          isNot('Sonstiges'),
          reason: '${schema.id} (Kategorie „${schema.category}") darf '
              'nicht im Restfach landen',
        );
      }
    });

    test('Duplikate teilen das Fachgebiet ihrer klassischen Zwillinge', () {
      final classicEinladung = templateById('einladung');
      final classicProtokoll = templateById('protokoll');
      expect(
        galleryCategoryForPackage(
            id: 'einladung', category: 'Finanzen & Alltag'),
        galleryCategoryForClassic(classicEinladung.category),
      );
      expect(
        galleryCategoryForPackage(
            id: 'besprechungsprotokoll', category: 'Finanzen & Alltag'),
        galleryCategoryForClassic(classicProtokoll.category),
      );
    });
  });
}
