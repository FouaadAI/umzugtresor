/// Eingeschränkter CSS-Parser der Vorlagen-Engine (Spezifikation
/// §10.12). Versteht nur die dokumentierte Teilmenge (Element- und
/// Klassen-Selektoren, Text-/Tabellen-Eigenschaften, @media print,
/// @font-face mit lokaler Quelle, @page-Ränder). Externe Referenzen
/// (@import, url(...) mit Schema) führen zur Ablehnung des Pakets —
/// Vorlagen laden nichts nach. Reines Dart, vollständig testbar.
library;

import 'html_sanitizer.dart'
    show TemplateSecurityException, isExternalReference;

/// Schriftfamilien, auf die der PDF-Renderer abbildet (eingebaute
/// PDF-Standardschriften — die App bündelt bewusst keine Fonts, §4.3).
enum TemplateFontFamily { sans, serif, mono }

enum TemplateAlign { left, center, right, justify }

/// Vollständig aufgelöster Stil eines Blocks (UA-Defaults + CSS-Kaskade).
class ResolvedStyle {
  const ResolvedStyle({
    this.fontSizePt = 11,
    this.bold = false,
    this.italic = false,
    this.underline = false,
    this.colorArgb = 0xFF000000,
    this.backgroundArgb,
    this.align = TemplateAlign.left,
    this.fontFamily = TemplateFontFamily.sans,
    this.lineHeight = 1.35,
    this.marginTopPt = 0,
    this.marginBottomPt = 6,
    this.paddingPt = 0,
    this.borderColorArgb,
    this.borderWidthPt = 0,
    this.pageBreakBefore = false,
    this.avoidBreakInside = false,
    this.columnWidthPercent,
  });

  final double fontSizePt;
  final bool bold;
  final bool italic;
  final bool underline;
  final int colorArgb;
  final int? backgroundArgb;
  final TemplateAlign align;
  final TemplateFontFamily fontFamily;
  final double lineHeight;
  final double marginTopPt;
  final double marginBottomPt;
  final double paddingPt;
  final int? borderColorArgb;
  final double borderWidthPt;
  final bool pageBreakBefore;
  final bool avoidBreakInside;

  /// Nur für Tabellenzellen ausgewertet (Spaltengewicht in Prozent).
  final double? columnWidthPercent;

  ResolvedStyle copyWith({
    double? fontSizePt,
    bool? bold,
    bool? italic,
    bool? underline,
    int? colorArgb,
    int? backgroundArgb,
    bool clearBackground = false,
    TemplateAlign? align,
    TemplateFontFamily? fontFamily,
    double? lineHeight,
    double? marginTopPt,
    double? marginBottomPt,
    double? paddingPt,
    int? borderColorArgb,
    double? borderWidthPt,
    bool? pageBreakBefore,
    bool? avoidBreakInside,
    double? columnWidthPercent,
  }) {
    return ResolvedStyle(
      fontSizePt: fontSizePt ?? this.fontSizePt,
      bold: bold ?? this.bold,
      italic: italic ?? this.italic,
      underline: underline ?? this.underline,
      colorArgb: colorArgb ?? this.colorArgb,
      backgroundArgb:
          clearBackground ? null : (backgroundArgb ?? this.backgroundArgb),
      align: align ?? this.align,
      fontFamily: fontFamily ?? this.fontFamily,
      lineHeight: lineHeight ?? this.lineHeight,
      marginTopPt: marginTopPt ?? this.marginTopPt,
      marginBottomPt: marginBottomPt ?? this.marginBottomPt,
      paddingPt: paddingPt ?? this.paddingPt,
      borderColorArgb: borderColorArgb ?? this.borderColorArgb,
      borderWidthPt: borderWidthPt ?? this.borderWidthPt,
      pageBreakBefore: pageBreakBefore ?? this.pageBreakBefore,
      avoidBreakInside: avoidBreakInside ?? this.avoidBreakInside,
      columnWidthPercent: columnWidthPercent ?? this.columnWidthPercent,
    );
  }

  /// Strikte Schwarz-Weiß-Regeln für den Druck-Modus (§10.12):
  /// Text wird reines Schwarz, Flächen werden Weiß — nur Tabellenköpfe
  /// behalten ein helles Grau (0xFFDFDFDF) als Strukturhilfe, Linien
  /// werden schwarz und mindestens 0,5 pt stark. Schriftbild (Größe,
  /// Fett/Kursiv, Ausrichtung, Abstände, Umbrüche) bleibt unverändert.
  ResolvedStyle toBlackAndWhite({bool isTableHeader = false}) {
    return copyWith(
      colorArgb: 0xFF000000,
      backgroundArgb: isTableHeader ? 0xFFDFDFDF : null,
      clearBackground: !isTableHeader,
      borderColorArgb:
          borderWidthPt > 0 || borderColorArgb != null ? 0xFF000000 : null,
      borderWidthPt:
          (borderColorArgb != null && borderWidthPt < 0.5) ? 0.5 : borderWidthPt,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is ResolvedStyle &&
      other.fontSizePt == fontSizePt &&
      other.bold == bold &&
      other.italic == italic &&
      other.colorArgb == colorArgb &&
      other.backgroundArgb == backgroundArgb &&
      other.align == align &&
      other.fontFamily == fontFamily;

  @override
  int get hashCode => Object.hash(
      fontSizePt, bold, italic, colorArgb, backgroundArgb, align, fontFamily);
}

/// Eine CSS-Regel der Teilmenge.
class TemplateStyleRule {
  const TemplateStyleRule({
    required this.tag,
    required this.className,
    required this.declarations,
    required this.inPrintMedia,
  });

  /// Element-Selektor (null = nur Klasse oder *).
  final String? tag;

  /// Klassen-Selektor ohne Punkt (null = kein Klassenfilter).
  final String? className;
  final Map<String, String> declarations;
  final bool inPrintMedia;

  bool matches(String elementTag, List<String> classes) {
    if (tag != null && tag != elementTag) return false;
    if (className != null && !classes.contains(className)) return false;
    return true;
  }

  /// CSS-Spezifität, vereinfacht: Klasse schlägt Element.
  int get specificity => (className != null ? 10 : 0) + (tag != null ? 1 : 0);
}

/// Geparstes Stylesheet eines Vorlagen-Pakets.
class TemplateStylesheet {
  const TemplateStylesheet({
    required this.rules,
    required this.localFontFamilies,
    required this.pageMarginPt,
    required this.warnings,
  });

  final List<TemplateStyleRule> rules;

  /// Per @font-face deklarierte Familien mit lokaler Quelle. Der
  /// Renderer bildet Familien auf die eingebauten Standardschriften ab
  /// (siehe ARCHITECTURE.md) — deklarierte lokale Fonts werden geprüft,
  /// aber nicht aus dem Netz geladen (das gibt es hier nicht).
  final List<String> localFontFamilies;

  /// @page-Rand in Punkt (null = Engine-Standard 42 pt).
  final double? pageMarginPt;
  final List<String> warnings;

  /// UA-Standardwerte je Element (Basis der Kaskade).
  static ResolvedStyle uaDefaults(String tag) {
    switch (tag) {
      case 'h1':
        return const ResolvedStyle(
            fontSizePt: 20, bold: true, marginTopPt: 6, marginBottomPt: 10);
      case 'h2':
        return const ResolvedStyle(
            fontSizePt: 15.5, bold: true, marginTopPt: 12, marginBottomPt: 7);
      case 'h3':
        return const ResolvedStyle(
            fontSizePt: 13, bold: true, marginTopPt: 10, marginBottomPt: 5);
      case 'h4':
        return const ResolvedStyle(
            fontSizePt: 11.5, bold: true, marginTopPt: 8, marginBottomPt: 4);
      case 'small':
        return const ResolvedStyle(fontSizePt: 9);
      case 'th':
        return const ResolvedStyle(fontSizePt: 10.5, bold: true, paddingPt: 4);
      case 'td':
        return const ResolvedStyle(fontSizePt: 10.5, paddingPt: 4);
      case 'table':
        return const ResolvedStyle(marginBottomPt: 10);
      default:
        return const ResolvedStyle();
    }
  }

  /// Löst den Stil für ein Element auf: UA-Defaults, dann Regeln in
  /// Reihenfolge aufsteigender Spezifität (spätere Regeln gewinnen bei
  /// Gleichstand). Mit [forPrint] fließen @media-print-Regeln ein.
  ResolvedStyle resolve(
    String tag,
    List<String> classes, {
    bool forPrint = false,
    ResolvedStyle? inherited,
  }) {
    var style = uaDefaults(tag);
    if (inherited != null) {
      // Vererbung: Schriftbild (Familie, Farbe, Ausrichtung, Zeilenhöhe)
      // kommt vom Elternelement; Größe/Fettung nur bei Überschriften und
      // th aus den UA-Werten, sonst ebenfalls geerbt. Abstände, Fläche
      // und Rahmen bleiben elementspezifisch (UA-Werte oben).
      final isHeading = tag == 'h1' || tag == 'h2' || tag == 'h3' || tag == 'h4';
      style = ResolvedStyle(
        fontSizePt: isHeading ? style.fontSizePt : inherited.fontSizePt,
        bold: isHeading || tag == 'th' ? style.bold : inherited.bold,
        italic: inherited.italic,
        colorArgb: inherited.colorArgb,
        align: inherited.align,
        fontFamily: inherited.fontFamily,
        lineHeight: inherited.lineHeight,
        marginTopPt: style.marginTopPt,
        marginBottomPt: style.marginBottomPt,
        paddingPt: style.paddingPt,
      );
    }
    final matching = rules
        .where((r) => (forPrint || !r.inPrintMedia) && r.matches(tag, classes))
        .toList()
      ..sort((a, b) => a.specificity.compareTo(b.specificity));
    for (final rule in matching) {
      style = applyDeclarations(style, rule.declarations);
    }
    return style;
  }

  /// Wendet Deklarationen auf einen Stil an (unbekannte Eigenschaften
  /// werden ignoriert — sie stehen bereits in [warnings]).
  static ResolvedStyle applyDeclarations(
      ResolvedStyle style, Map<String, String> decls) {
    var s = style;
    decls.forEach((prop, rawValue) {
      final value = rawValue.trim().toLowerCase();
      switch (prop) {
        case 'color':
          final c = parseCssColor(value);
          if (c != null) s = s.copyWith(colorArgb: c);
        case 'background-color':
        case 'background':
          if (value == 'transparent' || value == 'none') {
            s = s.copyWith(clearBackground: true);
          } else {
            final c = parseCssColor(value.split(RegExp(r'\s+')).first);
            if (c != null) s = s.copyWith(backgroundArgb: c);
          }
        case 'font-size':
          final pt = parseCssLengthPt(value, baseFontSizePt: s.fontSizePt);
          if (pt != null && pt > 0) s = s.copyWith(fontSizePt: pt);
        case 'font-weight':
          if (value == 'bold' || value == '700' || value == '600') {
            s = s.copyWith(bold: true);
          } else if (value == 'normal' || value == '400') {
            s = s.copyWith(bold: false);
          }
        case 'font-style':
          s = s.copyWith(italic: value == 'italic' || value == 'oblique');
        case 'font-family':
          s = s.copyWith(fontFamily: mapFontFamily(value));
        case 'text-align':
          s = s.copyWith(
              align: switch (value) {
            'center' => TemplateAlign.center,
            'right' => TemplateAlign.right,
            'justify' => TemplateAlign.justify,
            _ => TemplateAlign.left,
          });
        case 'text-decoration':
          s = s.copyWith(underline: value.contains('underline'));
        case 'line-height':
          final n = double.tryParse(value);
          if (n != null && n > 0) s = s.copyWith(lineHeight: n);
        case 'margin-top':
          final pt = parseCssLengthPt(value);
          if (pt != null) s = s.copyWith(marginTopPt: pt);
        case 'margin-bottom':
          final pt = parseCssLengthPt(value);
          if (pt != null) s = s.copyWith(marginBottomPt: pt);
        case 'margin':
          final parts = value.split(RegExp(r'\s+'));
          final first = parseCssLengthPt(parts.first);
          if (first != null) {
            s = s.copyWith(marginTopPt: first, marginBottomPt: first);
          }
          if (parts.length >= 3) {
            final bottom = parseCssLengthPt(parts[2]);
            if (bottom != null) s = s.copyWith(marginBottomPt: bottom);
          }
        case 'padding':
          final pt = parseCssLengthPt(value.split(RegExp(r'\s+')).first);
          if (pt != null) s = s.copyWith(paddingPt: pt);
        case 'border':
        case 'border-bottom':
        case 'border-top':
          final parsed = parseCssBorder(value);
          if (parsed != null) {
            s = s.copyWith(
                borderColorArgb: parsed.$2, borderWidthPt: parsed.$1);
          } else if (value == 'none' || value == '0') {
            s = s.copyWith(borderWidthPt: 0, borderColorArgb: null);
          }
        case 'page-break-before':
          s = s.copyWith(pageBreakBefore: value == 'always');
        case 'page-break-inside':
          s = s.copyWith(avoidBreakInside: value == 'avoid');
        case 'width':
          if (value.endsWith('%')) {
            final pct = double.tryParse(value.replaceAll('%', ''));
            if (pct != null) s = s.copyWith(columnWidthPercent: pct);
          }
      }
    });
    return s;
  }

  /// Parst ein Stylesheet. Wirft [TemplateSecurityException] bei
  /// externen Referenzen (@import, externe url(...)).
  factory TemplateStylesheet.parse(String cssText) {
    final warnings = <String>[];
    final fonts = <String>[];
    final rules = <TemplateStyleRule>[];
    double? pageMargin;

    var css = cssText.replaceAll(RegExp(r'/\*.*?\*/', dotAll: true), '');
    // Sicherheitsprüfung vor jeder weiteren Verarbeitung.
    if (RegExp(r'@import', caseSensitive: false).hasMatch(css)) {
      throw const TemplateSecurityException(
          ['@import ist in Vorlagen verboten (keine externen Stylesheets).']);
    }
    for (final m in RegExp(r'url\(\s*([^)]*)\)', caseSensitive: false)
        .allMatches(css)) {
      final ref = m.group(1)!.trim().replaceAll(RegExp(r'''^["']|["']$'''), '');
      if (isExternalReference(ref)) {
        throw TemplateSecurityException(
            ['Externe Referenz in CSS url(...): "$ref".']);
      }
    }
    if (RegExp(r'expression\s*\(', caseSensitive: false).hasMatch(css) ||
        RegExp(r'behavior\s*:', caseSensitive: false).hasMatch(css)) {
      throw const TemplateSecurityException(
          ['CSS-expression()/behavior ist in Vorlagen verboten.']);
    }

    // Blöcke auf oberster Ebene durchgehen (mit @media-Verschachtelung).
    void parseBlocks(String text, {required bool inPrint}) {
      var i = 0;
      while (i < text.length) {
        final open = text.indexOf('{', i);
        if (open < 0) break;
        final prelude = text.substring(i, open).trim();
        var depth = 1;
        var j = open + 1;
        while (j < text.length && depth > 0) {
          if (text[j] == '{') depth++;
          if (text[j] == '}') depth--;
          j++;
        }
        final body = text.substring(open + 1, j - 1);
        i = j;
        final lowerPrelude = prelude.toLowerCase();
        if (lowerPrelude.startsWith('@media')) {
          final isPrint = lowerPrelude.contains('print');
          parseBlocks(body, inPrint: inPrint || isPrint);
        } else if (lowerPrelude.startsWith('@font-face')) {
          final decls = _parseDeclarations(body);
          final family = decls['font-family'];
          if (family != null) {
            fonts.add(family.replaceAll(RegExp(r'''["']'''), '').trim());
          }
        } else if (lowerPrelude.startsWith('@page')) {
          final decls = _parseDeclarations(body);
          final margin = decls['margin'];
          if (margin != null) {
            pageMargin =
                parseCssLengthPt(margin.split(RegExp(r'\s+')).first);
          }
        } else if (lowerPrelude.startsWith('@')) {
          warnings.add('Unbekannte @-Regel übersprungen: "$prelude".');
        } else if (prelude.isNotEmpty) {
          final decls = _parseDeclarations(body, warnings: warnings);
          for (final selector in prelude.split(',')) {
            final sel = selector.trim();
            final parsed = _parseSelector(sel);
            if (parsed == null) {
              warnings.add(
                  'Selektor wird nicht unterstützt und wurde ignoriert: "$sel".');
              continue;
            }
            rules.add(TemplateStyleRule(
              tag: parsed.$1,
              className: parsed.$2,
              declarations: decls,
              inPrintMedia: inPrint,
            ));
          }
        }
      }
    }

    parseBlocks(css, inPrint: false);
    return TemplateStylesheet(
      rules: rules,
      localFontFamilies: fonts,
      pageMarginPt: pageMargin,
      warnings: warnings,
    );
  }

  static (String?, String?)? _parseSelector(String sel) {
    final m = RegExp(r'^([a-z][a-z0-9]*)?(?:\.([a-z0-9_\-]+))?$',
            caseSensitive: false)
        .firstMatch(sel.trim());
    if (m == null) return null;
    final tag = m.group(1)?.toLowerCase();
    final cls = m.group(2);
    if (tag == null && cls == null) return null;
    return (tag, cls);
  }

  static Map<String, String> _parseDeclarations(String body,
      {List<String>? warnings}) {
    final decls = <String, String>{};
    for (final part in body.split(';')) {
      final idx = part.indexOf(':');
      if (idx < 0) continue;
      final prop = part.substring(0, idx).trim().toLowerCase();
      final value = part.substring(idx + 1).trim();
      if (prop.isEmpty || value.isEmpty) continue;
      if (!_knownProperties.contains(prop) && warnings != null) {
        warnings.add('CSS-Eigenschaft "$prop" wird ignoriert.');
      }
      decls[prop] = value;
    }
    return decls;
  }

  static const Set<String> _knownProperties = {
    'color', 'background-color', 'background', 'font-size', 'font-weight',
    'font-style', 'font-family', 'text-align', 'text-decoration',
    'line-height', 'margin', 'margin-top', 'margin-bottom', 'padding',
    'border', 'border-bottom', 'border-top', 'page-break-before',
    'page-break-inside', 'width',
  };
}

/// Parst eine CSS-Farbe (#rgb, #rrggbb, #rrggbbaa, rgb(), rgba(),
/// benannte Farben) zu ARGB; null bei unbekanntem Format.
int? parseCssColor(String value) {
  final v = value.trim().toLowerCase();
  const named = <String, int>{
    'black': 0xFF000000,
    'white': 0xFFFFFFFF,
    'grey': 0xFF808080,
    'gray': 0xFF808080,
    'silver': 0xFFC0C0C0,
    'darkgrey': 0xFFA9A9A9,
    'darkgray': 0xFFA9A9A9,
    'lightgrey': 0xFFD3D3D3,
    'lightgray': 0xFFD3D3D3,
    'red': 0xFFFF0000,
    'darkred': 0xFF8B0000,
    'blue': 0xFF0000FF,
    'darkblue': 0xFF00008B,
    'navy': 0xFF000080,
    'green': 0xFF008000,
    'darkgreen': 0xFF006400,
    'teal': 0xFF008080,
    'transparent': 0x00000000,
  };
  if (named.containsKey(v)) return named[v];
  if (v.startsWith('#')) {
    final hex = v.substring(1);
    if (RegExp(r'^[0-9a-f]{3}$').hasMatch(hex)) {
      final r = int.parse(hex[0] * 2, radix: 16);
      final g = int.parse(hex[1] * 2, radix: 16);
      final b = int.parse(hex[2] * 2, radix: 16);
      return 0xFF000000 | (r << 16) | (g << 8) | b;
    }
    if (RegExp(r'^[0-9a-f]{6}$').hasMatch(hex)) {
      return 0xFF000000 | int.parse(hex, radix: 16);
    }
    if (RegExp(r'^[0-9a-f]{8}$').hasMatch(hex)) {
      final rgba = int.parse(hex, radix: 16);
      final a = rgba & 0xFF;
      return (a << 24) | (rgba >> 8);
    }
    return null;
  }
  final rgb = RegExp(
          r'rgba?\(\s*(\d{1,3})\s*,\s*(\d{1,3})\s*,\s*(\d{1,3})(?:\s*,\s*([\d.]+))?\s*\)')
      .firstMatch(v);
  if (rgb != null) {
    final r = int.parse(rgb.group(1)!).clamp(0, 255);
    final g = int.parse(rgb.group(2)!).clamp(0, 255);
    final b = int.parse(rgb.group(3)!).clamp(0, 255);
    final a = rgb.group(4) != null
        ? (double.parse(rgb.group(4)!) * 255).round().clamp(0, 255)
        : 255;
    return (a << 24) | (r << 16) | (g << 8) | b;
  }
  return null;
}

/// Parst eine CSS-Länge in Punkt (pt, px = 0.75 pt, mm, cm, em relativ
/// zu [baseFontSizePt]); null bei unbekannter Einheit.
double? parseCssLengthPt(String value, {double baseFontSizePt = 11}) {
  final v = value.trim().toLowerCase();
  if (v == '0') return 0;
  final m = RegExp(r'^(-?[\d.]+)(pt|px|mm|cm|in|em|rem)?$').firstMatch(v);
  if (m == null) return null;
  final n = double.tryParse(m.group(1)!);
  if (n == null) return null;
  switch (m.group(2) ?? 'pt') {
    case 'pt':
      return n;
    case 'px':
      return n * 0.75;
    case 'mm':
      return n * 72 / 25.4;
    case 'cm':
      return n * 72 / 2.54;
    case 'in':
      return n * 72;
    case 'em':
    case 'rem':
      return n * baseFontSizePt;
    default:
      return null;
  }
}

/// Parst eine Border-Kurzform („1pt solid #333") zu (Breite pt, Farbe).
(double, int)? parseCssBorder(String value) {
  double? width;
  int? color;
  for (final token in value.trim().toLowerCase().split(RegExp(r'\s+'))) {
    final len = parseCssLengthPt(token);
    if (len != null && width == null) {
      width = len;
      continue;
    }
    final c = parseCssColor(token);
    if (c != null) color = c;
  }
  if (width == null && color == null) return null;
  return (width ?? 0.75, color ?? 0xFF000000);
}

/// Bildet einen font-family-Wert auf die eingebauten Familien ab.
TemplateFontFamily mapFontFamily(String value) {
  final v = value.toLowerCase();
  if (v.contains('courier') || v.contains('mono')) {
    return TemplateFontFamily.mono;
  }
  if (v.contains('times') ||
      v.contains('georgia') ||
      v.contains('serif') && !v.contains('sans')) {
    return TemplateFontFamily.serif;
  }
  return TemplateFontFamily.sans;
}

/// Relative Luminanz einer ARGB-Farbe (0 = schwarz, 1 = weiß).
double colorLuminance(int argb) {
  final r = (argb >> 16) & 0xFF;
  final g = (argb >> 8) & 0xFF;
  final b = argb & 0xFF;
  return (0.2126 * r + 0.7152 * g + 0.0722 * b) / 255.0;
}
