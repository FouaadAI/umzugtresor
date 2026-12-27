/// Mängel-Timeline („Beweis-Diff", Paket 3): chronologischer Verlauf
/// aller Mängel einer Wohnung über ihre zusammengehörigen Übergaben
/// (Versionskette, gleicher Umzug/gleiche Adresse) — mit Foto-Zuständen
/// samt Zeitpunkten und den Zustandsänderungen der Räume.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../domain/defect_timeline.dart';
import 'rooms_screen.dart' show roomConditionLabel;

final defectTimelineProvider =
    FutureProvider.family<DefectTimeline, String>((ref, handoverId) async {
  final dao = ref.watch(handoverDaoProvider);
  final handover = await dao.getHandover(handoverId);
  if (handover == null) return const DefectTimeline(entries: [], conditionChanges: []);
  final related = await dao.relatedHandovers(handover);
  final inputs = <TimelineHandoverInput>[];
  for (final h in related) {
    final rooms = await dao.roomsOf(h.id);
    final roomInputs = <TimelineRoomInput>[];
    for (final room in rooms) {
      final defects = await dao.defectsOf(room.id);
      final defectInputs = <TimelineDefectInput>[];
      for (final defect in defects) {
        final photos = await dao.photosOf(defect.id);
        defectInputs.add(TimelineDefectInput(
          defectId: defect.id,
          title: defect.title,
          description: defect.description,
          severity: defect.severity,
          photos: [
            for (final p in photos)
              TimelinePhotoInput(sha256: p.photoSha256, capturedAtMillis: p.createdAt),
          ],
        ));
      }
      roomInputs.add(TimelineRoomInput(
        roomId: room.id,
        name: room.name,
        condition: room.condition,
        defects: defectInputs,
      ));
    }
    inputs.add(TimelineHandoverInput(
      handoverId: h.id,
      type: h.type,
      handoverDateMillis: h.handoverDate,
      rooms: roomInputs,
    ));
  }
  return buildDefectTimeline(inputs);
});

class DefectTimelineScreen extends ConsumerWidget {
  const DefectTimelineScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timeline = ref.watch(defectTimelineProvider(handoverId));
    return Scaffold(
      appBar: AppBar(title: const Text('Mängel-Timeline')),
      body: AsyncValueView<DefectTimeline>(
        value: timeline,
        emptyText: 'Keine Mängel in den Übergaben dieser Wohnung.',
        onRetry: () => ref.invalidate(defectTimelineProvider(handoverId)),
        data: (t) {
          if (t.entries.isEmpty && t.conditionChanges.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Keine Mängel in den Übergaben dieser Wohnung.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return ListView(
            children: [
              if (t.conditionChanges.isNotEmpty) ...[
                const SectionHeader('Raumzustände im Verlauf'),
                for (final change in t.conditionChanges)
                  ListTile(
                    leading: const Icon(Icons.meeting_room_outlined),
                    title: Text(change.roomName),
                    subtitle: Text(
                      '${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(change.dateMillis))}: '
                      '${change.fromCondition == null ? 'erstmals erfasst' : roomConditionLabel(change.fromCondition!)}'
                      ' → ${roomConditionLabel(change.toCondition)}',
                    ),
                    onTap: () =>
                        context.go('/handover/${change.handoverId}/rooms'),
                  ),
                const Divider(),
              ],
              const SectionHeader('Mängel im Verlauf'),
              for (final entry in t.entries)
                Card(
                  child: ExpansionTile(
                    leading: const Icon(Icons.report_problem_outlined),
                    title: Text('${entry.roomName} — ${entry.title}'),
                    subtitle: Text(
                      '${entry.occurrences.length} Erfassung(en), '
                      'zuerst ${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(entry.firstDateMillis))}',
                    ),
                    children: [
                      for (final occ in entry.occurrences)
                        ListTile(
                          leading: Icon(
                            occ.handoverType == 'move_in'
                                ? Icons.login
                                : Icons.logout,
                          ),
                          title: Text(
                            '${occ.handoverType == 'move_in' ? 'Einzug' : 'Auszug'} · '
                            '${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(occ.dateMillis))}',
                          ),
                          subtitle: Text(
                            'Raumzustand: ${roomConditionLabel(occ.roomCondition)} · '
                            'Schwere: ${occ.severity == 'major' ? 'erheblich' : 'gering'}'
                            '${occ.description.isNotEmpty ? '\n${occ.description}' : ''}'
                            '${occ.photos.isEmpty ? '\nKeine Fotos' : ''}'
                            '${[
                              for (final p in occ.photos)
                                '\nFoto ${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(p.capturedAtMillis))} · Hash ${p.sha256.length > 12 ? p.sha256.substring(0, 12) : p.sha256}…',
                            ].join()}',
                          ),
                          isThreeLine: true,
                          onTap: () => context.go(
                            '/handover/${occ.handoverId}/rooms/${occ.roomId}',
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
