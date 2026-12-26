/// Einzug-vs.-Auszug-Vergleich und Kautionsabrechnung (Spezifikation
/// §10.1, Paket D2): reine Logik über geladene Datensätze — Räume werden
/// per Name gematcht, Mängel je Raum per Titel klassifiziert
/// (neu / behoben / unverändert). Die Kautionsabrechnung summiert die
/// Reparaturkosten der neuen Mängel und verrechnet sie mit der Kaution;
/// neue Mängel ohne Kosten bleiben als „nicht beziffert" sichtbar.
library;

/// Ein Mangel als Vergleichs-Eingabe.
class ComparisonDefectInput {
  const ComparisonDefectInput({
    required this.title,
    this.description = '',
    this.severity = 'minor',
    this.repairCostCents,
  });

  final String title;
  final String description;

  /// `minor` | `major`
  final String severity;

  /// Geschätzte Reparaturkosten in Cent; null = nicht beziffert.
  final int? repairCostCents;
}

/// Ein Raum als Vergleichs-Eingabe.
class ComparisonRoomInput {
  const ComparisonRoomInput({
    required this.name,
    required this.condition,
    this.defects = const [],
  });

  final String name;

  /// `uninspected` | `ok` | `defect`
  final String condition;
  final List<ComparisonDefectInput> defects;
}

/// Eine Übergabe (Einzug oder Auszug) als Vergleichs-Eingabe.
class ComparisonHandoverInput {
  const ComparisonHandoverInput({required this.rooms});

  final List<ComparisonRoomInput> rooms;
}

/// Mangel im Vergleichsergebnis, mit Klassifikation.
class ComparedDefect {
  const ComparedDefect({
    required this.title,
    required this.status,
    this.repairCostCents,
  });

  final String title;

  /// `new` (nur Auszug) | `resolved` (nur Einzug) | `unchanged` (beide)
  final String status;

  /// Kosten des Auszugs-Mangels (bei `new`/`unchanged`), sonst des
  /// Einzugs-Mangels; null = nicht beziffert.
  final int? repairCostCents;
}

/// Vergleich eines Raums (Einzug gegen Auszug).
class RoomComparison {
  const RoomComparison({
    required this.name,
    required this.moveInCondition,
    required this.moveOutCondition,
    required this.defects,
  });

  final String name;

  /// Zustand beim Einzug; null = Raum gab es beim Einzug nicht.
  final String? moveInCondition;

  /// Zustand beim Auszug; null = Raum gab es beim Auszug nicht.
  final String? moveOutCondition;
  final List<ComparedDefect> defects;

  List<ComparedDefect> get newDefects =>
      defects.where((d) => d.status == 'new').toList();
  List<ComparedDefect> get resolvedDefects =>
      defects.where((d) => d.status == 'resolved').toList();
  List<ComparedDefect> get unchangedDefects =>
      defects.where((d) => d.status == 'unchanged').toList();
}

/// Kautionsabrechnung: Kaution minus Reparaturkosten neuer Mängel.
class DepositSettlement {
  const DepositSettlement({
    required this.depositCents,
    required this.totalRepairCents,
    required this.unpricedNewDefects,
    required this.newDefectCount,
  });

  /// Hinterlegte Kaution laut Ledger (scope `deposit`), in Cent.
  final int depositCents;

  /// Summe der bezifferten Reparaturkosten aller neuen Mängel, in Cent.
  final int totalRepairCents;

  /// Anzahl neuer Mängel ohne hinterlegte Kosten („nicht beziffert").
  final int unpricedNewDefects;

  /// Anzahl aller neuen Mängel.
  final int newDefectCount;

  /// Restbetrag in Cent; negativ = Nachforderung an den Mieter.
  int get remainingCents => depositCents - totalRepairCents;

  /// Ob die Kosten die Kaution übersteigen (Nachforderung).
  bool get isShortfall => remainingCents < 0;
}

/// Gesamtergebnis des Vergleichs.
class HandoverComparison {
  const HandoverComparison({required this.rooms, required this.settlement});

  final List<RoomComparison> rooms;
  final DepositSettlement settlement;

  List<ComparedDefect> get allNewDefects => [
    for (final r in rooms) ...r.newDefects,
  ];
  List<ComparedDefect> get allResolvedDefects => [
    for (final r in rooms) ...r.resolvedDefects,
  ];
  List<ComparedDefect> get allUnchangedDefects => [
    for (final r in rooms) ...r.unchangedDefects,
  ];
}

String _roomKey(String name) => name.trim().toLowerCase();
String _defectKey(String title) => title.trim().toLowerCase();

/// Vergleicht Einzug und Auszug und rechnet die Kaution ab.
/// [depositCents] ist die Summe der Ledger-Einträge mit scope `deposit`.
HandoverComparison buildHandoverComparison({
  required ComparisonHandoverInput moveIn,
  required ComparisonHandoverInput moveOut,
  required int depositCents,
}) {
  final moveInByKey = <String, ComparisonRoomInput>{
    for (final r in moveIn.rooms) _roomKey(r.name): r,
  };
  final matchedInKeys = <String>{};
  final rooms = <RoomComparison>[];

  for (final outRoom in moveOut.rooms) {
    final key = _roomKey(outRoom.name);
    final inRoom = moveInByKey[key];
    if (inRoom != null) matchedInKeys.add(key);
    rooms.add(
      _compareRoom(name: outRoom.name, moveIn: inRoom, moveOut: outRoom),
    );
  }
  // Räume, die es nur beim Einzug gab (z. B. umbenannt/entfallen):
  // ihre Mängel gelten als behoben bzw. nicht mehr vorhanden.
  for (final inRoom in moveIn.rooms) {
    if (matchedInKeys.contains(_roomKey(inRoom.name))) continue;
    rooms.add(_compareRoom(name: inRoom.name, moveIn: inRoom, moveOut: null));
  }

  var totalRepair = 0;
  var unpriced = 0;
  var newCount = 0;
  for (final room in rooms) {
    for (final defect in room.newDefects) {
      newCount++;
      final cost = defect.repairCostCents;
      if (cost == null) {
        unpriced++;
      } else {
        totalRepair += cost;
      }
    }
  }
  return HandoverComparison(
    rooms: rooms,
    settlement: DepositSettlement(
      depositCents: depositCents,
      totalRepairCents: totalRepair,
      unpricedNewDefects: unpriced,
      newDefectCount: newCount,
    ),
  );
}

RoomComparison _compareRoom({
  required String name,
  required ComparisonRoomInput? moveIn,
  required ComparisonRoomInput? moveOut,
}) {
  final inDefects = moveIn?.defects ?? const <ComparisonDefectInput>[];
  final outDefects = moveOut?.defects ?? const <ComparisonDefectInput>[];
  final inByKey = <String, ComparisonDefectInput>{
    for (final d in inDefects) _defectKey(d.title): d,
  };
  final matched = <String>{};
  final compared = <ComparedDefect>[];
  for (final outDefect in outDefects) {
    final key = _defectKey(outDefect.title);
    if (inByKey.containsKey(key)) {
      matched.add(key);
      compared.add(
        ComparedDefect(
          title: outDefect.title,
          status: 'unchanged',
          repairCostCents: outDefect.repairCostCents,
        ),
      );
    } else {
      compared.add(
        ComparedDefect(
          title: outDefect.title,
          status: 'new',
          repairCostCents: outDefect.repairCostCents,
        ),
      );
    }
  }
  for (final inDefect in inDefects) {
    if (matched.contains(_defectKey(inDefect.title))) continue;
    compared.add(
      ComparedDefect(
        title: inDefect.title,
        status: 'resolved',
        repairCostCents: inDefect.repairCostCents,
      ),
    );
  }
  return RoomComparison(
    name: name,
    moveInCondition: moveIn?.condition,
    moveOutCondition: moveOut?.condition,
    defects: compared,
  );
}

/// Deutsche Bezeichnung eines Raumzustands (wie im Protokoll-PDF).
String roomConditionLabel(String? condition) {
  switch (condition) {
    case 'ok':
      return 'in Ordnung';
    case 'defect':
      return 'Mängel';
    case 'uninspected':
      return 'nicht geprüft';
    default:
      return '— (nicht erfasst)';
  }
}

/// Deutsche Bezeichnung einer Mangel-Klassifikation.
String defectStatusLabel(String status) {
  switch (status) {
    case 'new':
      return 'neu entstanden';
    case 'resolved':
      return 'behoben';
    default:
      return 'unverändert';
  }
}
