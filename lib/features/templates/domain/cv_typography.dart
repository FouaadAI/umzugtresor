/// Nutzer-Typografie für den CV-Builder (Spezifikation §10.10/§10.13):
/// pro Entwurf im `data_json` unter dem Schlüssel `typografie`
/// gespeichert, damit Anpassungen beim erneuten Öffnen erhalten
/// bleiben. Reines Dart ohne Flutter-/PDF-Imports; die Auflösung auf
/// konkrete Schriftdateien macht der PDF-Builder über den zentralen
/// Font-Service (`lib/core/pdf/pdf_fonts.dart`).
library;

import 'template_definitions.dart';

/// Wählbare Schriftfamilien im CV-Builder.
enum CvFontFamily {
  notoSans('Noto Sans'),
  serif('Serif (DejaVu)');

  const CvFontFamily(this.label);
  final String label;
}

/// Echte Schriftgewichte (Datei-basiert, nicht synthetisch fett).
enum CvFontWeight {
  thin('Dünn'),
  light('Leicht'),
  regular('Normal'),
  medium('Mittel'),
  bold('Fett');

  const CvFontWeight(this.label);
  final String label;
}

/// Ausrichtung des Kopfbereichs, wo das Design sie zulässt.
enum CvHeaderAlign {
  left('Links'),
  center('Zentriert');

  const CvHeaderAlign(this.label);
  final String label;
}

/// Typografie-Einstellungen eines CV-Entwurfs.
///
/// Die Voreinstellungen kommen aus dem Design ([CvTypography.defaultsFor]);
/// ein Designwechsel setzt die Einstellungen auf die Werte des neuen
/// Designs zurück. Skalen sind Faktoren auf die im Design hinterlegten
/// Punktgrößen. Der Builder akzeptiert jeden positiven Wert; die
/// UI-Regler begrenzen auf den Bereich, in dem die Layouts sauber
/// bleiben (siehe SPEC §10.13), und warnen bei großen Werten ehrlich
/// vor Überlauf/Mehrseiten-Effekten statt still abzuschneiden.
class CvTypography {
  const CvTypography({
    this.fontScale = 1.0,
    this.headingScale = 1.0,
    this.bodyScale = 1.0,
    this.headingWeight = CvFontWeight.bold,
    this.bodyWeight = CvFontWeight.regular,
    this.family = CvFontFamily.notoSans,
    this.accentHex,
    this.textHex,
    this.lineSpacing = 1.0,
    this.headingLetterSpacing = 0.0,
    this.headerAlign = CvHeaderAlign.left,
  });

  /// Globaler Größenfaktor (wirkt auf alles).
  final double fontScale;

  /// Zusätzlicher Faktor nur für Überschriften/Name.
  final double headingScale;

  /// Zusätzlicher Faktor nur für Fließtext.
  final double bodyScale;

  final CvFontWeight headingWeight;
  final CvFontWeight bodyWeight;
  final CvFontFamily family;

  /// Akzent-/Kopfband-Farbe als Hex ohne `#`; null = Design-Vorgabe.
  final String? accentHex;

  /// Textfarbe als Hex ohne `#`; null = Standard (fast Schwarz).
  final String? textHex;

  /// Zeilenabstand als Faktor (1.0 = einfacher Zeilenabstand der
  /// jeweiligen Schriftgröße).
  final double lineSpacing;

  /// Buchstaben-Laufweite der Überschriften in Punkt (Kapitälchen-
  /// Näherung: Großschreibung + Laufweite, siehe §10.13).
  final double headingLetterSpacing;

  final CvHeaderAlign headerAlign;

  /// Kuratierte Akzent-Palette der Typografie-Auswahl (Hex ohne `#`).
  static const List<String> accentPalette = [
    '37474F', // Blaugrau dunkel (Kopfband-Referenz)
    '1B5E7B', // Tiefblau
    '00838F', // Petrol
    '283593', // Indigo
    '00695C', // Tanne
    '5D4037', // Braun
    '6A1B9A', // Violett
    'B26A00', // Bernstein
    '8D6E00', // Gold
    '455A64', // Blaugrau
    '212121', // Fast Schwarz
    'C62828', // Rot dunkel
  ];

  /// Kuratierte Textfarben (Hex ohne `#`).
  static const List<String> textPalette = [
    '212121',
    '000000',
    '424242',
    '37474F',
    '5D4037',
  ];

  /// Voreinstellungen eines Designs: Akzent = Designfarbe, Serif-Design
  /// startet mit der Serif-Familie, gesperrte Designs mit Laufweite.
  factory CvTypography.defaultsFor(TemplateDesign design) {
    return CvTypography(
      family: design.id == 'cv_serif'
          ? CvFontFamily.serif
          : CvFontFamily.notoSans,
      headingLetterSpacing: switch (design.id) {
        'cv_zweispaltig_dunkel' => 1.0,
        'cv_serif' => 0.8,
        'cv_zentriert' => 1.2,
        _ => 0.0,
      },
      headerAlign: design.id == 'cv_zentriert'
          ? CvHeaderAlign.center
          : CvHeaderAlign.left,
    );
  }

  /// Aus dem gespeicherten JSON lesen; fehlende/ungültige Werte fallen
  /// auf die Design-Voreinstellungen zurück.
  factory CvTypography.fromJson(Object? raw, {required TemplateDesign design}) {
    final defaults = CvTypography.defaultsFor(design);
    if (raw is! Map) return defaults;
    final map = raw.map((k, v) => MapEntry(k.toString(), v));
    double dbl(String key, double fallback) {
      final v = map[key];
      if (v is num && v > 0) return v.toDouble();
      return fallback;
    }

    T enumByName<T extends Enum>(String key, List<T> values, T fallback) {
      final v = map[key];
      for (final e in values) {
        if (e.name == v) return e;
      }
      return fallback;
    }

    String? hex(String key) {
      final v = map[key];
      if (v is String && RegExp(r'^[0-9A-Fa-f]{6}$').hasMatch(v)) {
        return v.toUpperCase();
      }
      return null;
    }

    return CvTypography(
      fontScale: dbl('fontScale', defaults.fontScale),
      headingScale: dbl('headingScale', defaults.headingScale),
      bodyScale: dbl('bodyScale', defaults.bodyScale),
      headingWeight:
          enumByName('headingWeight', CvFontWeight.values, defaults.headingWeight),
      bodyWeight:
          enumByName('bodyWeight', CvFontWeight.values, defaults.bodyWeight),
      family: enumByName('family', CvFontFamily.values, defaults.family),
      accentHex: hex('accentHex'),
      textHex: hex('textHex'),
      lineSpacing: dbl('lineSpacing', defaults.lineSpacing),
      headingLetterSpacing:
          dbl('headingLetterSpacing', defaults.headingLetterSpacing),
      headerAlign:
          enumByName('headerAlign', CvHeaderAlign.values, defaults.headerAlign),
    );
  }

  Map<String, dynamic> toJson() => {
        'fontScale': fontScale,
        'headingScale': headingScale,
        'bodyScale': bodyScale,
        'headingWeight': headingWeight.name,
        'bodyWeight': bodyWeight.name,
        'family': family.name,
        if (accentHex != null) 'accentHex': accentHex,
        if (textHex != null) 'textHex': textHex,
        'lineSpacing': lineSpacing,
        'headingLetterSpacing': headingLetterSpacing,
        'headerAlign': headerAlign.name,
      };

  CvTypography copyWith({
    double? fontScale,
    double? headingScale,
    double? bodyScale,
    CvFontWeight? headingWeight,
    CvFontWeight? bodyWeight,
    CvFontFamily? family,
    String? accentHex,
    bool clearAccent = false,
    String? textHex,
    bool clearText = false,
    double? lineSpacing,
    double? headingLetterSpacing,
    CvHeaderAlign? headerAlign,
  }) {
    return CvTypography(
      fontScale: fontScale ?? this.fontScale,
      headingScale: headingScale ?? this.headingScale,
      bodyScale: bodyScale ?? this.bodyScale,
      headingWeight: headingWeight ?? this.headingWeight,
      bodyWeight: bodyWeight ?? this.bodyWeight,
      family: family ?? this.family,
      accentHex: clearAccent ? null : (accentHex ?? this.accentHex),
      textHex: clearText ? null : (textHex ?? this.textHex),
      lineSpacing: lineSpacing ?? this.lineSpacing,
      headingLetterSpacing: headingLetterSpacing ?? this.headingLetterSpacing,
      headerAlign: headerAlign ?? this.headerAlign,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is CvTypography &&
      other.fontScale == fontScale &&
      other.headingScale == headingScale &&
      other.bodyScale == bodyScale &&
      other.headingWeight == headingWeight &&
      other.bodyWeight == bodyWeight &&
      other.family == family &&
      other.accentHex == accentHex &&
      other.textHex == textHex &&
      other.lineSpacing == lineSpacing &&
      other.headingLetterSpacing == headingLetterSpacing &&
      other.headerAlign == headerAlign;

  @override
  int get hashCode => Object.hash(
        fontScale,
        headingScale,
        bodyScale,
        headingWeight,
        bodyWeight,
        family,
        accentHex,
        textHex,
        lineSpacing,
        headingLetterSpacing,
        headerAlign,
      );
}
