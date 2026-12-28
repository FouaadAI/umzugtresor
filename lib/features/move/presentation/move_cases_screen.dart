/// Retouren-/Schadensakte eines Umzugs (Paket 3): Vorgänge anlegen
/// (Retoure oder Schaden), Status pflegen, Detail mit Fotos und
/// verknüpftem Kaufbeleg im [MoveCaseDetailScreen].
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/money.dart';
import '../../../l10n/generated/app_localizations.dart';

final moveCasesProvider = StreamProvider.family<List<MoveCaseRow>, String>((
  ref,
  moveId,
) {
  return ref.watch(moveDaoProvider).watchCases(moveId);
});

String moveCaseTypeLabel(AppLocalizations l10n, String type) =>
    type == 'damage' ? l10n.moveCaseTypeDamage : l10n.moveCaseTypeReturn;

String moveCaseStatusLabel(AppLocalizations l10n, String status) {
  switch (status) {
    case 'in_progress':
      return l10n.moveCaseStatusInProgress;
    case 'resolved':
      return l10n.moveCaseStatusResolved;
    case 'closed':
      return l10n.moveCaseStatusClosed;
    default:
      return l10n.moveCaseStatusOpen;
  }
}

const moveCaseStatusValues = ['open', 'in_progress', 'resolved', 'closed'];

class MoveCasesScreen extends ConsumerWidget {
  const MoveCasesScreen({super.key, required this.moveId});

  final String moveId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final cases = ref.watch(moveCasesProvider(moveId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.moveCasesTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _createCase(context, ref),
        icon: const Icon(Icons.add),
        label: Text(l10n.moveCasesAddLabel),
      ),
      body: AsyncValueView<List<MoveCaseRow>>(
        value: cases,
        emptyText: l10n.moveCasesEmpty,
        onRetry: () => ref.invalidate(moveCasesProvider(moveId)),
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final c = items[index];
            return Card(
              child: ListTile(
                leading: Icon(
                  c.type == 'damage'
                      ? Icons.broken_image_outlined
                      : Icons.assignment_return_outlined,
                ),
                title: Text(c.title),
                subtitle: Text(
                  '${moveCaseTypeLabel(l10n, c.type)} · '
                  '${moveCaseStatusLabel(l10n, c.status)}'
                  '${c.amountCents != null ? ' · ${formatMoneyCents(c.amountCents!, l10n.localeName)}' : ''}',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/move/$moveId/cases/${c.id}'),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _createCase(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    final amountController = TextEditingController();
    var type = 'return';
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(l10n.moveCasesCreateTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<String>(
                  segments: [
                    ButtonSegment(
                      value: 'return',
                      label: Text(l10n.moveCaseTypeReturn),
                    ),
                    ButtonSegment(
                      value: 'damage',
                      label: Text(l10n.moveCaseTypeDamage),
                    ),
                  ],
                  selected: {type},
                  onSelectionChanged: (s) => setState(() => type = s.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: titleController,
                  autofocus: true,
                  decoration: InputDecoration(
                    labelText: l10n.moveCasesFieldTitle,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descriptionController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: l10n.moveCasesFieldDescription,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.moveCasesFieldAmount,
                    suffixText: '€',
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
              child: Text(l10n.moveCasesCreate),
            ),
          ],
        ),
      ),
    );
    if (saved != true || titleController.text.trim().isEmpty) return;
    final created = await ref
        .read(moveDaoProvider)
        .createCase(
          moveId: moveId,
          type: type,
          title: titleController.text.trim(),
          description: descriptionController.text.trim(),
          amountCents: amountController.text.trim().isEmpty
              ? null
              : parseGermanAmountToCents(amountController.text),
        );
    if (context.mounted) {
      context.go('/move/$moveId/cases/${created.id}');
    }
  }
}
