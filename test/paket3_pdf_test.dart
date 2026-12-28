import 'dart:io';
import 'dart:ui';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:umzugtresor/core/database/daos/pdf_studio_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/core/pdf/pdf_pro_planner.dart';
import 'package:umzugtresor/core/pdf/pdf_raster_tools.dart';
import 'package:umzugtresor/core/pdf/pdf_search_index.dart';
import 'package:umzugtresor/features/vault/application/pdf_pro_service.dart';
import 'package:umzugtresor/features/vault/domain/redaction_profile.dart';
import 'package:umzugtresor/features/vault/domain/redaction_verification.dart';
import 'package:umzugtresor/features/vault/domain/replacement_homogeneity.dart';
import 'package:umzugtresor/features/vault/domain/stamp_favorite.dart';
import 'package:umzugtresor/core/utils/user_message.dart';

PdfWordData word(String text, double left, double top, double w, double h) =>
    PdfWordData(
      text: text,
      bounds: PdfPointRect(left: left, top: top, width: w, height: h),
    );

void main() {
  group('Abdeckungs-Logik (Wort-Bounds vs. Schwärzungs-Rechtecke)', () {
    // Seite 200 x 100 pt, keine Rotation.
    List<CoveredWord> cover(List<PdfWordData> words, List<RelativeRect> rects,
            {int rotation = 0}) =>
        coveredWordsOnPage(
          words: words,
          rects: rects,
          pageWidthPt: 200,
          pageHeightPt: 100,
          rotationDegrees: rotation,
        );

    test('voll abgedeckt: Rechteck deckt das Wort exakt', () {
      final result = cover(
        [word('Geheim', 10, 10, 40, 10)],
        [const RelativeRect(left: 0.05, top: 0.1, width: 0.2, height: 0.1)],
      );
      expect(result.single.coverageRatio, closeTo(1.0, 1e-9));
      expect(result.single.kind, WordCoverageKind.full);
      expect(result.single.isCovered, isTrue);
    });

    test('teilweise abgedeckt: halbe Wortfläche', () {
      final result = cover(
        [word('Halb', 10, 10, 40, 10)],
        [const RelativeRect(left: 0.05, top: 0.1, width: 0.1, height: 0.1)],
      );
      expect(result.single.coverageRatio, closeTo(0.5, 1e-9));
      expect(result.single.kind, WordCoverageKind.partial);
      // Genau an der Schwelle 0.5 zählt das Wort als abgedeckt.
      expect(result.single.isCovered, isTrue);
    });

    test('nur berührt: Viertel-Fläche liegt unter der Schwelle', () {
      final result = cover(
        [word('Rand', 10, 10, 40, 10)],
        [const RelativeRect(left: 0.05, top: 0.1, width: 0.05, height: 0.1)],
      );
      expect(result.single.coverageRatio, closeTo(0.25, 1e-9));
      expect(result.single.kind, WordCoverageKind.partial);
      expect(result.single.isCovered, isFalse);
    });

    test('keine Überdeckung: Rechteck liegt woanders', () {
      final result = cover(
        [word('Frei', 10, 10, 40, 10)],
        [const RelativeRect(left: 0.6, top: 0.5, width: 0.2, height: 0.2)],
      );
      expect(result.single.coverageRatio, 0);
      expect(result.single.kind, WordCoverageKind.none);
      expect(result.single.isCovered, isFalse);
    });

    test('zwei Rechtecke ergänzen sich zur vollen Abdeckung', () {
      final result = cover(
        [word('Zwei', 10, 10, 40, 10)],
        [
          const RelativeRect(left: 0.05, top: 0.1, width: 0.1, height: 0.1),
          const RelativeRect(left: 0.15, top: 0.1, width: 0.1, height: 0.1),
        ],
      );
      expect(result.single.coverageRatio, closeTo(1.0, 1e-9));
      expect(result.single.kind, WordCoverageKind.full);
    });

    test('Rotation 90: relatives Rechteck wird in den gespeicherten '
        'Raum umgerechnet', () {
      // Anzeige (100 breit x 200 hoch bei Rotation 90): obere Hälfte
      // der Anzeige = linke Hälfte der gespeicherten Seite.
      final result = cover(
        [
          word('Links', 10, 10, 50, 20),
          word('Rechts', 150, 10, 40, 20),
        ],
        [const RelativeRect(left: 0, top: 0, width: 1, height: 0.5)],
        rotation: 90,
      );
      expect(result[0].coverageRatio, closeTo(1.0, 1e-9));
      expect(result[1].coverageRatio, 0);
    });

    test('coveredTermsOf: nur abgedeckte Begriffe, eindeutig, in '
        'Reihenfolge', () {
      final covered = cover(
        [
          word('IBAN', 10, 10, 40, 10),
          word('IBAN', 10, 30, 40, 10),
          word('Name', 10, 50, 40, 10),
          word('Halb', 10, 70, 40, 10),
        ],
        [
          const RelativeRect(left: 0.05, top: 0.1, width: 0.2, height: 0.1),
          const RelativeRect(left: 0.05, top: 0.3, width: 0.2, height: 0.1),
          // „Halb" nur zu einem Viertel abgedeckt -> nicht geprüft.
          const RelativeRect(left: 0.05, top: 0.7, width: 0.05, height: 0.1),
        ],
      );
      expect(coveredTermsOf(covered), ['IBAN']);
    });
  });

  group('Homogenitäts-Schwellen', () {
    test('Schriftgröße: exakt an den Grenzen keine Warnung', () {
      final atMin = evaluateReplacementHomogeneity(
        originalFontSize: 10,
        newFontSize: 8, // Verhältnis exakt 0.8
      );
      expect(atMin.fontSizeRatio, closeTo(kFontSizeRatioMin, 1e-12));
      expect(atMin.fontSizeDeviates, isFalse);

      final atMax = evaluateReplacementHomogeneity(
        originalFontSize: 10,
        newFontSize: 12.5, // Verhältnis exakt 1.25
      );
      expect(atMax.fontSizeRatio, closeTo(kFontSizeRatioMax, 1e-12));
      expect(atMax.fontSizeDeviates, isFalse);
      expect(atMax.hasWarning, isFalse);
    });

    test('Schriftgröße: knapp außerhalb der Grenzen warnt', () {
      final below = evaluateReplacementHomogeneity(
        originalFontSize: 10,
        newFontSize: 7.9,
      );
      expect(below.fontSizeDeviates, isTrue);
      expect(below.hasWarning, isTrue);
      expect(below.warningMessages, isNotEmpty);

      final above = evaluateReplacementHomogeneity(
        originalFontSize: 10,
        newFontSize: 12.6,
      );
      expect(above.fontSizeDeviates, isTrue);
    });

    test('Schriftgröße: unbekannte Originalgröße wird ausgenommen', () {
      final unknown = evaluateReplacementHomogeneity(
        originalFontSize: 0,
        newFontSize: 30,
      );
      expect(unknown.fontSizeRatio, isNull);
      expect(unknown.hasWarning, isFalse);
    });

    test('Leuchtdichte: bekannte Werte (Schwarz/Weiß/Grau)', () {
      expect(relativeLuminanceOfArgb(0xFF000000), 0);
      expect(relativeLuminanceOfArgb(0xFFFFFFFF), closeTo(1.0, 1e-9));
      // WCAG-Referenzwert für #808080.
      expect(relativeLuminanceOfArgb(0xFF808080), closeTo(0.2159, 0.001));
    });

    test('Farb-Differenz: exakt an der Schwelle keine Warnung, '
        'darüber Warnung', () {
      const atThreshold = ReplacementHomogeneity(
        fontSizeRatio: null,
        luminanceDifference: kLuminanceDifferenceThreshold,
      );
      expect(atThreshold.colorDeviates, isFalse);
      const aboveThreshold = ReplacementHomogeneity(
        fontSizeRatio: null,
        luminanceDifference: kLuminanceDifferenceThreshold + 0.001,
      );
      expect(aboveThreshold.colorDeviates, isTrue);
      expect(aboveThreshold.hasWarning, isTrue);
    });

    test('Farb-Differenz: Schwarz statt Hellgrau warnt, ähnliches '
        'Grau nicht', () {
      final strong = evaluateReplacementHomogeneity(
        originalFontSize: 12,
        newFontSize: 12,
        originalColorArgb: 0xFFB0B0B0,
        newColorArgb: 0xFF000000,
      );
      expect(strong.luminanceDifference, greaterThan(0.35));
      expect(strong.colorDeviates, isTrue);

      final mild = evaluateReplacementHomogeneity(
        originalFontSize: 12,
        newFontSize: 12,
        originalColorArgb: 0xFF808080,
        newColorArgb: 0xFF000000,
      );
      expect(mild.luminanceDifference, lessThan(0.35));
      expect(mild.colorDeviates, isFalse);
      expect(mild.hasWarning, isFalse);
    });

    test('Farbe: fehlende Abtastung wird ausgenommen statt geraten',
        () {
      final noColor = evaluateReplacementHomogeneity(
        originalFontSize: 12,
        newFontSize: 12,
        newColorArgb: 0xFF000000,
      );
      expect(noColor.luminanceDifference, isNull);
      expect(noColor.hasWarning, isFalse);
    });
  });

  group('Stempel-Farb-Mapping', () {
    test('Rot/Grau-Rundreise über die Engine-Werte', () {
      expect(stampArgbFor(red: true), kStampRedArgb);
      expect(stampArgbFor(red: false), kStampGrayArgb);
      expect(stampFavoriteIsRed(kStampRedArgb), isTrue);
      expect(stampFavoriteIsRed(kStampGrayArgb), isFalse);
    });
  });

  group('PdfStudioDao: Favoriten + Profile (CRUD, JSON-Rundreise)',
      () {
    late AppDatabase db;
    late PdfStudioDao dao;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      dao = PdfStudioDao(db);
    });
    tearDown(() async => db.close());

    test('Stempel-Favoriten: anlegen, listen, löschen', () async {
      final red = await dao.addStampFavorite(
        stampText: 'Bezahlt',
        colorValue: kStampRedArgb,
      );
      final gray = await dao.addStampFavorite(
        stampText: 'Kopie',
        colorValue: kStampGrayArgb,
      );
      expect(red.stampText, 'Bezahlt');
      expect(red.colorValue, kStampRedArgb);

      var all = await dao.allStampFavorites();
      expect(all.map((f) => f.stampText), containsAll(['Bezahlt', 'Kopie']));

      await dao.deleteStampFavorite(gray.id);
      all = await dao.allStampFavorites();
      expect(all.map((f) => f.id), [red.id]);
    });

    test('Stempel-Favorit: leerer Text wird abgelehnt', () async {
      expect(
        () => dao.addStampFavorite(stampText: '  ', colorValue: 0),
        throwsArgumentError,
      );
    });

    test('Redaktions-Profil: Regionen überleben die JSON-Rundreise',
        () async {
      const regions = [
        RedactionRegion(
            left: 0.1, top: 0.2, width: 0.3, height: 0.05, label: 'Name'),
        RedactionRegion(
            left: 0.1, top: 0.3, width: 0.5, height: 0.05, label: 'IBAN'),
      ];
      final profile = await dao.addRedactionProfile(
        name: 'Ausweiskopie',
        regions: regions,
      );
      expect(profile.name, 'Ausweiskopie');
      expect(dao.regionsOf(profile), regions);

      final loaded = await dao.getRedactionProfile(profile.id);
      expect(loaded, isNotNull);
      expect(dao.regionsOf(loaded!), regions);
    });

    test('Redaktions-Profil: aktualisieren und löschen', () async {
      final profile = await dao.addRedactionProfile(
        name: 'Alt',
        regions: const [
          RedactionRegion(left: 0, top: 0, width: 0.5, height: 0.5),
        ],
      );
      await dao.updateRedactionProfile(
        id: profile.id,
        name: 'Neu',
        regions: const [
          RedactionRegion(
              left: 0.25, top: 0.25, width: 0.25, height: 0.25, label: 'X'),
        ],
      );
      final updated = await dao.getRedactionProfile(profile.id);
      expect(updated!.name, 'Neu');
      expect(dao.regionsOf(updated).single.label, 'X');

      await dao.deleteRedactionProfile(profile.id);
      expect(await dao.allRedactionProfiles(), isEmpty);
      expect(await dao.getRedactionProfile(profile.id), isNull);
    });

    test('Redaktions-Profil: leere Regionen/Name werden abgelehnt',
        () async {
      expect(
        () => dao.addRedactionProfile(name: 'X', regions: const []),
        throwsArgumentError,
      );
      expect(
        () => dao.addRedactionProfile(
          name: ' ',
          regions: const [
            RedactionRegion(left: 0, top: 0, width: 1, height: 1),
          ],
        ),
        throwsArgumentError,
      );
    });

    test('Regionen-JSON: kaputte Daten werfen ehrlich', () {
      expect(() => decodeRedactionRegions('kein json'), throwsFormatException);
      expect(() => decodeRedactionRegions('{"a":1}'), throwsFormatException);
      expect(
        () => decodeRedactionRegions('[{"left":0.1}]'),
        throwsFormatException,
      );
      expect(decodeRedactionRegions('[]'), isEmpty);
      // Rundreise ohne DB.
      const regions = [
        RedactionRegion(left: 0.5, top: 0.5, width: 0.25, height: 0.25),
      ];
      expect(decodeRedactionRegions(encodeRedactionRegions(regions)), regions);
    });
  });

  group('Prüfcheck auf Service-Ebene (verifyRedaction)', () {
    late Directory tempDir;
    late PdfProService service;
    late String sourcePath;
    late String rasterResultPath;

    Future<List<int>> buildSourcePdf() async {
      final document = PdfDocument();
      document.pageSettings.margins.all = 0;
      final page = document.pages.add();
      final font = PdfStandardFont(PdfFontFamily.helvetica, 20);
      final brush = PdfSolidBrush(PdfColor(0, 0, 0));
      page.graphics.drawString('Geheimnis', font,
          brush: brush, bounds: const Rect.fromLTWH(50, 50, 200, 30));
      page.graphics.drawString('Oeffentlich', font,
          brush: brush, bounds: const Rect.fromLTWH(50, 150, 200, 30));
      final bytes = await document.save();
      document.dispose();
      return bytes;
    }

    Future<List<int>> buildRasterOnlyPdf() async {
      // Ergebnis-PDF ohne Textlayer (wie das Schwärzungs-Ergebnis:
      // nur gezeichnete Fläche, kein Text).
      final document = PdfDocument();
      document.pageSettings.margins.all = 0;
      final page = document.pages.add();
      page.graphics.drawRectangle(
        brush: PdfSolidBrush(PdfColor(0, 0, 0)),
        bounds: const Rect.fromLTWH(50, 50, 200, 30),
      );
      final bytes = await document.save();
      document.dispose();
      return bytes;
    }

    setUp(() async {
      tempDir = Directory.systemTemp.createTempSync('paket3_pdf_test');
      service = PdfProService(mediaStore: MediaStore(tempDir));
      sourcePath = '${tempDir.path}/source.pdf';
      await File(sourcePath).writeAsBytes(await buildSourcePdf());
      rasterResultPath = '${tempDir.path}/result.pdf';
      await File(rasterResultPath).writeAsBytes(await buildRasterOnlyPdf());
    });

    tearDown(() {
      if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
    });

    Future<RelativeRect> rectCovering(String term) async {
      final data = await service.extractPageText(
        absolutePath: sourcePath,
        pageNumber: 1,
      );
      final info = await service.pageInfo(sourcePath, 1);
      final word = [
        for (final line in data.lines) ...line.words,
      ].firstWhere((w) => w.text == term);
      return RelativeRect(
        left: word.bounds.left / info.widthPt,
        top: word.bounds.top / info.heightPt,
        width: word.bounds.width / info.widthPt,
        height: word.bounds.height / info.heightPt,
      );
    }

    test('Abgedeckter Begriff ist im Raster-Ergebnis nicht auffindbar',
        () async {
      final rect = await rectCovering('Geheimnis');
      final result = await service.verifyRedaction(
        originalPath: sourcePath,
        pageNumber: 1,
        rects: [rect],
        resultPath: rasterResultPath,
      );
      // Nur der tatsächlich abgedeckte Begriff wurde geprüft.
      expect(result.coveredTerms, ['Geheimnis']);
      expect(result.stillFoundTerms, isEmpty);
      expect(result.passed, isTrue);
      expect(result.resultHasTextLayer, isFalse);
      expect(result.partiallyCoveredTerms, isEmpty);
    });

    test('Negativprobe: Begriff im unveränderten „Ergebnis" wird '
        'gefunden und gemeldet', () async {
      final rect = await rectCovering('Geheimnis');
      final result = await service.verifyRedaction(
        originalPath: sourcePath,
        pageNumber: 1,
        rects: [rect],
        resultPath: sourcePath,
      );
      expect(result.coveredTerms, ['Geheimnis']);
      expect(result.stillFoundTerms, ['Geheimnis']);
      expect(result.passed, isFalse);
      expect(result.resultHasTextLayer, isTrue);
    });

    test('Ohne Rechtecke wirft der Prüfcheck ehrlich', () async {
      expect(
        () => service.verifyRedaction(
          originalPath: sourcePath,
          pageNumber: 1,
          rects: const [],
          resultPath: rasterResultPath,
        ),
        throwsA(isA<UserMessageException>()
            .having((e) => e.key, 'key', 'errNoRedactAreas')),
      );
    });
  });
}
