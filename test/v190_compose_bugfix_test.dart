import 'dart:io';
import 'dart:ui';

import 'package:crypto/crypto.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/core/pdf/pdf_pro_planner.dart';
import 'package:umzugtresor/features/vault/application/pdf_pro_service.dart';
import 'package:uuid/uuid.dart';

/// Regressionstests zum v1.8.1-Gerätetest-Befund (Zusatz-Auftrag in
/// v1.9.0): „PDF erstellen" brach mit „Erstellen fehlgeschlagen" ab,
/// sobald der Text Zeichen außerhalb der WinAnsi-Tabelle der
/// Syncfusion-Standardschriften enthielt (Emoji 🎉, aber auch ✓, →,
/// ł …) — `PdfStandardFont.measureString` wirft dafür ein
/// ArgumentError, und der verbindliche Umbruch
/// (`layoutComposeTextLines`) maß genau so. Der Fehler bestand
/// bereits in v1.8.0 (identischer Code, per Connector an den Tags
/// v1.8.0/v1.8.1 verglichen), keine v1.8.1-Regression.
String deviceText() {
  const unit =
      'Dies ist ein langer deutscher Text für die Prüfung des Umzugs. '
      '**Wichtig:** Der vollständige Inhalt muss im PDF stehen und darf '
      'an keiner Stelle verloren gehen. Wir feiern den erfolgreichen '
      'Abschluss gemeinsam 🎉 und prüfen danach jede einzelne Zeile in '
      'aller Ruhe. ';
  final buffer = StringBuffer();
  while (buffer.length < 1793) {
    buffer.write(unit);
  }
  var text = buffer.toString().substring(0, 1793);
  if (!text.contains('🎉')) {
    text = '${text.substring(0, 1790)} 🎉';
  }
  if (!text.contains('**')) {
    text = '**${text.substring(2)}';
  }
  return text;
}

bool startsWithLowSurrogate(String s) =>
    s.isNotEmpty && s.codeUnitAt(0) >= 0xDC00 && s.codeUnitAt(0) <= 0xDFFF;

bool endsWithHighSurrogate(String s) =>
    s.isNotEmpty &&
    s.codeUnitAt(s.length - 1) >= 0xD800 &&
    s.codeUnitAt(s.length - 1) <= 0xDBFF;

void main() {
  group('Gerätetest-Bugfix: PDF erstellen mit Emoji-Text', () {
    late Directory tempDir;
    late MediaStore mediaStore;
    late PdfProService service;
    late AppDatabase db;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('compose_bugfix_test');
      mediaStore = MediaStore(tempDir);
      service = PdfProService(mediaStore: mediaStore);
      db = AppDatabase(NativeDatabase.memory());
    });

    tearDown(() async {
      await db.close();
      if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
    });

    test(
        'Langer Text (1.793 Zeichen) mit Emoji und ** wird erstellt '
        'und im Tresor gespeichert', () async {
      final text = deviceText();
      expect(text.length, 1793);
      expect(text, contains('🎉'));
      expect(text, contains('**'));

      // Schritt 1 wie _toSpecElement im Screen: verbindlicher Umbruch
      // (hier warf v1.8.1 noch das ArgumentError der Standardschrift).
      final size = composePageSizePt(PdfComposeFormat.a4);
      final widthPt = 0.6 * size.width;
      final lines = service.layoutComposeTextLines(
        text: text,
        fontSize: 14,
        family: PdfComposeFontFamily.helvetica,
        maxWidthPt: widthPt,
      );
      expect(lines.length, greaterThan(1));
      // Kein Zeilenumbruch darf ein Surrogat-Paar zerreißen.
      for (final line in lines) {
        expect(startsWithLowSurrogate(line), isFalse);
        expect(endsWithHighSurrogate(line), isFalse);
      }
      final rect = clampRectToPage(
        PdfPointRect(
          left: 0.1 * size.width,
          top: 0.1 * size.height,
          width: widthPt,
          height: lines.length * 14 * 1.25,
        ),
        pageWidthPt: size.width,
        pageHeightPt: size.height,
      );

      // Schritt 2 wie _create: PDF erzeugen.
      final file = await service.createPdf(pages: [
        PdfComposePageSpec(
          format: PdfComposeFormat.a4,
          elements: [
            PdfComposeElement(
              kind: PdfComposeElementKind.text,
              rect: rect,
              text: text,
              fontSize: 14,
            ),
          ],
        ),
      ]);
      final bytes = await File(file.path).readAsBytes();
      expect(bytes.length, greaterThan(0));

      // Schritt 3 wie _create: atomar in den Tresor + DB-Eintrag.
      final id = const Uuid().v4();
      final relPath = mediaStore.mediaRelativePath(id, 'pdf');
      await mediaStore.writeAtomic(relPath, bytes);
      final hash = sha256.convert(bytes).toString();
      final dao = VaultDao(db);
      final doc = await dao.addDocument(
        title: 'Gerätetest-Text',
        category: 'other',
        filePath: relPath,
        fileSha256: hash,
        mimeType: 'application/pdf',
        fileSizeBytes: bytes.length,
      );
      final stored = await dao.getDocument(doc.id);
      expect(stored, isNotNull);
      expect(stored!.fileSha256, hash);
      expect(File('${tempDir.path}/$relPath').existsSync(), isTrue);

      // Inhalt: Der unterstützte Text steht vollständig im Textlayer
      // (inkl. der Markdown-Sterne). Das Emoji selbst kann die
      // Standardschrift nicht darstellen — die Engine lässt es aus
      // (ehrliche Grenze, SPEC §10.7); abgestürzt wird nicht mehr.
      final loaded = PdfDocument(inputBytes: bytes);
      final extracted =
          PdfTextExtractor(loaded).extractText(startPageIndex: 0);
      loaded.dispose();
      expect(extracted, contains('**Wichtig:**'));
      expect(extracted, contains('vollständige Inhalt'));
      expect(extracted, isNot(contains('🎉')));
    });

    test('Zeile visuell ersetzen mit Emoji-Ersatztext wirft nicht',
        () async {
      final source = await service.createPdf(pages: [
        PdfComposePageSpec(
          format: PdfComposeFormat.a4,
          elements: [
            PdfComposeElement(
              kind: PdfComposeElementKind.text,
              rect: const PdfPointRect(
                  left: 50, top: 50, width: 400, height: 20),
              text: 'Originalzeile',
              fontSize: 14,
            ),
          ],
        ),
      ]);
      final result = await service.replaceLineVisually(
        absolutePath: source.path,
        pageNumber: 1,
        lineBounds:
            const PdfPointRect(left: 50, top: 50, width: 400, height: 20),
        replacement: 'Ersetzt 🎉 mit Haken ✓ und Pfeil → dazu',
        coverColor: const Color(0xFFFFFFFF),
        textColor: const Color(0xFF000000),
        fontSize: 14,
        fontFamily: PdfComposeFontFamily.helvetica,
      );
      expect(await result.exists(), isTrue);
      expect(await result.length(), greaterThan(0));
    });
  });

  group('wrapComposeText: Surrogat-Paare bleiben ganz', () {
    test('Zeichenweiser Bruch trennt kein Emoji', () {
      // Maß: 6 pt je UTF-16-Einheit, Zielbreite 30 pt → der Bruch
      // fiele ohne Schutz mitten in das Emoji.
      final lines = wrapComposeText(
        text: 'abcde🎉fghij🎉klmno',
        maxWidthPt: 30,
        measure: (s) => s.length * 6.0,
      );
      expect(lines.length, greaterThan(1));
      for (final line in lines) {
        expect(startsWithLowSurrogate(line), isFalse,
            reason: 'Zeile beginnt mit halbem Surrogat: $line');
        expect(endsWithHighSurrogate(line), isFalse,
            reason: 'Zeile endet mit halbem Surrogat: $line');
      }
      expect(lines.join(), 'abcde🎉fghij🎉klmno');
    });
  });
}
