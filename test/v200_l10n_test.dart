/// v2.0.0 Sprachen-Paket (§10.20): Parität aller ARB-Tabellen,
/// Kein-Hartcodiert-Scan der Präsentationsschicht, Locale-Auflösung,
/// RTL, Seed-Lokalisierung und Begriffshilfe.
library;

import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/database/daos/move_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/l10n/app_locales.dart';
import 'package:umzugtresor/core/l10n/asset_term_aid_port.dart';
import 'package:umzugtresor/features/settings/presentation/legal_screen.dart';
import 'package:umzugtresor/l10n/generated/app_localizations.dart';
import 'package:umzugtresor/l10n/generated/app_localizations_en.dart';

Map<String, dynamic> _readArb(String code) {
  final file = File('lib/l10n/app_$code.arb');
  return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
}

Set<String> _keysOf(Map<String, dynamic> arb) =>
    arb.keys.where((k) => !k.startsWith('@')).toSet();

/// Platzhalter-Namen eines ARB-Werts (inkl. ICU-Plural-Unterbäume).
/// Ein Platzhalter ist `{name}` oder `{name, ...}` — ein Wort direkt
/// nach `{` ohne folgendes `,`/`}` ist Plural-Zweigtext, kein Name.
Set<String> _placeholdersOf(String value) {
  final names = <String>{};
  final pattern = RegExp(r'\{\s*([A-Za-z_][A-Za-z0-9_]*)\s*[,}]');
  for (final match in pattern.allMatches(value)) {
    final name = match.group(1)!;
    if (name != 'plural' && name != 'select') names.add(name);
  }
  return names;
}

void main() {
  group('ARB-Parität (§10.20)', () {
    final codes = [
      for (final locale in kSupportedLocales)
        localeToSettingValue(locale),
    ];

    test('jede Sprache hat exakt die deutschen Schlüssel, keine Leerwerte',
        () {
      final de = _readArb('de');
      final deKeys = _keysOf(de);
      expect(deKeys.length, greaterThan(1500));
      for (final code in codes) {
        final arb = _readArb(code);
        final keys = _keysOf(arb);
        expect(keys, deKeys, reason: '$code: Schlüsselsatz weicht ab');
        for (final key in keys) {
          final value = arb[key];
          expect(value, isA<String>(), reason: '$code/$key kein String');
          expect((value as String).trim(), isNotEmpty,
              reason: '$code/$key ist leer');
        }
      }
    });

    test('Platzhalter stimmen je Schlüssel mit Deutsch überein', () {
      final de = _readArb('de');
      for (final code in codes) {
        if (code == 'de') continue;
        final arb = _readArb(code);
        for (final key in _keysOf(de)) {
          expect(
            _placeholdersOf(arb[key] as String),
            _placeholdersOf(de[key] as String),
            reason: '$code/$key: Platzhalter weichen ab',
          );
        }
      }
    });

    test('App-Name bleibt in allen Sprachen der Markenname', () {
      for (final code in codes) {
        final arb = _readArb(code);
        expect(arb['appTitle'], 'UmzugTresor & Editor', reason: code);
      }
    });
  });

  group('Kein hartcodiertes Deutsch in der Präsentationsschicht', () {
    // Bewusst deutsch (§10.20-Grenze): Dokument-/Export-/Index-Texte und
    // Entwickler-Fehlermeldungen. Alles andere muss über ARB laufen.
    const allowlist = <(String, String)>[
      ('lib/app/providers.dart', 'muss in main() überschrieben werden'),
      ('lib/features/handover/presentation/landlord_confirmation_screen.dart',
          'Wohnungsgeberbestätigung'), // Share-Betreff des Dokuments
      ('lib/features/handover/presentation/handover_pdf_screen.dart',
          'Übergabeprotokoll'), // Share-Betreff des Dokuments
      ('lib/features/move/presentation/box_detail_screen.dart',
          'Türbreite'), // FTS-Index-Body, keine Anzeige
      ('lib/features/move/presentation/inventory_screen.dart',
          'Schätzwert'), // CSV-Export-Kopf (Dateiformat)
    ];

    test('keine String-Literale mit Umlauten außerhalb der Allowlist', () {
      final files = <File>[
        ...Directory('lib/app')
            .listSync(recursive: true)
            .whereType<File>()
            .where((f) => f.path.endsWith('.dart')),
        ...Directory('lib/features')
            .listSync(recursive: true)
            .whereType<File>()
            .where((f) =>
                f.path.endsWith('.dart') && f.path.contains('/presentation/')),
      ];
      final literalPattern =
          RegExp(r'''['"]([^'"\n]*[äöüÄÖÜß][^'"\n]*)['"]''');
      final violations = <String>[];
      for (final file in files) {
        final lines = file.readAsLinesSync();
        for (var i = 0; i < lines.length; i++) {
          final code = lines[i].split('//').first;
          for (final match in literalPattern.allMatches(code)) {
            final text = match.group(1) ?? '';
            final allowed = allowlist.any(
                (a) => file.path.endsWith(a.$1) && text.contains(a.$2));
            if (!allowed) {
              violations.add('${file.path}:${i + 1}: $text');
            }
          }
        }
      }
      expect(violations, isEmpty, reason: violations.join('\n'));
    });
  });

  group('Locale-Auflösung (§10.17)', () {
    test('manuelle Wahl gewinnt immer', () {
      expect(
        resolveAppLocale(
            settingValue: 'ka', deviceLocale: const Locale('ar')),
        const Locale('ka'),
      );
      expect(
        resolveAppLocale(
            settingValue: 'sr_Latn', deviceLocale: const Locale('de')),
        Locale.fromSubtags(languageCode: 'sr', scriptCode: 'Latn'),
      );
    });

    test('Gerätesprache wird genutzt, wenn unterstützt', () {
      expect(resolveAppLocale(deviceLocale: const Locale('tr')),
          const Locale('tr'));
      expect(resolveAppLocale(deviceLocale: const Locale('ar', 'EG')),
          const Locale('ar'));
    });

    test('nicht unterstützte Gerätesprache fällt auf Englisch zurück', () {
      expect(resolveAppLocale(deviceLocale: const Locale('ja')),
          const Locale('en'));
      expect(resolveAppLocale(deviceLocale: const Locale('da')),
          const Locale('en'));
      expect(resolveAppLocale(), const Locale('en'));
    });

    test('RTL nur für Arabisch und Persisch', () {
      expect(isRtlLocale(const Locale('ar')), isTrue);
      expect(isRtlLocale(const Locale('fa')), isTrue);
      for (final locale in kSupportedLocales) {
        if (locale.languageCode == 'ar' || locale.languageCode == 'fa') {
          continue;
        }
        expect(isRtlLocale(locale), isFalse, reason: '$locale');
      }
    });

    test('Setting-Werte sind rundreisefähig', () {
      for (final locale in kSupportedLocales) {
        expect(localeFromSettingValue(localeToSettingValue(locale)), locale);
      }
      expect(kSupportedLocales, hasLength(24));
    });
  });

  group('Seed-Lokalisierung (§10.20)', () {
    test('Checkliste wird in der aktiven Sprache angelegt', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final dao = MoveDao(db);
      final en = AppLocalizationsEn();
      final move = await dao.createMove(
        title: 'Test',
        targetDate: DateTime(2027, 1, 1),
        seedL10n: en,
      );
      final items = await dao.watchChecklist(move.id).first;
      expect(items, isNotEmpty);
      expect(items.map((i) => i.title), contains(en.seedItemRegistration));
      expect(items.map((i) => i.title),
          isNot(contains('Ummeldung beim Bürgeramt')));
    });
  });

  group('Begriffshilfe (§10.20)', () {
    final port = AssetTermAidPort();

    test('Asset: alle 34 Begriffe mit allen 23 Übersetzungen', () {
      final raw = File('assets/l10n/term_aid.json').readAsStringSync();
      final terms = parseTermAidJson(raw);
      expect(terms, hasLength(34));
      const expected = {
        'en', 'ar', 'bg', 'el', 'es', 'fa', 'fr', 'hr', 'it', 'ka', 'ku',
        'nl', 'pl', 'pt', 'ro', 'ru', 'sr_Latn', 'sq', 'cs', 'tr', 'uk',
        'hu', 'vi',
      };
      for (final term in terms) {
        expect(term.germanTerm.trim(), isNotEmpty);
        expect(term.germanExplanation.trim(), isNotEmpty);
        expect(term.translations.keys.toSet(), expected,
            reason: term.germanTerm);
        for (final text in term.translations.values) {
          expect(text.translation.trim(), isNotEmpty);
          expect(text.context.trim(), isNotEmpty);
        }
      }
    });

    test('Lookup liefert deutsches Original + Übersetzung + Kontext',
        () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      final entry =
          await port.entryFor(termDe: 'Kaution', targetLanguage: 'en');
      expect(entry, isNotNull);
      expect(entry!.termDe, 'Kaution');
      expect(entry.translation.toLowerCase(), contains('deposit'));
      final all = await port.search(targetLanguage: 'ka', query: '');
      expect(all, hasLength(34));
      final languages = await port.availableLanguages();
      expect(languages, hasLength(24));
    });

    test('fehlende Übersetzung wird nie erfunden', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      expect(await port.entryFor(termDe: 'Kaution', targetLanguage: 'xx'),
          isNull);
      expect(await port.entryFor(termDe: 'GibtEsNicht', targetLanguage: 'en'),
          isNull);
    });
  });

  group('Kern-Screen in Fremdsprachen (Widget)', () {
    // LegalScreen ist ein echter App-Screen ohne Provider-/DB-Zugriff —
    // er trägt ausschließlich lokalisierte Texte (§10.20). (Das
    // provider-gestützte Dashboard ist über die bestehenden deutschen
    // Widget-Tests und den Gerätetest abgedeckt.)
    Future<void> pumpLegal(WidgetTester tester, Locale locale) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          supportedLocales: kSupportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const LegalScreen(),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    }

    testWidgets('Arabisch: RTL-Richtung, arabischer Titel, kein Fehler',
        (tester) async {
      await pumpLegal(tester, const Locale('ar'));
      final element = tester.element(find.byType(LegalScreen));
      expect(Directionality.of(element), TextDirection.rtl);
      final l10n = AppLocalizations.of(element);
      expect(l10n.localeName, 'ar');
      expect(find.text(l10n.legalTitle), findsWidgets);
      expect(l10n.legalTitle, isNot('Rechtliches'));
    });

    testWidgets('Persisch: RTL-Richtung, kein Fehler', (tester) async {
      await pumpLegal(tester, const Locale('fa'));
      final element = tester.element(find.byType(LegalScreen));
      expect(Directionality.of(element), TextDirection.rtl);
      expect(AppLocalizations.of(element).localeName, 'fa');
    });

    testWidgets('Englisch und Georgisch: LTR, eigene Texte, kein Fehler',
        (tester) async {
      await pumpLegal(tester, const Locale('en'));
      var element = tester.element(find.byType(LegalScreen));
      expect(Directionality.of(element), TextDirection.ltr);
      expect(AppLocalizations.of(element).legalTitle, 'Legal & Notes');

      await pumpLegal(tester, const Locale('ka'));
      element = tester.element(find.byType(LegalScreen));
      expect(Directionality.of(element), TextDirection.ltr);
      final l10n = AppLocalizations.of(element);
      expect(l10n.localeName, 'ka');
      expect(l10n.legalTitle, isNot('Rechtliches'));
      expect(find.text(l10n.legalTitle), findsWidgets);
    });
  });
}
