/// Reine Planungslogik für PDF Pro (Spezifikation §10.7): rechnet
/// relative Platzierungen (0..1, wie auf der gerenderten Vorschau) in
/// PDF-Punkte um — unter Berücksichtigung der Seitengröße und der
/// Seitenrotation — und plant Seitenoperationen (Löschen, Umsortieren,
/// Teilen). Dazu die Umrechnung extrahierter Text-Treffer (PDF Studio:
/// visuelles Ersetzen, Bereich abdecken) und das Kompositions-Modell
/// für „PDF erstellen". Kein Flutter, keine IO: vollständig
/// unit-testbar.
library;

import 'dart:typed_data';
import '../utils/user_message.dart';

/// Ein Rechteck in PDF-Punkten (Ursprung oben links, wie in der Vorschau).
class PdfPointRect {
  const PdfPointRect({
    required this.left,
    required this.top,
    required this.width,
    required this.height,
  });

  final double left;
  final double top;
  final double width;
  final double height;

  @override
  bool operator ==(Object other) =>
      other is PdfPointRect &&
      other.left == left &&
      other.top == top &&
      other.width == width &&
      other.height == height;

  @override
  int get hashCode => Object.hash(left, top, width, height);

  @override
  String toString() =>
      'PdfPointRect($left, $top, ${width}x$height)';
}

/// Prüft eine 1-basierte Seitenzahl gegen die Seitenanzahl.
void validatePageNumber(int page, int pageCount) {
  if (pageCount < 1) {
    throw ArgumentError('Das PDF hat keine Seiten.');
  }
  if (page < 1 || page > pageCount) {
    throw ArgumentError(
        'Seite $page ist ungültig — das PDF hat $pageCount Seite(n).');
  }
}

/// Normalisiert eine Rotation auf 0/90/180/270.
int normalizeRotation(int degrees) {
  final r = degrees % 360;
  if (r != 0 && r != 90 && r != 180 && r != 270) {
    throw ArgumentError(
        'Nur Drehungen um 90, 180 oder 270 Grad sind möglich.');
  }
  return r;
}

/// Rechnet ein relatives Rechteck der *angezeigten* (ggf. rotierten)
/// Seite in PDF-Punkte des unrotierten Seitenraums um.
///
/// [pageWidthPt]/[pageHeightPt] sind die unrotierte Seitengröße,
/// [rotationDegrees] die im Dokument gespeicherte Rotation der Seite
/// (Anzeigerotation im Uhrzeigersinn).
PdfPointRect relativeRectToPoints({
  required double relLeft,
  required double relTop,
  required double relWidth,
  required double relHeight,
  required double pageWidthPt,
  required double pageHeightPt,
  int rotationDegrees = 0,
}) {
  final rotation = normalizeRotation(rotationDegrees);
  final w = pageWidthPt;
  final h = pageHeightPt;
  switch (rotation) {
    case 0:
      return PdfPointRect(
        left: relLeft * w,
        top: relTop * h,
        width: relWidth * w,
        height: relHeight * h,
      );
    case 90:
      // Anzeige: Breite = h, Höhe = w. Anzeige (X,Y) -> Seite (Y, h-X).
      return PdfPointRect(
        left: relTop * w,
        top: (1 - relLeft - relWidth) * h,
        width: relHeight * w,
        height: relWidth * h,
      );
    case 180:
      return PdfPointRect(
        left: (1 - relLeft - relWidth) * w,
        top: (1 - relTop - relHeight) * h,
        width: relWidth * w,
        height: relHeight * h,
      );
    default: // 270
      // Anzeige: Breite = h, Höhe = w. Anzeige (X,Y) -> Seite (w-Y, X).
      return PdfPointRect(
        left: (1 - relTop - relHeight) * w,
        top: relLeft * h,
        width: relHeight * w,
        height: relWidth * h,
      );
  }
}

/// Relative Höhe, die ein Bild mit Seitenverhältnis [imageAspect]
/// (Breite/Höhe) bei gegebener relativer Breite auf einer Seite der
/// Größe [pageWidthPt]×[pageHeightPt] braucht — Seitenverhältnis bleibt
/// gesperrt, kein Verzerren (Spezifikation §10.5).
double relativeHeightForAspect({
  required double relWidth,
  required double imageAspect,
  required double pageWidthPt,
  required double pageHeightPt,
}) {
  if (imageAspect <= 0) {
    throw const UserMessageException('errImageAspectInvalid');
  }
  final widthPt = relWidth * pageWidthPt;
  final heightPt = widthPt / imageAspect;
  return heightPt / pageHeightPt;
}

/// Verbleibende Seitenreihenfolge (1-basiert) nach dem Löschen der
/// angegebenen Seiten. Mindestens eine Seite muss übrig bleiben.
List<int> pageOrderAfterDelete(int pageCount, Set<int> pagesToDelete) {
  if (pageCount < 1) {
    throw ArgumentError('Das PDF hat keine Seiten.');
  }
  for (final page in pagesToDelete) {
    validatePageNumber(page, pageCount);
  }
  final remaining = [
    for (var i = 1; i <= pageCount; i++)
      if (!pagesToDelete.contains(i)) i,
  ];
  if (remaining.isEmpty) {
    throw ArgumentError(
        'Mindestens eine Seite muss im PDF bleiben — lösche nicht alle.');
  }
  return remaining;
}

/// Prüft, ob [newOrder] eine vollständige Permutation der Seiten
/// 1..[pageCount] ist, und gibt sie unverändert zurück.
List<int> validateReorder(int pageCount, List<int> newOrder) {
  if (pageCount < 1) {
    throw ArgumentError('Das PDF hat keine Seiten.');
  }
  if (newOrder.length != pageCount) {
    throw ArgumentError(
        'Die neue Reihenfolge muss alle $pageCount Seiten enthalten.');
  }
  final seen = <int>{};
  for (final page in newOrder) {
    validatePageNumber(page, pageCount);
    if (!seen.add(page)) {
      throw ArgumentError('Seite $page kommt in der Reihenfolge doppelt vor.');
    }
  }
  return List.unmodifiable(newOrder);
}

/// Seitenliste (1-basiert) für einen Teilbereich [startPage]..[endPage]
/// (Split/Export eines Bereichs, Spezifikation §10.7).
List<int> pagesInRange(int pageCount, int startPage, int endPage) {
  validatePageNumber(startPage, pageCount);
  validatePageNumber(endPage, pageCount);
  if (endPage < startPage) {
    throw ArgumentError(
        'Der Bereich ist ungültig: Endseite $endPage liegt vor '
        'Startseite $startPage.');
  }
  return [for (var i = startPage; i <= endPage; i++) i];
}

/// Neue Rotation einer Seite nach einer zusätzlichen Drehung.
int rotationAfter(int currentDegrees, int deltaDegrees) {
  return normalizeRotation(
      normalizeRotation(currentDegrees) + normalizeRotation(deltaDegrees));
}

// ---------------------------------------------------------------------------
// PDF Studio: visuelles Text-Ersetzen und Bereich abdecken.
//
// Koordinatenräume (wichtig, hier einmal verbindlich festgelegt):
// - Der Syncfusion-Textextraktor liefert Treffer-Bounds in PDF-Punkten
//   im *gespeicherten* (unrotierten) Seitenraum mit Ursprung oben
//   links relativ zur CropBox: Die Glyphen-Positionen entstehen aus
//   Textmatrix und CTM des Content-Streams; die gespeicherte
//   Seitenrotation geht in diese Rechnung NICHT ein (sie wird im
//   Extraktor nur als Glyphen-Orientierung mitgeführt). Einzige
//   Korrektur ist `_calculateBounds`: Es zieht `cropBox.left` ab und
//   addiert `cropBox.top` (PDF-unten-links nach oben-links relativ
//   zur CropBox). `PdfPage.size` ist ebenfalls die CropBox-Größe
//   (MediaBox nur als Fallback), und der Zeichen-Ursprung von
//   `PdfGraphics` ist die CropBox-Ecke oben links
//   (`getClientSize() == size`). CropBox-Versatz kürzt sich damit
//   heraus — es darf KEIN zusätzlicher MediaBox-Versatz addiert
//   werden.
// - Gezeichnet wird im selben gespeicherten Seitenraum. Extraktor-
//   Bounds sind damit ohne jede Rotations-Umrechnung direkt
//   Zeichen-Koordinaten ([extractedRectToDrawRect] ist die
//   Identität). Anders die freie Platzierung (§10.5/§10.7): Dort
//   wählt der Nutzer auf der *angezeigten* (ggf. rotierten)
//   Vorschau — dafür gilt weiterhin [relativeRectToPoints].
// ---------------------------------------------------------------------------

/// Ein Text-Treffer aus der Extraktion (PDF Studio, Teil 1).
class PdfTextHit {
  const PdfTextHit({
    required this.pageNumber,
    required this.text,
    required this.bounds,
    required this.fontSize,
    required this.fontName,
    required this.bold,
    required this.italic,
    this.lineRects = const [],
    this.lineBounds,
    this.lineIndex = -1,
  });

  /// Seite, 1-basiert.
  final int pageNumber;

  /// Der gefundene Text (wie gesucht/gematched).
  final String text;

  /// Bounds in PDF-Punkten im *gespeicherten* Seitenraum (Ursprung
  /// oben links, CropBox-relativ — siehe Kopfkommentar dieses
  /// Abschnitts). Das ist zugleich der Zeichenraum von `PdfGraphics`.
  /// Bei mehrzeiligen Treffern die Union aller Zeilen-Rechtecke.
  final PdfPointRect bounds;

  /// Extrahierte Schriftgröße in Punkten (0, wenn unbekannt).
  final double fontSize;

  /// Extrahierter Schriftname ('' wenn unbekannt, Subset-Präfix
  /// möglich). Anzeige + Kategorie-Matching fürs Neuzeichnen
  /// ([composeFontFamilyForExtractedName]) — die Originalschrift
  /// selbst ist ein Subset und nicht wiederverwendbar.
  final String fontName;

  /// Extrahierter Stil: fett enthalten.
  final bool bold;

  /// Extrahierter Stil: kursiv enthalten.
  final bool italic;

  /// Ein Rechteck je berührter visueller Zeile (v1.4, eigener
  /// Suchindex). Leer bei Treffern aus der `findText`-Gegenprobe —
  /// dann gilt [bounds].
  final List<PdfPointRect> lineRects;

  /// Bounds der Primärzeile des Treffers (v1.4, Tap-a-Line): die
  /// Zeile, die beim Ersetzen abgedeckt und neu beschrieben wird.
  /// Null bei Gegenproben-Treffern ohne Zeilen-Kontext.
  final PdfPointRect? lineBounds;

  /// Index der Primärzeile in den extrahierten Seitenzeilen
  /// (-1 = unbekannt).
  final int lineIndex;
}

/// Größe der *angezeigten* Seite: Bei 90/270 Grad tauschen Breite und
/// Höhe gegenüber der gespeicherten (unrotierten) Seitengröße.
({double width, double height}) displayedPageSize({
  required double pageWidthPt,
  required double pageHeightPt,
  int rotationDegrees = 0,
}) {
  final rotation = normalizeRotation(rotationDegrees);
  if (rotation == 90 || rotation == 270) {
    return (width: pageHeightPt, height: pageWidthPt);
  }
  return (width: pageWidthPt, height: pageHeightPt);
}

/// Rechnet ein Rechteck aus dem *gespeicherten* Seitenraum (so liefert
/// es der Extraktor, siehe [PdfTextHit.bounds]) in den *angezeigten*
/// Seitenraum um: Die Vorschau zeigt die Seite um [rotationDegrees]
/// im Uhrzeigersinn gedreht (PDF-`/Rotate`-Semantik, wie sie auch der
/// Renderer anwendet). Erst das Ergebnis darf in
/// [extractedRectToRelative] relativiert werden — ohne diese Drehung
/// liegt die Treffer-Markierung auf rotierten Seiten daneben, weil
/// Breite/Höhe und die Achsen vertauscht sind.
PdfPointRect storedRectToDisplayRect({
  required PdfPointRect storedRect,
  required double pageWidthPt,
  required double pageHeightPt,
  int rotationDegrees = 0,
}) {
  if (pageWidthPt <= 0 || pageHeightPt <= 0) {
    throw const UserMessageException('errPageSizeInvalid');
  }
  final rotation = normalizeRotation(rotationDegrees);
  final l = storedRect.left;
  final t = storedRect.top;
  final w = storedRect.width;
  final h = storedRect.height;
  switch (rotation) {
    case 0:
      return storedRect;
    case 90:
      // (x, y) -> (H - y, x): linke Kante wird zur oberen.
      return PdfPointRect(
        left: pageHeightPt - (t + h),
        top: l,
        width: h,
        height: w,
      );
    case 180:
      return PdfPointRect(
        left: pageWidthPt - (l + w),
        top: pageHeightPt - (t + h),
        width: w,
        height: h,
      );
    case 270:
      // (x, y) -> (y, W - x).
      return PdfPointRect(
        left: t,
        top: pageWidthPt - (l + w),
        width: h,
        height: w,
      );
    default:
      // normalizeRotation lässt nur 0/90/180/270 durch.
      throw StateError('Unerreichbare Rotation: $rotation');
  }
}

/// Inverse von [storedRectToDisplayRect] für einen einzelnen Punkt:
/// Rechnet einen Punkt des *angezeigten* Seitenraums (z. B. eine
/// Tipp-Position auf der Vorschau) in den *gespeicherten* Seitenraum
/// zurück — damit Tipp-Treffer gegen die Extraktor-Bounds (gespei-
/// cherter Raum) geprüft werden können (Tap-a-Line, v1.4).
({double x, double y}) displayPointToStoredPoint({
  required double x,
  required double y,
  required double pageWidthPt,
  required double pageHeightPt,
  int rotationDegrees = 0,
}) {
  if (pageWidthPt <= 0 || pageHeightPt <= 0) {
    throw const UserMessageException('errPageSizeInvalid');
  }
  final rotation = normalizeRotation(rotationDegrees);
  switch (rotation) {
    case 0:
      return (x: x, y: y);
    case 90:
      // Anzeige (dx, dy) entstand aus gespeichert (l, t) mit
      // dx = H − t, dy = l  →  l = dy, t = H − dx.
      return (x: y, y: pageHeightPt - x);
    case 180:
      return (x: pageWidthPt - x, y: pageHeightPt - y);
    case 270:
      // dx = t, dy = W − l  →  l = W − dy, t = dx.
      return (x: pageWidthPt - y, y: x);
    default:
      throw StateError('Unerreichbare Rotation: $rotation');
  }
}

/// Rechnet ein Rechteck aus dem angezeigten Seitenraum (Punkte,
/// CropBox-relativ) in relative Koordinaten (0..1) der angezeigten
/// Seite um — für die Markierung auf der gerenderten Vorschau.
PdfPointRect extractedRectToRelative({
  required PdfPointRect displayRect,
  required double pageWidthPt,
  required double pageHeightPt,
  int rotationDegrees = 0,
}) {
  final shown = displayedPageSize(
    pageWidthPt: pageWidthPt,
    pageHeightPt: pageHeightPt,
    rotationDegrees: rotationDegrees,
  );
  if (shown.width <= 0 || shown.height <= 0) {
    throw const UserMessageException('errPageSizeInvalid');
  }
  return PdfPointRect(
    left: displayRect.left / shown.width,
    top: displayRect.top / shown.height,
    width: displayRect.width / shown.width,
    height: displayRect.height / shown.height,
  );
}

/// Liefert die Zeichen-Koordinaten zu einem Extraktor-Treffer.
///
/// Der Extraktor liefert seine Bounds bereits im gespeicherten
/// Seitenraum, in dem auch `PdfGraphics` zeichnet (siehe
/// Kopfkommentar dieses Abschnitts) — die Umrechnung ist deshalb für
/// jede Seitenrotation die Identität. [pageWidthPt]/[pageHeightPt]
/// und [rotationDegrees] bleiben Teil der Signatur, damit Aufrufer
/// die Seitenwerte wie bisher durchreichen; geprüft wird nur die
/// Rotation (ungültige Werte bleiben ein Fehler).
PdfPointRect extractedRectToDrawRect({
  required PdfPointRect displayRect,
  required double pageWidthPt,
  required double pageHeightPt,
  int rotationDegrees = 0,
}) {
  normalizeRotation(rotationDegrees);
  return displayRect;
}

/// Vergrößert ein Rechteck um [padding] Punkte je Seite und klemmt es
/// auf die Seitengröße des gespeicherten Raums (für die Abdeckung beim
/// visuellen Ersetzen: keine Lücken an den Worträndern, nichts
/// außerhalb der Seite).
PdfPointRect padAndClampRect(
  PdfPointRect rect, {
  required double pageWidthPt,
  required double pageHeightPt,
  double padding = 1,
}) {
  if (pageWidthPt <= 0 || pageHeightPt <= 0) {
    throw const UserMessageException('errPageSizeInvalid');
  }
  final left = (rect.left - padding).clamp(0.0, pageWidthPt);
  final top = (rect.top - padding).clamp(0.0, pageHeightPt);
  final right = (rect.left + rect.width + padding).clamp(left, pageWidthPt);
  final bottom = (rect.top + rect.height + padding).clamp(top, pageHeightPt);
  return PdfPointRect(
    left: left,
    top: top,
    width: right - left,
    height: bottom - top,
  );
}

// ---------------------------------------------------------------------------
// PDF Studio: „PDF erstellen" (Komposition).
// ---------------------------------------------------------------------------

/// Seitenformat einer neu erstellten Seite.
enum PdfComposeFormat { a4, letter }

/// Elementarten der Komposition. `signature` ist ein Bild-Element
/// mit eigener Semantik (transparente Signatur-PNG, ehrlicher
/// Hinweis in der UI: Bild, keine kryptografische Signatur).
enum PdfComposeElementKind { text, image, rectangle, line, signature }

/// Schrift-Kategorie der Komposition — die drei Standard-Schriften
/// der Engine. Mehr gibt es bewusst nicht: Die App bündelt keine
/// Schriften (assets/fonts/README.md), und eingebettete Original-
/// Schriften eines PDFs sind Subsets, die nicht wiederverwendbar
/// sind. Das Matching aus extrahierten Schriften läuft über
/// [composeFontFamilyForExtractedName].
enum PdfComposeFontFamily { helvetica, times, courier }

/// Kategorie-Matching eines extrahierten Schriftnamens (Subset-
/// Präfixe wie „BAAAAA+" werden ignoriert): Mono-Schriften →
/// [PdfComposeFontFamily.courier], Serif-Schriften →
/// [PdfComposeFontFamily.times], alles andere → Helvetica (Sans).
PdfComposeFontFamily composeFontFamilyForExtractedName(String fontName) {
  var name = fontName.toLowerCase();
  final plus = name.lastIndexOf('+');
  if (plus >= 0 && plus < name.length - 1) {
    name = name.substring(plus + 1);
  }
  if (name.contains('mono') || name.contains('courier')) {
    return PdfComposeFontFamily.courier;
  }
  if (name.contains('serif') ||
      name.contains('times') ||
      name.contains('roman') ||
      name.contains('georgia') ||
      name.contains('garamond') ||
      name.contains('book')) {
    return PdfComposeFontFamily.times;
  }
  return PdfComposeFontFamily.helvetica;
}

/// Anzeigename einer Schrift-Kategorie (UI + SPEC-Texte).
String composeFontFamilyLabel(PdfComposeFontFamily family) {
  return switch (family) {
    PdfComposeFontFamily.helvetica => 'Sans (Helvetica)',
    PdfComposeFontFamily.times => 'Serif (Times)',
    PdfComposeFontFamily.courier => 'Mono (Courier)',
  };
}

/// Ein Element einer Kompositions-Seite. [rect] liegt in PDF-Punkten
/// im Seitenraum (Ursprung oben links, unrotiert — neue Seiten haben
/// keine Rotation).
class PdfComposeElement {
  const PdfComposeElement({
    required this.kind,
    required this.rect,
    this.text = '',
    this.fontSize = 14,
    this.colorArgb = 0xFF000000,
    this.imageBytes,
    this.fontFamily = PdfComposeFontFamily.helvetica,
    this.bold = false,
    this.italic = false,
    this.hidden = false,
    this.locked = false,
  });

  final PdfComposeElementKind kind;
  final PdfPointRect rect;

  /// Nur für [PdfComposeElementKind.text].
  final String text;

  /// Nur für [PdfComposeElementKind.text]. Bewusst ohne Obergrenze
  /// (Nothing-limited-Regel): Geprüft wird nur > 0; ob der Text auf
  /// die Seite passt, ist eine Layout-Warnung der UI, kein hartes
  /// Verbot — der Export zeichnet auch übergroße Schrift wie
  /// eingegeben. (Die frühere 6..96-Kappe widersprach SPEC v1.4,
  /// die in den Editoren 200 pt erlaubt.)
  final double fontSize;

  /// Füll-/Text-/Linienfarbe als ARGB-Wert.
  final int colorArgb;

  /// Nur für [PdfComposeElementKind.image] und
  /// [PdfComposeElementKind.signature]: PNG-/JPEG-Bytes.
  final Uint8List? imageBytes;

  /// Nur für [PdfComposeElementKind.text]: Schrift-Kategorie.
  final PdfComposeFontFamily fontFamily;

  /// Nur für [PdfComposeElementKind.text].
  final bool bold;

  /// Nur für [PdfComposeElementKind.text].
  final bool italic;

  /// Ausgeblendete Elemente werden nicht exportiert (Editor-Zustand).
  final bool hidden;

  /// Gesperrte Elemente lassen sich im Editor nicht verschieben
  /// oder skalieren (Editor-Zustand, kein Export-Effekt).
  final bool locked;
}

/// Eine Seite der Komposition: Format, Ausrichtung, Elemente in
/// Zeichenreihenfolge (spätere Elemente liegen über früheren).
class PdfComposePageSpec {
  const PdfComposePageSpec({
    required this.format,
    this.landscape = false,
    this.elements = const [],
  });

  final PdfComposeFormat format;
  final bool landscape;
  final List<PdfComposeElement> elements;
}

/// Seitengröße eines Kompositions-Formats in PDF-Punkten (entspricht
/// `PdfPageSize.a4` = 595×842 und `PdfPageSize.letter` = 612×792 der
/// Engine); Querformat tauscht Breite und Höhe.
({double width, double height}) composePageSizePt(
  PdfComposeFormat format, {
  bool landscape = false,
}) {
  final base = switch (format) {
    PdfComposeFormat.a4 => (width: 595.0, height: 842.0),
    PdfComposeFormat.letter => (width: 612.0, height: 792.0),
  };
  return landscape
      ? (width: base.height, height: base.width)
      : base;
}

/// Klemmt ein Element-Rechteck auf die Seite (Komposition): Position
/// bleibt auf der Seite, Größe schrumpft höchstens auf den Rest.
PdfPointRect clampRectToPage(
  PdfPointRect rect, {
  required double pageWidthPt,
  required double pageHeightPt,
}) {
  return padAndClampRect(
    rect,
    pageWidthPt: pageWidthPt,
    pageHeightPt: pageHeightPt,
    padding: 0,
  );
}

/// Prüft eine Komposition vollständig, bevor die Engine sie schreibt:
/// mindestens eine Seite, je Element ein gültiges, nicht leeres
/// Rechteck auf der Seite, Text-Elemente mit Text und Schriftgröße
/// > 0 (keine Obergrenze — siehe [PdfComposeElement.fontSize]),
/// Bild-/Signatur-Elemente mit Bytes. Ausgeblendete Elemente werden
/// nicht exportiert und deshalb nicht inhaltlich geprüft.
void validateComposePages(List<PdfComposePageSpec> pages) {
  if (pages.isEmpty) {
    throw ArgumentError('Bitte mindestens eine Seite anlegen.');
  }
  for (var p = 0; p < pages.length; p++) {
    final page = pages[p];
    final size = composePageSizePt(page.format, landscape: page.landscape);
    for (final element in page.elements) {
      if (element.rect.width <= 0 || element.rect.height <= 0) {
        throw ArgumentError(
            'Ein Element auf Seite ${p + 1} hat keine gültige Größe.');
      }
      if (element.rect.left < 0 ||
          element.rect.top < 0 ||
          element.rect.left + element.rect.width > size.width + 0.001 ||
          element.rect.top + element.rect.height > size.height + 0.001) {
        throw ArgumentError(
            'Ein Element auf Seite ${p + 1} liegt außerhalb der Seite.');
      }
      if (element.hidden) continue;
      switch (element.kind) {
        case PdfComposeElementKind.text:
          if (element.text.trim().isEmpty) {
            throw ArgumentError(
                'Ein Text-Element auf Seite ${p + 1} ist leer.');
          }
          if (element.fontSize <= 0) {
            throw ArgumentError(
                'Die Schriftgröße muss größer als 0 sein.');
          }
        case PdfComposeElementKind.image:
        case PdfComposeElementKind.signature:
          if (element.imageBytes == null || element.imageBytes!.isEmpty) {
            throw ArgumentError(
                'Ein Bild-Element auf Seite ${p + 1} hat keine Daten.');
          }
        case PdfComposeElementKind.rectangle:
        case PdfComposeElementKind.line:
          break;
      }
    }
  }
}

/// Bricht [text] für einen Textblock der Breite [maxWidthPt] in
/// Zeilen um. Die Breitenmessung liefert der Aufrufer als [measure]
/// (im Export: `PdfFont.measureString` der Ziel-Schrift — dieser
/// Umbruch ist der verbindliche; die Bildschirm-Vorschau zeigt
/// dieselben Zeilen). Harte Zeilenumbrüche (\n) bleiben erhalten;
/// Wörter, die allein breiter als der Block sind, werden zeichen-
/// weise hart gebrochen, statt still überzulaufen. Mehrfache
/// Leerzeichen zwischen Wörtern kollabieren zu einem (Wortumbruch-
/// Semantik wie in Textverarbeitung üblich).
List<String> wrapComposeText({
  required String text,
  required double maxWidthPt,
  required double Function(String text) measure,
}) {
  if (maxWidthPt <= 0) {
    throw ArgumentError('Die Blockbreite muss größer als 0 sein.');
  }
  final lines = <String>[];
  for (final paragraph in text.split('\n')) {
    final words = paragraph.split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    var current = '';
    void flush() {
      lines.add(current);
      current = '';
    }

    for (final word in words) {
      final candidate = current.isEmpty ? word : '$current $word';
      if (measure(candidate) <= maxWidthPt) {
        current = candidate;
        continue;
      }
      if (current.isNotEmpty) flush();
      if (measure(word) <= maxWidthPt) {
        current = word;
        continue;
      }
      // Überlanges Wort zeichenweise brechen.
      var rest = word;
      while (rest.isNotEmpty && measure(rest) > maxWidthPt) {
        var cut = 0;
        for (var i = 1; i <= rest.length; i++) {
          if (measure(rest.substring(0, i)) <= maxWidthPt) {
            cut = i;
          } else {
            break;
          }
        }
        if (cut == 0) cut = 1; // mindestens ein Zeichen pro Zeile
        // Niemals ein Surrogat-Paar (z. B. Emoji) in der Mitte
        // trennen: Die Zeile behält das Paar ganz, auch wenn sie
        // dadurch minimal über die Zielbreite ragt.
        if (cut < rest.length &&
            rest.codeUnitAt(cut - 1) >= 0xD800 &&
            rest.codeUnitAt(cut - 1) <= 0xDBFF &&
            rest.codeUnitAt(cut) >= 0xDC00 &&
            rest.codeUnitAt(cut) <= 0xDFFF) {
          cut += 1;
        }
        lines.add(rest.substring(0, cut));
        rest = rest.substring(cut);
      }
      current = rest;
    }
    flush();
  }
  return lines;
}

/// Undo/Redo-Verlauf über unveränderlichen Zustands-Snapshots
/// (PDF-Editor): Jede abgeschlossene Geste/Aktion legt einen
/// Snapshot ab (nicht jeder Tastenschlag); Undo/Redo wandern in der
/// Liste. Der Verlauf ist bewusst unbegrenzt — Snapshots sind
/// kleine Wertobjekte der Elementlisten, eine Kappung würde
/// Nutzerarbeit stillschweigend unumkehrbar machen.
class EditorHistory<T> {
  EditorHistory(T initial) : _present = initial;

  final List<T> _past = [];
  final List<T> _future = [];
  T _present;

  T get present => _present;
  bool get canUndo => _past.isNotEmpty;
  bool get canRedo => _future.isNotEmpty;

  /// Legt [next] als neuen aktuellen Zustand ab (Redo-Zweig wird
  /// verworfen — Standard-Semantik aller Editoren).
  void push(T next) {
    _past.add(_present);
    _present = next;
    _future.clear();
  }

  /// Ersetzt den aktuellen Zustand ohne Verlaufseintrag (für
  /// Zwischenstände während einer laufenden Geste).
  void replacePresent(T next) {
    _present = next;
  }

  T? undo() {
    if (!canUndo) return null;
    _future.add(_present);
    _present = _past.removeLast();
    return _present;
  }

  T? redo() {
    if (!canRedo) return null;
    _past.add(_present);
    _present = _future.removeLast();
    return _present;
  }
}
