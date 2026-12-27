/// HTML-Sanitizer der Vorlagen-Engine (Spezifikation §10.12): eigener,
/// toleranter Parser für die unterstützte HTML-Teilmenge plus strikte
/// Sicherheitsbereinigung. Reines Dart, vollständig testbar.
///
/// Sicherheitsgrenze (hart): Vorlagen sind reine Offline-Dokumente.
/// Abgelehnt (Paket wird nicht geladen) wird, was Netz- oder
/// Script-Zugriff auch nur versuchen könnte: `script`-, `iframe` -,
/// `object`-, `embed`-, `form`- und `base`-Elemente,
/// Event-Handler-Attribute (on*), externe URLs (http:, https:, //,
/// javascript:, data:, file:) in beliebigen Attributen. Bereinigt
/// (entfernt, mit Vermerk) werden unbekannte Tags/Attribute,
/// `style`-Blöcke (CSS kommt ausschließlich aus style.css) und
/// Inline-`style`-Attribute.
library;

/// Ein Knoten des bereinigten HTML-Baums.
class HtmlNode {
  HtmlNode.element(this.tag, this.attributes, this.children) : text = null;
  HtmlNode.textNode(this.text)
      : tag = null,
        attributes = const {},
        children = const [];

  /// Tag-Name (klein geschrieben) oder null bei Textknoten.
  final String? tag;
  final Map<String, String> attributes;
  final List<HtmlNode> children;

  /// Textinhalt bei Textknoten (Entities bereits dekodiert).
  final String? text;

  bool get isText => tag == null;

  /// Verketteter Klartext aller Textknoten unterhalb dieses Knotens.
  String get plainText {
    if (isText) return text ?? '';
    return children.map((c) => c.plainText).join();
  }

  @override
  String toString() => isText ? 'Text("$text")' : '<$tag $attributes>';
}

/// Ergebnis der Bereinigung: Baum plus Vermerke über Entferntes.
class SanitizedHtml {
  const SanitizedHtml({required this.children, required this.warnings});

  final List<HtmlNode> children;
  final List<String> warnings;

  String get plainText => children.map((c) => c.plainText).join();
}

/// Ablehnung eines Vorlagen-Pakets aus Sicherheitsgründen.
class TemplateSecurityException implements Exception {
  const TemplateSecurityException(this.reasons);

  final List<String> reasons;

  @override
  String toString() => 'TemplateSecurityException: ${reasons.join(' ')}';
}

/// Tags, die die Engine versteht (Block- und Inline-Teilmenge).
const Set<String> supportedHtmlTags = {
  'h1', 'h2', 'h3', 'h4', 'p', 'div', 'section', 'article', 'header',
  'footer', 'span', 'strong', 'b', 'em', 'i', 'small', 'br', 'hr',
  'ul', 'ol', 'li', 'table', 'thead', 'tbody', 'tfoot', 'tr', 'th', 'td',
  'a',
};

/// Tags, deren bloßes Vorkommen zur Ablehnung führt.
const Set<String> _rejectTags = {
  'script', 'iframe', 'object', 'embed', 'form', 'base', 'link', 'meta',
  'title', 'frame', 'frameset', 'applet', 'video', 'audio', 'source',
  'track', 'svg', 'math', 'template', 'noscript', 'button', 'input',
  'select', 'textarea',
};

/// Leere Elemente (kein End-Tag).
const Set<String> _voidTags = {'br', 'hr', 'img', 'meta', 'link', 'input'};

/// Tags, die beim Öffnen das vorherige gleichartige Element schließen.
const Map<String, Set<String>> _autoClose = {
  'li': {'li'},
  'p': {'p'},
  'tr': {'tr'},
  'td': {'td', 'th'},
  'th': {'td', 'th'},
};

/// Attribute, die die Engine auswertet.
const Set<String> _allowedAttributes = {
  'class', 'data-repeat', 'data-signature', 'data-label', 'href',
};

final RegExp _urlSchemePattern = RegExp(r'^\s*([a-z][a-z0-9+.\-]*):', caseSensitive: false);

/// Prüft eine URL/Referenz: erlaubt sind nur lokale relative Namen und
/// Fragment-Anker (#...). Alles mit Schema oder Protokoll-relativ (//)
/// ist extern und wird abgelehnt. Auch verschleierte Schemata werden
/// erkannt: Steht ein Doppelpunkt vor dem ersten Pfad-/Anker-Trenner
/// (/, #, ?), ist der Wert ein Schema-Versuch — selbst wenn der Name
/// durch Tabulatoren, Zeilenumbrüche oder Leerzeichen im Inneren vom
/// strikten Schema-Muster abweicht (z. B. „java\tscript:...").
bool isExternalReference(String value) {
  final v = value.trim();
  if (v.startsWith('//')) return true;
  if (_urlSchemePattern.hasMatch(v)) return true;
  final colon = v.indexOf(':');
  if (colon >= 0) {
    var firstSeparator = v.length;
    for (final separator in const ['/', '#', '?']) {
      final i = v.indexOf(separator);
      if (i >= 0 && i < firstSeparator) firstSeparator = i;
    }
    if (colon < firstSeparator) return true;
  }
  return false;
}

/// Parst und bereinigt [html]. Wirft [TemplateSecurityException] bei
/// sicherheitsrelevanten Funden; harmlose Abweichungen landen als
/// Vermerke in [SanitizedHtml.warnings].
SanitizedHtml sanitizeTemplateHtml(String html) {
  final rejectReasons = <String>[];
  final warnings = <String>[];
  final raw = _HtmlTreeBuilder(html).build();

  List<HtmlNode> clean(List<HtmlNode> nodes) {
    final out = <HtmlNode>[];
    for (final node in nodes) {
      if (node.isText) {
        out.add(node);
        continue;
      }
      final tag = node.tag!;
      if (_rejectTags.contains(tag)) {
        rejectReasons.add('Verbotenes Element <$tag> gefunden.');
        continue;
      }
      if (tag == 'style') {
        warnings.add(
            '<style>-Block entfernt — Gestaltung kommt nur aus style.css.');
        continue;
      }
      if (tag == 'img') {
        final src = node.attributes['src'] ?? '';
        if (isExternalReference(src)) {
          rejectReasons.add('Bild mit externer Quelle: "$src".');
        } else {
          warnings.add(
              '<img> wird von der Engine nicht dargestellt und wurde entfernt.');
        }
        continue;
      }
      if (!supportedHtmlTags.contains(tag)) {
        warnings.add('Unbekanntes Element <$tag> entfernt (Inhalt übernommen).');
        out.addAll(clean(node.children));
        continue;
      }
      final attrs = <String, String>{};
      node.attributes.forEach((name, value) {
        final lower = name.toLowerCase();
        if (lower.startsWith('on')) {
          rejectReasons
              .add('Event-Handler-Attribut "$name" in <$tag> gefunden.');
          return;
        }
        if (lower == 'style') {
          warnings.add(
              'Inline-style in <$tag> entfernt — Gestaltung kommt nur aus style.css.');
          return;
        }
        if (lower == 'src' || lower == 'srcset' || lower == 'action' ||
            lower == 'formaction' || lower == 'poster' || lower == 'data') {
          if (isExternalReference(value)) {
            rejectReasons.add('Externe Referenz in <$tag $name="$value">.');
          } else {
            warnings.add('Attribut "$name" in <$tag> entfernt.');
          }
          return;
        }
        if (lower == 'href') {
          if (isExternalReference(value)) {
            rejectReasons.add('Externer Link in <$tag>: "$value".');
          } else {
            attrs['href'] = value;
          }
          return;
        }
        if (_allowedAttributes.contains(lower)) {
          attrs[lower] = value;
        } else {
          warnings.add('Attribut "$name" in <$tag> entfernt.');
        }
      });
      out.add(HtmlNode.element(tag, attrs, clean(node.children)));
    }
    return out;
  }

  final cleaned = clean(raw);
  if (rejectReasons.isNotEmpty) {
    throw TemplateSecurityException(rejectReasons);
  }
  return SanitizedHtml(children: cleaned, warnings: warnings);
}

// ---------------------------------------------------------------------------
// Toleranter HTML-Parser (Tokenizer + Baum) für die Vorlagen-Teilmenge.
// ---------------------------------------------------------------------------

class _HtmlTreeBuilder {
  _HtmlTreeBuilder(this.source);

  final String source;
  final List<HtmlNode> _roots = [];
  final List<_OpenElement> _stack = [];

  List<HtmlNode> build() {
    var i = 0;
    final n = source.length;
    while (i < n) {
      final lt = source.indexOf('<', i);
      if (lt < 0) {
        _addText(source.substring(i));
        break;
      }
      if (lt > i) _addText(source.substring(i, lt));
      if (source.startsWith('<!--', lt)) {
        final end = source.indexOf('-->', lt + 4);
        i = end < 0 ? n : end + 3;
        continue;
      }
      if (source.startsWith('<!', lt) || source.startsWith('<?', lt)) {
        final end = source.indexOf('>', lt + 2);
        i = end < 0 ? n : end + 1;
        continue;
      }
      final gt = _findTagEnd(lt);
      if (gt < 0) {
        _addText(source.substring(lt));
        break;
      }
      final rawTag = source.substring(lt + 1, gt);
      i = gt + 1;
      _handleTag(rawTag);
    }
    return _roots;
  }

  int _findTagEnd(int lt) {
    var quote = 0; // 0 = keine, sonst Codeunit von ' oder "
    for (var i = lt + 1; i < source.length; i++) {
      final c = source.codeUnitAt(i);
      if (quote != 0) {
        if (c == quote) quote = 0;
      } else if (c == 0x22 || c == 0x27) {
        quote = c;
      } else if (c == 0x3E) {
        return i;
      }
    }
    return -1;
  }

  void _addText(String raw) {
    if (raw.isEmpty) return;
    final text = decodeHtmlEntities(raw);
    final node = HtmlNode.textNode(text);
    if (_stack.isEmpty) {
      _roots.add(node);
    } else {
      _stack.last.children.add(node);
    }
  }

  void _handleTag(String rawTag) {
    var s = rawTag.trim();
    if (s.isEmpty) return;
    if (s.startsWith('/')) {
      final name = s.substring(1).trim().split(RegExp(r'\s')).first.toLowerCase();
      _closeElement(name);
      return;
    }
    var selfClosing = false;
    if (s.endsWith('/')) {
      selfClosing = true;
      s = s.substring(0, s.length - 1).trimRight();
    }
    final nameMatch = RegExp(r'^[a-zA-Z][a-zA-Z0-9\-]*').firstMatch(s);
    if (nameMatch == null) return;
    final name = nameMatch.group(0)!.toLowerCase();
    final rest = s.substring(nameMatch.end);
    final attrs = _parseAttributes(rest);

    // Auto-Close für li/p/tr/td/th.
    final closers = _autoClose[name];
    if (closers != null && _stack.isNotEmpty && closers.contains(_stack.last.tag)) {
      _popElement();
    }
    final element = _OpenElement(name, attrs);
    _attach(element);
    if (!selfClosing && !_voidTags.contains(name)) {
      _stack.add(element);
    }
  }

  void _attach(_OpenElement element) {
    final node = element.node;
    if (_stack.isEmpty) {
      _roots.add(node);
    } else {
      _stack.last.children.add(node);
    }
  }

  void _popElement() {
    if (_stack.isNotEmpty) _stack.removeLast();
  }

  void _closeElement(String name) {
    for (var i = _stack.length - 1; i >= 0; i--) {
      if (_stack[i].tag == name) {
        _stack.removeRange(i, _stack.length);
        return;
      }
    }
  }

  Map<String, String> _parseAttributes(String rest) {
    final attrs = <String, String>{};
    final pattern = RegExp(
        r'''([a-zA-Z_][a-zA-Z0-9_\-\.]*)\s*(?:=\s*("[^"]*"|'[^']*'|[^\s"'`=<>]+))?''');
    for (final m in pattern.allMatches(rest)) {
      final name = m.group(1)!;
      var value = m.group(2) ?? '';
      if (value.length >= 2 &&
          ((value.startsWith('"') && value.endsWith('"')) ||
              (value.startsWith("'") && value.endsWith("'")))) {
        value = value.substring(1, value.length - 1);
      }
      attrs[name] = decodeHtmlEntities(value);
    }
    return attrs;
  }
}

class _OpenElement {
  _OpenElement(this.tag, this.attributes);

  final String tag;
  final Map<String, String> attributes;
  final List<HtmlNode> children = [];

  late final HtmlNode node = HtmlNode.element(tag, attributes, children);
}

/// Dekodiert die gängigen HTML-Entities (benannt + numerisch).
String decodeHtmlEntities(String input) {
  if (!input.contains('&')) return input;
  var out = input
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll('&quot;', '"')
      .replaceAll('&apos;', "'")
      .replaceAll('&#39;', "'")
      .replaceAll('&auml;', 'ä')
      .replaceAll('&ouml;', 'ö')
      .replaceAll('&uuml;', 'ü')
      .replaceAll('&Auml;', 'Ä')
      .replaceAll('&Ouml;', 'Ö')
      .replaceAll('&Uuml;', 'Ü')
      .replaceAll('&szlig;', 'ß')
      .replaceAll('&euro;', '€')
      .replaceAll('&ndash;', '–')
      .replaceAll('&mdash;', '—');
  out = out.replaceAllMapped(RegExp(r'&#(\d+);'), (m) {
    final code = int.tryParse(m.group(1)!);
    if (code == null || code < 0 || code > 0x10FFFF) return m.group(0)!;
    return String.fromCharCode(code);
  });
  out = out.replaceAllMapped(RegExp(r'&#x([0-9a-fA-F]+);'), (m) {
    final code = int.tryParse(m.group(1)!, radix: 16);
    if (code == null || code < 0 || code > 0x10FFFF) return m.group(0)!;
    return String.fromCharCode(code);
  });
  return out;
}
