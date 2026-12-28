/// Umzugscheckliste: Seed-Aufgaben mit relativen Fristen zum Umzugstag
/// plus eigene Aufgaben. Fristen sind Orientierung, keine Rechtsgarantie.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/labels.dart';
import '../../../app/l10n_ext.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'move_list_screen.dart';

final checklistProvider = StreamProvider.family<List<ChecklistItemRow>, String>(
  (ref, moveId) {
    return ref.watch(moveDaoProvider).watchChecklist(moveId);
  },
);

String checklistCategoryLabel(AppLocalizations l10n, String category) {
  switch (category) {
    case 'admin':
      return l10n.checklistCategoryAdmin;
    case 'contracts':
      return l10n.checklistCategoryContracts;
    case 'home':
      return l10n.checklistCategoryHome;
    case 'finance':
      return l10n.checklistCategoryFinance;
    default:
      return l10n.checklistCategoryOther;
  }
}

class ChecklistScreen extends ConsumerWidget {
  const ChecklistScreen({super.key, required this.moveId});

  final String moveId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final items = ref.watch(checklistProvider(moveId));
    final move = ref.watch(moveDetailProvider(moveId));
    final dao = ref.watch(moveDaoProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.checklistTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addItem(context, ref),
        icon: const Icon(Icons.add),
        label: Text(l10n.checklistAddTask),
      ),
      body: AsyncValueView<List<ChecklistItemRow>>(
        value: items,
        emptyText: l10n.checklistEmpty,
        onRetry: () => ref.invalidate(checklistProvider(moveId)),
        data: (list) {
          final moveRow = move.valueOrNull;
          final doneCount = list.where((i) => i.isDone).length;
          return Column(
            children: [
              ListTile(
                title: Text(l10n.checklistProgress(doneCount, list.length)),
                subtitle: LinearProgressIndicator(
                  value: list.isEmpty ? 0 : doneCount / list.length,
                ),
              ),
              if (moveRow?.targetDate == null)
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: Text(l10n.checklistNoMovingDay),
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
                          '${checklistCategoryLabel(l10n, item.category)}'
                          '${due != null ? l10n.checklistDue(formatDate(due, l10n.localeName), deadlineLabel(l10n, DateTime.now(), due)) : l10n.checklistOffset(item.daysOffset)}'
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
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  l10n.checklistDisclaimer,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _addItem(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final titleController = TextEditingController();
    final descController = TextEditingController();
    final offsetController = TextEditingController(text: '0');
    var category = 'other';
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(l10n.checklistCustomTaskTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  autofocus: true,
                  decoration: InputDecoration(
                    labelText: l10n.checklistFieldTitle,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descController,
                  decoration: InputDecoration(
                    labelText: l10n.checklistFieldDescription,
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: category,
                  decoration: InputDecoration(
                    labelText: l10n.checklistFieldCategory,
                  ),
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
                        child: Text(checklistCategoryLabel(l10n, c)),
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
                  decoration: InputDecoration(
                    labelText: l10n.checklistFieldOffsetLabel,
                    helperText: l10n.checklistFieldOffsetHelper,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.add),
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
