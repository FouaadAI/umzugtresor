/// Zähler-Verlauf (Paket 3): reine Berechnung über die Ablesungen
/// desselben Zählers (Typ + Zählernummer) über alle Übergaben einer
/// Wohnung hinweg — Sortierung, Verbrauchsdifferenzen zwischen
/// aufeinanderfolgenden Ablesungen und Min/Max-Normierung für die
/// Liniendiagramm-Zeichnung (eigene Kurve, keine Chart-Dependency).
library;

/// Eine Ablesung als Verlauf-Eingabe.
class MeterPointInput {
  const MeterPointInput({
    required this.meterId,
    required this.handoverId,
    required this.dateMillis,
    required this.type,
    required this.meterNumber,
    required this.unit,
    required this.currentValue,
  });

  final String meterId;
  final String handoverId;
  final int dateMillis;
  final String type;
  final String meterNumber;
  final String unit;
  final double currentValue;
}

/// Ein Punkt der Verlaufskurve mit Differenz zum Vorgänger.
class MeterCoursePoint {
  const MeterCoursePoint({
    required this.input,
    required this.deltaFromPrevious,
    required this.normalized,
  });

  final MeterPointInput input;

  /// Verbrauch seit der vorherigen Ablesung; null beim ersten Punkt.
  /// Kann bei Zählertausch/Rücklauf negativ sein — wird nicht versteckt.
  final double? deltaFromPrevious;

  /// Auf 0..1 normierter Wert für die Kurvenzeichnung (Min = 0, Max = 1;
  /// bei Min == Max liegt der Punkt in der Mitte, 0.5).
  final double normalized;

  double get value => input.currentValue;
  int get dateMillis => input.dateMillis;
}

/// Verlauf eines Zählers (Gruppe aus Typ + Zählernummer).
class MeterCourse {
  const MeterCourse({
    required this.type,
    required this.meterNumber,
    required this.unit,
    required this.points,
    required this.minValue,
    required this.maxValue,
  });

  final String type;
  final String meterNumber;
  final String unit;
  final List<MeterCoursePoint> points;
  final double minValue;
  final double maxValue;

  /// Gesamtveränderung erster → letzter Stand (null bei < 2 Punkten).
  double? get totalDelta => points.length < 2
      ? null
      : points.last.value - points.first.value;
}

String meterCourseKey(String type, String meterNumber) =>
    '${type.trim().toLowerCase()}|${meterNumber.trim().toLowerCase()}';

/// Gruppiert Ablesungen nach Zähler, sortiert sie chronologisch und
/// berechnet Differenzen + Normierung. Gruppen sind nach Typ und
/// Zählernummer sortiert.
List<MeterCourse> buildMeterCourses(List<MeterPointInput> inputs) {
  final byKey = <String, List<MeterPointInput>>{};
  for (final input in inputs) {
    byKey
        .putIfAbsent(meterCourseKey(input.type, input.meterNumber), () => [])
        .add(input);
  }
  final courses = <MeterCourse>[];
  for (final group in byKey.values) {
    final sorted = [...group]..sort((a, b) {
        final byDate = a.dateMillis.compareTo(b.dateMillis);
        return byDate != 0 ? byDate : a.meterId.compareTo(b.meterId);
      });
    var minValue = sorted.first.currentValue;
    var maxValue = sorted.first.currentValue;
    for (final p in sorted) {
      if (p.currentValue < minValue) minValue = p.currentValue;
      if (p.currentValue > maxValue) maxValue = p.currentValue;
    }
    final span = maxValue - minValue;
    final points = <MeterCoursePoint>[];
    for (var i = 0; i < sorted.length; i++) {
      final p = sorted[i];
      points.add(MeterCoursePoint(
        input: p,
        deltaFromPrevious:
            i == 0 ? null : p.currentValue - sorted[i - 1].currentValue,
        normalized: span == 0 ? 0.5 : (p.currentValue - minValue) / span,
      ));
    }
    courses.add(MeterCourse(
      type: sorted.first.type,
      meterNumber: sorted.first.meterNumber,
      unit: sorted.first.unit,
      points: points,
      minValue: minValue,
      maxValue: maxValue,
    ));
  }
  courses.sort((a, b) {
    final byType = a.type.compareTo(b.type);
    return byType != 0 ? byType : a.meterNumber.compareTo(b.meterNumber);
  });
  return courses;
}
