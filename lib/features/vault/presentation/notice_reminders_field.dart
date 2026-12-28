/// Gemeinsames Formularfeld für benutzerdefinierte Erinnerungen
/// (Schema v4, Spezifikation §12): Liste der Einträge als Chips mit
/// berechnetem Erinnerungsdatum, Löschen je Eintrag und Dialog zum
/// Hinzufügen (Wert + Einheit + Bezugspunkt). Genutzt vom Dokument-
/// und vom Abo-Formular; die Liste selbst hält das Formular und
/// übergibt Änderungen über [onChanged].
library;

import 'package:flutter/material.dart';

import '../../../app/l10n_ext.dart';
import '../../../core/utils/dates.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/reminder_sync.dart';

/// Bezeichnung eines Erinnerungs-Bezugspunkts.
String reminderAnchorLabel(AppLocalizations l10n, String anchor) {
  switch (anchor) {
    case reminderAnchorContractEnd:
      return l10n.reminderAnchorContractEnd;
    default:
      return l10n.reminderAnchorNoticeDay;
  }
}

/// Lesbarer Offset, z. B. „1 Monat“, „3 Monate“, „14 Tage“.
String reminderOffsetLabel(AppLocalizations l10n, int value, String unit) {
  switch (unit) {
    case noticeUnitWeeks:
      return l10n.offsetWeeks(value);
    case noticeUnitMonths:
      return l10n.offsetMonths(value);
    default:
      return l10n.offsetDays(value);
  }
}

class NoticeRemindersField extends StatelessWidget {
  const NoticeRemindersField({
    super.key,
    required this.reminders,
    required this.noticeDeadlineDate,
    required this.contractEndDate,
    required this.onChanged,
  });

  /// Aktuelle Einträge (Formular-Zustand).
  final List<CustomReminderDraft> reminders;

  /// Berechneter letzter Kündigungstag des Formulars (für Anzeige und
  /// Datumsberechnung der Einträge mit Kündigungstag-Anker).
  final DateTime? noticeDeadlineDate;

  /// Vertragsende/Verlängerung des Formulars (Anker Vertragsende).
  final DateTime? contractEndDate;

  final ValueChanged<List<CustomReminderDraft>> onChanged;

  DateTime? _anchorDate(String anchor) =>
      anchor == reminderAnchorContractEnd
          ? contractEndDate
          : noticeDeadlineDate;

  String _chipLabel(BuildContext context, CustomReminderDraft draft) {
    final l10n = context.l10n;
    final offset =
        reminderOffsetLabel(l10n, draft.offsetValue, draft.offsetUnit);
    final anchorDate = _anchorDate(draft.anchor);
    if (anchorDate == null) {
      return l10n.reminderBeforeAnchorMissingDate(
        reminderAnchorLabel(l10n, draft.anchor),
        offset,
      );
    }
    final date =
        reminderDate(anchorDate, draft.offsetValue, draft.offsetUnit);
    return l10n.reminderChipText(
      formatDate(date, l10n.localeName),
      offset,
    );
  }

  Future<void> _add(BuildContext context) async {
    final draft = await showDialog<CustomReminderDraft>(
      context: context,
      builder: (context) => const _AddReminderDialog(),
    );
    if (draft == null) return;
    // Doppelte Einträge (gleicher Wert, Einheit und Anker) wären zwei
    // Benachrichtigungen zum selben Zeitpunkt — nur einmal führen.
    final exists = reminders.any((r) =>
        r.offsetValue == draft.offsetValue &&
        r.offsetUnit == draft.offsetUnit &&
        r.anchor == draft.anchor);
    if (!exists) {
      onChanged([...reminders, draft]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.customRemindersTitle,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(context.l10n.customRemindersBody),
        const SizedBox(height: 8),
        if (reminders.isEmpty)
          Text(context.l10n.customRemindersEmpty)
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < reminders.length; i++)
                Chip(
                  label: Text(_chipLabel(context, reminders[i])),
                  deleteIcon: const Icon(Icons.close, size: 18),
                  onDeleted: () {
                    final next = [...reminders]..removeAt(i);
                    onChanged(next);
                  },
                ),
            ],
          ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => _add(context),
          icon: const Icon(Icons.add),
          label: Text(context.l10n.reminderAddButton),
        ),
      ],
    );
  }
}

/// Dialog: Wert + Einheit + Bezugspunkt einer neuen Erinnerung.
class _AddReminderDialog extends StatefulWidget {
  const _AddReminderDialog();

  @override
  State<_AddReminderDialog> createState() => _AddReminderDialogState();
}

class _AddReminderDialogState extends State<_AddReminderDialog> {
  final _value = TextEditingController();
  String _unit = noticeUnitDays;
  String _anchor = reminderAnchorNoticeDeadline;
  String? _error;

  @override
  void dispose() {
    _value.dispose();
    super.dispose();
  }

  void _submit() {
    final parsed = int.tryParse(_value.text.trim());
    if (parsed == null || parsed < 1) {
      setState(() => _error = context.l10n.reminderWholeNumberError);
      return;
    }
    Navigator.of(context).pop<CustomReminderDraft>(
      (offsetValue: parsed, offsetUnit: _unit, anchor: _anchor),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.l10n.reminderAddButton),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: _value,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: context.l10n.reminderValueFieldLabel,
                    errorText: _error,
                  ),
                  onChanged: (_) {
                    if (_error != null) setState(() => _error = null);
                  },
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 130,
                child: DropdownButtonFormField<String>(
                  initialValue: _unit,
                  decoration:
                      InputDecoration(labelText: context.l10n.metersUnitLabel),
                  items: [
                    DropdownMenuItem(
                        value: 'days', child: Text(context.l10n.unitDays)),
                    DropdownMenuItem(
                        value: 'weeks', child: Text(context.l10n.unitWeeks)),
                    DropdownMenuItem(
                        value: 'months', child: Text(context.l10n.unitMonths)),
                  ],
                  onChanged: (v) => setState(() => _unit = v ?? _unit),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _anchor,
            decoration:
                InputDecoration(labelText: context.l10n.reminderAnchorFieldLabel),
            items: [
              DropdownMenuItem(
                value: reminderAnchorNoticeDeadline,
                child: Text(context.l10n.reminderAnchorNoticeDay),
              ),
              DropdownMenuItem(
                value: reminderAnchorContractEnd,
                child: Text(context.l10n.reminderAnchorContractEnd),
              ),
            ],
            onChanged: (v) => setState(() => _anchor = v ?? _anchor),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(context.l10n.add),
        ),
      ],
    );
  }
}
