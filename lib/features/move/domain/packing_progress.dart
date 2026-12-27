/// Raum-Packquote (Paket 3): reine Berechnung des Packfortschritts je
/// Zielraum aus den Karton-Status eines Umzugs. „Gepackt" zählt jeder
/// Karton, der nicht mehr im Status `packing` ist (sealed, transit,
/// unpacked) — er ist fertig gepackt bzw. schon weiter im Ablauf.
library;

/// Eingabe für die Packquote: nur die zwei Felder, die die Berechnung
/// braucht (entkoppelt von der DB-Zeile, damit rein testbar).
class PackingBoxInput {
  const PackingBoxInput({required this.room, required this.status});

  final String room;
  final String status;
}

/// Fortschritt eines Zielraums.
class RoomPackingProgress {
  const RoomPackingProgress({
    required this.room,
    required this.total,
    required this.packed,
  });

  /// Anzeigename des Raums (leerer Zielraum = „Ohne Zielraum").
  final String room;
  final int total;
  final int packed;

  int get remaining => total - packed;

  /// Prozent 0–100; ein Raum ohne Kartons hat ehrlich 0 %.
  double get percent => total == 0 ? 0 : packed * 100 / total;

  /// Anteil 0.0–1.0 für Fortschrittsbalken.
  double get fraction => total == 0 ? 0 : packed / total;
}

/// Zählt einen Karton als gepackt, sobald er den Packen-Status verlassen
/// hat (verschlossen, im Transport oder bereits ausgepackt).
bool isBoxPacked(String status) =>
    status == 'sealed' || status == 'transit' || status == 'unpacked';

/// Gruppiert [boxes] nach Zielraum (getrimmt, leerer Raum als
/// „Ohne Zielraum") und berechnet je Raum Gesamtzahl, gepackte Kartons
/// und Prozent. Reihenfolge: Räume alphabetisch, „Ohne Zielraum" zuletzt.
List<RoomPackingProgress> computeRoomPackingProgress(
  List<PackingBoxInput> boxes,
) {
  final totals = <String, int>{};
  final packedCounts = <String, int>{};
  for (final box in boxes) {
    final room = box.room.trim().isEmpty ? 'Ohne Zielraum' : box.room.trim();
    totals[room] = (totals[room] ?? 0) + 1;
    if (isBoxPacked(box.status)) {
      packedCounts[room] = (packedCounts[room] ?? 0) + 1;
    }
  }
  final rooms = totals.keys.toList()
    ..sort((a, b) {
      if (a == 'Ohne Zielraum') return 1;
      if (b == 'Ohne Zielraum') return -1;
      return a.toLowerCase().compareTo(b.toLowerCase());
    });
  return [
    for (final room in rooms)
      RoomPackingProgress(
        room: room,
        total: totals[room]!,
        packed: packedCounts[room] ?? 0,
      ),
  ];
}
