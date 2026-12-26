/// Gemeinsames Formularfeld für benutzerdefinierte Erinnerungen
/// (Schema v4, Spezifikation §12): Liste der Einträge als Chips mit
/// berechnetem Erinnerungsdatum, Löschen je Eintrag und Dialog zum
/// Hinzufügen (Wert + Einheit + Bezugspunkt). Genutzt vom Dokument-
/// und vom Abo-Formular; die Liste selbst hält das Formular und
/// übergibt Änderungen über [onChanged].
library;

import 'package:flutter/material.dart';

import '../../../app/widgets.dart';
import '../../../core/utils/dates.dart';
import '../application/reminder_sync.dart';

/// Deutsche Bezeichnung eines Erinnerungs-Bezugspunkts.
String reminderAnchorLabel(String anchor) {
  switch (anchor) {
    case reminderAnchorContractEnd:
      return 'Vertragsende';
    default:
      return 'Kündigungstag';
  }
}

/// Lesbarer Offset, z. B. „1 Monat“, „3 Monate“, „14 Tage“.
String reminderOffsetLabel(int value, String unit) {
  if (value == 1) {
    switch (unit) {
      case noticeUnitWeeks:
        return '1 Woche';
      case noticeUnitMonths:
        return '1 Monat';
      default:
        return '1 Tag';
    }
  }
  return '$value ${noticePeriodUnitLabel(unit)}';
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

  String _chipLabel(CustomReminderDraft draft) {
    final offset = reminderOffsetLabel(draft.offsetValue, draft.offsetUnit);
    final anchorDate = _anchorDate(draft.anchor);
    if (anchorDate == null) {
      return '$offset vor dem ${reminderAnchorLabel(draft.anchor)} '
          '→ Ankerdatum fehlt';
    }
    final date =
        reminderDate(anchorDate, draft.offsetValue, draft.offsetUnit);
    return '$offset vorher → Erinnerung am ${formatDateLabel(date)}';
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
        const Text(
          'Eigene Erinnerungen',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          'Lokale Benachrichtigungen vor dem Kündigungstag oder dem '
          'Vertragsende. Leer = keine eigenen Erinnerungen.',
        ),
        const SizedBox(height: 8),
        if (reminders.isEmpty)
          const Text('Keine eigenen Erinnerungen.')
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < reminders.length; i++)
                Chip(
                  label: Text(_chipLabel(reminders[i])),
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
          label: const Text('Erinnerung hinzufügen'),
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
      setState(() => _error = 'Bitte eine ganze Zahl ab 1 eingeben.');
      return;
    }
    Navigator.of(context).pop<CustomReminderDraft>(
      (offsetValue: parsed, offsetUnit: _unit, anchor: _anchor),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Erinnerung hinzufügen'),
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
                    labelText: 'Wert',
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
                  decoration: const InputDecoration(labelText: 'Einheit'),
                  items: const [
                    DropdownMenuItem(value: 'days', child: Text('Tage')),
                    DropdownMenuItem(value: 'weeks', child: Text('Wochen')),
                    DropdownMenuItem(value: 'months', child: Text('Monate')),
                  ],
                  onChanged: (v) => setState(() => _unit = v ?? _unit),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _anchor,
            decoration: const InputDecoration(labelText: 'Bezugspunkt'),
            items: const [
              DropdownMenuItem(
                value: reminderAnchorNoticeDeadline,
                child: Text('Kündigungstag'),
              ),
              DropdownMenuItem(
                value: reminderAnchorContractEnd,
                child: Text('Vertragsende'),
              ),
            ],
            onChanged: (v) => setState(() => _anchor = v ?? _anchor),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Abbrechen'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('Hinzufügen'),
        ),
      ],
    );
  }
}
