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

/// Letzter Kündigungstermin: Vertragsende minus Kündigungsfrist in Tagen.
DateTime noticeDeadline({
  required DateTime contractEnd,
  required int noticePeriodDays,
}) {
  final end = dateOnly(contractEnd);
  return DateTime(end.year, end.month, end.day - noticePeriodDays);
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
