/// Umzugscheckliste: Seed-Aufgaben mit relativen Fristen zum Umzugstag
/// plus eigene Aufgaben. Fristen sind Orientierung, keine Rechtsgarantie.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import 'move_list_screen.dart';

final checklistProvider = StreamProvider.family<List<ChecklistItemRow>, String>(
  (ref, moveId) {
    return ref.watch(moveDaoProvider).watchChecklist(moveId);
  },
);

String checklistCategoryLabel(String category) {
  switch (category) {
    case 'admin':
      return 'Behörden & Anmeldung';
    case 'contracts':
      return 'Verträge';
    case 'home':
      return 'Wohnung & Packen';
    case 'finance':
      return 'Finanzen';
    default:
      return 'Sonstiges';
  }
}

class ChecklistScreen extends ConsumerWidget {
  const ChecklistScreen({super.key, required this.moveId});

  final String moveId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(checklistProvider(moveId));
    final move = ref.watch(moveDetailProvider(moveId));
    final dao = ref.watch(moveDaoProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Checkliste')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addItem(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Aufgabe'),
      ),
      body: AsyncValueView<List<ChecklistItemRow>>(
        value: items,
        emptyText: 'Keine Aufgaben vorhanden.',
        onRetry: () => ref.invalidate(checklistProvider(moveId)),
        data: (list) {
          final moveRow = move.valueOrNull;
          final doneCount = list.where((i) => i.isDone).length;
          return Column(
            children: [
              ListTile(
                title: Text('Fortschritt: $doneCount von ${list.length}'),
                subtitle: LinearProgressIndicator(
                  value: list.isEmpty ? 0 : doneCount / list.length,
                ),
              ),
              if (moveRow?.targetDate == null)
                const ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text(
                    'Kein Umzugstag festgelegt — Fristen werden ohne Datum '
                    'angezeigt. Umzugstag im Umzug eintragen.',
                  ),
                ),
              Expanded(
                child: ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final item = list[index];
                    final due = moveRow != null
                        ? dao.checklistDueDate(item, moveRow)
                        : null;
                    final overdue =
                        due != null &&
                        !item.isDone &&
                        isOverdue(DateTime.now(), due);
                    return Card(
                      child: CheckboxListTile(
                        value: item.isDone,
                        onChanged: (v) async {
                          await dao.setChecklistDone(item, v ?? false);
                          await ref
                              .read(searchDaoProvider)
                              .indexEntity(
                                entityType: 'checklist',
                                entityId: item.id,
                                title: item.title,
                                body: item.description,
                              );
                        },
                        title: Text(
                          item.title,
                          style: TextStyle(
                            decoration: item.isDone
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        subtitle: Text(
                          '${checklistCategoryLabel(item.category)}'
                          '${due != null ? ' · fällig ${formatDateLabel(due)} (${deadlineLabel(DateTime.now(), due)})' : ' · Offset ${item.daysOffset} Tage'}'
                          '${item.description.isNotEmpty ? '\n${item.description}' : ''}',
                        ),
                        isThreeLine: item.description.isNotEmpty,
                        secondary: overdue
                            ? Icon(
                                Icons.warning_amber,
                                color: Theme.of(context).colorScheme.error,
                              )
                            : null,
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    );
                  },
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  'Fristen (z. B. Ummeldung) sind übliche Orientierungswerte '
                  'und je nach Kommune verschieden — bitte örtlich prüfen. '
                  'Keine Rechtsberatung.',
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _addItem(BuildContext context, WidgetRef ref) async {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    final offsetController = TextEditingController(text: '0');
    var category = 'other';
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Eigene Aufgabe'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  autofocus: true,
                  decoration: const InputDecoration(labelText: 'Titel *'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descController,
                  decoration: const InputDecoration(labelText: 'Beschreibung'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: category,
                  decoration: const InputDecoration(labelText: 'Kategorie'),
                  items: [
                    for (final c in [
                      'admin',
                      'contracts',
                      'home',
                      'finance',
                      'other',
                    ])
                      DropdownMenuItem(
                        value: c,
                        child: Text(checklistCategoryLabel(c)),
                      ),
                  ],
                  onChanged: (v) => setState(() => category = v ?? category),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: offsetController,
                  keyboardType: const TextInputType.numberWithOptions(
                    signed: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Tage relativ zum Umzugstag',
                    helperText: 'z. B. -14 = 14 Tage vorher, 7 = danach',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Hinzufügen'),
            ),
          ],
        ),
      ),
    );
    if (saved != true || titleController.text.trim().isEmpty) return;
    final item = await ref
        .read(moveDaoProvider)
        .addChecklistItem(
          moveId: moveId,
          title: titleController.text.trim(),
          description: descController.text.trim(),
          category: category,
          daysOffset: int.tryParse(offsetController.text.trim()) ?? 0,
        );
    await ref
        .read(searchDaoProvider)
        .indexEntity(
          entityType: 'checklist',
          entityId: item.id,
          title: item.title,
          body: item.description,
        );
  }
}
