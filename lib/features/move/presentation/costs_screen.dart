/// Umzugskosten-Ledger mit Budget-Fortschrittsbalken und Belegfotos
/// (Ledger-Scope "move", refId = moveId).
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/money.dart';
import '../domain/scenario_compare.dart';
import 'move_list_screen.dart';

final moveScenariosProvider =
    StreamProvider.family<List<CostScenarioRow>, String>((ref, moveId) {
      return ref.watch(moveDaoProvider).watchScenarios(moveId);
    });

final scenarioItemsProvider =
    StreamProvider.family<List<CostScenarioItemRow>, String>((ref, scenarioId) {
      return ref.watch(moveDaoProvider).watchScenarioItems(scenarioId);
    });

String scenarioKindLabel(String kind) {
  switch (kind) {
    case 'estimate':
      return 'Kostenvoranschlag';
    case 'invoice':
      return 'Rechnung';
    default:
      return 'Alternativ-Szenario';
  }
}

final moveCostsProvider = StreamProvider.family<List<LedgerEntryRow>, String>((
  ref,
  moveId,
) {
  return ref
      .watch(ledgerDaoProvider)
      .watchEntries(scope: 'move', refId: moveId);
});

class CostsScreen extends ConsumerWidget {
  const CostsScreen({super.key, required this.moveId});

  final String moveId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(moveCostsProvider(moveId));
    final move = ref.watch(moveDetailProvider(moveId));
    final mediaStore = ref.watch(mediaStoreProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Kosten & Budget')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addEntry(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Kosten'),
      ),
      body: Column(
        children: [
          Expanded(
            child: AsyncValueView<List<LedgerEntryRow>>(
              value: entries,
              emptyText:
                  'Noch keine Kosten erfasst. Umzugskosten hier eintragen — '
                  'mit Belegfoto, wenn vorhanden.',
              onRetry: () => ref.invalidate(moveCostsProvider(moveId)),
              data: (items) {
                final expenses = items
                    .where((e) => e.amountCents < 0)
                    .fold<int>(0, (s, e) => s - e.amountCents);
                final income = items
                    .where((e) => e.amountCents > 0)
                    .fold<int>(0, (s, e) => s + e.amountCents);
                final budget = move.valueOrNull?.budgetCents;
                final progress = budget != null && budget > 0
                    ? (expenses / budget).clamp(0.0, 1.0)
                    : null;
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ausgaben gesamt: ${formatCentsDeWithCurrency(expenses)}',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          if (income > 0)
                            Text(
                              'Eingänge: ${formatCentsDeWithCurrency(income)}',
                            ),
                          if (budget != null) ...[
                            const SizedBox(height: 8),
                            Text(
                              'Budget: ${formatCentsDeWithCurrency(budget)}',
                            ),
                            const SizedBox(height: 6),
                            LinearProgressIndicator(value: progress),
                            if (expenses > budget)
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Text(
                                  'Budget überschritten um '
                                  '${formatCentsDeWithCurrency(expenses - budget)}',
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                                ),
                              ),
                          ] else
                            const Padding(
                              padding: EdgeInsets.only(top: 8),
                              child: Text(
                                'Kein Budget gesetzt — im Umzug ein Budget eintragen, '
                                'um den Fortschrittsbalken zu sehen.',
                              ),
                            ),
                        ],
                      ),
                    ),
                    const Divider(),
                    Expanded(
                      child: ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final e = items[index];
                          return ListTile(
                            leading: e.receiptPath != null
                                ? Image.file(
                                    File(
                                      mediaStore.resolve(
                                        e.receiptPath!.replaceFirst(
                                          'media/',
                                          'media/thumbs/',
                                        ),
                                      ),
                                    ),
                                    width: 44,
                                    height: 44,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) =>
                                        const Icon(Icons.receipt_long_outlined),
                                  )
                                : const Icon(Icons.receipt_long_outlined),
                            title: Text(e.title),
                            subtitle: Text(
                              formatDateLabel(
                                DateTime.fromMillisecondsSinceEpoch(
                                  e.entryDate,
                                ),
                              ),
                            ),
                            trailing: Text(
                              formatCentsDeWithCurrency(e.amountCents),
                              style: TextStyle(
                                color: e.amountCents < 0
                                    ? Theme.of(context).colorScheme.error
                                    : null,
                              ),
                            ),
                            onLongPress: () async {
                              final confirmed = await showConfirmDialog(
                                context,
                                title: 'Eintrag löschen?',
                                message:
                                    'Der Eintrag „${e.title}“ wird gelöscht.',
                              );
                              if (confirmed) {
                                await ref
                                    .read(ledgerDaoProvider)
                                    .deleteEntry(e.id);
                              }
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          _ScenariosSection(moveId: moveId),
        ],
      ),
    );
  }

  Future<void> _addEntry(BuildContext context, WidgetRef ref) async {
    final titleController = TextEditingController();
    final amountController = TextEditingController();
    var date = DateTime.now();
    String? receiptPath;
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Kosten eintragen'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  autofocus: true,
                  decoration: const InputDecoration(labelText: 'Bezeichnung *'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Betrag (Ausgabe)',
                    suffixText: '€',
                  ),
                ),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Datum'),
                  subtitle: Text(formatDateLabel(date)),
                  trailing: const Icon(Icons.calendar_month),
                  onTap: () async {
                    final picked = await pickDate(context, initial: date);
                    if (picked != null) setState(() => date = picked);
                  },
                ),
                Row(
                  children: [
                    const Icon(Icons.receipt_long_outlined),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        receiptPath != null
                            ? 'Belegfoto vorhanden'
                            : 'Kein Belegfoto',
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        final stripExif =
                            ref.read(stripExifSettingProvider).valueOrNull ??
                            true;
                        final imported = await ref
                            .read(photoImportServiceProvider)
                            .importFromPicker(stripExif: stripExif);
                        if (imported != null) {
                          setState(() => receiptPath = imported.relativePath);
                        }
                      },
                      child: const Text('Beleg'),
                    ),
                  ],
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
              child: const Text('Speichern'),
            ),
          ],
        ),
      ),
    );
    if (saved != true || titleController.text.trim().isEmpty) return;
    final cents = parseGermanAmountToCents(amountController.text);
    if (cents == null) {
      if (context.mounted) {
        showMessage(context, 'Bitte gültigen Betrag eingeben.');
      }
      return;
    }
    final entry = await ref
        .read(ledgerDaoProvider)
        .addEntry(
          scope: 'move',
          refId: moveId,
          title: titleController.text.trim(),
          amountCents: -cents.abs(),
          entryDate: date,
          receiptPath: receiptPath,
        );
    await ref
        .read(searchDaoProvider)
        .indexEntity(
          entityType: 'ledger',
          entityId: entry.id,
          title: entry.title,
          body: entry.notes,
        );
  }
}

/// Kosten-Szenarien (Paket 3): Szenarien mit eigenen Positionen
/// verwalten und zwei Szenarien gegenüberstellen (Voranschlag vs.
/// Rechnung wird als Standard-Paar vorbelegt, wenn beide Arten da sind).
class _ScenariosSection extends ConsumerStatefulWidget {
  const _ScenariosSection({required this.moveId});

  final String moveId;

  @override
  ConsumerState<_ScenariosSection> createState() => _ScenariosSectionState();
}

class _ScenariosSectionState extends ConsumerState<_ScenariosSection> {
  String? _compareAId;
  String? _compareBId;
  bool _defaultsApplied = false;

  @override
  Widget build(BuildContext context) {
    final scenarios = ref.watch(moveScenariosProvider(widget.moveId));
    return scenarios.when(
      data: (list) {
        if (!_defaultsApplied && list.length >= 2) {
          final estimate = list.where((s) => s.kind == 'estimate').firstOrNull;
          final invoice = list.where((s) => s.kind == 'invoice').firstOrNull;
          if (estimate != null && invoice != null) {
            _compareAId = estimate.id;
            _compareBId = invoice.id;
          } else {
            _compareAId = list.first.id;
            _compareBId = list[1].id;
          }
          _defaultsApplied = true;
        }
        return ExpansionTile(
          title: const Text('Kosten-Szenarien'),
          subtitle: Text(
            list.isEmpty
                ? 'Voranschlag, Rechnung und Alternativen vergleichen'
                : '${list.length} Szenario/Szenarien',
          ),
          children: [
            for (final scenario in list) _ScenarioTile(scenario: scenario),
            ListTile(
              leading: const Icon(Icons.add),
              title: const Text('Szenario anlegen'),
              onTap: () => _createScenario(context),
            ),
            if (list.length >= 2) ...[
              const Divider(),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Text(
                  'Szenarien gegenüberstellen',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value:
                            _compareAId != null &&
                                list.any((s) => s.id == _compareAId)
                            ? _compareAId
                            : null,
                        hint: const Text('Szenario A'),
                        items: [
                          for (final s in list)
                            DropdownMenuItem(value: s.id, child: Text(s.name)),
                        ],
                        onChanged: (v) => setState(() => _compareAId = v),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value:
                            _compareBId != null &&
                                list.any((s) => s.id == _compareBId)
                            ? _compareBId
                            : null,
                        hint: const Text('Szenario B'),
                        items: [
                          for (final s in list)
                            DropdownMenuItem(value: s.id, child: Text(s.name)),
                        ],
                        onChanged: (v) => setState(() => _compareBId = v),
                      ),
                    ),
                  ],
                ),
              ),
              if (_compareAId != null &&
                  _compareBId != null &&
                  _compareAId != _compareBId)
                _ScenarioCompareView(
                  scenarioAId: _compareAId!,
                  scenarioBId: _compareBId!,
                  nameOf: (id) =>
                      list.where((s) => s.id == id).firstOrNull?.name ?? '',
                ),
              const SizedBox(height: 8),
            ],
          ],
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (e, _) => const SizedBox.shrink(),
    );
  }

  Future<void> _createScenario(BuildContext context) async {
    final nameController = TextEditingController();
    var kind = 'alternative';
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Szenario anlegen'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  autofocus: true,
                  decoration: const InputDecoration(labelText: 'Name *'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: kind,
                  decoration: const InputDecoration(labelText: 'Art'),
                  items: [
                    for (final k in ['estimate', 'invoice', 'alternative'])
                      DropdownMenuItem(
                        value: k,
                        child: Text(scenarioKindLabel(k)),
                      ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => kind = v);
                  },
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
    if (saved != true || nameController.text.trim().isEmpty) return;
    await ref
        .read(moveDaoProvider)
        .createScenario(
          moveId: widget.moveId,
          name: nameController.text.trim(),
          kind: kind,
        );
  }
}

class _ScenarioTile extends ConsumerWidget {
  const _ScenarioTile({required this.scenario});

  final CostScenarioRow scenario;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(scenarioItemsProvider(scenario.id));
    return ExpansionTile(
      title: Text(scenario.name),
      subtitle: Text(scenarioKindLabel(scenario.kind)),
      trailing: IconButton(
        icon: const Icon(Icons.delete_outline),
        tooltip: 'Szenario löschen',
        onPressed: () async {
          final confirmed = await showConfirmDialog(
            context,
            title: 'Szenario löschen?',
            message:
                'Das Szenario „${scenario.name}“ wird mit allen '
                'Positionen gelöscht.',
          );
          if (confirmed) {
            await ref.read(moveDaoProvider).deleteScenario(scenario.id);
          }
        },
      ),
      children: [
        ...items.when(
          data: (list) => [
            for (final item in list)
              ListTile(
                dense: true,
                title: Text(item.label),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(formatCentsDeWithCurrency(item.amountCents)),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, size: 20),
                      tooltip: 'Position löschen',
                      onPressed: () =>
                          ref.read(moveDaoProvider).deleteScenarioItem(item.id),
                    ),
                  ],
                ),
              ),
            ListTile(
              dense: true,
              title: const Text('Summe'),
              trailing: Text(
                formatCentsDeWithCurrency(
                  list.fold<int>(0, (s, i) => s + i.amountCents),
                ),
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
          ],
          loading: () => [const ListTile(title: Text('Lädt …'))],
          error: (e, _) => [
            const ListTile(title: Text('Positionen nicht ladbar.')),
          ],
        ),
        ListTile(
          dense: true,
          leading: const Icon(Icons.add),
          title: const Text('Position hinzufügen'),
          onTap: () => _addItem(context, ref),
        ),
      ],
    );
  }

  Future<void> _addItem(BuildContext context, WidgetRef ref) async {
    final labelController = TextEditingController();
    final amountController = TextEditingController();
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Position hinzufügen'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: labelController,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Bezeichnung *'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Betrag',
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
            child: const Text('Hinzufügen'),
          ),
        ],
      ),
    );
    if (saved != true || labelController.text.trim().isEmpty) return;
    final cents = parseGermanAmountToCents(amountController.text);
    if (cents == null) {
      if (context.mounted) {
        showMessage(context, 'Bitte gültigen Betrag eingeben.');
      }
      return;
    }
    await ref
        .read(moveDaoProvider)
        .addScenarioItem(
          scenarioId: scenario.id,
          label: labelController.text.trim(),
          amountCents: cents,
        );
  }
}

/// Gegenüberstellung zweier Szenarien: Positionen nach Label gematcht,
/// Summen und Differenz je Position und gesamt (B − A).
class _ScenarioCompareView extends ConsumerWidget {
  const _ScenarioCompareView({
    required this.scenarioAId,
    required this.scenarioBId,
    required this.nameOf,
  });

  final String scenarioAId;
  final String scenarioBId;
  final String Function(String id) nameOf;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsA = ref.watch(scenarioItemsProvider(scenarioAId));
    final itemsB = ref.watch(scenarioItemsProvider(scenarioBId));
    if (!itemsA.hasValue || !itemsB.hasValue) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Vergleich wird geladen …'),
      );
    }
    final comparison = compareScenarios(
      [
        for (final i in itemsA.value!)
          ScenarioItemInput(label: i.label, amountCents: i.amountCents),
      ],
      [
        for (final i in itemsB.value!)
          ScenarioItemInput(label: i.label, amountCents: i.amountCents),
      ],
    );
    String fmt(int? cents) =>
        cents == null ? '—' : formatCentsDeWithCurrency(cents);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${nameOf(scenarioAId)} → ${nameOf(scenarioBId)} '
            '(Differenz: B − A)',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          for (final row in comparison.rows)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                children: [
                  Expanded(flex: 3, child: Text(row.label)),
                  Expanded(flex: 2, child: Text(fmt(row.amountACents))),
                  Expanded(flex: 2, child: Text(fmt(row.amountBCents))),
                  Expanded(
                    flex: 2,
                    child: Text(
                      row.diffCents == null
                          ? (row.onlyInA ? 'nur in A' : 'nur in B')
                          : fmt(row.diffCents),
                      style: TextStyle(
                        color: row.diffCents != null && row.diffCents! > 0
                            ? Theme.of(context).colorScheme.error
                            : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const Divider(),
          Row(
            children: [
              const Expanded(flex: 3, child: Text('Gesamt')),
              Expanded(flex: 2, child: Text(fmt(comparison.totalACents))),
              Expanded(flex: 2, child: Text(fmt(comparison.totalBCents))),
              Expanded(
                flex: 2,
                child: Text(
                  fmt(comparison.totalDiffCents),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
