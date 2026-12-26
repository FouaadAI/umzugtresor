/// Eigener, seitenweiter Suchindex über dem Glyphen-Strom des
/// Text-Extraktors (PDF Studio v1.4, Spezifikation §10.7).
///
/// Warum nicht allein `PdfTextExtractor.findText`? Ein PDF speichert
/// positionierte Glyphen — keine Wörter, Zeilen oder Leerzeichen.
/// Phrasen-Suchen der Engine scheitern an fragmentierten Textläufen:
/// Die Überschrift „Hardware Notes" eines Skia/Chromium-PDF (CID-
/// Identity-H-Subset-Fonts, davor ein Type-3-Emoji-Run, Wortabstand
/// nur als Glyphen-Distanz) wurde von `findText` nicht gefunden,
/// obwohl jedes Wort einzeln extrahierbar war (Recherchebericht
/// 2026-12-26, Abschnitt 1.2/2.1). Hier wird die Verkettung deshalb
/// selbst gemacht und getestet: Glyphen → Seiten-String mit
/// lückenlosem Zeichen→Glyphen-Mapping, Normalisierung (Whitespace,
/// Ligaturen, weiche Trennstriche) mit mitgeführter Expansions-
/// Tabelle, Treffer-Spannen zurück auf Glyphen-Rechtecke gemappt
/// (Union pro visueller Zeile). `findText` bleibt im Service nur
/// Gegenprobe.
///
/// Koordinaten: Alle Bounds sind PDF-Punkte im *gespeicherten*
/// Seitenraum (wie vom Extraktor geliefert, siehe pdf_pro_planner).
/// Reines Dart, keine IO — vollständig unit-testbar.
library;

import 'pdf_pro_planner.dart';

/// Eine Glyphe des Extraktor-Stroms (kleinste Einheit mit Rechteck).
class PdfGlyphData {
  const PdfGlyphData({
    required this.text,
    required this.bounds,
    this.fontName = '',
    this.fontSize = 0,
    this.bold = false,
    this.italic = false,
  });

  /// Textbeitrag der Glyphe (darf mehrere Zeichen sein, z. B. wenn
  /// der Extraktor eine Ligatur bereits expandiert liefert; leer bei
  /// reinen Grafik-Runs wie Type-3-Symbolen — solche Glyphen tragen
  /// nichts zum durchsuchbaren Text bei und werden übersprungen).
  final String text;
  final PdfPointRect bounds;
  final String fontName;

  /// Schriftgröße in Punkten (0 = unbekannt).
  final double fontSize;
  final bool bold;
  final bool italic;
}

/// Ein Wort des Extraktor-Stroms.
class PdfWordData {
  const PdfWordData({
    required this.text,
    required this.bounds,
    this.glyphs = const [],
    this.fontName = '',
    this.fontSize = 0,
    this.bold = false,
    this.italic = false,
  });

  final String text;
  final PdfPointRect bounds;
  final List<PdfGlyphData> glyphs;
  final String fontName;
  final double fontSize;
  final bool bold;
  final bool italic;
}

/// Eine Zeile des Extraktor-Stroms (visuelle Zeile einer Seite).
class PdfLineData {
  const PdfLineData({
    required this.text,
    required this.bounds,
    this.words = const [],
    this.fontName = '',
    this.fontSize = 0,
    this.bold = false,
    this.italic = false,
  });

  final String text;
  final PdfPointRect bounds;
  final List<PdfWordData> words;
  final String fontName;
  final double fontSize;
  final bool bold;
  final bool italic;
}

/// Der extrahierte Text einer Seite (Zeilen in Extraktor-Reihenfolge).
class PdfPageTextData {
  const PdfPageTextData({required this.pageNumber, required this.lines});

  /// Seite, 1-basiert.
  final int pageNumber;
  final List<PdfLineData> lines;

  /// Ob die Seite überhaupt durchsuchbaren Text trägt. Seiten ohne
  /// Textlayer (Scans) liefern false — die UI benennt diesen Zustand
  /// ehrlich, statt still „kein Treffer" zu zeigen (§10.7).
  bool get hasTextLayer => lines.any(
        (line) => line.words.any(
          (word) => word.glyphs.any((g) => g.text.trim().isNotEmpty) ||
              word.text.trim().isNotEmpty,
        ),
      );
}

/// Ein Treffer der eigenen Suche.
class PdfSearchMatch {
  const PdfSearchMatch({
    required this.pageNumber,
    required this.text,
    required this.lineRects,
    required this.lineIndices,
    required this.fontSize,
    required this.fontName,
    required this.bold,
    required this.italic,
  });

  /// Seite, 1-basiert.
  final int pageNumber;

  /// Der gefundene Text im Original (vor Normalisierung).
  final String text;

  /// Ein Union-Rechteck je berührter visueller Zeile (gespeicherter
  /// Seitenraum) — kein Riesen-Rechteck über Zeilen hinweg.
  final List<PdfPointRect> lineRects;

  /// Indizes der berührten Zeilen in [PdfPageTextData.lines]
  /// (Extraktor-Reihenfolge); das erste Element ist die Zeile mit
  /// dem größten Trefferanteil (Primärzeile für Tap-a-Line).
  final List<int> lineIndices;

  /// Mediane Schriftgröße der Treffer-Glyphen (0 = unbekannt).
  final double fontSize;

  /// Häufigster Schriftname der Treffer-Glyphen ('' = unbekannt,
  /// Subset-Präfixe wie „BAAAAA+" sind enthalten wie geliefert).
  final String fontName;
  final bool bold;
  final bool italic;

  /// Union aller Zeilen-Rechtecke (für einfache Markierungen).
  PdfPointRect get bounds => unionPdfRects(lineRects);
}

/// Union einer Rechteck-Liste (wirft bei leerer Liste).
PdfPointRect unionPdfRects(List<PdfPointRect> rects) {
  if (rects.isEmpty) {
    throw ArgumentError('Mindestens ein Rechteck wird gebraucht.');
  }
  var left = rects.first.left;
  var top = rects.first.top;
  var right = rects.first.left + rects.first.width;
  var bottom = rects.first.top + rects.first.height;
  for (final rect in rects.skip(1)) {
    if (rect.left < left) left = rect.left;
    if (rect.top < top) top = rect.top;
    if (rect.left + rect.width > right) right = rect.left + rect.width;
    if (rect.top + rect.height > bottom) bottom = rect.top + rect.height;
  }
  return PdfPointRect(
    left: left,
    top: top,
    width: right - left,
    height: bottom - top,
  );
}

/// Ob zwischen zwei horizontal aufeinanderfolgenden Bounds eine
/// Wort-Lücke liegt: Abstand > 15 % der Schriftgröße des vorherigen
/// Elements (geklemmt auf 1–6 pt; ohne bekannte Größe zählt die
/// Bounds-Höhe, sonst 1,5 pt). Die Richtung ist symmetrisch
/// (LTR: nächstes Element rechts; RTL: links davon), Überlappungen
/// (Kerning) zählen nie als Lücke.
bool horizontalGapExceedsSpaceThreshold(
  PdfPointRect previous,
  double previousFontSize,
  PdfPointRect next,
) {
  final prevRight = previous.left + previous.width;
  final nextRight = next.left + next.width;
  final double gap;
  if (next.left >= previous.left) {
    gap = next.left - prevRight;
  } else {
    gap = previous.left - nextRight;
  }
  if (gap <= 0) return false;
  final referenceSize =
      previousFontSize > 0 ? previousFontSize : previous.height;
  final threshold =
      referenceSize > 0 ? (referenceSize * 0.15).clamp(1.0, 6.0) : 1.5;
  return gap > threshold;
}

/// Ligatur-Expansionen der Normalisierung (Unicode → ASCII-Folge).
const Map<int, String> _ligatureExpansions = {
  0xFB00: 'ff',
  0xFB01: 'fi',
  0xFB02: 'fl',
  0xFB03: 'ffi',
  0xFB04: 'ffl',
  0xFB05: 'st',
  0xFB06: 'st',
};

/// Zeichen, die für die Suche spurlos entfallen: weicher Trennstrich
/// (U+00AD), Zero-Width-Space/-Non-Joiner/-Joiner (U+200B–U+200D)
/// und BOM/Zero-Width-No-Break-Space (U+FEFF). Der Suchbegriff wird
/// identisch normalisiert, deshalb bleibt das Matching konsistent.
bool _isDroppedRune(int rune) =>
    rune == 0x00AD || rune == 0x200B || rune == 0x200C || rune == 0x200D || rune == 0xFEFF;

/// Alle Whitespace-Runen, die zu einem einfachen Leerzeichen
/// kollabieren (inkl. NBSP und schmaler/ideographischer Spaces).
bool _isWhitespaceRune(int rune) =>
    rune == 0x20 ||
    rune == 0x09 ||
    rune == 0x0A ||
    rune == 0x0D ||
    rune == 0xA0 ||
    rune == 0x1680 ||
    (rune >= 0x2000 && rune <= 0x200A) ||
    rune == 0x202F ||
    rune == 0x205F ||
    rune == 0x3000;

/// Längen-erhaltende Kleinschreibung eines Runes für die
/// case-insensitive Suche: Wandelt nur um, wenn das Ergebnis genau
/// ein Rune lang ist (sonst bliebe das Zeichen→Glyphen-Mapping nicht
/// 1:1 — bei Zeichen mit mehrteiliger Kleinschreibung bleibt das
/// Original; Nadel und Heuhaufen falten immer identisch).
int _foldRune(int rune) {
  if (rune < 128) {
    return (rune >= 0x41 && rune <= 0x5A) ? rune + 32 : rune;
  }
  final lowered = String.fromCharCode(rune).toLowerCase();
  final runes = lowered.runes.toList();
  return runes.length == 1 ? runes.single : rune;
}

/// Normalisiert einen Suchbegriff exakt wie den Index (Abschnitt
/// „Normalisierung" in [PdfPageSearchIndex]) und schneidet
/// Rand-Leerzeichen ab. Das Ergebnis ist der String, der im
/// normalisierten Seiten-String gesucht wird.
String normalizePdfSearchText(String input, {bool caseSensitive = true}) {
  final out = <int>[];
  var lastWasSpace = true; // führende Spaces gleich unterdrücken
  for (final rune in input.runes) {
    if (_isDroppedRune(rune)) continue;
    if (_isWhitespaceRune(rune)) {
      if (!lastWasSpace) {
        out.add(0x20);
        lastWasSpace = true;
      }
      continue;
    }
    final expansion = _ligatureExpansions[rune];
    if (expansion != null) {
      for (final e in expansion.runes) {
        out.add(caseSensitive ? e : _foldRune(e));
      }
    } else {
      out.add(caseSensitive ? rune : _foldRune(rune));
    }
    lastWasSpace = false;
  }
  if (out.isNotEmpty && out.last == 0x20) out.removeLast();
  return String.fromCharCodes(out);
}

/// Eine Glyphe im aufgebauten Index: stabile ID (Extraktor-
/// Reihenfolge), Quell-Zeile und ihr Roh-Runen-Bereich.
class _IndexedGlyph {
  const _IndexedGlyph({
    required this.id,
    required this.lineIndex,
    required this.data,
    required this.rawStart,
    required this.rawEnd,
  });

  final int id;
  final int lineIndex;
  final PdfGlyphData data;
  final int rawStart;
  final int rawEnd;
}

/// Suchindex einer Seite. Zwei Verkettungs-Varianten teilen sich
/// dieselben Glyphen-IDs: die Extraktor-Reihenfolge (primär) und
/// eine geometrisch sortierte (Zeilen nach oben→links, Wörter nach
/// links) für Layouts, deren Stream-Reihenfolge nicht der
/// Lesereihenfolge entspricht. Treffer werden über ihre Glyphen-
/// Mengen dedupliziert.
class PdfPageSearchIndex {
  PdfPageSearchIndex._(this.page, this._glyphs, this._variants);

  final PdfPageTextData page;
  final List<_IndexedGlyph> _glyphs;
  final List<_IndexVariant> _variants;

  /// Baut den Index aus den extrahierten Seiten-Daten.
  factory PdfPageSearchIndex.build(PdfPageTextData page) {
    // Glyphen in Extraktor-Reihenfolge einsammeln und den Roh-String
    // aufbauen (Wortgrenze = Space, Zeilengrenze = Newline). Glyphen
    // ohne Textbeitrag (Type-3-Grafik-Runs) werden übersprungen —
    // sie dürfen die Zeile nicht „vergiften" (Recherche §2.3).
    final glyphs = <_IndexedGlyph>[];
    final rawRunes = <int>[];
    final rawGlyphOfRune = <int>[]; // Roh-Rune → Glyphen-ID oder -1
    void appendBoundary(int rune) {
      rawRunes.add(rune);
      rawGlyphOfRune.add(glyphs.isEmpty ? -1 : glyphs.length - 1);
    }

    for (var li = 0; li < page.lines.length; li++) {
      final line = page.lines[li];
      if (li > 0) appendBoundary(0x0A);
      final words = line.words;
      // Wortgrenze: Ein Space wird nur eingefügt, wenn zwischen den
      // Wort-Bounds eine echte Lücke klafft (> 15 % der Schriftgröße
      // des vorherigen Worts, mindestens 1 pt). Extraktoren zerteilen
      // Wörter an TJ-Fragmentgrenzen gelegentlich in zwei „Wörter"
      // ohne Abstand — die gehören ohne Space verkettet, sonst wäre
      // das Wort selbst unauffindbar. Umgekehrt ist der Wortabstand
      // in echten PDFs (z. B. 6,7 pt bei 25 pt Schrift im Skia-
      // Fixture) deutlich größer als diese Schwelle.
      PdfWordData? previousWord;
      for (var wi = 0; wi < words.length; wi++) {
        final word = words[wi];
        if (previousWord != null &&
            horizontalGapExceedsSpaceThreshold(
              previousWord.bounds,
              previousWord.fontSize,
              word.bounds,
            )) {
          appendBoundary(0x20);
        }
        previousWord = word;
        // Fallback: Liefert der Extraktor für ein Wort keine
        // Glyphen, zählt das Wort als eine Pseudo-Glyphe mit seinen
        // eigenen Bounds/Metadaten — der Text bleibt durchsuchbar.
        final wordGlyphs = word.glyphs.isNotEmpty
            ? word.glyphs
            : (word.text.isNotEmpty
                ? [
                    PdfGlyphData(
                      text: word.text,
                      bounds: word.bounds,
                      fontName: word.fontName,
                      fontSize: word.fontSize,
                      bold: word.bold,
                      italic: word.italic,
                    ),
                  ]
                : const <PdfGlyphData>[]);
        for (final glyph in wordGlyphs) {
          if (glyph.text.isEmpty) continue;
          final start = rawRunes.length;
          for (final rune in glyph.text.runes) {
            rawRunes.add(rune);
            rawGlyphOfRune.add(glyphs.length);
          }
          glyphs.add(_IndexedGlyph(
            id: glyphs.length,
            lineIndex: li,
            data: glyph,
            rawStart: start,
            rawEnd: rawRunes.length,
          ));
        }
      }
    }
    _IndexVariant buildVariant(List<int> glyphOrder) {
      // In der gegebenen Reihenfolge den normalisierten String neu
      // aufbauen: Zwischen zwei Glyphen derselben Zeile mit
      // Wortabstand bzw. Zeilenwechsel steht im Roh-String ein
      // Boundary-Zeichen; die Variante übernimmt die Roh-Folge der
      // angegebenen Glyphen und setzt Boundaries dort, wo die
      // Glyphen nicht direkt aneinandergrenzen.
      final normRunes = <int>[];
      final normToGlyph = <int>[];
      var pendingSpaceGlyph = -1;
      var hasPendingSpace = false;
      void flushSpace() {
        if (hasPendingSpace && normRunes.isNotEmpty) {
          normRunes.add(0x20);
          normToGlyph.add(pendingSpaceGlyph);
        }
        hasPendingSpace = false;
      }

      // Die Boundary-Prüfung vergleicht immer mit der vorherigen
      // Glyphe der Varianten-Folge — nicht mit der letzten
      // *emittierten*: Eine Glyphe ohne Textbeitrag (z. B. weicher
      // Trennstrich) darf keine Wort-Lücke vortäuschen, nur weil die
      // nächste Glyphe geometrisch hinter ihr liegt.
      var lastGlyphId = -1;
      for (final glyphId in glyphOrder) {
        final glyph = glyphs[glyphId];
        // Boundary vor dieser Glyphe bei Zeilenwechsel oder echter
        // Wort-Lücke (geometrische Regel wie im Roh-Aufbau — so
        // funktioniert sie auch in der umsortierten Variante, deren
        // Reihenfolge von der Roh-Folge abweicht).
        if (lastGlyphId >= 0) {
          final prev = glyphs[lastGlyphId];
          if (glyph.lineIndex != prev.lineIndex ||
              horizontalGapExceedsSpaceThreshold(
                prev.data.bounds,
                prev.data.fontSize,
                glyph.data.bounds,
              )) {
            hasPendingSpace = true;
            pendingSpaceGlyph = lastGlyphId;
          }
        }
        for (var r = glyph.rawStart; r < glyph.rawEnd; r++) {
          final rune = rawRunes[r];
          if (_isDroppedRune(rune)) continue;
          if (_isWhitespaceRune(rune)) {
            if (normRunes.isNotEmpty) {
              hasPendingSpace = true;
              pendingSpaceGlyph = glyphId;
            }
            continue;
          }
          flushSpace();
          final expansion = _ligatureExpansions[rune];
          if (expansion != null) {
            for (final e in expansion.runes) {
              normRunes.add(e);
              normToGlyph.add(glyphId);
            }
          } else {
            normRunes.add(rune);
            normToGlyph.add(glyphId);
          }
        }
        lastGlyphId = glyphId;
      }
      return _IndexVariant(
        text: String.fromCharCodes(normRunes),
        foldedText: String.fromCharCodes(normRunes.map(_foldRune)),
        normToGlyph: normToGlyph,
      );
    }

    final extractorOrder = [for (final g in glyphs) g.id];
    // Geometrische Variante: Zeilen nach (top, left), Wörter darin
    // nach left; Glyphen-Reihenfolge innerhalb des Worts bleibt.
    // Die Builder-Schleife oben hat die Glyphen wortweise in
    // Extraktor-Reihenfolge angehängt — die IDs je Wort sind daher
    // zusammenhängende Blöcke, die hier nur umsortiert werden.
    final geometricOrder = <int>[];
    final lineOrder = [
      for (var i = 0; i < page.lines.length; i++) i,
    ]..sort((a, b) {
        final la = page.lines[a].bounds;
        final lb = page.lines[b].bounds;
        final byTop = la.top.compareTo(lb.top);
        return byTop != 0 ? byTop : la.left.compareTo(lb.left);
      });
    for (final li in lineOrder) {
      final wordOrder = [
        for (var wi = 0; wi < page.lines[li].words.length; wi++) wi,
      ]..sort((a, b) => page.lines[li].words[a].bounds.left
          .compareTo(page.lines[li].words[b].bounds.left));
      final lineIds = [
        for (final g in glyphs)
          if (g.lineIndex == li) g.id,
      ];
      final blocks = <int, List<int>>{};
      var cursor = 0;
      for (var wi = 0; wi < page.lines[li].words.length; wi++) {
        final word = page.lines[li].words[wi];
        final glyphCount = word.glyphs.isNotEmpty
            ? word.glyphs.where((g) => g.text.isNotEmpty).length
            : (word.text.isNotEmpty ? 1 : 0);
        blocks[wi] = lineIds.sublist(cursor, cursor + glyphCount);
        cursor += glyphCount;
      }
      for (final wi in wordOrder) {
        geometricOrder.addAll(blocks[wi]!);
      }
    }
    assert(geometricOrder.length == extractorOrder.length);

    return PdfPageSearchIndex._(
      page,
      glyphs,
      [
        buildVariant(extractorOrder),
        if (!_sameOrder(extractorOrder, geometricOrder))
          buildVariant(geometricOrder),
      ],
    );
  }

  static bool _sameOrder(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Ob die Seite durchsuchbaren Text trägt.
  bool get hasTextLayer => page.hasTextLayer;

  /// Sucht [query] (wird identisch normalisiert) und liefert alle
  /// Treffer — nicht überlappend, in Lesereihenfolge der primären
  /// Variante, danach zusätzliche Treffer der geometrischen.
  List<PdfSearchMatch> search(String query, {bool caseSensitive = true}) {
    final needle = normalizePdfSearchText(query, caseSensitive: caseSensitive);
    if (needle.isEmpty) {
      throw ArgumentError('Bitte einen Suchtext eingeben.');
    }
    final seen = <String>{};
    final matches = <PdfSearchMatch>[];
    for (final variant in _variants) {
      final haystack = caseSensitive ? variant.text : variant.foldedText;
      var from = 0;
      while (true) {
        final at = haystack.indexOf(needle, from);
        if (at < 0) break;
        final end = at + needle.length;
        final glyphIds = <int>{
          for (var i = at; i < end; i++) variant.normToGlyph[i],
        }..remove(-1);
        if (glyphIds.isNotEmpty) {
          final key = (glyphIds.toList()..sort()).join(',');
          if (seen.add(key)) {
            matches.add(_matchFromGlyphs(glyphIds));
          }
        }
        from = at + needle.length;
      }
    }
    matches.sort((a, b) {
      final byTop = a.bounds.top.compareTo(b.bounds.top);
      return byTop != 0 ? byTop : a.bounds.left.compareTo(b.bounds.left);
    });
    return matches;
  }

  PdfSearchMatch _matchFromGlyphs(Set<int> glyphIds) {
    final covered = [
      for (final id in glyphIds) _glyphs[id],
    ]..sort((a, b) => a.id.compareTo(b.id));
    // Originaltext aus dem Roh-String der ersten bis letzten Glyphe.
    final rawStart = covered.first.rawStart;
    final rawEnd = covered.last.rawEnd;
    final rawText = _rawSubstring(rawStart, rawEnd);
    // Union-Rechteck je Zeile + Primärzeile (größte Trefferbreite).
    final byLine = <int, List<PdfPointRect>>{};
    for (final glyph in covered) {
      byLine.putIfAbsent(glyph.lineIndex, () => []).add(glyph.data.bounds);
    }
    final lineIndices = byLine.keys.toList();
    final lineRects = [
      for (final li in lineIndices) unionPdfRects(byLine[li]!),
    ];
    var primary = 0;
    for (var i = 1; i < lineRects.length; i++) {
      if (lineRects[i].width > lineRects[primary].width) primary = i;
    }
    if (primary != 0) {
      final li = lineIndices.removeAt(primary);
      final rect = lineRects.removeAt(primary);
      lineIndices.insert(0, li);
      lineRects.insert(0, rect);
    }
    final sizes = [
      for (final g in covered)
        if (g.data.fontSize > 0) g.data.fontSize,
    ]..sort();
    final medianSize = sizes.isEmpty
        ? 0.0
        : (sizes.length.isOdd
            ? sizes[sizes.length ~/ 2]
            : (sizes[sizes.length ~/ 2 - 1] + sizes[sizes.length ~/ 2]) / 2);
    final nameCounts = <String, int>{};
    for (final g in covered) {
      if (g.data.fontName.isNotEmpty) {
        nameCounts[g.data.fontName] = (nameCounts[g.data.fontName] ?? 0) + 1;
      }
    }
    var fontName = '';
    var bestCount = 0;
    nameCounts.forEach((name, count) {
      if (count > bestCount) {
        bestCount = count;
        fontName = name;
      }
    });
    final boldCount = covered.where((g) => g.data.bold).length;
    final italicCount = covered.where((g) => g.data.italic).length;
    return PdfSearchMatch(
      pageNumber: page.pageNumber,
      text: rawText,
      lineRects: lineRects,
      lineIndices: lineIndices,
      fontSize: medianSize,
      fontName: fontName,
      bold: boldCount * 2 > covered.length,
      italic: italicCount * 2 > covered.length,
    );
  }

  String _rawSubstring(int start, int end) {
    // Der Roh-String wird aus den Glyphen rekonstruiert (Boundary-
    // Zeichen wie im Aufbau: Space zwischen Wörtern, Newline
    // zwischen Zeilen). Für die Anzeige des Treffertexts genügt die
    // Verkettung der Glyphen-Texte mit Space an den Wortgrenzen.
    final buffer = StringBuffer();
    _IndexedGlyph? prev;
    for (final glyph in _glyphs) {
      if (glyph.rawStart >= end) break;
      if (glyph.rawEnd <= start) {
        prev = glyph;
        continue;
      }
      if (prev != null && glyph.rawStart > prev.rawEnd) {
        buffer.write(glyph.lineIndex != prev.lineIndex ? '\n' : ' ');
      }
      buffer.write(glyph.data.text);
      prev = glyph;
    }
    return buffer.toString();
  }
}

class _IndexVariant {
  const _IndexVariant({
    required this.text,
    required this.foldedText,
    required this.normToGlyph,
  });

  /// Normalisierter Seiten-String dieser Variante.
  final String text;

  /// Derselbe String, längen-erhaltend kleingeschrieben.
  final String foldedText;

  /// Normalisierte Rune → Glyphen-ID (eingefügte Spaces zeigen auf
  /// die vorherige Glyphe — für die Bounds-Union ohne Wirkung, weil
  /// das Leerzeichen geometrisch zwischen den Nachbarn liegt).
  final List<int> normToGlyph;
}

/// Findet die Zeile, die ein Tippen an Punkt ([x], [y]) (Punkte,
/// gespeicherter Seitenraum) meint: erst exakte Enthalten-Prüfung
/// (Bounds um [tolerancePt] aufgeweitet), sonst die Zeile mit dem
/// kleinsten Abstand, wenn er höchstens [maxDistancePt] beträgt
/// (Finger-Taps sind ungenau; das ist eine UX-Toleranz, keine
/// Inhaltsgrenze). Liefert null, wenn keine Zeile in Reichweite ist.
PdfLineData? pdfLineAtPoint(
  List<PdfLineData> lines,
  double x,
  double y, {
  double tolerancePt = 4,
  double maxDistancePt = 18,
}) {
  PdfLineData? best;
  var bestDistance = double.infinity;
  for (final line in lines) {
    final b = line.bounds;
    final dx = x < b.left - tolerancePt
        ? b.left - tolerancePt - x
        : (x > b.left + b.width + tolerancePt
            ? x - (b.left + b.width + tolerancePt)
            : 0.0);
    final dy = y < b.top - tolerancePt
        ? b.top - tolerancePt - y
        : (y > b.top + b.height + tolerancePt
            ? y - (b.top + b.height + tolerancePt)
            : 0.0);
    final distance = dx + dy;
    if (distance < bestDistance) {
      bestDistance = distance;
      best = line;
    }
  }
  if (best == null || bestDistance > maxDistancePt) return null;
  return best;
}
