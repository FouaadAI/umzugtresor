/// Zentrale PDF-Schrift-Strategie (Spezifikation §10.13): Alle mit dem
/// `pdf`-Paket erzeugten Dokumente nutzen als Assets gebündelte,
/// einbettbare TTF-Schriften statt der eingebauten
/// WinAnsi-Standardschriften. Damit rendern u. a. • · – — „ " ' ' € ✓ →
/// korrekt statt als Kästchen (fehlende Glyphe).
///
/// Familien und Gewichte:
/// - **Noto Sans** (Hauptfamilie, SIL Open Font License 1.1): echte
///   Gewichte Thin, Light, Regular, Medium, Bold plus Italic,
///   Light Italic und Bold Italic — „dünn bis fett" wird echt gerendert,
///   nicht synthetisch.
/// - **DejaVu Serif** (DejaVu-Lizenz): Regular, Bold, Italic, Bold
///   Italic — die Serif-Familie (klassische Designs).
/// - **DejaVu Sans Mono**: Regular, Bold, Oblique, Bold Oblique —
///   Festbreite (Hash-Werte im Übergabeprotokoll).
/// - **DejaVu Sans** (Regular/Bold) dient als Glyphen-Fallback: Einzelne
///   Symbole wie ✓, → oder ◆ fehlen in Noto Sans und werden per
///   `fontFallback` des `pdf`-Pakets aus DejaVu Sans ergänzt.
///
/// Ehrliche Grenzen: Noto-Sans-Gewichte Thin/Light/Medium existieren nur
/// in der Sans-Familie; bei Serif/Mono werden dünne/mittlere Wünsche auf
/// Regular abgebildet (fett bleibt fett). Das `pdf`-Paket formt keine
/// verbundene arabische Schrift (kein Text-Shaping/RTL) — arabische
/// Glyphen sind in den Schriften vorhanden, werden aber unverbunden und
/// links-nach-rechts gesetzt.
library;

import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/widgets.dart' as pw;

/// Schriftfamilien der PDF-Ausgabe.
enum PdfFontFamily { notoSans, dejavuSerif, dejavuMono, dejavuSans }

/// Echte Schriftgewichte (Datei-basiert, nicht synthetisch).
enum PdfFontWeightLevel { thin, light, regular, medium, bold }

/// Ein vollständiger Schriftsatz aller gebündelten Familien.
class PdfFontSet {
  const PdfFontSet({
    required this.notoThin,
    required this.notoLight,
    required this.notoLightItalic,
    required this.notoRegular,
    required this.notoItalic,
    required this.notoMedium,
    required this.notoBold,
    required this.notoBoldItalic,
    required this.serifRegular,
    required this.serifBold,
    required this.serifItalic,
    required this.serifBoldItalic,
    required this.monoRegular,
    required this.monoBold,
    required this.monoItalic,
    required this.monoBoldItalic,
    required this.fallbackRegular,
    required this.fallbackBold,
  });

  final pw.Font notoThin;
  final pw.Font notoLight;
  final pw.Font notoLightItalic;
  final pw.Font notoRegular;
  final pw.Font notoItalic;
  final pw.Font notoMedium;
  final pw.Font notoBold;
  final pw.Font notoBoldItalic;
  final pw.Font serifRegular;
  final pw.Font serifBold;
  final pw.Font serifItalic;
  final pw.Font serifBoldItalic;
  final pw.Font monoRegular;
  final pw.Font monoBold;
  final pw.Font monoItalic;
  final pw.Font monoBoldItalic;

  /// DejaVu Sans Regular — Glyphen-Fallback (✓, →, ◆ …).
  final pw.Font fallbackRegular;

  /// DejaVu Sans Bold — Glyphen-Fallback für fette Schnitte.
  final pw.Font fallbackBold;

  /// Alle Fallback-Schriften in Prüfreihenfolge für TextStyles.
  List<pw.Font> get fallbackFonts =>
      [fallbackRegular, fallbackBold, serifRegular, monoRegular];

  /// Löst Familie + Gewicht + Kursiv auf eine konkrete Schriftdatei auf.
  pw.Font resolve(
    PdfFontFamily family, {
    PdfFontWeightLevel weight = PdfFontWeightLevel.regular,
    bool italic = false,
  }) {
    switch (family) {
      case PdfFontFamily.notoSans:
        switch (weight) {
          case PdfFontWeightLevel.thin:
            return italic ? notoLightItalic : notoThin;
          case PdfFontWeightLevel.light:
            return italic ? notoLightItalic : notoLight;
          case PdfFontWeightLevel.regular:
            return italic ? notoItalic : notoRegular;
          case PdfFontWeightLevel.medium:
            // Kein Medium-Italic gebündelt: Kursiv-Regular ist näher am
            // Wunsch als aufrechtes Medium.
            return italic ? notoItalic : notoMedium;
          case PdfFontWeightLevel.bold:
            return italic ? notoBoldItalic : notoBold;
        }
      case PdfFontFamily.dejavuSerif:
        final bold = weight == PdfFontWeightLevel.bold;
        if (bold && italic) return serifBoldItalic;
        if (bold) return serifBold;
        if (italic) return serifItalic;
        return serifRegular;
      case PdfFontFamily.dejavuMono:
        final bold = weight == PdfFontWeightLevel.bold;
        if (bold && italic) return monoBoldItalic;
        if (bold) return monoBold;
        if (italic) return monoItalic;
        return monoRegular;
      case PdfFontFamily.dejavuSans:
        return weight == PdfFontWeightLevel.bold
            ? fallbackBold
            : fallbackRegular;
    }
  }

  /// Dokument-Theme: Noto Sans als Grundschrift (Regular/Bold/Kursiv),
  /// DejaVu Sans als Glyphen-Fallback dahinter.
  pw.ThemeData get theme => pw.ThemeData.withFont(
        base: notoRegular,
        bold: notoBold,
        italic: notoItalic,
        boldItalic: notoBoldItalic,
        fontFallback: fallbackFonts,
      );
}

/// Lädt den Schriftsatz einmalig aus den Assets und cached ihn.
/// Alle PDF-Erzeuger der App rufen [load] vor dem Bauen auf.
class PdfFonts {
  PdfFonts._();

  static Future<PdfFontSet>? _pending;
  static PdfFontSet? _cached;

  /// Der bereits geladene Schriftsatz, falls [load] schon abgeschlossen
  /// ist (sonst null).
  static PdfFontSet? get cachedOrNull => _cached;

  static Future<PdfFontSet> load() {
    final cached = _cached;
    if (cached != null) return Future.value(cached);
    return _pending ??= _loadAll().then((set) {
      _cached = set;
      return set;
    });
  }

  static Future<pw.Font> _ttf(String asset) async {
    final data = await rootBundle.load(asset);
    return pw.Font.ttf(data);
  }

  static Future<PdfFontSet> _loadAll() async {
    const dir = 'assets/fonts';
    final f = await Future.wait<pw.Font>([
      _ttf('$dir/NotoSans-Thin.ttf'),
      _ttf('$dir/NotoSans-Light.ttf'),
      _ttf('$dir/NotoSans-LightItalic.ttf'),
      _ttf('$dir/NotoSans-Regular.ttf'),
      _ttf('$dir/NotoSans-Italic.ttf'),
      _ttf('$dir/NotoSans-Medium.ttf'),
      _ttf('$dir/NotoSans-Bold.ttf'),
      _ttf('$dir/NotoSans-BoldItalic.ttf'),
      _ttf('$dir/DejaVuSerif.ttf'),
      _ttf('$dir/DejaVuSerif-Bold.ttf'),
      _ttf('$dir/DejaVuSerif-Italic.ttf'),
      _ttf('$dir/DejaVuSerif-BoldItalic.ttf'),
      _ttf('$dir/DejaVuSansMono.ttf'),
      _ttf('$dir/DejaVuSansMono-Bold.ttf'),
      _ttf('$dir/DejaVuSansMono-Oblique.ttf'),
      _ttf('$dir/DejaVuSansMono-BoldOblique.ttf'),
      _ttf('$dir/DejaVuSans.ttf'),
      _ttf('$dir/DejaVuSans-Bold.ttf'),
    ]);
    return PdfFontSet(
      notoThin: f[0],
      notoLight: f[1],
      notoLightItalic: f[2],
      notoRegular: f[3],
      notoItalic: f[4],
      notoMedium: f[5],
      notoBold: f[6],
      notoBoldItalic: f[7],
      serifRegular: f[8],
      serifBold: f[9],
      serifItalic: f[10],
      serifBoldItalic: f[11],
      monoRegular: f[12],
      monoBold: f[13],
      monoItalic: f[14],
      monoBoldItalic: f[15],
      fallbackRegular: f[16],
      fallbackBold: f[17],
    );
  }
}
