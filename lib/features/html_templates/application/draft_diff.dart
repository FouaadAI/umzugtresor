/// Änderungsübersicht eines Engine-Entwurfs gegenüber seiner Vorlage
/// (Paket 2, Spezifikation §10.12): Der Editor zeigt sie vor dem
/// PDF-Export, damit sichtbar ist, was gegenüber der leeren Vorlage
/// (Formular-Werte) bzw. dem frisch gerenderten Dokument (Direkt-Blöcke)
/// geändert wurde. Reine Funktionen — vollständig unit-testbar.
library;

import '../../../core/templates/block_model.dart';
import '../../../core/templates/template_engine.dart';
import '../../../core/templates/template_schema.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../l10n/generated/app_localizations_de.dart';

/// Eine geänderte Formular-Angabe (Anzeige-Werte, keine Rohdaten).
class DraftFieldChange {
  const DraftFieldChange({
    required this.label,
    required this.before,
    required this.after,
  });

  /// Feld-Bezeichnung aus dem Schema.
  final String label;

  /// Anzeige des Vorlagen-Standardwerts („—", wenn leer).
  final String before;

  /// Anzeige des aktuellen Werts („—", wenn leer).
  final String after;

  @override
  String toString() => '$label: $before → $after';
}

/// Eine geänderte Textstelle im Direkt-Modus (Block-Vergleich).
class DraftBlockChange {
  const DraftBlockChange({
    required this.kind,
    required this.before,
    required this.after,
  });

  /// „Geändert", „Neu" oder „Entfernt".
  final String kind;

  /// Klartext des Blocks im frisch gerenderten Dokument ('' bei „Neu").
  final String before;

  /// Klartext des Blocks im Entwurf ('' bei „Entfernt").
  final String after;

  @override
  String toString() =>
      '$kind: ${before.isEmpty ? '—' : before} → ${after.isEmpty ? '—' : after}';
}

/// Anzeige-Form eines Feldwerts für die Änderungsübersicht: Daten im
/// deutschen Format, Tabellen als Zeilenzahl, Signaturen nur als
/// „ausgewählt" (die gespeicherte Signatur-ID ist kein Anzeigeinhalt).
String draftValueDisplay(
  TemplateFieldDef field,
  Object? value, {
  AppLocalizations? l10n,
}) {
  final texts = l10n ?? AppLocalizationsDe();
  switch (field.type) {
    case TemplateFieldType.table:
      if (value is List) {
        if (value.isEmpty) return '—';
        return texts.diffValueRows(value.length);
      }
      return '—';
    case TemplateFieldType.boolean:
      return value == true ? texts.diffValueYes : texts.diffValueNo;
    case TemplateFieldType.signature:
      final s = value?.toString().trim() ?? '';
      return s.isEmpty ? '—' : texts.diffValueSelected;
    default:
      final s = formatValueForTemplate(field, value).trim();
      return s.isEmpty ? '—' : s;
  }
}

/// Vergleicht die Entwurfs-Werte mit den leeren Standardwerten des
/// Schemas und listet alle Felder, deren Anzeige-Form abweicht —
/// in Schema-Reihenfolge.
List<DraftFieldChange> draftFieldChanges(
  TemplatePackage package,
  Map<String, Object?> values, {
  AppLocalizations? l10n,
}) {
  final defaults = package.schema.emptyValues();
  final changes = <DraftFieldChange>[];
  for (final field in package.schema.fields) {
    final before = draftValueDisplay(field, defaults[field.key], l10n: l10n);
    final after = draftValueDisplay(field, values[field.key], l10n: l10n);
    if (before != after) {
      changes.add(
          DraftFieldChange(label: field.label, before: before, after: after));
    }
  }
  return changes;
}

/// Vergleicht die Blöcke des Entwurfs (Direkt-Modus-Snapshot) mit einem
/// frischen Rendering aus den Formular-Werten — positionsweise über den
/// Klartext. Liefert geänderte, neue und entfernte Blöcke (Texte auf
/// [_maxTextLength] Zeichen gekürzt).
List<DraftBlockChange> draftBlockChanges(
  TemplatePackage package,
  Map<String, Object?> values,
  List<TemplateBlock> draftBlocks,
) {
  final fresh = renderTemplate(package, values).blocks;
  final changes = <DraftBlockChange>[];
  final count =
      fresh.length > draftBlocks.length ? fresh.length : draftBlocks.length;
  for (var i = 0; i < count; i++) {
    final freshText = i < fresh.length ? fresh[i].plainText.trim() : null;
    final draftText =
        i < draftBlocks.length ? draftBlocks[i].plainText.trim() : null;
    if (freshText == draftText) continue;
    if (freshText == null) {
      changes.add(DraftBlockChange(
          kind: 'Neu', before: '', after: _truncate(draftText!)));
    } else if (draftText == null) {
      changes.add(DraftBlockChange(
          kind: 'Entfernt', before: _truncate(freshText), after: ''));
    } else {
      changes.add(DraftBlockChange(
          kind: 'Geändert',
          before: _truncate(freshText),
          after: _truncate(draftText)));
    }
  }
  return changes;
}

const int _maxTextLength = 90;

String _truncate(String text) {
  final flat = text.replaceAll(RegExp(r'\s+'), ' ');
  return flat.length <= _maxTextLength
      ? flat
      : '${flat.substring(0, _maxTextLength - 1)}…';
}
