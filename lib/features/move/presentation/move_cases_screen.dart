/// Retouren-/Schadensakte eines Umzugs (Paket 3): Vorgänge anlegen
/// (Retoure oder Schaden), Status pflegen, Detail mit Fotos und
/// verknüpftem Kaufbeleg im [MoveCaseDetailScreen].
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/money.dart';

final moveCasesProvider = StreamProvider.family<List<MoveCaseRow>, String>((
  ref,
  moveId,
) {
  return ref.watch(moveDaoProvider).watchCases(moveId);
});

String moveCaseTypeLabel(String type) =>
    type == 'damage' ? 'Schaden' : 'Retoure';

String moveCaseStatusLabel(String status) {
  switch (status) {
    case 'in_progress':
      return 'in Bearbeitung';
    case 'resolved':
      return 'erledigt';
    case 'closed':
      return 'abgeschlossen';
    default:
      return 'offen';
  }
}

const moveCaseStatusValues = ['open', 'in_progress', 'resolved', 'closed'];

class MoveCasesScreen extends ConsumerWidget {
  const MoveCasesScreen({super.key, required this.moveId});

  final String moveId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cases = ref.watch(moveCasesProvider(moveId));
    return Scaffold(
      appBar: AppBar(title: const Text('Retouren & Schäden')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _createCase(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Vorgang'),
      ),
      body: AsyncValueView<List<MoveCaseRow>>(
        value: cases,
        emptyText:
            'Noch keine Vorgänge. Retouren und Schäden hier '
            'festhalten — mit Fotos und Kaufbeleg aus dem Tresor.',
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
                  '${moveCaseTypeLabel(c.type)} · '
                  '${moveCaseStatusLabel(c.status)}'
                  '${c.amountCents != null ? ' · ${formatCentsDeWithCurrency(c.amountCents!)}' : ''}',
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
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    final amountController = TextEditingController();
    var type = 'return';
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Vorgang anlegen'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'return', label: Text('Retoure')),
                    ButtonSegment(value: 'damage', label: Text('Schaden')),
                  ],
                  selected: {type},
                  onSelectionChanged: (s) => setState(() => type = s.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: titleController,
                  autofocus: true,
                  decoration: const InputDecoration(labelText: 'Titel *'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descriptionController,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Beschreibung'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Betrag (optional)',
                    suffixText: '€',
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
              child: const Text('Anlegen'),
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
