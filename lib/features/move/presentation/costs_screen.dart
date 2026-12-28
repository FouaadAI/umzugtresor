/// Umzugskosten-Ledger mit Budget-Fortschrittsbalken und Belegfotos
/// (Ledger-Scope "move", refId = moveId).
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../../l10n/generated/app_localizations.dart';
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

String scenarioKindLabel(AppLocalizations l10n, String kind) {
  switch (kind) {
    case 'estimate':
      return l10n.costsScenarioEstimate;
    case 'invoice':
      return l10n.costsScenarioInvoice;
    default:
      return l10n.costsScenarioAlternative;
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
    final l10n = context.l10n;
    final entries = ref.watch(moveCostsProvider(moveId));
    final move = ref.watch(moveDetailProvider(moveId));
    final mediaStore = ref.watch(mediaStoreProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.costsTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addEntry(context, ref),
        icon: const Icon(Icons.add),
        label: Text(l10n.costsAddLabel),
      ),
      body: Column(
        children: [
          Expanded(
            child: AsyncValueView<List<LedgerEntryRow>>(
              value: entries,
              emptyText: l10n.costsEmpty,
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
                            l10n.costsTotalExpenses(
                              formatMoneyCents(expenses, l10n.localeName),
                            ),
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          if (income > 0)
                            Text(
                              l10n.costsIncome(
                                formatMoneyCents(income, l10n.localeName),
                              ),
                            ),
                          if (budget != null) ...[
                            const SizedBox(height: 8),
                            Text(
                              l10n.costsBudget(
                                formatMoneyCents(budget, l10n.localeName),
                              ),
                            ),
                            const SizedBox(height: 6),
                            LinearProgressIndicator(value: progress),
                            if (expenses > budget)
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Text(
                                  l10n.costsBudgetExceeded(
                                    formatMoneyCents(
                                      expenses - budget,
                                      l10n.localeName,
                                    ),
                                  ),
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                                ),
                              ),
                          ] else
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(l10n.costsNoBudget),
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
                              formatDate(
                                DateTime.fromMillisecondsSinceEpoch(
                                  e.entryDate,
                                ),
                                l10n.localeName,
                              ),
                            ),
                            trailing: Text(
                              formatMoneyCents(e.amountCents, l10n.localeName),
                              style: TextStyle(
                                color: e.amountCents < 0
                                    ? Theme.of(context).colorScheme.error
                                    : null,
                              ),
                            ),
                            onLongPress: () async {
                              final confirmed = await showConfirmDialog(
                                context,
                                title: l10n.costsDeleteEntryTitle,
                                message: l10n.costsDeleteEntryMessage(e.title),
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
    final l10n = context.l10n;
    final titleController = TextEditingController();
    final amountController = TextEditingController();
    var date = DateTime.now();
    String? receiptPath;
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(l10n.costsAddEntryTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  autofocus: true,
                  decoration: InputDecoration(labelText: l10n.costsFieldTitle),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.costsFieldAmount,
                    suffixText: '€',
                  ),
                ),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.costsFieldDate),
                  subtitle: Text(formatDate(date, l10n.localeName)),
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
                            ? l10n.costsReceiptPresent
                            : l10n.costsNoReceipt,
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
                      child: Text(l10n.costsReceiptButton),
                    ),
                  ],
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
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
    if (saved != true || titleController.text.trim().isEmpty) return;
    final cents = parseGermanAmountToCents(amountController.text);
    if (cents == null) {
      if (context.mounted) {
        showMessage(context, context.l10n.costsInvalidAmount);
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
    final l10n = context.l10n;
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
          title: Text(l10n.costsScenariosTitle),
          subtitle: Text(
            list.isEmpty
                ? l10n.costsScenariosSubtitleEmpty
                : l10n.costsScenariosCount(list.length),
          ),
          children: [
            for (final scenario in list) _ScenarioTile(scenario: scenario),
            ListTile(
              leading: const Icon(Icons.add),
              title: Text(l10n.costsCreateScenario),
              onTap: () => _createScenario(context),
            ),
            if (list.length >= 2) ...[
              const Divider(),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Text(
                  l10n.costsCompareTitle,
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
                        hint: Text(l10n.costsScenarioA),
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
                        hint: Text(l10n.costsScenarioB),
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
    final l10n = context.l10n;
    final nameController = TextEditingController();
    var kind = 'alternative';
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(l10n.costsCreateScenario),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  autofocus: true,
                  decoration: InputDecoration(labelText: l10n.costsFieldName),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: kind,
                  decoration: InputDecoration(labelText: l10n.costsFieldKind),
                  items: [
                    for (final k in ['estimate', 'invoice', 'alternative'])
                      DropdownMenuItem(
                        value: k,
                        child: Text(scenarioKindLabel(l10n, k)),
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
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.costsCreate),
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
    final l10n = context.l10n;
    final items = ref.watch(scenarioItemsProvider(scenario.id));
    return ExpansionTile(
      title: Text(scenario.name),
      subtitle: Text(scenarioKindLabel(l10n, scenario.kind)),
      trailing: IconButton(
        icon: const Icon(Icons.delete_outline),
        tooltip: l10n.costsDeleteScenarioTooltip,
        onPressed: () async {
          final confirmed = await showConfirmDialog(
            context,
            title: l10n.costsDeleteScenarioTitle,
            message: l10n.costsDeleteScenarioMessage(scenario.name),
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
                    Text(formatMoneyCents(item.amountCents, l10n.localeName)),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, size: 20),
                      tooltip: l10n.costsItemDeleteTooltip,
                      onPressed: () =>
                          ref.read(moveDaoProvider).deleteScenarioItem(item.id),
                    ),
                  ],
                ),
              ),
            ListTile(
              dense: true,
              title: Text(l10n.costsSumLabel),
              trailing: Text(
                formatMoneyCents(
                  list.fold<int>(0, (s, i) => s + i.amountCents),
                  l10n.localeName,
                ),
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
          ],
          loading: () => [ListTile(title: Text(l10n.costsLoading))],
          error: (e, _) => [ListTile(title: Text(l10n.costsItemsError))],
        ),
        ListTile(
          dense: true,
          leading: const Icon(Icons.add),
          title: Text(l10n.costsAddItem),
          onTap: () => _addItem(context, ref),
        ),
      ],
    );
  }

  Future<void> _addItem(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final labelController = TextEditingController();
    final amountController = TextEditingController();
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.costsAddItem),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: labelController,
                autofocus: true,
                decoration: InputDecoration(labelText: l10n.costsFieldTitle),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.costsFieldAmountPlain,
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
            child: Text(l10n.add),
          ),
        ],
      ),
    );
    if (saved != true || labelController.text.trim().isEmpty) return;
    final cents = parseGermanAmountToCents(amountController.text);
    if (cents == null) {
      if (context.mounted) {
        showMessage(context, context.l10n.costsInvalidAmount);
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
    final l10n = context.l10n;
    final itemsA = ref.watch(scenarioItemsProvider(scenarioAId));
    final itemsB = ref.watch(scenarioItemsProvider(scenarioBId));
    if (!itemsA.hasValue || !itemsB.hasValue) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Text(l10n.costsCompareLoading),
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
        cents == null ? '—' : formatMoneyCents(cents, l10n.localeName);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.costsCompareHeader(nameOf(scenarioAId), nameOf(scenarioBId)),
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
                          ? (row.onlyInA ? l10n.costsOnlyInA : l10n.costsOnlyInB)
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
              Expanded(flex: 3, child: Text(l10n.costsTotalLabel)),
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
