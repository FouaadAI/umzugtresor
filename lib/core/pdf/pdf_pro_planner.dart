/// Reine Planungslogik für PDF Pro (Spezifikation §10.7): rechnet
/// relative Platzierungen (0..1, wie auf der gerenderten Vorschau) in
/// PDF-Punkte um — unter Berücksichtigung der Seitengröße und der
/// Seitenrotation — und plant Seitenoperationen (Löschen, Umsortieren,
/// Teilen). Kein Flutter, keine IO: vollständig unit-testbar.
library;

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
    throw ArgumentError('Das Seitenverhältnis des Bildes ist ungültig.');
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
