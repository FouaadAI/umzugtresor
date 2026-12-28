import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/core/pdf/pdf_pro_planner.dart';
import 'package:umzugtresor/features/vault/application/pdf_pro_service.dart';
import 'package:umzugtresor/core/utils/user_message.dart';

/// Baut ein Test-PDF mit Syncfusion (reines Dart): ein fett gesetztes
/// Wortpaar an bekannter Position, optional mit Annotation +
/// Formularfeld, optional mit gespeicherter Seitenrotation 90°.
Future<List<int>> buildSourcePdf({
  bool rotated = false,
  bool withObjects = false,
}) async {
  final document = PdfDocument();
  document.pageSettings.margins.all = 0;
  final page = document.pages.add();
  page.graphics.drawString(
    'Geheimwort Sichtbar',
    PdfStandardFont(PdfFontFamily.helvetica, 14, style: PdfFontStyle.bold),
    brush: PdfSolidBrush(PdfColor(0, 0, 0)),
    bounds: const Rect.fromLTWH(100, 100, 300, 20),
  );
  if (withObjects) {
    page.annotations.add(PdfRectangleAnnotation(
      const Rect.fromLTWH(50, 200, 80, 40),
      'Hinweis',
      color: PdfColor(255, 0, 0),
    ));
    document.form.fields.add(PdfTextBoxField(
      page,
      'name',
      const Rect.fromLTWH(50, 300, 120, 20),
      text: 'Max',
    ));
  }
  var bytes = await document.save();
  document.dispose();
  if (rotated) {
    // Der Rotations-Setter wirkt nur auf geladenen Seiten
    // (Syncfusion-Doku: "This property only works on existing PDF
    // document pages") — auf einer frisch erzeugten Seite ist er ein
    // No-Op. Rotation deshalb erst nach einem Neuladen setzen, sonst
    // wäre das Fixture faktisch unrotiert.
    final loaded = PdfDocument(inputBytes: bytes);
    loaded.pages[0].rotation = PdfPageRotateAngle.rotateAngle90;
    bytes = await loaded.save();
    loaded.dispose();
  }
  return bytes;
}

Uint8List tinyPng() {
  final image = img.Image(width: 8, height: 8);
  img.fill(image, color: img.ColorRgb8(0, 128, 255));
  return img.encodePng(image);
}

void main() {
  group('Planner: extrahierte Bounds umrechnen', () {
    test('displayedPageSize tauscht bei 90/270 die Achsen', () {
      final shown = displayedPageSize(
        pageWidthPt: 595,
        pageHeightPt: 842,
        rotationDegrees: 90,
      );
      expect(shown.width, 842);
      expect(shown.height, 595);
      final normal = displayedPageSize(
        pageWidthPt: 595,
        pageHeightPt: 842,
        rotationDegrees: 180,
      );
      expect(normal.width, 595);
      expect(normal.height, 842);
    });

    test('Rotation 0: Anzeige- und Zeichenraum sind identisch', () {
      final r = extractedRectToDrawRect(
        displayRect:
            const PdfPointRect(left: 100, top: 100, width: 80, height: 14),
        pageWidthPt: 595,
        pageHeightPt: 842,
      );
      expect(r.left, closeTo(100, 0.001));
      expect(r.top, closeTo(100, 0.001));
      expect(r.width, closeTo(80, 0.001));
      expect(r.height, closeTo(14, 0.001));
    });

    test('Rotation 90: Extrakt-Bounds sind bereits Zeichenraum '
        '(Identität, wie im Service-Roundtrip)', () {
      // Bounds, wie sie der Extraktor für das bei (100, 100)
      // gezeichnete Wort der rotierten Fixture-Seite liefert.
      final r = extractedRectToDrawRect(
        displayRect:
            const PdfPointRect(left: 100, top: 100, width: 83, height: 14),
        pageWidthPt: 595,
        pageHeightPt: 842,
        rotationDegrees: 90,
      );
      expect(r.left, closeTo(100, 0.001));
      expect(r.top, closeTo(100, 0.001));
      expect(r.width, closeTo(83, 0.001));
      expect(r.height, closeTo(14, 0.001));
    });

    test('Rotation 180: ebenfalls Identität', () {
      final r = extractedRectToDrawRect(
        displayRect:
            const PdfPointRect(left: 59.5, top: 84.2, width: 59.5, height: 84.2),
        pageWidthPt: 595,
        pageHeightPt: 842,
        rotationDegrees: 180,
      );
      expect(r.left, closeTo(59.5, 0.001));
      expect(r.top, closeTo(84.2, 0.001));
      expect(r.width, closeTo(59.5, 0.001));
      expect(r.height, closeTo(84.2, 0.001));
    });

    test('Rotation 270: ebenfalls Identität', () {
      final r = extractedRectToDrawRect(
        displayRect:
            const PdfPointRect(left: 200, top: 300, width: 50, height: 12),
        pageWidthPt: 595,
        pageHeightPt: 842,
        rotationDegrees: 270,
      );
      expect(r.left, closeTo(200, 0.001));
      expect(r.top, closeTo(300, 0.001));
      expect(r.width, closeTo(50, 0.001));
      expect(r.height, closeTo(12, 0.001));
    });

    test('extractedRectToRelative liefert Anteile der angezeigten Seite',
        () {
      final rel = extractedRectToRelative(
        displayRect:
            const PdfPointRect(left: 421, top: 297.5, width: 421, height: 297.5),
        pageWidthPt: 595,
        pageHeightPt: 842,
        rotationDegrees: 90,
      );
      expect(rel.left, closeTo(0.5, 0.001));
      expect(rel.top, closeTo(0.5, 0.001));
      expect(rel.width, closeTo(0.5, 0.001));
      expect(rel.height, closeTo(0.5, 0.001));
    });

    test('padAndClampRect klemmt auf die Seite', () {
      final r = padAndClampRect(
        const PdfPointRect(left: -5, top: 830, width: 700, height: 40),
        pageWidthPt: 595,
        pageHeightPt: 842,
        padding: 2,
      );
      expect(r.left, 0);
      expect(r.top, closeTo(828, 0.001));
      expect(r.left + r.width, closeTo(595, 0.001));
      expect(r.top + r.height, closeTo(842, 0.001));
    });
  });

  group('Planner: Komposition', () {
    test('composePageSizePt kennt A4/Letter und Querformat', () {
      expect(composePageSizePt(PdfComposeFormat.a4).width, 595);
      expect(composePageSizePt(PdfComposeFormat.a4).height, 842);
      expect(composePageSizePt(PdfComposeFormat.letter).width, 612);
      expect(composePageSizePt(PdfComposeFormat.letter).height, 792);
      final quer = composePageSizePt(PdfComposeFormat.letter, landscape: true);
      expect(quer.width, 792);
      expect(quer.height, 612);
    });

    test('validateComposePages lehnt leere Komposition und leere '
        'Text-Elemente ab', () {
      expect(() => validateComposePages(const []), throwsArgumentError);
      expect(
        () => validateComposePages(const [
          PdfComposePageSpec(
            format: PdfComposeFormat.a4,
            elements: [
              PdfComposeElement(
                kind: PdfComposeElementKind.text,
                rect: PdfPointRect(left: 10, top: 10, width: 100, height: 20),
                text: '  ',
              ),
            ],
          ),
        ]),
        throwsArgumentError,
      );
    });

    test('validateComposePages lehnt Elemente außerhalb der Seite ab',
        () {
      expect(
        () => validateComposePages(const [
          PdfComposePageSpec(
            format: PdfComposeFormat.a4,
            elements: [
              PdfComposeElement(
                kind: PdfComposeElementKind.rectangle,
                rect: PdfPointRect(left: 500, top: 10, width: 200, height: 20),
              ),
            ],
          ),
        ]),
        throwsArgumentError,
      );
    });
  });

  group('PdfProService: PDF Studio', () {
    late Directory tempDir;
    late PdfProService service;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('pdf_studio_test');
      service = PdfProService(mediaStore: MediaStore(tempDir));
    });

    tearDown(() {
      tempDir.deleteSync(recursive: true);
    });

    Future<File> writeSource(String name, List<int> bytes) async {
      final file = File('${tempDir.path}/$name');
      await file.writeAsBytes(bytes);
      return file;
    }

    test('Text finden: Treffer mit Bounds, Größe und Stil', () async {
      final source = await writeSource('quelle.pdf', await buildSourcePdf());
      final hits = await service.findTextMatches(
        absolutePath: source.path,
        query: 'Geheimwort',
      );
      expect(hits, hasLength(1));
      final hit = hits.single;
      expect(hit.pageNumber, 1);
      expect(hit.bounds.left, closeTo(100, 6));
      expect(hit.bounds.top, closeTo(100, 6));
      expect(hit.fontSize, greaterThan(10));
      expect(hit.fontSize, lessThan(22));
      expect(hit.bold, isTrue);
    });

    test('Text visuell ersetzen: Ersatz steht an gleicher Stelle, '
        'Original bleibt extrahierbar (ehrliche Grenze)', () async {
      final source = await writeSource('quelle.pdf', await buildSourcePdf());
      final hits = await service.findTextMatches(
        absolutePath: source.path,
        query: 'Geheimwort',
      );
      final result = await service.replaceTextVisually(
        absolutePath: source.path,
        hit: hits.single,
        replacement: 'Ersatzwort',
        coverColor: const Color(0xFFFFFFFF),
      );
      expect(result.path, isNot(source.path));
      // Ersatz ist extrahierbar und sitzt an der Trefferposition.
      final replaced = await service.findTextMatches(
        absolutePath: result.path,
        query: 'Ersatzwort',
      );
      expect(replaced, hasLength(1));
      expect(replaced.single.bounds.left,
          closeTo(hits.single.bounds.left, 15));
      expect(replaced.single.bounds.top,
          closeTo(hits.single.bounds.top, 15));
      // Ehrliche Grenze: Das Original ist weiterhin in der Datei.
      final original = await service.findTextMatches(
        absolutePath: result.path,
        query: 'Geheimwort',
      );
      expect(original, hasLength(1));
    });

    test('Rotierte Seite: Ersetzen trifft die Originalposition '
        '(Bounds-Umrechnung mit Rotation)', () async {
      final source = await writeSource(
          'rotiert.pdf', await buildSourcePdf(rotated: true));
      final info = await service.pageInfo(source.path, 1);
      expect(info.rotationDegrees, 90);
      final hits = await service.findTextMatches(
        absolutePath: source.path,
        query: 'Geheimwort',
      );
      expect(hits, hasLength(1));
      final result = await service.replaceTextVisually(
        absolutePath: source.path,
        hit: hits.single,
        replacement: 'Ersatzwort',
        coverColor: const Color(0xFFFFFFFF),
      );
      final replaced = await service.findTextMatches(
        absolutePath: result.path,
        query: 'Ersatzwort',
      );
      expect(replaced, hasLength(1));
      expect(replaced.single.pageNumber, 1);
      expect(replaced.single.bounds.left,
          closeTo(hits.single.bounds.left, 20));
      expect(replaced.single.bounds.top,
          closeTo(hits.single.bounds.top, 20));
    });

    test('Bereich abdecken: neue Datei, Original unverändert, Text '
        'bleibt enthalten (nur visuell)', () async {
      final bytes = await buildSourcePdf();
      final source = await writeSource('quelle.pdf', bytes);
      final result = await service.coverArea(
        absolutePath: source.path,
        pageNumber: 1,
        rect: const PdfPointRect(left: 90, top: 90, width: 200, height: 40),
        color: const Color(0xFF000000),
      );
      expect(result.path, isNot(source.path));
      expect(await source.readAsBytes(), bytes);
      expect(await service.pageCount(result.path), 1);
      final hits = await service.findTextMatches(
        absolutePath: result.path,
        query: 'Geheimwort',
      );
      expect(hits, hasLength(1));
    });

    test('Objekte entfernen: Annotation und Formularfeld sind nach '
        'erneutem Öffnen weg', () async {
      final source = await writeSource(
          'objekte.pdf', await buildSourcePdf(withObjects: true));
      final before = await service.listRemovableObjects(source.path);
      expect(before.annotations, hasLength(1));
      expect(before.annotations.single.typeName,
          contains('RectangleAnnotation'));
      expect(before.formFields, hasLength(1));
      expect(before.formFields.single.name, 'name');

      final result = await service.removeObjects(
        absolutePath: source.path,
        annotations: before.annotations,
        formFields: before.formFields,
      );
      final after = await service.listRemovableObjects(result.path);
      expect(after.isEmpty, isTrue);

      // Gegenprobe direkt über die Engine.
      final document =
          PdfDocument(inputBytes: await File(result.path).readAsBytes());
      try {
        expect(document.form.fields.count, 0);
        expect(document.pages[0].annotations.count, 0);
      } finally {
        document.dispose();
      }
    });

    test('Objekte entfernen ohne Auswahl wird abgelehnt', () async {
      final source = await writeSource(
          'objekte.pdf', await buildSourcePdf(withObjects: true));
      expect(
        () => service.removeObjects(
          absolutePath: source.path,
          annotations: const [],
          formFields: const [],
        ),
        throwsA(isA<UserMessageException>()
            .having((e) => e.key, 'key', 'errSelectObjects')),
      );
    });

    test('PDF erstellen: Seiten-/Elementezahl und Formate stimmen '
        'nach erneutem Öffnen', () async {
      final file = await service.createPdf(pages: [
        PdfComposePageSpec(
          format: PdfComposeFormat.a4,
          elements: [
            const PdfComposeElement(
              kind: PdfComposeElementKind.text,
              rect: PdfPointRect(left: 60, top: 60, width: 300, height: 30),
              text: 'Komposition Titel',
              fontSize: 18,
            ),
            const PdfComposeElement(
              kind: PdfComposeElementKind.rectangle,
              rect: PdfPointRect(left: 60, top: 120, width: 200, height: 80),
              colorArgb: 0xFF90A4AE,
            ),
          ],
        ),
        PdfComposePageSpec(
          format: PdfComposeFormat.letter,
          landscape: true,
          elements: [
            PdfComposeElement(
              kind: PdfComposeElementKind.image,
              rect:
                  const PdfPointRect(left: 40, top: 40, width: 80, height: 80),
              imageBytes: tinyPng(),
            ),
            const PdfComposeElement(
              kind: PdfComposeElementKind.line,
              rect: PdfPointRect(left: 40, top: 160, width: 300, height: 60),
            ),
          ],
        ),
      ]);
      expect(await service.pageCount(file.path), 2);
      final first = await service.pageInfo(file.path, 1);
      expect(first.widthPt, closeTo(595, 1));
      expect(first.heightPt, closeTo(842, 1));
      final second = await service.pageInfo(file.path, 2);
      expect(second.widthPt, closeTo(792, 1));
      expect(second.heightPt, closeTo(612, 1));
      final hits = await service.findTextMatches(
        absolutePath: file.path,
        query: 'Komposition',
      );
      expect(hits, hasLength(1));
      expect(hits.single.pageNumber, 1);
    });
  });
}
