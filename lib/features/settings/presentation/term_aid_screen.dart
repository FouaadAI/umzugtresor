/// Begriffshilfe Deutsch (Spezifikation §10.17/§10.20).
///
/// Zeigt die kuratierten deutschen Fachbegriffe rund um Miete und Umzug
/// mit Übersetzung und Kontextsatz in der aktuellen UI-Sprache — plus
/// dem deutschen Originalbegriff, damit Nutzer Briefe, Verträge und
/// Behördenpost zuordnen können. Rein lokal, keine Netzverbindung.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../core/utils/user_error.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Schlüssel der Übersetzungen in den Term-Aid-Daten für eine Locale:
/// `sr_Latn` mit Skript-Code, sonst der Sprachcode.
String termAidLocaleKey(Locale locale) {
  final script = locale.scriptCode;
  if (script != null && script.isNotEmpty) {
    return '${locale.languageCode}_$script';
  }
  return locale.languageCode;
}

/// Anzeigename einer Kategorie in der UI-Sprache.
String termAidCategoryLabel(AppLocalizations l10n, String category) {
  switch (category) {
    case 'geld':
      return l10n.termAidCatGeld;
    case 'vertrag':
      return l10n.termAidCatVertrag;
    case 'behoerde':
      return l10n.termAidCatBehoerde;
    case 'uebergabe':
      return l10n.termAidCatUebergabe;
    case 'umzug':
      return l10n.termAidCatUmzug;
    default:
      return l10n.termAidCatAll;
  }
}

class TermAidScreen extends ConsumerStatefulWidget {
  const TermAidScreen({super.key});

  @override
  ConsumerState<TermAidScreen> createState() => _TermAidScreenState();
}

class _TermAidScreenState extends ConsumerState<TermAidScreen> {
  String _query = '';
  String? _category;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final localeKey = termAidLocaleKey(Localizations.localeOf(context));
    final isGerman = localeKey == 'de';
    final entries = ref.watch(termAidEntriesForLanguageProvider(localeKey));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.termAidTitle)),
      body: entries.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              l10n.commonSomethingWrong(userErrorText(error, l10n: l10n)),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        data: (all) {
          final categories = <String>{
            for (final entry in all) entry.category,
          }.toList()
            ..sort();
          final query = _query.trim().toLowerCase();
          final visible = all.where((entry) {
            if (_category != null && entry.category != _category) {
              return false;
            }
            if (query.isEmpty) return true;
            return entry.termDe.toLowerCase().contains(query) ||
                entry.translation.toLowerCase().contains(query);
          }).toList();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(l10n.termAidIntro),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: l10n.termAidSearchHint,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (value) => setState(() => _query = value),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(
                  children: [
                    ChoiceChip(
                      label: Text(l10n.termAidCatAll),
                      selected: _category == null,
                      onSelected: (_) => setState(() => _category = null),
                    ),
                    for (final category in categories) ...[
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: Text(termAidCategoryLabel(l10n, category)),
                        selected: _category == category,
                        onSelected: (_) =>
                            setState(() => _category = category),
                      ),
                    ],
                  ],
                ),
              ),
              Expanded(
                child: visible.isEmpty
                    ? Center(child: Text(l10n.termAidNoResults))
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                        itemCount: visible.length + 1,
                        itemBuilder: (context, index) {
                          if (index == visible.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                l10n.termAidDisclaimer,
                                style: Theme.of(context).textTheme.bodySmall,
                                textAlign: TextAlign.center,
                              ),
                            );
                          }
                          final entry = visible[index];
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (!isGerman) ...[
                                    Text(
                                      entry.translation,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                    const SizedBox(height: 4),
                                  ],
                                  Row(
                                    children: [
                                      const Icon(Icons.translate, size: 16),
                                      const SizedBox(width: 6),
                                      Text(
                                        '${l10n.termAidGermanLabel}: ',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodySmall,
                                      ),
                                      Expanded(
                                        child: Text(
                                          entry.termDe,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleSmall
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(entry.context),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
