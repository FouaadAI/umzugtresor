/// Ergebnis-Modell für die spätere OCR (Schnittstellen-Vorbereitung
/// in Paket 4 — vorbereitet, nicht gebaut).
///
/// Reines Dart, hOCR-artig: Ein Ergebnis besteht aus Seiten, Seiten
/// aus Wörtern, jedes Wort mit Bounding-Box (Pixel-Koordinaten im
/// Eingabebild, Ursprung links oben) und Konfidenz (0.0–1.0). Dazu der
/// zusammengesetzte Volltext je Ergebnis. Das Modell trifft keine
/// Aussage darüber, welche Engine den Text erkannt hat — die spätere
/// Implementierung (Tesseract) füllt es, Tests und spätere Verbraucher
/// (Volltextsuche, Übernahme in Tresor-Dokumente) arbeiten nur hiermit.
library;

import 'dart:convert';

/// Achsenparalleles Rechteck in Pixel-Koordinaten eines Eingabebilds
/// (Ursprung links oben, x nach rechts, y nach unten — wie hOCR
/// `bbox`).
class OcrBoundingBox {
  const OcrBoundingBox({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  final double x;
  final double y;
  final double width;
  final double height;

  double get right => x + width;
  double get bottom => y + height;

  Map<String, dynamic> toJson() => {
    'x': x,
    'y': y,
    'width': width,
    'height': height,
  };

  factory OcrBoundingBox.fromJson(Map<String, dynamic> json) {
    double number(String key) {
      final value = json[key];
      if (value is num) return value.toDouble();
      throw FormatException('Box-Feld "$key" fehlt oder ist keine Zahl.');
    }

    return OcrBoundingBox(
      x: number('x'),
      y: number('y'),
      width: number('width'),
      height: number('height'),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is OcrBoundingBox &&
      other.x == x &&
      other.y == y &&
      other.width == width &&
      other.height == height;

  @override
  int get hashCode => Object.hash(x, y, width, height);

  @override
  String toString() => 'OcrBoundingBox($x, $y, $width, $height)';
}

/// Ein erkanntes Wort mit Position und Konfidenz.
class OcrWord {
  OcrWord({required this.text, required this.box, required this.confidence}) {
    if (confidence < 0.0 || confidence > 1.0) {
      throw ArgumentError('Konfidenz muss zwischen 0.0 und 1.0 liegen.');
    }
  }

  /// Das erkannte Wort (ein Token, ohne umgebende Leerzeichen).
  final String text;

  /// Position im Eingabebild der zugehörigen Seite.
  final OcrBoundingBox box;

  /// Erkennungs-Konfidenz, 0.0 (unsicher) bis 1.0 (sicher).
  final double confidence;

  Map<String, dynamic> toJson() => {
    'text': text,
    'box': box.toJson(),
    'confidence': confidence,
  };

  factory OcrWord.fromJson(Map<String, dynamic> json) {
    final text = json['text'];
    final box = json['box'];
    final confidence = json['confidence'];
    if (text is! String || box is! Map || confidence is! num) {
      throw const FormatException('OcrWord unvollständig.');
    }
    return OcrWord(
      text: text,
      box: OcrBoundingBox.fromJson(Map<String, dynamic>.from(box)),
      confidence: confidence.toDouble(),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is OcrWord &&
      other.text == text &&
      other.box == box &&
      other.confidence == confidence;

  @override
  int get hashCode => Object.hash(text, box, confidence);

  @override
  String toString() => 'OcrWord("$text", $confidence)';
}

/// Eine erkannte Seite: Bildmaße plus ihre Wörter in Lesereihenfolge,
/// wie die Engine sie liefert.
class OcrPage {
  OcrPage({
    required this.pageIndex,
    required this.imageWidth,
    required this.imageHeight,
    required List<OcrWord> words,
  }) : words = List.unmodifiable(words);

  /// 0-basierte Seitennummer innerhalb des Eingabe-Dokuments
  /// (bei einem Einzelbild immer 0).
  final int pageIndex;

  /// Breite des Eingabebilds dieser Seite in Pixeln.
  final double imageWidth;

  /// Höhe des Eingabebilds dieser Seite in Pixeln.
  final double imageHeight;

  /// Wörter dieser Seite in Lesereihenfolge, unveränderlich.
  final List<OcrWord> words;

  /// Fließtext der Seite aus den Wörtern (Leerzeichen-getrennt).
  String get plainText => words.map((word) => word.text).join(' ');

  /// Mittlere Wort-Konfidenz der Seite (0.0 bei leerer Seite).
  double get meanConfidence {
    if (words.isEmpty) return 0.0;
    final sum = words.fold<double>(0, (acc, word) => acc + word.confidence);
    return sum / words.length;
  }

  Map<String, dynamic> toJson() => {
    'pageIndex': pageIndex,
    'imageWidth': imageWidth,
    'imageHeight': imageHeight,
    'words': [for (final word in words) word.toJson()],
  };

  factory OcrPage.fromJson(Map<String, dynamic> json) {
    final pageIndex = json['pageIndex'];
    final imageWidth = json['imageWidth'];
    final imageHeight = json['imageHeight'];
    final words = json['words'];
    if (pageIndex is! num ||
        imageWidth is! num ||
        imageHeight is! num ||
        words is! List) {
      throw const FormatException('OcrPage unvollständig.');
    }
    return OcrPage(
      pageIndex: pageIndex.toInt(),
      imageWidth: imageWidth.toDouble(),
      imageHeight: imageHeight.toDouble(),
      words: [
        for (final word in words)
          OcrWord.fromJson(Map<String, dynamic>.from(word as Map)),
      ],
    );
  }

  @override
  bool operator ==(Object other) =>
      other is OcrPage &&
      other.pageIndex == pageIndex &&
      other.imageWidth == imageWidth &&
      other.imageHeight == imageHeight &&
      _listEquals(other.words, words);

  @override
  int get hashCode =>
      Object.hash(pageIndex, imageWidth, imageHeight, Object.hashAll(words));

  @override
  String toString() => 'OcrPage($pageIndex, ${words.length} Wörter)';
}

/// Das vollständige OCR-Ergebnis eines Erkennungs-Laufs.
class OcrResult {
  OcrResult({
    required this.fullText,
    required List<String> languages,
    required List<OcrPage> pages,
    this.engineName = '',
    this.engineVersion = '',
  }) : languages = List.unmodifiable(languages),
       pages = List.unmodifiable(pages);

  /// Zusammengesetzter Volltext aller Seiten (Seiten durch
  /// Zeilenumbruch getrennt), wie ihn die Engine bzw. der Aufrufer
  /// für Suche und Übernahme nutzt.
  final String fullText;

  /// Erkennungssprachen als Sprachcodes (z. B. `deu`, `eng`, `ara` —
  /// die Codes der späteren Engine; die Abbildung auf App-Sprachen
  /// trifft die Implementierung).
  final List<String> languages;

  /// Erkannte Seiten in Dokumentreihenfolge, unveränderlich.
  final List<OcrPage> pages;

  /// Name der erzeugenden Engine (leer, solange keine Engine lief).
  final String engineName;

  /// Version der erzeugenden Engine (leer, solange keine lief).
  final String engineVersion;

  /// Alle Wörter aller Seiten, in Reihenfolge.
  List<OcrWord> get allWords => [for (final page in pages) ...page.words];

  /// Mittlere Konfidenz über alle Wörter (0.0 ohne Wörter).
  double get meanConfidence {
    final words = allWords;
    if (words.isEmpty) return 0.0;
    final sum = words.fold<double>(0, (acc, word) => acc + word.confidence);
    return sum / words.length;
  }

  Map<String, dynamic> toJson() => {
    'fullText': fullText,
    'languages': languages,
    'pages': [for (final page in pages) page.toJson()],
    if (engineName.isNotEmpty) 'engineName': engineName,
    if (engineVersion.isNotEmpty) 'engineVersion': engineVersion,
  };

  String encode() => jsonEncode(toJson());

  factory OcrResult.fromJson(Map<String, dynamic> json) {
    final fullText = json['fullText'];
    final languages = json['languages'];
    final pages = json['pages'];
    if (fullText is! String || languages is! List || pages is! List) {
      throw const FormatException('OcrResult unvollständig.');
    }
    final engineName = json['engineName'];
    final engineVersion = json['engineVersion'];
    return OcrResult(
      fullText: fullText,
      languages: [for (final language in languages) language as String],
      pages: [
        for (final page in pages)
          OcrPage.fromJson(Map<String, dynamic>.from(page as Map)),
      ],
      engineName: engineName is String ? engineName : '',
      engineVersion: engineVersion is String ? engineVersion : '',
    );
  }

  factory OcrResult.decode(String source) =>
      OcrResult.fromJson(jsonDecode(source) as Map<String, dynamic>);

  @override
  bool operator ==(Object other) =>
      other is OcrResult &&
      other.fullText == fullText &&
      _listEquals(other.languages, languages) &&
      _listEquals(other.pages, pages) &&
      other.engineName == engineName &&
      other.engineVersion == engineVersion;

  @override
  int get hashCode => Object.hash(
    fullText,
    Object.hashAll(languages),
    Object.hashAll(pages),
    engineName,
    engineVersion,
  );

  @override
  String toString() =>
      'OcrResult(${pages.length} Seiten, ${allWords.length} Wörter)';
}

bool _listEquals<T>(List<T> a, List<T> b) {
  if (identical(a, b)) return true;
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
