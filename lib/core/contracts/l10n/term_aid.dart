/// Begriffshilfe (Schnittstellen-Vorbereitung in Paket 4 —
/// vorbereitet, nicht gebaut).
///
/// Die Begriffshilfe erklärt deutsche Alltags- und Behördenbegriffe
/// rund um Umzug und Wohnen in der Sprache der Nutzerin bzw. des
/// Nutzers: deutscher Begriff, Übersetzung, kurzer Kontextsatz.
/// Dieses Paket liefert nur das Modell und den Lookup-Port — keine
/// Inhalte, keine Verdrahtung in der App. Die Inhalte entstehen mit
/// dem Lokalisierungs-Paket als kuratierte, geprüfte Datensätze
/// (keine Maschinenübersetzung zur Laufzeit, kein Netzwerk).
library;

import 'dart:convert';

/// Ein Eintrag der Begriffshilfe.
class TermAidEntry {
  const TermAidEntry({
    required this.termDe,
    required this.translation,
    required this.context,
    required this.targetLanguage,
    this.category = '',
  });

  /// Der deutsche Begriff, wie er auf Bescheiden, Verträgen und
  /// Formularen steht (z. B. „Kaution“, „Übergabeprotokoll“).
  final String termDe;

  /// Übersetzung des Begriffs in [targetLanguage].
  final String translation;

  /// Kurzer Kontext-/Erklärsatz in [targetLanguage]: was der Begriff
  /// im Umzugs-/Wohnalltag bedeutet (keine Rechtsberatung).
  final String context;

  /// Sprache von [translation] und [context] als BCP-47-Code
  /// (z. B. `ar`, `tr`, `uk`).
  final String targetLanguage;

  /// Grobe Kategorie (z. B. `vertrag`, `behoerde`, `geld`) für
  /// Gruppierung in der späteren UI; darf leer sein.
  final String category;

  Map<String, dynamic> toJson() => {
    'termDe': termDe,
    'translation': translation,
    'context': context,
    'targetLanguage': targetLanguage,
    if (category.isNotEmpty) 'category': category,
  };

  factory TermAidEntry.fromJson(Map<String, dynamic> json) {
    final termDe = json['termDe'];
    final translation = json['translation'];
    final context = json['context'];
    final targetLanguage = json['targetLanguage'];
    if (termDe is! String ||
        translation is! String ||
        context is! String ||
        targetLanguage is! String) {
      throw const FormatException('TermAidEntry unvollständig.');
    }
    final category = json['category'];
    return TermAidEntry(
      termDe: termDe,
      translation: translation,
      context: context,
      targetLanguage: targetLanguage,
      category: category is String ? category : '',
    );
  }

  String encode() => jsonEncode(toJson());

  factory TermAidEntry.decode(String source) =>
      TermAidEntry.fromJson(jsonDecode(source) as Map<String, dynamic>);

  @override
  bool operator ==(Object other) =>
      other is TermAidEntry &&
      other.termDe == termDe &&
      other.translation == translation &&
      other.context == context &&
      other.targetLanguage == targetLanguage &&
      other.category == category;

  @override
  int get hashCode =>
      Object.hash(termDe, translation, context, targetLanguage, category);

  @override
  String toString() => 'TermAidEntry($termDe → $targetLanguage)';
}

/// Lookup-Port der Begriffshilfe. Die spätere Implementierung liest
/// kuratierte lokale Daten (gebündelt oder in der App-Datenbank) —
/// vollständig offline, ohne Laufzeit-Übersetzungsdienst.
abstract interface class TermAidPort {
  /// Zielsprachen, für die Einträge vorliegen (BCP-47-Codes).
  Future<List<String>> availableLanguages();

  /// Der Eintrag zu einem deutschen Begriff in einer Zielsprache
  /// oder `null`, wenn es keinen kuratierten Eintrag gibt. Ein
  /// fehlender Eintrag wird nie durch eine erfundene Übersetzung
  /// ersetzt.
  Future<TermAidEntry?> entryFor({
    required String termDe,
    required String targetLanguage,
  });

  /// Freie Suche: Einträge einer Zielsprache, deren deutscher Begriff
  /// oder deren Übersetzung [query] enthält (Groß-/Kleinschreibung
  /// unerheblich). Leere Trefferliste statt Fallback-Erfindungen.
  Future<List<TermAidEntry>> search({
    required String targetLanguage,
    required String query,
  });
}
