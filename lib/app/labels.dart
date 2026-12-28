/// Anzeige-Labels, die Übersetzungen brauchen (Spezifikation §10.20):
/// Fristen-Status, Fristen-Einheiten und die Text-Kennzahlen-Zeile.
/// Die reine Logik (Tageszählung, Zähler) bleibt in `core/utils`.
library;

import '../core/utils/dates.dart';
import '../core/utils/text_stats.dart';
import '../l10n/generated/app_localizations.dart';

/// Menschenlesbarer Fristenstatus ohne negative Tagesanzeige:
/// „fällig", „heute", „morgen" oder „in X Tagen" / „vor X Tagen".
String deadlineLabel(AppLocalizations l10n, DateTime from, DateTime date) {
  final d = daysUntil(from, date);
  if (d < 0) return l10n.deadlineOverdue(-d);
  if (d == 0) return l10n.deadlineToday;
  if (d == 1) return l10n.deadlineTomorrow;
  return l10n.deadlineInDays(d);
}

/// Bezeichnung einer Fristen-Einheit (`days`|`weeks`|`months`).
String noticePeriodUnitLabel(AppLocalizations l10n, String unit) {
  switch (unit) {
    case noticeUnitWeeks:
      return l10n.unitWeeks;
    case noticeUnitMonths:
      return l10n.unitMonths;
    default:
      return l10n.unitDays;
  }
}

/// Kompakte Kennzahlen-Zeile, z. B. „1.234 Zeichen · 210 Wörter ·
/// 12 Zeilen" in der jeweils aktiven Sprache. Leerer Text ergibt
/// die lokalisierte Null-Zeichen-Angabe.
String textStatsLine(AppLocalizations l10n, String text) {
  final chars = countCharacters(text);
  if (chars == 0) return l10n.statsZeroChars;
  return l10n.statsLine(chars, countLines(text), countWords(text));
}
