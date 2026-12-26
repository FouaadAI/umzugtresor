/// Datums- und Fristenlogik (reines Dart, ohne Zeitzonen-Nebenwirkungen:
/// alle Berechnungen auf Tagesebene in lokaler Zeit).
library;

/// Normalisiert auf den Tagesanfang (lokale Zeit).
DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Ganze Tage von [from] bis [to] (negativ, wenn [to] in der Vergangenheit liegt).
int daysUntil(DateTime from, DateTime to) {
  final a = dateOnly(from);
  final b = dateOnly(to);
  return b.difference(a).inDays;
}

/// Fälligkeitsdatum eines Checklistenpunkts: Umzugstag + Offset in Tagen.
/// Der Offset darf negativ (vorher), 0 (am Tag) oder positiv (nachher) sein.
DateTime checklistDueDate(DateTime movingDay, int daysOffset) {
  final base = dateOnly(movingDay);
  return DateTime(base.year, base.month, base.day + daysOffset);
}

/// Einheiten der Kündigungsfrist (Spalte `notice_period_unit`, Schema v3).
const String noticeUnitDays = 'days';
const String noticeUnitWeeks = 'weeks';
const String noticeUnitMonths = 'months';

/// Deutsche Bezeichnung einer Fristen-Einheit.
String noticePeriodUnitLabel(String unit) {
  switch (unit) {
    case noticeUnitWeeks:
      return 'Wochen';
    case noticeUnitMonths:
      return 'Monate';
    default:
      return 'Tage';
  }
}

/// Gestaffelte Erinnerungsreihe für den Kündigungstag (Spezifikation §12):
/// 90/60/30/14/7/1 Tage vorher — zusätzlich zur einstellbaren Reihe für
/// das Enddatum.
const List<int> noticeLeadDaysStaggered = [90, 60, 30, 14, 7, 1];

/// Zieht [months] Kalendermonate von [date] ab: gleicher Tag im Zielmonat,
/// fällt der Tag dort aus (z. B. 31. in einem kürzeren Monat), gilt der
/// Monatsletzte. Negative Werte addieren Monate.
DateTime subtractCalendarMonths(DateTime date, int months) {
  final base = dateOnly(date);
  final totalMonths = base.year * 12 + (base.month - 1) - months;
  final year = totalMonths ~/ 12;
  final month = totalMonths % 12 + 1;
  final lastDay = DateTime(year, month + 1, 0).day;
  final day = base.day <= lastDay ? base.day : lastDay;
  return DateTime(year, month, day);
}

/// Letzter Kündigungstermin: Vertragsende minus Kündigungsfrist.
/// [noticePeriodDays] ist der Zahlenwert der Frist, [noticePeriodUnit]
/// ihre Einheit (`days`|`weeks`|`months`, Schema v3): Wochen zählen
/// 7 × Tage, Monate rechnen kalendarisch (siehe [subtractCalendarMonths]).
/// Ohne Einheiten-Angabe gilt wie bisher die Tagesfrist.
DateTime noticeDeadline({
  required DateTime contractEnd,
  required int noticePeriodDays,
  String noticePeriodUnit = noticeUnitDays,
}) {
  final end = dateOnly(contractEnd);
  switch (noticePeriodUnit) {
    case noticeUnitWeeks:
      return DateTime(end.year, end.month, end.day - noticePeriodDays * 7);
    case noticeUnitMonths:
      return subtractCalendarMonths(end, noticePeriodDays);
    default:
      return DateTime(end.year, end.month, end.day - noticePeriodDays);
  }
}

/// Erinnerungsdatum einer benutzerdefinierten Erinnerung (Schema v4,
/// §12): [value] Einheiten ([unit]: `days`|`weeks`|`months`) vor dem
/// Ankerdatum [anchorDate]. Tage/Wochen rechnen direkt (Woche = 7 Tage),
/// Monate kalendarisch über [subtractCalendarMonths] (Monatsende und
/// Schaltjahr sicher). Negative Werte erinnern nach dem Ankerdatum.
DateTime reminderDate(DateTime anchorDate, int value, String unit) {
  final base = dateOnly(anchorDate);
  switch (unit) {
    case noticeUnitWeeks:
      return DateTime(base.year, base.month, base.day - value * 7);
    case noticeUnitMonths:
      return subtractCalendarMonths(base, value);
    default:
      return DateTime(base.year, base.month, base.day - value);
  }
}

/// Bereichsprofile für den DatePicker (`pickDate` in der UI): Je nach
/// fachlichem Feld sind sehr alte Daten (Geburtstage), lang laufende
/// Verträge oder nur ein Fenster um heute sinnvoll.
enum DateRangeProfile {
  /// Geburtsdaten und sonstige Vergangenheitsdaten: 1900 bis heute.
  birthOrPast,

  /// Vertragsdaten (Beginn/Ende, Ablauf): 2000 bis heute + 50 Jahre.
  contract,

  /// Ereignisdaten (Übergabe, Umzugstag): heute − 50 bis heute + 50 Jahre.
  event,
}

/// (firstDate, lastDate) eines [DateRangeProfile] relativ zu [now],
/// auf Tagesebene. Ohne Profil gilt der weite Standardbereich
/// 1900 bis heute + 50 Jahre.
({DateTime firstDate, DateTime lastDate}) dateRangeForProfile(
  DateRangeProfile? profile,
  DateTime now,
) {
  final today = dateOnly(now);
  switch (profile) {
    case DateRangeProfile.birthOrPast:
      return (firstDate: DateTime(1900), lastDate: today);
    case DateRangeProfile.contract:
      return (
        firstDate: DateTime(2000),
        lastDate: DateTime(today.year + 50, today.month, today.day),
      );
    case DateRangeProfile.event:
      return (
        firstDate: DateTime(today.year - 50, today.month, today.day),
        lastDate: DateTime(today.year + 50, today.month, today.day),
      );
    case null:
      return (
        firstDate: DateTime(1900),
        lastDate: DateTime(today.year + 50, today.month, today.day),
      );
  }
}

/// Klemmt [date] (Tagesebene) in den Bereich [firstDate]..[lastDate].
/// Ein `initialDate` außerhalb des Bereichs würde im DatePicker einen
/// Assertion-Fehler auslösen (z. B. Altdaten) — deshalb immer klemmen.
DateTime clampToDateRange(
  DateTime date,
  DateTime firstDate,
  DateTime lastDate,
) {
  final d = dateOnly(date);
  final first = dateOnly(firstDate);
  final last = dateOnly(lastDate);
  if (d.isBefore(first)) return first;
  if (d.isAfter(last)) return last;
  return d;
}

/// Ob ein Datum (Tagesebene) bereits verstrichen ist.
bool isOverdue(DateTime from, DateTime date) => daysUntil(from, date) < 0;

/// Menschenlesbarer Fristenstatus ohne negative Tagesanzeige:
/// "fällig", "heute", "morgen" oder "in X Tagen" / "vor X Tagen fällig".
String deadlineLabel(DateTime from, DateTime date) {
  final d = daysUntil(from, date);
  if (d < 0) return 'Frist verstrichen (vor ${-d} Tagen)';
  if (d == 0) return 'heute fällig';
  if (d == 1) return 'morgen fällig';
  return 'in $d Tagen fällig';
}
