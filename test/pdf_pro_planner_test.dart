import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/pdf/pdf_pro_planner.dart';
import 'package:umzugtresor/core/utils/user_message.dart';

void main() {
  group('relativeRectToPoints', () {
    test('Rotation 0: direkte Skalierung auf A4', () {
      final r = relativeRectToPoints(
        relLeft: 0.5,
        relTop: 0.25,
        relWidth: 0.2,
        relHeight: 0.1,
        pageWidthPt: 595,
        pageHeightPt: 842,
      );
      expect(r.left, closeTo(297.5, 0.001));
      expect(r.top, closeTo(210.5, 0.001));
      expect(r.width, closeTo(119, 0.001));
      expect(r.height, closeTo(84.2, 0.001));
    });

    test('Rotation 180: Position spiegelt an beiden Achsen', () {
      final r = relativeRectToPoints(
        relLeft: 0.1,
        relTop: 0.1,
        relWidth: 0.2,
        relHeight: 0.1,
        pageWidthPt: 100,
        pageHeightPt: 200,
        rotationDegrees: 180,
      );
      expect(r.left, closeTo(70, 0.001));
      expect(r.top, closeTo(160, 0.001));
      expect(r.width, closeTo(20, 0.001));
      expect(r.height, closeTo(20, 0.001));
    });

    test('Rotation 90: Achsen tauschen, Ecke oben links der Anzeige '
        'landet oben rechts der Seite', () {
      final r = relativeRectToPoints(
        relLeft: 0,
        relTop: 0,
        relWidth: 0.5,
        relHeight: 0.5,
        pageWidthPt: 100,
        pageHeightPt: 200,
        rotationDegrees: 90,
      );
      // Anzeigehälfte links oben -> Seite: left=0, top=(1-0-0.5)*200=100,
      // Breite = 0.5*100 = 50, Höhe = 0.5*200 = 100.
      expect(r.left, closeTo(0, 0.001));
      expect(r.top, closeTo(100, 0.001));
      expect(r.width, closeTo(50, 0.001));
      expect(r.height, closeTo(100, 0.001));
    });

    test('Rotation 270: Achsen tauschen gespiegelt', () {
      final r = relativeRectToPoints(
        relLeft: 0,
        relTop: 0,
        relWidth: 0.5,
        relHeight: 0.5,
        pageWidthPt: 100,
        pageHeightPt: 200,
        rotationDegrees: 270,
      );
      expect(r.left, closeTo(50, 0.001));
      expect(r.top, closeTo(0, 0.001));
      expect(r.width, closeTo(50, 0.001));
      expect(r.height, closeTo(100, 0.001));
    });

    test('Ungültige Rotation wird abgelehnt', () {
      expect(
        () => relativeRectToPoints(
          relLeft: 0,
          relTop: 0,
          relWidth: 0.1,
          relHeight: 0.1,
          pageWidthPt: 100,
          pageHeightPt: 100,
          rotationDegrees: 45,
        ),
        throwsArgumentError,
      );
    });
  });

  test('relativeHeightForAspect sperrt das Seitenverhältnis', () {
    // Quadratisches Bild, relative Breite 0.4 auf A4 quer gedreht:
    // Breite 0.4*842 = 336.8 pt, Höhe gleich -> relativ 336.8/595.
    final h = relativeHeightForAspect(
      relWidth: 0.4,
      imageAspect: 1.0,
      pageWidthPt: 842,
      pageHeightPt: 595,
    );
    expect(h, closeTo(336.8 / 595, 0.001));
  });

  group('Seitenplanung', () {
    test('Löschen erhält die Reihenfolge der übrigen Seiten', () {
      expect(pageOrderAfterDelete(5, {2, 4}), [1, 3, 5]);
    });

    test('Alle Seiten löschen ist verboten', () {
      expect(() => pageOrderAfterDelete(2, {1, 2}), throwsArgumentError);
    });

    test('Ungültige Seite beim Löschen wird abgelehnt', () {
      expect(() => pageOrderAfterDelete(3, {4}), throwsArgumentError);
    });

    test('Umsortieren verlangt eine vollständige Permutation', () {
      expect(validateReorder(3, [3, 1, 2]), [3, 1, 2]);
      expect(() => validateReorder(3, [1, 1, 2]), throwsArgumentError);
      expect(() => validateReorder(3, [1, 2]), throwsArgumentError);
      expect(() => validateReorder(3, [1, 2, 4]), throwsArgumentError);
    });

    test('Bereich für Split wird geprüft', () {
      expect(pagesInRange(6, 2, 4), [2, 3, 4]);
      expect(() => pagesInRange(6, 4, 2), throwsArgumentError);
      expect(() => pagesInRange(6, 0, 2), throwsArgumentError);
    });

    test('Rotation addiert sich normiert', () {
      expect(rotationAfter(90, 90), 180);
      expect(rotationAfter(270, 90), 0);
      expect(() => rotationAfter(0, 45), throwsArgumentError);
    });
  });

  group('storedRectToDisplayRect (Treffer-Marker)', () {
    // Gespeicherte Seite 200x300, Treffer links oben-ish.
    const stored = PdfPointRect(left: 20, top: 30, width: 40, height: 50);

    test('Rotation 0: Identität', () {
      expect(
        storedRectToDisplayRect(
            storedRect: stored, pageWidthPt: 200, pageHeightPt: 300),
        stored,
      );
    });

    test('Rotation 90: Achsen tauschen, Position dreht mit', () {
      final d = storedRectToDisplayRect(
        storedRect: stored,
        pageWidthPt: 200,
        pageHeightPt: 300,
        rotationDegrees: 90,
      );
      // left = 300 - (30 + 50) = 220, top = 20, Maße getauscht.
      expect(d, const PdfPointRect(left: 220, top: 20, width: 50, height: 40));
    });

    test('Rotation 180: beide Achsen gespiegelt', () {
      final d = storedRectToDisplayRect(
        storedRect: stored,
        pageWidthPt: 200,
        pageHeightPt: 300,
        rotationDegrees: 180,
      );
      expect(d, const PdfPointRect(left: 140, top: 220, width: 40, height: 50));
    });

    test('Rotation 270: Achsen tauschen, andere Drehrichtung', () {
      final d = storedRectToDisplayRect(
        storedRect: stored,
        pageWidthPt: 200,
        pageHeightPt: 300,
        rotationDegrees: 270,
      );
      // left = 30, top = 200 - (20 + 40) = 140, Maße getauscht.
      expect(d, const PdfPointRect(left: 30, top: 140, width: 50, height: 40));
    });

    test('Roundtrip über relativeRectToPoints ergibt das Original', () {
      for (final rotation in [0, 90, 180, 270]) {
        final display = storedRectToDisplayRect(
          storedRect: stored,
          pageWidthPt: 200,
          pageHeightPt: 300,
          rotationDegrees: rotation,
        );
        final rel = extractedRectToRelative(
          displayRect: display,
          pageWidthPt: 200,
          pageHeightPt: 300,
          rotationDegrees: rotation,
        );
        final back = relativeRectToPoints(
          relLeft: rel.left,
          relTop: rel.top,
          relWidth: rel.width,
          relHeight: rel.height,
          pageWidthPt: 200,
          pageHeightPt: 300,
          rotationDegrees: rotation,
        );
        expect(back.left, closeTo(stored.left, 0.001), reason: '$rotation');
        expect(back.top, closeTo(stored.top, 0.001), reason: '$rotation');
        expect(back.width, closeTo(stored.width, 0.001), reason: '$rotation');
        expect(back.height, closeTo(stored.height, 0.001),
            reason: '$rotation');
      }
    });

    test('Ungültige Rotation und Seitengröße werfen', () {
      // Rotation: interne Invariante des geteilten Helpers
      // (normalizeRotation, ArgumentError wie bisher).
      expect(
        () => storedRectToDisplayRect(
          storedRect: stored,
          pageWidthPt: 200,
          pageHeightPt: 300,
          rotationDegrees: 45,
        ),
        throwsArgumentError,
      );
      // Seitengröße: nutzernahe Validierung mit Nachrichten-Schlüssel (§10.20).
      expect(
        () => storedRectToDisplayRect(
          storedRect: stored,
          pageWidthPt: 0,
          pageHeightPt: 300,
        ),
        throwsA(isA<UserMessageException>()
            .having((e) => e.key, 'key', 'errPageSizeInvalid')),
      );
    });
  });
}
