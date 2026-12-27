/// Mängel-Timeline („Beweis-Diff", Paket 3): reine Gruppierungs- und
/// Sortierlogik über die Übergaben einer Wohnung. Mängel werden — wie
/// im Einzug/Auszug-Vergleich (`handover_comparison.dart`) — über
/// Raumname + Mangeltitel (getrimmt, case-insensitiv) zusammengeführt,
/// damit derselbe Mangel beim Einzug, im Verlauf und beim Auszug als
/// eine Zeitlinie erscheint. Räume werden über ihren Namen verfolgt,
/// ihre Zustandsänderungen (ok/defect/uninspected) als Verlauf geführt.
library;

/// Ein Foto eines Mangels mit Aufnahmezeitpunkt (Unix-Millis).
class TimelinePhotoInput {
  const TimelinePhotoInput({required this.sha256, required this.capturedAtMillis});

  final String sha256;
  final int capturedAtMillis;
}

/// Ein Mangel als Timeline-Eingabe.
class TimelineDefectInput {
  const TimelineDefectInput({
    required this.defectId,
    required this.title,
    this.description = '',
    this.severity = 'minor',
    this.photos = const [],
  });

  final String defectId;
  final String title;
  final String description;
  final String severity;
  final List<TimelinePhotoInput> photos;
}

/// Ein Raum als Timeline-Eingabe.
class TimelineRoomInput {
  const TimelineRoomInput({
    required this.roomId,
    required this.name,
    required this.condition,
    this.defects = const [],
  });

  final String roomId;
  final String name;

  /// ok | defect | uninspected
  final String condition;
  final List<TimelineDefectInput> defects;
}

/// Eine Übergabe als Timeline-Eingabe.
class TimelineHandoverInput {
  const TimelineHandoverInput({
    required this.handoverId,
    required this.type,
    required this.handoverDateMillis,
    this.rooms = const [],
  });

  final String handoverId;

  /// move_in | move_out
  final String type;
  final int handoverDateMillis;
  final List<TimelineRoomInput> rooms;
}

/// Ein Vorkommen eines Mangels in einer konkreten Übergabe.
class DefectOccurrence {
  const DefectOccurrence({
    required this.handoverId,
    required this.handoverType,
    required this.dateMillis,
    required this.defectId,
    required this.roomId,
    required this.severity,
    required this.description,
    required this.roomCondition,
    required this.photos,
  });

  final String handoverId;
  final String handoverType;
  final int dateMillis;
  final String defectId;
  final String roomId;
  final String severity;
  final String description;
  final String roomCondition;
  final List<TimelinePhotoInput> photos;
}

/// Ein Mangel über alle Übergaben hinweg (chronologische Vorkommen).
class DefectTimelineEntry {
  const DefectTimelineEntry({
    required this.roomName,
    required this.title,
    required this.occurrences,
  });

  final String roomName;
  final String title;
  final List<DefectOccurrence> occurrences;

  int get firstDateMillis => occurrences.first.dateMillis;
  int get lastDateMillis => occurrences.last.dateMillis;
}

/// Eine Zustandsänderung eines Raums zwischen zwei Übergaben.
class RoomConditionChange {
  const RoomConditionChange({
    required this.roomName,
    required this.handoverId,
    required this.dateMillis,
    required this.fromCondition,
    required this.toCondition,
  });

  final String roomName;
  final String handoverId;
  final int dateMillis;

  /// null = Raum taucht hier zum ersten Mal auf.
  final String? fromCondition;
  final String toCondition;
}

/// Gesamte Timeline einer Wohnung.
class DefectTimeline {
  const DefectTimeline({required this.entries, required this.conditionChanges});

  final List<DefectTimelineEntry> entries;
  final List<RoomConditionChange> conditionChanges;
}

String _key(String value) => value.trim().toLowerCase();

/// Baut die Timeline aus den Übergaben einer Wohnung (beliebige
/// Reihenfolge; intern wird chronologisch sortiert).
DefectTimeline buildDefectTimeline(List<TimelineHandoverInput> handovers) {
  final sorted = [...handovers]..sort((a, b) {
      final byDate = a.handoverDateMillis.compareTo(b.handoverDateMillis);
      return byDate != 0 ? byDate : a.handoverId.compareTo(b.handoverId);
    });

  final occurrencesByKey = <String, List<DefectOccurrence>>{};
  final displayByKey = <String, ({String roomName, String title})>{};
  final lastConditionByRoom = <String, String>{};
  final changes = <RoomConditionChange>[];

  for (final handover in sorted) {
    for (final room in handover.rooms) {
      final roomKey = _key(room.name);
      final previous = lastConditionByRoom[roomKey];
      if (previous != room.condition) {
        changes.add(RoomConditionChange(
          roomName: room.name,
          handoverId: handover.handoverId,
          dateMillis: handover.handoverDateMillis,
          fromCondition: previous,
          toCondition: room.condition,
        ));
        lastConditionByRoom[roomKey] = room.condition;
      }
      for (final defect in room.defects) {
        final key = '$roomKey|${_key(defect.title)}';
        displayByKey.putIfAbsent(
          key,
          () => (roomName: room.name, title: defect.title),
        );
        occurrencesByKey.putIfAbsent(key, () => []).add(DefectOccurrence(
              handoverId: handover.handoverId,
              handoverType: handover.type,
              dateMillis: handover.handoverDateMillis,
              defectId: defect.defectId,
              roomId: room.roomId,
              severity: defect.severity,
              description: defect.description,
              roomCondition: room.condition,
              photos: [...defect.photos]
                ..sort((a, b) => a.capturedAtMillis.compareTo(b.capturedAtMillis)),
            ));
      }
    }
  }

  final entries = <DefectTimelineEntry>[
    for (final entry in occurrencesByKey.entries)
      DefectTimelineEntry(
        roomName: displayByKey[entry.key]!.roomName,
        title: displayByKey[entry.key]!.title,
        occurrences: entry.value,
      ),
  ]..sort((a, b) {
      final byDate = a.firstDateMillis.compareTo(b.firstDateMillis);
      if (byDate != 0) return byDate;
      final byRoom = _key(a.roomName).compareTo(_key(b.roomName));
      return byRoom != 0 ? byRoom : _key(a.title).compareTo(_key(b.title));
    });

  return DefectTimeline(entries: entries, conditionChanges: changes);
}
