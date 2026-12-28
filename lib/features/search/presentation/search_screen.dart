/// Globale Suche über den FTS5-Index (Kartons, Inhalte, Dokumente,
/// Checkliste, Ledger, Abos, Übergaben). Treffer sind nach Typ gruppiert;
/// ein Tippen öffnet das Objekt, sofern es eine Detailseite hat.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../core/database/daos/search_dao.dart';

final searchResultsProvider =
    FutureProvider.family<List<SearchHit>, String>((ref, query) {
  if (query.trim().isEmpty) return Future.value(const []);
  return ref.watch(searchDaoProvider).search(query);
});

String _typeLabel(AppLocalizations l10n, String entityType) {
  switch (entityType) {
    case 'box':
      return l10n.searchBoxes;
    case 'box_item':
      return l10n.searchBoxItems;
    case 'document':
      return l10n.searchDocuments;
    case 'checklist':
      return l10n.searchChecklist;
    case 'ledger':
      return l10n.searchLedger;
    case 'subscription':
      return l10n.searchSubscriptions;
    case 'handover':
      return l10n.searchHandovers;
    case 'template_doc':
      return l10n.searchTemplateDrafts;
    default:
      return l10n.searchOther;
  }
}

IconData _typeIcon(String entityType) {
  switch (entityType) {
    case 'box':
      return Icons.inventory_2_outlined;
    case 'box_item':
      return Icons.list_alt_outlined;
    case 'document':
      return Icons.description_outlined;
    case 'checklist':
      return Icons.checklist_outlined;
    case 'ledger':
      return Icons.receipt_long_outlined;
    case 'subscription':
      return Icons.subscriptions_outlined;
    case 'handover':
      return Icons.key_outlined;
    case 'template_doc':
      return Icons.article_outlined;
    default:
      return Icons.search;
  }
}

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openHit(SearchHit hit) async {
    final moveDao = ref.read(moveDaoProvider);
    switch (hit.entityType) {
      case 'document':
        context.go('/vault/doc/${hit.entityId}');
      case 'subscription':
        context.go('/vault/subs/${hit.entityId}');
      case 'handover':
        context.go('/handover/${hit.entityId}');
      case 'template_doc':
        context.go('/templates/html-draft/${hit.entityId}');
      case 'box':
        final box = await moveDao.getBox(hit.entityId);
        if (box != null && mounted) {
          context.go('/move/${box.moveId}/boxes/${box.id}');
        } else if (mounted) {
          showMessage(context, context.l10n.searchBoxGone);
        }
      case 'box_item':
        // Die übergeordnete Box über die Umzüge finden (lokal, kleine Datenmengen).
        final moves = await moveDao.watchMoves().first;
        var found = false;
        for (final move in moves) {
          final items = await moveDao.itemsOfMove(move.id);
          for (final item in items) {
            if (item.id == hit.entityId) {
              if (mounted) {
                context.go('/move/${move.id}/boxes/${item.boxId}');
              }
              found = true;
              break;
            }
          }
          if (found) break;
        }
        if (!found && mounted) {
          showMessage(context, context.l10n.searchEntryGone);
        }
      case 'checklist':
        final moves = await moveDao.watchMoves().first;
        var found = false;
        for (final move in moves) {
          final items = await moveDao.watchChecklist(move.id).first;
          if (items.any((i) => i.id == hit.entityId)) {
            if (mounted) context.go('/move/${move.id}/checklist');
            found = true;
            break;
          }
        }
        if (!found && mounted) {
          showMessage(context, context.l10n.searchTaskGone);
        }
      default:
        showMessage(context, context.l10n.searchNoDetailPage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final results = ref.watch(searchResultsProvider(_query));
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.search)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              autofocus: true,
              decoration: InputDecoration(
                labelText: context.l10n.searchFieldLabel,
                hintText: context.l10n.searchHintExample,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              context.l10n.searchLocalNote,
              style: const TextStyle(fontSize: 12),
            ),
          ),
          Expanded(
            child: _query.trim().isEmpty
                ? Center(
                    child: Text(context.l10n.searchEmptyPrompt),
                  )
                : AsyncValueView<List<SearchHit>>(
                    value: results,
                    emptyText: context.l10n.searchNoResults(_query),
                    onRetry: () =>
                        ref.invalidate(searchResultsProvider(_query)),
                    data: (hits) {
                      final groups = <String, List<SearchHit>>{};
                      for (final hit in hits) {
                        groups.putIfAbsent(hit.entityType, () => []).add(hit);
                      }
                      final types = groups.keys.toList()..sort();
                      return ListView(
                        children: [
                          for (final type in types) ...[
                            SectionHeader(_typeLabel(context.l10n, type)),
                            for (final hit in groups[type]!)
                              ListTile(
                                leading: Icon(_typeIcon(type)),
                                title: Text(hit.title),
                                subtitle: hit.body.isEmpty
                                    ? null
                                    : Text(
                                        hit.body,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () => _openHit(hit),
                              ),
                          ],
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
