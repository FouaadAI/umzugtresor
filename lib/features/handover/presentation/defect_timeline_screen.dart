/// Mängel-Timeline („Beweis-Diff", Paket 3): chronologischer Verlauf
/// aller Mängel einer Wohnung über ihre zusammengehörigen Übergaben
/// (Versionskette, gleicher Umzug/gleiche Adresse) — mit Foto-Zuständen
/// samt Zeitpunkten und den Zustandsänderungen der Räume.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/utils/dates.dart';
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
    final l10n = context.l10n;
    final timeline = ref.watch(defectTimelineProvider(handoverId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.defectsTimelineTitle)),
      body: AsyncValueView<DefectTimeline>(
        value: timeline,
        emptyText: l10n.defectsTimelineEmpty,
        onRetry: () => ref.invalidate(defectTimelineProvider(handoverId)),
        data: (t) {
          if (t.entries.isEmpty && t.conditionChanges.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.defectsTimelineEmpty,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return ListView(
            children: [
              if (t.conditionChanges.isNotEmpty) ...[
                SectionHeader(l10n.defectsRoomConditionsHeader),
                for (final change in t.conditionChanges)
                  ListTile(
                    leading: const Icon(Icons.meeting_room_outlined),
                    title: Text(change.roomName),
                    subtitle: Text(
                      '${formatDate(DateTime.fromMillisecondsSinceEpoch(change.dateMillis), l10n.localeName)}: '
                      '${change.fromCondition == null ? l10n.defectsFirstRecorded : roomConditionLabel(l10n, change.fromCondition!)}'
                      ' → ${roomConditionLabel(l10n, change.toCondition)}',
                    ),
                    onTap: () =>
                        context.go('/handover/${change.handoverId}/rooms'),
                  ),
                const Divider(),
              ],
              SectionHeader(l10n.defectsHeader),
              for (final entry in t.entries)
                Card(
                  child: ExpansionTile(
                    leading: const Icon(Icons.report_problem_outlined),
                    title: Text('${entry.roomName} — ${entry.title}'),
                    subtitle: Text(
                      l10n.defectsOccurrences(
                        entry.occurrences.length,
                        formatDate(DateTime.fromMillisecondsSinceEpoch(entry.firstDateMillis), l10n.localeName),
                      ),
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
                            '${occ.handoverType == 'move_in' ? l10n.handoverMoveIn : l10n.handoverMoveOut} · '
                            '${formatDate(DateTime.fromMillisecondsSinceEpoch(occ.dateMillis), l10n.localeName)}',
                          ),
                          subtitle: Text(
                            '${l10n.defectsRoomConditionLine(roomConditionLabel(l10n, occ.roomCondition), occ.severity == 'major' ? l10n.defectsSeverityMajor : l10n.defectsSeverityMinor)}'
                            '${occ.description.isNotEmpty ? '\n${occ.description}' : ''}'
                            '${occ.photos.isEmpty ? '\n${l10n.defectsNoPhotos}' : ''}'
                            '${[
                              for (final p in occ.photos)
                                '\n${l10n.defectsPhotoLine(formatDate(DateTime.fromMillisecondsSinceEpoch(p.capturedAtMillis), l10n.localeName), p.sha256.length > 12 ? p.sha256.substring(0, 12) : p.sha256)}',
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
