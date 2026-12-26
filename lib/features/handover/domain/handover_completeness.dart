/// Vollständigkeits-Check vor dem Unterschreiben (Spezifikation §9.2,
/// Paket D3): reine Logik über den geladenen Datensatz. Die Warnliste
/// blockiert nicht hart — der Nutzer entscheidet im Dialog bewusst
/// („Trotzdem unterschreiben" / „Zurück zur Prüfung").
library;

/// Ein Mangel als Prüf-Eingabe.
class CompletenessDefectInput {
  const CompletenessDefectInput({
    required this.title,
    required this.photoCount,
  });

  final String title;
  final int photoCount;
}

/// Ein Raum als Prüf-Eingabe.
class CompletenessRoomInput {
  const CompletenessRoomInput({
    required this.name,
    required this.condition,
    this.defects = const [],
  });

  final String name;

  /// `uninspected` | `ok` | `defect`
  final String condition;
  final List<CompletenessDefectInput> defects;
}

/// Ein Zähler als Prüf-Eingabe.
class CompletenessMeterInput {
  const CompletenessMeterInput({
    required this.typeLabel,
    required this.meterNumber,
    required this.hasReading,
  });

  final String typeLabel;
  final String meterNumber;
  final bool hasReading;
}

/// Eine Übergabe als Prüf-Eingabe.
class CompletenessHandoverInput {
  const CompletenessHandoverInput({
    required this.tenantName,
    required this.landlordName,
    required this.rooms,
    required this.meters,
    required this.keyCount,
  });

  final String tenantName;
  final String landlordName;
  final List<CompletenessRoomInput> rooms;
  final List<CompletenessMeterInput> meters;
  final int keyCount;
}

/// Eine Warnung des Vollständigkeits-Checks.
class CompletenessWarning {
  const CompletenessWarning({required this.category, required this.message});

  /// `rooms` | `room_uninspected` | `defect_photo` | `meter` | `keys` |
  /// `party`
  final String category;

  /// Deutsche, nutzerlesbare Beschreibung des fehlenden Punkts.
  final String message;
}

/// Prüft die Übergabe und gibt alle Warnungen in stabiler Reihenfolge
/// zurück (leer = vollständig).
List<CompletenessWarning> checkHandoverCompleteness(
  CompletenessHandoverInput input,
) {
  final warnings = <CompletenessWarning>[];
  if (input.rooms.isEmpty) {
    warnings.add(
      const CompletenessWarning(
        category: 'rooms',
        message: 'Es sind keine Räume erfasst.',
      ),
    );
  }
  for (final room in input.rooms) {
    if (room.condition == 'uninspected') {
      warnings.add(
        CompletenessWarning(
          category: 'room_uninspected',
          message: 'Raum „${room.name}" wurde noch nicht geprüft.',
        ),
      );
    }
    for (final defect in room.defects) {
      if (defect.photoCount == 0) {
        warnings.add(
          CompletenessWarning(
            category: 'defect_photo',
            message:
                'Mangel „${defect.title}" (Raum „${room.name}") hat kein Foto.',
          ),
        );
      }
    }
  }
  for (final meter in input.meters) {
    if (meter.meterNumber.trim().isEmpty) {
      warnings.add(
        CompletenessWarning(
          category: 'meter',
          message: 'Zähler ${meter.typeLabel} hat keine Zählernummer.',
        ),
      );
    }
    if (!meter.hasReading) {
      warnings.add(
        CompletenessWarning(
          category: 'meter',
          message: 'Zähler ${meter.typeLabel} hat keinen Zählerstand.',
        ),
      );
    }
  }
  if (input.keyCount == 0) {
    warnings.add(
      const CompletenessWarning(
        category: 'keys',
        message: 'Es sind keine Schlüssel erfasst.',
      ),
    );
  }
  if (input.tenantName.trim().isEmpty) {
    warnings.add(
      const CompletenessWarning(
        category: 'party',
        message: 'Der Name des Mieters / der Mieterin fehlt.',
      ),
    );
  }
  if (input.landlordName.trim().isEmpty) {
    warnings.add(
      const CompletenessWarning(
        category: 'party',
        message: 'Der Name des Vermieters / der Vermieterin fehlt.',
      ),
    );
  }
  return warnings;
}
