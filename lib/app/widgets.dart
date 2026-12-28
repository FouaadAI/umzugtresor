/// Gemeinsame UI-Bausteine: Async-Zustände (Laden/Inhalt/Leer/Fehler,
/// Spezifikation §4.4), Bestätigungsdialoge, Formular-Helfer.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/utils/dates.dart';
import '../core/utils/money.dart';
import '../core/utils/text_stats.dart';
import '../core/utils/user_error.dart';

/// Zeigt einen AsyncValue mit den vier Standardzuständen an.
class AsyncValueView<T> extends StatelessWidget {
  const AsyncValueView({
    super.key,
    required this.value,
    required this.data,
    required this.emptyText,
    this.onRetry,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final String emptyText;
  final VoidCallback? onRetry;

  bool _isEmpty(T v) {
    if (v is List) return v.isEmpty;
    if (v == null) return true;
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return value.when(
      data: (v) {
        if (_isEmpty(v)) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                emptyText,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          );
        }
        return data(v);
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 40),
              const SizedBox(height: 12),
              Text(
                'Etwas ist schiefgegangen.\n${userErrorText(error)}',
                textAlign: TextAlign.center,
              ),
              if (onRetry != null) ...[
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: onRetry,
                  child: const Text('Erneut versuchen'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Bestätigungsdialog für destruktive Aktionen. Der Text benennt die
/// Folgen (Spezifikation N10).
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'Löschen',
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Abbrechen'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: FilledButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.error,
            foregroundColor: Theme.of(context).colorScheme.onError,
          ),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Zeigt eine kurze Rückmeldung (SnackBar).
void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Textfeld für Geldbeträge (deutsches Format). Liefert beim Speichern
/// Cent über [onSavedCents].
class MoneyField extends StatelessWidget {
  const MoneyField({
    super.key,
    required this.label,
    required this.controller,
    this.allowNegative = false,
  });

  final String label;
  final TextEditingController controller;
  final bool allowNegative;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
        signed: true,
      ),
      decoration: InputDecoration(labelText: label, suffixText: '€'),
      validator: (value) {
        if (value == null || value.trim().isEmpty) return 'Bitte Betrag eingeben';
        final cents = parseGermanAmountToCents(value);
        if (cents == null) return 'Kein gültiger Betrag (z. B. 12,50)';
        if (!allowNegative && cents < 0) return 'Betrag darf nicht negativ sein';
        return null;
      },
    );
  }
}

/// Initialwert eines MoneyField aus Cent.
String moneyControllerText(int? cents) =>
    cents == null ? '' : formatCentsDe(cents);

/// Live-Kennzahlen unter einem Freitextfeld (v1.8.1, §10.18):
/// „1.234 Zeichen · 210 Wörter · 12 Zeilen", bei jeder Eingabe
/// aktualisiert. Lange Texte wirken in Feldern sonst abgeschnitten,
/// obwohl sie vollständig gespeichert und exportiert werden — der
/// Zähler macht den wahren Umfang sichtbar. Mit [minChars] bleibt
/// die Zeile bei kurzen Texten unsichtbar (z. B. kurze Absätze).
class LiveTextStats extends StatelessWidget {
  const LiveTextStats({
    super.key,
    required this.controller,
    this.minChars = 0,
  });

  final TextEditingController controller;

  /// Erst ab dieser Zeichenanzahl wird die Zeile gezeigt.
  final int minChars;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        if (value.text.length < minChars) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            formatTextStats(value.text),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        );
      },
    );
  }
}

/// Aufklappbare Volltext-Vorschau (v1.8.1, §10.18): Zeigt einen
/// langen Text zunächst gekürzt und auf Wunsch vollständig in einem
/// eigenen, scrollbar begrenzten Bereich — damit an jeder Stelle
/// prüfbar ist, dass der komplette Text vorhanden ist und
/// exportiert wird, statt nur der sichtbare Ausschnitt.
class ExpandableTextPreview extends StatefulWidget {
  const ExpandableTextPreview({
    super.key,
    required this.text,
    this.collapsedLines = 4,
  });

  final String text;

  /// Zeilen im eingeklappten Zustand.
  final int collapsedLines;

  @override
  State<ExpandableTextPreview> createState() => _ExpandableTextPreviewState();
}

class _ExpandableTextPreviewState extends State<ExpandableTextPreview> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final text = widget.text;
    if (text.isEmpty) return const SizedBox.shrink();
    final lineCount = countLines(text);
    // Kurze Texte brauchen keinen Klapp-Mechanismus.
    if (lineCount <= widget.collapsedLines && text.length <= 240) {
      return Text(text);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_expanded)
          Container(
            constraints: const BoxConstraints(maxHeight: 260),
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: SingleChildScrollView(
              child: SelectableText(text),
            ),
          )
        else
          Text(
            text,
            maxLines: widget.collapsedLines,
            overflow: TextOverflow.ellipsis,
          ),
        TextButton.icon(
          onPressed: () => setState(() => _expanded = !_expanded),
          icon: Icon(
            _expanded ? Icons.expand_less : Icons.expand_more,
            size: 18,
          ),
          label: Text(
            _expanded ? 'Weniger anzeigen' : 'Volltext anzeigen',
          ),
        ),
      ],
    );
  }
}

/// Abschnittsüberschrift in Listen/Formularen.
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}

/// Datumsanzeige TT.MM.JJJJ.
String formatDateLabel(DateTime? date) {
  if (date == null) return '—';
  return '${date.day.toString().padLeft(2, '0')}.'
      '${date.month.toString().padLeft(2, '0')}.${date.year}';
}

/// Öffnet einen DatePicker und gibt das gewählte Datum zurück.
/// Der wählbare Bereich folgt dem [profile] (siehe [DateRangeProfile]);
/// ohne Profil gilt der weite Standardbereich. [initial] wird immer in
/// den Bereich geklemmt, damit Altdaten außerhalb keinen Fehler auslösen.
Future<DateTime?> pickDate(
  BuildContext context, {
  DateTime? initial,
  DateRangeProfile? profile,
}) {
  final now = DateTime.now();
  final range = dateRangeForProfile(profile, now);
  return showDatePicker(
    context: context,
    initialDate: clampToDateRange(
      initial ?? now,
      range.firstDate,
      range.lastDate,
    ),
    firstDate: range.firstDate,
    lastDate: range.lastDate,
  );
}
