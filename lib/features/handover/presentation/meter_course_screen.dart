/// Zähler-Verlaufskurve (Paket 3): alle Ablesungen desselben Zählers
/// (Typ + Zählernummer) über die Übergaben einer Wohnung hinweg, mit
/// Verbrauchsdifferenzen und einer eigenen Liniendiagramm-Zeichnung
/// (CustomPainter, keine Chart-Dependency).
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/validation.dart';
import '../domain/meter_course.dart';
import 'meters_screen.dart' show meterTypeLabelLocalized;

final meterCoursesProvider =
    FutureProvider.family<List<MeterCourse>, String>((ref, handoverId) async {
  final dao = ref.watch(handoverDaoProvider);
  final handover = await dao.getHandover(handoverId);
  if (handover == null) return const [];
  final related = await dao.relatedHandovers(handover);
  final inputs = <MeterPointInput>[];
  for (final h in related) {
    for (final m in await dao.metersOf(h.id)) {
      inputs.add(MeterPointInput(
        meterId: m.id,
        handoverId: h.id,
        dateMillis: h.handoverDate,
        type: m.type,
        meterNumber: m.meterNumber,
        unit: m.unit,
        currentValue: m.currentValue,
      ));
    }
  }
  return buildMeterCourses(inputs);
});

class MeterCourseScreen extends ConsumerWidget {
  const MeterCourseScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final courses = ref.watch(meterCoursesProvider(handoverId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.metersCourseTitle)),
      body: AsyncValueView<List<MeterCourse>>(
        value: courses,
        emptyText: l10n.metersCourseEmpty,
        onRetry: () => ref.invalidate(meterCoursesProvider(handoverId)),
        data: (items) => ListView(
          children: [
            for (final course in items)
              Card(
                margin: const EdgeInsets.all(12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${meterTypeLabelLocalized(l10n, course.type)}'
                        '${course.meterNumber.isNotEmpty ? ' · ${l10n.metersNumberSuffix(course.meterNumber)}' : ''}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 140,
                        width: double.infinity,
                        child: CustomPaint(
                          painter: MeterChartPainter(
                            course: course,
                            lineColor:
                                Theme.of(context).colorScheme.primary,
                            pointColor:
                                Theme.of(context).colorScheme.secondary,
                            gridColor: Theme.of(context)
                                .colorScheme
                                .outlineVariant,
                          ),
                        ),
                      ),
                      Text(
                        '${l10n.metersCourseMinMax(canonicalNumber(course.maxValue), canonicalNumber(course.minValue), course.unit)}'
                        '${course.totalDelta != null ? ' · ${l10n.metersCourseTotal('${course.totalDelta! >= 0 ? '+' : ''}${canonicalNumber(course.totalDelta!)}', course.unit)}' : ''}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const Divider(),
                      for (final point in course.points)
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.speed_outlined),
                          title: Text(
                            '${canonicalNumber(point.value)} ${course.unit}',
                          ),
                          subtitle: Text(
                            formatDate(DateTime.fromMillisecondsSinceEpoch(
                                point.dateMillis), l10n.localeName),
                          ),
                          trailing: point.deltaFromPrevious == null
                              ? Text(l10n.metersCourseStartValue)
                              : Text(
                                  '${point.deltaFromPrevious! >= 0 ? '+' : ''}'
                                  '${canonicalNumber(point.deltaFromPrevious!)} ${course.unit}',
                                ),
                        ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Einfache Liniendiagramm-Zeichnung: Punkte über der Zeitachse
/// (Index-basiert, gleichmäßig verteilt), Werte Min/Max-normiert
/// aus der Domain-Berechnung ([MeterCoursePoint.normalized]).
class MeterChartPainter extends CustomPainter {
  const MeterChartPainter({
    required this.course,
    required this.lineColor,
    required this.pointColor,
    required this.gridColor,
  });

  final MeterCourse course;
  final Color lineColor;
  final Color pointColor;
  final Color gridColor;

  @override
  void paint(Canvas canvas, Size size) {
    final points = course.points;
    if (points.isEmpty) return;
    const pad = 10.0;
    final width = size.width - pad * 2;
    final height = size.height - pad * 2;

    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;
    for (final fraction in [0.0, 0.5, 1.0]) {
      final y = pad + height * fraction;
      canvas.drawLine(Offset(pad, y), Offset(pad + width, y), gridPaint);
    }
    if (points.length == 1) {
      final center = Offset(pad + width / 2, pad + height / 2);
      canvas.drawCircle(
        center,
        4,
        Paint()..color = pointColor,
      );
      return;
    }
    final offsets = <Offset>[
      for (var i = 0; i < points.length; i++)
        Offset(
          pad + width * (i / (points.length - 1)),
          pad + height * (1 - points[i].normalized),
        ),
    ];
    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    final path = Path()..moveTo(offsets.first.dx, offsets.first.dy);
    for (final o in offsets.skip(1)) {
      path.lineTo(o.dx, o.dy);
    }
    canvas.drawPath(path, linePaint);
    final dotPaint = Paint()..color = pointColor;
    for (final o in offsets) {
      canvas.drawCircle(o, 3.5, dotPaint);
    }
  }

  @override
  bool shouldRepaint(MeterChartPainter oldDelegate) =>
      oldDelegate.course != course ||
      oldDelegate.lineColor != lineColor ||
      oldDelegate.pointColor != pointColor ||
      oldDelegate.gridColor != gridColor;
}
