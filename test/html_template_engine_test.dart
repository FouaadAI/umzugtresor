/// Tests für die lokale HTML/CSS-Vorlagen-Engine (Spezifikation
/// §10.12): Schema-Validierung, HTML-Sanitizing (keine externen
/// URLs/Scripts), CSS-/Schwarz-Weiß-Regeln, Rendering aus dem Schema,
/// Live-Edit-Operationen, Paket-Import und FTS5-Suche über
/// Vorlagen-Inhalte.
library;

import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/database/daos/search_dao.dart';
import 'package:umzugtresor/core/database/daos/template_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/templates/block_model.dart';
import 'package:umzugtresor/core/templates/html_sanitizer.dart';
import 'package:umzugtresor/core/templates/template_css.dart';
import 'package:umzugtresor/core/templates/template_engine.dart';
import 'package:umzugtresor/core/templates/template_package_store.dart';
import 'package:umzugtresor/core/templates/template_schema.dart';
import 'package:umzugtresor/features/html_templates/application/html_template_service.dart';

const _schemaJson = '''
{
  "id": "testpaket",
  "title": "Testpaket",
  "description": "Nur für Tests",
  "fields": [
    {"key": "name", "label": "Name", "type": "text", "required": true},
    {"key": "datum", "label": "Datum", "type": "date"},
    {"key": "anzahl", "label": "Anzahl", "type": "counter", "min": 0},
    {"key": "wahl", "label": "Wahl", "type": "select",
     "options": ["A", "B"]},
    {"key": "positionen", "label": "Positionen", "type": "table",
     "columns": [
       {"key": "was", "label": "Was"},
       {"key": "menge", "label": "Menge", "type": "number"}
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
<div data-signature="unterschrift" data-label="Unterschrift Auftraggeber"></div>
<p>Stand: {{__today__}}</p>
''';

const _styleCss = '''
h1 { color: #1B5E7B; font-size: 20pt; }
td { border: 0.25pt solid #999999; }
@media print { h1 { color: #000000; } }
@page { margin: 15mm; }
''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('TemplateSchema', () {
    test('parst ein gültiges Schema', () {
      final schema = TemplateSchema.parse(_schemaJson);
      expect(schema.id, 'testpaket');
      expect(schema.fields, hasLength(6));
      expect(schema.fieldByKey('wahl')!.options, ['A', 'B']);
    });

    test('lehnt doppelte Feldschlüssel ab', () {
      const bad = '{"id":"x","title":"X","fields":['
          '{"key":"a","label":"A","type":"text"},'
          '{"key":"a","label":"B","type":"text"}]}';
      expect(() => TemplateSchema.parse(bad),
          throwsA(isA<TemplateSchemaException>()));
    });

    test('lehnt unbekannte Feldtypen ab', () {
      const bad = '{"id":"x","title":"X","fields":['
          '{"key":"a","label":"A","type":"video"}]}';
      expect(() => TemplateSchema.parse(bad),
          throwsA(isA<TemplateSchemaException>()));
    });

    test('lehnt Select ohne Optionen und Tabelle ohne Spalten ab', () {
      const badSelect = '{"id":"x","title":"X","fields":['
          '{"key":"a","label":"A","type":"select"}]}';
      const badTable = '{"id":"x","title":"X","fields":['
          '{"key":"a","label":"A","type":"table"}]}';
      expect(() => TemplateSchema.parse(badSelect),
          throwsA(isA<TemplateSchemaException>()));
      expect(() => TemplateSchema.parse(badTable),
          throwsA(isA<TemplateSchemaException>()));
    });

    test('validateValues meldet Pflichtfeld, Datum, Auswahl, Zähler', () {
      final schema = TemplateSchema.parse(_schemaJson);
      final errors = schema.validateValues({
        'datum': '32.13.2026',
        'anzahl': -2,
        'wahl': 'C',
      });
      expect(errors.join(' '), contains('Name'));
      expect(errors.join(' '), contains('Datum'));
      expect(errors.join(' '), contains('Wahl'));
      expect(errors.join(' '), contains('Anzahl'));
    });

    test('validateValues akzeptiert vollständige Werte', () {
      final schema = TemplateSchema.parse(_schemaJson);
      final errors = schema.validateValues({
        'name': 'Max',
        'datum': '2026-01-05',
        'anzahl': 3,
        'wahl': 'A',
        'positionen': [
          {'was': 'Stuhl', 'menge': '4'},
        ],
      });
      expect(errors, isEmpty);
    });
  });

  group('HtmlSanitizer (Sicherheitsgrenze)', () {
    test('lehnt <script> ab', () {
      expect(
        () => sanitizeTemplateHtml('<p>x</p><script>alert(1)</script>'),
        throwsA(isA<TemplateSecurityException>()),
      );
    });

    test('lehnt externe Stylesheets (<link>) ab', () {
      expect(
        () => sanitizeTemplateHtml(
            '<link rel="stylesheet" href="style.css"><p>x</p>'),
        throwsA(isA<TemplateSecurityException>()),
      );
    });

    test('lehnt https-URLs in Attributen ab', () {
      expect(
        () => sanitizeTemplateHtml(
            '<p><a href="https://example.com/x">Link</a></p>'),
        throwsA(isA<TemplateSecurityException>()),
      );
      expect(
        () => sanitizeTemplateHtml('<img src="http://example.com/a.png">'),
        throwsA(isA<TemplateSecurityException>()),
      );
    });

    test('lehnt Event-Handler-Attribute ab', () {
      expect(
        () => sanitizeTemplateHtml('<p onclick="evil()">x</p>'),
        throwsA(isA<TemplateSecurityException>()),
      );
    });

    test('lehnt Formulare und iframes ab', () {
      expect(() => sanitizeTemplateHtml('<form><p>x</p></form>'),
          throwsA(isA<TemplateSecurityException>()));
      expect(
          () => sanitizeTemplateHtml('<iframe src="x.html"></iframe>'),
          throwsA(isA<TemplateSecurityException>()));
    });

    test('unbekannte Tags bleiben neutrale Container, Inline-Styles '
        'werden mit Warnung entfernt', () {
      final result = sanitizeTemplateHtml(
          '<section><p style="color:red">Hallo</p></section>');
      expect(result.warnings, isNotEmpty);
      expect(result.warnings.join(' '), contains('style'));
      expect(result.children.single.tag, 'section');
      expect(result.children.single.children.single.tag, 'p');
      expect(result.plainText, 'Hallo');
    });

    test('dekodiert Entities inkl. Umlaute und Euro-Zeichen', () {
      final result =
          sanitizeTemplateHtml('<p>Gr&uuml;&szlig;e: 5 &euro; &#8211; ok</p>');
      final p = result.children.single;
      expect(p.children.single.text, 'Grüße: 5 € – ok');
    });

    test('lokale Bilder werden entfernt (keine Remote-Quellen möglich)',
        () {
      final result = sanitizeTemplateHtml(
          '<p>Text</p><img src="foto.png" alt="Foto">');
      expect(result.warnings.join(' '), contains('img'));
      expect(result.children, hasLength(1));
    });
  });

  group('TemplateStylesheet / Schwarz-Weiß', () {
    test('parst @media print und @page-Rand', () {
      final sheet = TemplateStylesheet.parse(_styleCss);
      expect(sheet.pageMarginPt, closeTo(42.52, 0.1));
      final h1 = sheet.resolve('h1', const [], forPrint: true);
      expect(h1.colorArgb, 0xFF000000);
      final h1screen = sheet.resolve('h1', const []);
      expect(h1screen.colorArgb, 0xFF1B5E7B);
    });

    test('lehnt @import und externe url()-Referenzen ab', () {
      expect(() => TemplateStylesheet.parse('@import "x.css";'),
          throwsA(isA<TemplateSecurityException>()));
      expect(
          () => TemplateStylesheet.parse(
              'p { background: url(https://example.com/a.png); }'),
          throwsA(isA<TemplateSecurityException>()));
    });

    test('@font-face nur lokal: externe Quelle wird abgelehnt', () {
      expect(
          () => TemplateStylesheet.parse(
              '@font-face { font-family: X; src: url(https://example.com/f.ttf); }'),
          throwsA(isA<TemplateSecurityException>()));
      final sheet = TemplateStylesheet.parse(
          '@font-face { font-family: Lokal; src: url(fonts/lokal.ttf); }');
      expect(sheet.localFontFamilies, ['Lokal']);
    });

    test('toBlackAndWhite: Text schwarz, Kopfzeile hellgrau, Linien ≥ 0,5 pt',
        () {
      const style = ResolvedStyle(
        colorArgb: 0xFF1B5E7B,
        backgroundArgb: 0xFF1B5E7B,
        borderColorArgb: 0xFF999999,
        borderWidthPt: 0.25,
        fontSizePt: 12,
      );
      final bw = style.toBlackAndWhite();
      expect(bw.colorArgb, 0xFF000000);
      expect(bw.backgroundArgb, isNull);
      expect(bw.borderColorArgb, 0xFF000000);
      expect(bw.borderWidthPt, 0.5);
      expect(bw.fontSizePt, 12); // Typografie bleibt unverändert
      final header = style.toBlackAndWhite(isTableHeader: true);
      expect(header.backgroundArgb, 0xFFDFDFDF);
    });
  });

  group('TemplateEngine (Rendering + Live-Edit)', () {
    TemplatePackage loadPackage() => TemplatePackage.load(
          html: _templateHtml,
          css: _styleCss,
          schemaJson: _schemaJson,
          source: 'test',
        );

    test('ersetzt Platzhalter, formatiert Datum, wiederholt Tabellenzeilen',
        () {
      final rendered = renderTemplate(
        loadPackage(),
        {
          'name': 'Familie Yilmaz',
          'datum': '2026-03-01',
          'positionen': [
            {'was': 'Kartons', 'menge': '12'},
            {'was': 'Stühle', 'menge': '4'},
          ],
        },
        today: DateTime(2026, 3, 2),
      );
      final text = blocksToPlainText(rendered.blocks);
      expect(text, contains('Protokoll für Familie Yilmaz'));
      expect(text, contains('Datum: 01.03.2026'));
      expect(text, contains('Stand: 02.03.2026'));
      final table = rendered.blocks.whereType<TableBlock>().single;
      expect(table.rows, hasLength(2));
      expect(table.rows.first.first.plainText, 'Kartons');
      final signature =
          rendered.blocks.whereType<SignatureBlock>().single;
      expect(signature.label, 'Unterschrift Auftraggeber');
      expect(signature.fieldKey, 'unterschrift');
    });

    test('unbekannte Platzhalter bleiben sichtbar und werden gemeldet', () {
      final package = TemplatePackage.load(
        html: '<p>Hallo {{unbekannt}}</p>',
        css: '',
        schemaJson: _schemaJson,
        source: 'test',
      );
      final rendered = renderTemplate(package, const {});
      expect(rendered.warnings.join(' '), contains('unbekannt'));
      expect(blocksToPlainText(rendered.blocks), contains('{{unbekannt}}'));
    });

    test('Live-Edit: Text ändern, Art wechseln, einfügen, löschen, '
        'Tabellenzellen pflegen', () {
      final rendered = renderTemplate(loadPackage(), {
        'name': 'A',
        'positionen': [
          {'was': 'X', 'menge': '1'},
        ],
      });
      var blocks = rendered.blocks;
      final heading = blocks.whereType<HeadingBlock>().first;
      blocks = editBlockText(blocks, heading.id, 'Neuer Titel');
      expect(
          blocks.whereType<HeadingBlock>().first.plainText, 'Neuer Titel');
      blocks = editBlockKind(blocks, heading.id, 0);
      expect(blocks.whereType<ParagraphBlock>().any(
          (b) => b.plainText == 'Neuer Titel'), isTrue);
      final table = blocks.whereType<TableBlock>().single;
      blocks = setTableCellText(blocks, table.id, 0, 0, 'Regal');
      expect(blocks.whereType<TableBlock>().single.rows.first.first.plainText,
          'Regal');
      blocks = addTableRow(blocks, table.id);
      expect(blocks.whereType<TableBlock>().single.rows, hasLength(2));
      blocks = removeTableRow(blocks, table.id, 1);
      expect(blocks.whereType<TableBlock>().single.rows, hasLength(1));
      final before = blocks.length;
      blocks = insertBlock(blocks, 0,
          const DividerBlock(id: 'd1', style: ResolvedStyle()));
      expect(blocks.length, before + 1);
      blocks = removeBlock(blocks, 'd1');
      expect(blocks.length, before);
    });

    test('Block-JSON-Roundtrip ist stabil (Snapshot)', () {
      final rendered = renderTemplate(loadPackage(), {
        'name': 'B',
        'positionen': [
          {'was': 'Y', 'menge': '2'},
        ],
      });
      final json1 = jsonEncode(blocksToJson(rendered.blocks));
      final restored = blocksFromJson(jsonDecode(json1) as List<dynamic>);
      expect(jsonEncode(blocksToJson(restored)), json1);
    });

    test('applyBlackAndWhite auf Blöcken macht Text schwarz', () {
      final rendered = renderTemplate(loadPackage(), const {'name': 'C'});
      final bw = applyBlackAndWhite(rendered.blocks);
      for (final block in bw) {
        expect(block.style.colorArgb, 0xFF000000);
      }
    });
  });

  group('Paket-Import (ZIP)', () {
    test('extrahiert Pakete auch aus einem Unterordner', () {
      final archive = Archive()
        ..addFile(ArchiveFile.string(
            'meinpaket/template.html', '<p>{{name}}</p>'))
        ..addFile(ArchiveFile.string('meinpaket/style.css', ''))
        ..addFile(ArchiveFile.string('meinpaket/schema.json', _schemaJson));
      final zipBytes = Uint8List.fromList(ZipEncoder().encode(archive));
      final contents = extractPackageZip(zipBytes);
      expect(contents.html, contains('{{name}}'));
      expect(contents.schemaJson, contains('testpaket'));
    });

    test('lehnt ZIPs ohne Pflichtdateien ab', () {
      final archive = Archive()
        ..addFile(ArchiveFile.string('template.html', '<p>x</p>'));
      final zipBytes = Uint8List.fromList(ZipEncoder().encode(archive));
      expect(() => extractPackageZip(zipBytes),
          throwsA(isA<FormatException>()));
    });

    test('ImportedTemplateStore: speichern, lesen, löschen', () async {
      final dir = await Directory.systemTemp.createTemp('tplstore');
      addTearDown(() => dir.delete(recursive: true));
      final store = ImportedTemplateStore(dir);
      await store.savePackage(
        'testpaket',
        html: _templateHtml,
        css: _styleCss,
        schemaJson: _schemaJson,
      );
      final ids = await store.listPackageIds();
      expect(ids, ['testpaket']);
      final loaded = await store.loadPackage('testpaket');
      expect(loaded, isNotNull);
      expect(loaded!.schema.id, 'testpaket');
      await store.deletePackage('testpaket');
      expect(await store.listPackageIds(), isEmpty);
    });

    test('Paket mit Script wird spätestens beim Laden abgelehnt '
        '(nichts Ungeprüftes wird je gerendert)', () async {
      final dir = await Directory.systemTemp.createTemp('tplstore2');
      addTearDown(() => dir.delete(recursive: true));
      final store = ImportedTemplateStore(dir);
      // Dateien direkt ablegen (am Import vorbei) — der Store lehnt
      // das Paket beim Laden ab, die Engine sieht es nie.
      final packageDir = Directory('${dir.path}/boese');
      await packageDir.create(recursive: true);
      await File('${packageDir.path}/template.html')
          .writeAsString('<script>alert(1)</script>');
      await File('${packageDir.path}/style.css').writeAsString('');
      await File('${packageDir.path}/schema.json')
          .writeAsString(_schemaJson);
      await expectLater(
        store.loadPackage('boese'),
        throwsA(isA<TemplateSecurityException>()),
      );
    });
  });

  group('Gebündelte Pakete (Assets)', () {
    test('alle gebündelten Vorlagen-Pakete laden und rendern fehlerfrei', () async {
      final service = HtmlTemplateService();
      for (final id in bundledTemplatePackageIds) {
        final package = await service.loadPackage(id);
        expect(package, isNotNull, reason: 'Paket $id fehlt');
        final rendered = renderTemplate(
          package!,
          package.schema.emptyValues(),
          today: DateTime(2026, 1, 1),
        );
        expect(rendered.blocks, isNotEmpty, reason: 'Paket $id leer');
        expect(blocksToPlainText(rendered.blocks).trim(), isNotEmpty,
            reason: 'Paket $id ohne Text');
      }
    });

    test('Wohnungsbewerbung enthält kein IBAN-Feld', () async {
      final schemaJson = await rootBundle
          .loadString('assets/templates/wohnungsbewerbung/schema.json');
      final schema = TemplateSchema.parse(schemaJson);
      for (final field in schema.fields) {
        expect(field.key.toLowerCase(), isNot(contains('iban')));
        expect(field.label.toLowerCase(), isNot(contains('iban')));
        for (final column in field.columns) {
          expect(column.key.toLowerCase(), isNot(contains('iban')));
        }
      }
    });

    test('Kündigung enthält keine Rechtsversprechen-Formulierung', () async {
      final html = await rootBundle
          .loadString('assets/templates/kuendigungsschreiben/template.html');
      expect(html, contains('keine Rechtsberatung'));
      expect(html.toLowerCase(), isNot(contains('fristgerecht und wirksam')));
    });
  });

  group('Entwurf speichern + FTS5-Suche', () {
    late AppDatabase db;
    late TemplateDao templateDao;
    late SearchDao searchDao;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      templateDao = TemplateDao(db);
      searchDao = SearchDao(db);
    });

    tearDown(() => db.close());

    test('Entwurf wird gespeichert, wieder geladen und per Volltext gefunden',
        () async {
      final service = HtmlTemplateService();
      final package = await service.loadPackage('uebergabe_protokoll');
      final draft = HtmlTemplateDraft(
        packageId: 'uebergabe_protokoll',
        title: 'Übergabe Musterstraße',
        values: {
          ...package!.schema.emptyValues(),
          'objekt_adresse': 'Musterstraße 12, 13585 Berlin',
          'vermieter_name': 'Vermieter GmbH',
          'mieter_name': 'Familie Haddad',
        },
      );
      final saved = await service.saveDraft(
          templateDao, searchDao, package, draft);
      expect(saved.docId, isNotNull);

      final row = await templateDao.getDocument(saved.docId!);
      final loaded = HtmlTemplateDraft.fromRow(row!);
      expect(loaded, isNotNull);
      expect(loaded!.title, 'Übergabe Musterstraße');
      expect(loaded.values['objekt_adresse'], 'Musterstraße 12, 13585 Berlin');

      final hits = await searchDao.search('Musterstraße');
      expect(
        hits.any((h) =>
            h.entityType == 'template_doc' && h.entityId == saved.docId),
        isTrue,
      );
      final hitsByName = await searchDao.search('Haddad');
      expect(hitsByName.any((h) => h.entityType == 'template_doc'), isTrue);
    });
  });
}
