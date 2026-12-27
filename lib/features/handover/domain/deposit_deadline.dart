/// Merkposten-Logik zum Kautions-Safe (Paket 3): berechnet aus den
/// Kautionen einer Übergabe die nächste offene Frist — reine Anzeige,
/// keine Erinnerungs-Logik (Erinnerungen laufen über ReminderSync).
library;

import '../../../core/database/database.dart';

/// Die nächste offene Kautions-Frist einer Übergabe.
class DepositDeadlineInfo {
  const DepositDeadlineInfo({
    required this.depositId,
    required this.kind,
    required this.dateMillis,
    required this.daysFromNow,
  });

  final String depositId;

  /// return | utilities
  final String kind;
  final int dateMillis;

  /// Kalendertage ab heute (negativ = überfällig).
  final int daysFromNow;

  bool get isOverdue => daysFromNow < 0;

  String get kindLabel =>
      kind == 'return' ? 'Kautions-Rückzahlung' : 'Nebenkostenabrechnung';
}

int _dayStartMillis(int millis) {
  final d = DateTime.fromMillisecondsSinceEpoch(millis);
  return DateTime(d.year, d.month, d.day).millisecondsSinceEpoch;
}

/// Nächste offene Frist über alle [deposits]: Rückzahlungsfristen
/// zählen nur, solange die Kaution nicht vollständig zurückgezahlt
/// ist; Nebenkosten-Fristen immer. „Nächste" = kleinster Abstand zu
/// heute (überfällige Fristen kommen zuerst). Null ohne Fristen.
DepositDeadlineInfo? nextDepositDeadline(
  List<DepositRow> deposits, {
  DateTime? now,
}) {
  final today = _dayStartMillis((now ?? DateTime.now()).millisecondsSinceEpoch);
  DepositDeadlineInfo? best;
  void consider(String depositId, String kind, int? dateMillis) {
    if (dateMillis == null) return;
    final days = (_dayStartMillis(dateMillis) - today) ~/ Duration.millisecondsPerDay;
    final info = DepositDeadlineInfo(
      depositId: depositId,
      kind: kind,
      dateMillis: dateMillis,
      daysFromNow: days,
    );
    if (best == null || info.daysFromNow < best!.daysFromNow) best = info;
  }

  for (final deposit in deposits) {
    if (deposit.returnStatus != 'returned') {
      consider(deposit.id, 'return', deposit.returnDueDate);
    }
    consider(deposit.id, 'utilities', deposit.utilitiesDueDate);
  }
  return best;
}

/// Anzeigezeile zum Merkposten, z. B. für die Detailansicht.
String depositDeadlineLabel(DepositDeadlineInfo info) {
  final date = DateTime.fromMillisecondsSinceEpoch(info.dateMillis);
  final dateLabel = '${date.day.toString().padLeft(2, '0')}.'
      '${date.month.toString().padLeft(2, '0')}.${date.year}';
  final when = info.daysFromNow == 0
      ? 'heute fällig'
      : info.daysFromNow == 1
          ? 'morgen fällig'
          : info.daysFromNow > 1
              ? 'in ${info.daysFromNow} Tagen fällig'
              : info.daysFromNow == -1
                  ? 'seit 1 Tag überfällig'
                  : 'seit ${-info.daysFromNow} Tagen überfällig';
  return '${info.kindLabel}: $dateLabel ($when)';
}
