/// Asset-basierte Begriffshilfe (Spezifikation §10.17/§10.20): lädt die
/// gebündelte, rein lokale Datendatei `assets/l10n/term_aid.json`.
///
/// Die Datei wird aus den gepflegten Tabellen in `tool/l10n/term_aid/`
/// erzeugt (Build-Skript `build_term_aid.py`, Vollständigkeitsprüfung).
/// Es werden ausschließlich kuratierte Einträge ausgeliefert — fehlende
/// Einträge werden nie erfunden (Vertragsvorgabe des Ports).
library;

import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../contracts/l10n/term_aid.dart';

/// Rohdaten eines Begriffs im Asset (deutscher Begriff + Erklärung +
/// kuratierte Übersetzungen je Sprache).
class TermAidTermData {
  const TermAidTermData({
    required this.id,
    required this.category,
    required this.germanTerm,
    required this.germanExplanation,
    required this.translations,
  });

  final String id;
  final String category;
  final String germanTerm;
  final String germanExplanation;

  /// Sprachschlüssel (z. B. `en`, `sr_Latn`) → Übersetzung + Kontextsatz.
  final Map<String, TermAidText> translations;
}

/// Übersetzung + Kontextsatz eines Begriffs in einer Sprache.
class TermAidText {
  const TermAidText({required this.translation, required this.context});

  final String translation;
  final String context;
}

/// Lädt die Begriffshilfe aus dem App-Asset.
class AssetTermAidPort implements TermAidPort {
  AssetTermAidPort({this.assetPath = 'assets/l10n/term_aid.json'});

  /// Pfad des gebündelten Daten-Assets.
  final String assetPath;

  List<TermAidTermData>? _cache;

  Future<List<TermAidTermData>> _load() async {
    final cached = _cache;
    if (cached != null) return cached;
    final raw = await rootBundle.loadString(assetPath);
    final entries = parseTermAidJson(raw);
    _cache = entries;
    return entries;
  }

  /// Baut den Vertragseintrag für eine Sprache. Für Deutsch ist die
  /// „Übersetzung" der Begriff selbst und der Kontext die deutsche
  /// Erklärung. Fehlt eine kuratierte Übersetzung, gibt es keinen
  /// Eintrag (null) — nie eine erfundene.
  TermAidEntry? _entryFor(TermAidTermData data, String targetLanguage) {
    if (targetLanguage == 'de') {
      return TermAidEntry(
        termDe: data.germanTerm,
        translation: data.germanTerm,
        context: data.germanExplanation,
        targetLanguage: 'de',
        category: data.category,
      );
    }
    final text = data.translations[targetLanguage];
    if (text == null) return null;
    return TermAidEntry(
      termDe: data.germanTerm,
      translation: text.translation,
      context: text.context,
      targetLanguage: targetLanguage,
      category: data.category,
    );
  }

  @override
  Future<List<String>> availableLanguages() async {
    final languages = <String>{'de'};
    for (final data in await _load()) {
      languages.addAll(data.translations.keys);
    }
    return languages.toList()..sort();
  }

  @override
  Future<TermAidEntry?> entryFor({
    required String termDe,
    required String targetLanguage,
  }) async {
    final needle = termDe.trim().toLowerCase();
    if (needle.isEmpty) return null;
    for (final data in await _load()) {
      if (data.germanTerm.toLowerCase() == needle || data.id == needle) {
        return _entryFor(data, targetLanguage);
      }
    }
    return null;
  }

  @override
  Future<List<TermAidEntry>> search({
    required String targetLanguage,
    required String query,
  }) async {
    final needle = query.trim().toLowerCase();
    final result = <TermAidEntry>[];
    for (final data in await _load()) {
      final entry = _entryFor(data, targetLanguage);
      if (entry == null) continue;
      if (needle.isEmpty ||
          entry.termDe.toLowerCase().contains(needle) ||
          entry.translation.toLowerCase().contains(needle)) {
        result.add(entry);
      }
    }
    return result;
  }
}

/// Parst das Begriffshilfe-JSON (auch direkt in Tests nutzbar).
List<TermAidTermData> parseTermAidJson(String raw) {
  final decoded = jsonDecode(raw) as Map<String, dynamic>;
  final terms = decoded['terms'] as List<dynamic>? ?? const [];
  return terms.map((rawEntry) {
    final entry = rawEntry as Map<String, dynamic>;
    final translations = <String, TermAidText>{};
    final rawTranslations =
        entry['translations'] as Map<String, dynamic>? ?? const {};
    rawTranslations.forEach((locale, rawText) {
      final text = rawText as Map<String, dynamic>;
      translations[locale] = TermAidText(
        translation: text['translation'] as String? ?? '',
        context: text['context'] as String? ?? '',
      );
    });
    return TermAidTermData(
      id: entry['id'] as String,
      category: entry['category'] as String? ?? '',
      germanTerm: entry['term'] as String,
      germanExplanation: entry['germanExplanation'] as String? ?? '',
      translations: translations,
    );
  }).toList();
}
