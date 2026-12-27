/// Paket-2-Tests (Spezifikation §10.12): Sanitizer-Härtung mit
/// bösartigen Fixtures (Ablehnung bei Import UND Laden),
/// „Veraltet"-Erkennung über den Paket-Inhalts-Hash, Draft-Diff
/// (Felder + Blöcke) und die Bewerbungsmappe (Zusammenstellung,
/// Reihenfolge, ehrliche Übersprungen-Gründe).
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' show Rect;

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:umzugtresor/core/database/daos/search_dao.dart';
import 'package:umzugtresor/core/database/daos/template_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/templates/block_model.dart';
import 'package:umzugtresor/core/templates/html_sanitizer.dart';
import 'package:umzugtresor/core/templates/template_css.dart';
import 'package:umzugtresor/core/templates/template_engine.dart';
import 'package:umzugtresor/core/templates/template_package_store.dart';
import 'package:umzugtresor/features/html_templates/application/application_portfolio.dart';
import 'package:umzugtresor/features/html_templates/application/draft_diff.dart';
import 'package:umzugtresor/features/html_templates/application/html_template_service.dart';

const _schemaJson = '''
{
  "id": "testpaket",
  "title": "Testpaket",
  "fields": [
    {"key": "name", "label": "Name", "type": "text", "required": true},
    {"key": "datum", "label": "Datum", "type": "date"},
    {"key": "positionen", "label": "Positionen", "type": "table",
     "columns": [
       {"key": "was", "label": "Was"},
       {"key": "menge", "label": "Menge"}
     ]},
    {"key": "unterschrift", "label": "Unterschrift", "type": "signature"}
  ]
}
''';

const _templateHtml = '''
<h1>Protokoll für {{name}}</h1>
<p>Datum: {{datum}}</p>
<table>
  <tr><th>Was</th><th>Menge</th></tr>
  <tr data-repeat="positionen"><td>{{was}}</td><td>{{menge}}</td></tr>
</table>
<div data-signature="unterschrift" data-label="Unterschrift"></div>
''';

const _styleCss = '''
h1 { color: #1B5E7B; font-size: 20pt; }
@page { margin: 15mm; }
''';

TemplatePackage _package({String html = _templateHtml, String css = _styleCss}) =>
    loadPackageFromFiles(
        html: html, css: css, schemaJson: _schemaJson, source: 'test');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Sanitizer-Härtung (bösartige Fixtures)', () {
    test('verschleiertes javascript:-Schema (Tabulator) wird abgelehnt', () {
      expect(
        () => sanitizeTemplateHtml('<p><a href="java\tscript:alert(1)">x</a></p>'),
        throwsA(isA<TemplateSecurityException>()),
      );
    });

    test('Entity-kodiertes javascript:-Schema wird abgelehnt', () {
      expect(
        () => sanitizeTemplateHtml(
            '<p><a href="&#106;avascript:alert(1)">x</a></p>'),
        throwsA(isA<TemplateSecurityException>()),
      );
    });

    test('data:-URL in href wird abgelehnt', () {
      expect(
        () => sanitizeTemplateHtml(
            '<p><a href="data:text/html;base64,PHNjcmlwdD4=">x</a></p>'),
        throwsA(isA<TemplateSecurityException>()),
      );
    });

    test('protokoll-relative URL (//) wird abgelehnt', () {
      expect(
        () => sanitizeTemplateHtml('<p><a href="//evil.example/x">x</a></p>'),
        throwsA(isA<TemplateSecurityException>()),
      );
    });

    test('<meta>-Refresh, <object>, <svg>, <form> werden abgelehnt', () {
      for (final html in [
        '<meta http-equiv="refresh" content="0;url=https://evil.example">',
        '<object data="https://evil.example/x.swf"></object>',
        '<svg onload="alert(1)"></svg>',
        '<form action="https://evil.example/senden"><p>x</p></form>',
      ]) {
        expect(() => sanitizeTemplateHtml(html),
            throwsA(isA<TemplateSecurityException>()), reason: html);
      }
    });

    test('CSS: url() mit javascript:/data:/verschleiertem Schema ablehnen',
        () {
      for (final css in [
        'body { background: url( javascript:alert(1) ); }',
        'body { background: url("data:image/png;base64,AAAA"); }',
        'body { background: url("java\tscript:alert(1)"); }',
        '@font-face { font-family: x; src: url(https://evil.example/f.ttf); }',
      ]) {
        expect(() => TemplateStylesheet.parse(css),
            throwsA(isA<TemplateSecurityException>()), reason: css);
      }
    });

    test('lokale Referenzen und Anker bleiben erlaubt', () {
      final ok = sanitizeTemplateHtml(
          '<p><a href="#abschnitt">Sprung</a> <a href="seite.html">Seite</a></p>');
      expect(ok.plainText, contains('Sprung'));
    });

    test('Ablehnung greift auch beim Laden aus dem Import-Speicher',
        () async {
      final dir = await Directory.systemTemp.createTemp('ut_paket2_');
      addTearDown(() => dir.delete(recursive: true));
      final store = ImportedTemplateStore(dir);
      await store.savePackage(
        'boese',
        html: '<p><a href="java\tscript:alert(1)">x</a></p>',
        css: _styleCss,
        schemaJson: _schemaJson.replaceAll('testpaket', 'boese'),
      );
      await expectLater(
        store.loadPackage('boese'),
        throwsA(isA<TemplateSecurityException>()),
      );
    });

    test('Ablehnung greift beim Paket-Laden mit bösartigem CSS', () {
      expect(
        () => _package(css: '@import "https://evil.example/x.css";'),
        throwsA(isA<TemplateSecurityException>()),
      );
    });
  });

  group('Veraltet-Erkennung (Paket-Hash)', () {
    test('gleicher Inhalt → gleicher Hash, geänderter Inhalt → neuer Hash',
        () {
      expect(_package().contentHash, _package().contentHash);
      expect(
        _package(html: _templateHtml.replaceAll('Protokoll', 'Bericht'))
            .contentHash,
        isNot(_package().contentHash),
      );
    });

    test('Entwurf ohne Stempel gilt nicht als veraltet', () {
      final draft = HtmlTemplateDraft(
          packageId: 'testpaket', title: 'Alt', values: const {});
      expect(draftPackageChanged(draft, _package()), isFalse);
    });

    test('gespeicherter Entwurf wird nach Paket-Änderung als veraltet '
        'erkannt, nach erneutem Speichern nicht mehr', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final service = HtmlTemplateService();
      final dao = TemplateDao(db);
      final search = SearchDao(db);
      final packageV1 = _package();
      final draft = HtmlTemplateDraft(
        packageId: 'testpaket',
        title: 'Entwurf',
        values: packageV1.schema.emptyValues(),
      );
      await service.saveDraft(dao, search, packageV1, draft);
      expect(draft.packageHash, packageV1.contentHash);
      expect(draft.packageVersion, packageV1.schema.version);

      final row = await dao.getDocument(draft.docId!);
      final loaded = HtmlTemplateDraft.fromRow(row!)!;
      expect(loaded.packageHash, packageV1.contentHash);
      expect(draftPackageChanged(loaded, packageV1), isFalse);

      final packageV2 =
          _package(html: _templateHtml.replaceAll('Protokoll', 'Bericht'));
      expect(draftPackageChanged(loaded, packageV2), isTrue);

      await service.saveDraft(dao, search, packageV2, loaded);
      expect(draftPackageChanged(loaded, packageV2), isFalse);
    });
  });

  group('Draft-Diff', () {
    test('Feldänderungen gegen die leere Vorlage (Datum, Tabelle, '
        'Signatur)', () {
      final package = _package();
      final values = <String, Object?>{
        ...package.schema.emptyValues(),
        'name': 'Familie Haddad',
        'datum': '2026-01-15',
        'positionen': [
          {'was': 'Sofa', 'menge': '1'},
          {'was': 'Tisch', 'menge': '1'},
        ],
        'unterschrift': 'sig-123',
      };
      final changes = draftFieldChanges(package, values);
      final byLabel = {for (final c in changes) c.label: c};
      expect(byLabel.keys,
          containsAll(['Name', 'Datum', 'Positionen', 'Unterschrift']));
      expect(byLabel['Name']!.after, 'Familie Haddad');
      expect(byLabel['Datum']!.after, '15.01.2026');
      expect(byLabel['Positionen']!.after, '2 Zeilen');
      // Die Signatur-ID selbst wird nie als Anzeigeinhalt geleakt.
      expect(byLabel['Unterschrift']!.after, 'ausgewählt');
      expect(changes.toString(), isNot(contains('sig-123')));
    });

    test('leerer Entwurf hat keine Feldänderungen', () {
      final package = _package();
      expect(draftFieldChanges(package, package.schema.emptyValues()),
          isEmpty);
    });

    test('Blockänderungen: geändert, neu, entfernt', () {
      final package = _package();
      final values = <String, Object?>{
        ...package.schema.emptyValues(),
        'name': 'Test',
      };
      final fresh = renderTemplate(package, values).blocks;
      // Geändert: ersten Textblock umschreiben.
      var blocks = editBlockText(fresh, fresh.first.id, 'Ganz neuer Titel');
      var changes = draftBlockChanges(package, values, blocks);
      expect(changes.any((c) => c.kind == 'Geändert'), isTrue);

      // Neu: Block anhängen.
      blocks = insertBlock(blocks, blocks.length,
          ParagraphBlock(
              id: 'extra',
              runs: [TextRun('Zusatzblock')],
              style: const ResolvedStyle()));
      changes = draftBlockChanges(package, values, blocks);
      expect(
          changes.any((c) => c.kind == 'Neu' && c.after == 'Zusatzblock'),
          isTrue);

      // Entfernt: Block löschen.
      blocks = removeBlock(fresh, fresh.first.id);
      changes = draftBlockChanges(package, values, blocks);
      expect(changes.any((c) => c.kind == 'Entfernt'), isTrue);

      // Unverändert: keine Blockänderungen.
      expect(draftBlockChanges(package, values, fresh), isEmpty);
    });
  });

  group('Bewerbungsmappe', () {
    Future<Uint8List> makePdf(List<String> pageMarkers) async {
      final doc = PdfDocument();
      final font = PdfStandardFont(PdfFontFamily.helvetica, 14);
      for (final marker in pageMarkers) {
        final page = doc.pages.add();
        page.graphics.drawString(marker, font,
            bounds: const Rect.fromLTWH(40, 40, 400, 40));
      }
      final bytes = await doc.save();
      doc.dispose();
      return Uint8List.fromList(bytes);
    }

    String pageText(Uint8List pdf, int pageIndex) {
      final doc = PdfDocument(inputBytes: pdf);
      try {
        return PdfTextExtractor(doc)
            .extractText(startPageIndex: pageIndex, endPageIndex: pageIndex);
      } finally {
        doc.dispose();
      }
    }

    // 1×1-PNG (transparent) als Bild-Fixture.
    final png1x1 = base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8Xw8AAwMCAO+ip1sAAAAASUVORK5CYII=');

    test('Reihenfolge Deckblatt → Anschreiben → CV → Zeugnisse, '
        'Seitenzahlen stimmen', () async {
      final result = await buildApplicationPortfolio(
        coverSheetPdf: await makePdf(['DECKBLATT']),
        coverLetterPdf: await makePdf(['ANSCHREIBEN']),
        cvPdf: await makePdf(['CV SEITE 1', 'CV SEITE 2']),
        attachments: [
          PortfolioAttachment(
            title: 'Arbeitszeugnis',
            kind: PortfolioAttachmentKind.pdf,
            bytes: await makePdf(['ZEUGNIS 1', 'ZEUGNIS 2', 'ZEUGNIS 3']),
          ),
          PortfolioAttachment(
            title: 'Zertifikat (Scan)',
            kind: PortfolioAttachmentKind.image,
            bytes: png1x1,
          ),
        ],
      );
      expect(result.skipped, isEmpty);
      expect(
        result.parts.map((p) => p.label).toList(),
        ['Deckblatt', 'Anschreiben', 'Lebenslauf', 'Arbeitszeugnis', 'Zertifikat (Scan)'],
      );
      expect(result.parts.map((p) => p.pageCount).toList(), [1, 1, 2, 3, 1]);
      expect(result.totalPages, 8);
      // Reihenfolge über den Textlayer der Ergebnis-PDF beweisen.
      expect(pageText(result.bytes, 0), contains('DECKBLATT'));
      expect(pageText(result.bytes, 1), contains('ANSCHREIBEN'));
      expect(pageText(result.bytes, 2), contains('CV SEITE 1'));
      expect(pageText(result.bytes, 3), contains('CV SEITE 2'));
      expect(pageText(result.bytes, 4), contains('ZEUGNIS 1'));
      expect(pageText(result.bytes, 6), contains('ZEUGNIS 3'));
    });

    test('ohne Deckblatt/Anschreiben besteht die Mappe nur aus dem CV',
        () async {
      final result = await buildApplicationPortfolio(
        cvPdf: await makePdf(['NUR CV']),
      );
      expect(result.parts.map((p) => p.label).toList(), ['Lebenslauf']);
      expect(result.totalPages, 1);
    });

    test('defekte Anhänge werden mit Grund übersprungen, nicht verschluckt',
        () async {
      final result = await buildApplicationPortfolio(
        coverSheetPdf: Uint8List.fromList('kein pdf'.codeUnits),
        cvPdf: await makePdf(['CV']),
        attachments: [
          PortfolioAttachment(
            title: 'Kaputtes Zeugnis',
            kind: PortfolioAttachmentKind.pdf,
            bytes: Uint8List.fromList('auch kein pdf'.codeUnits),
          ),
          PortfolioAttachment(
            title: 'Kaputter Scan',
            kind: PortfolioAttachmentKind.image,
            bytes: Uint8List.fromList('kein bild'.codeUnits),
          ),
        ],
      );
      expect(result.totalPages, 1);
      expect(result.skipped.map((s) => s.title).toList(),
          ['Deckblatt', 'Kaputtes Zeugnis', 'Kaputter Scan']);
      expect(result.skipped.every((s) => s.reason.isNotEmpty), isTrue);
    });

    test('defekter Lebenslauf wirft ehrlich', () async {
      await expectLater(
        buildApplicationPortfolio(
            cvPdf: Uint8List.fromList('kein pdf'.codeUnits)),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
