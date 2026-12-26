/// Globale Suche über den FTS5-Index (Kartons, Inhalte, Dokumente,
/// Checkliste, Ledger, Abos, Übergaben). Treffer sind nach Typ gruppiert;
/// ein Tippen öffnet das Objekt, sofern es eine Detailseite hat.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/daos/search_dao.dart';

final searchResultsProvider =
    FutureProvider.family<List<SearchHit>, String>((ref, query) {
  if (query.trim().isEmpty) return Future.value(const []);
  return ref.watch(searchDaoProvider).search(query);
});

String _typeLabel(String entityType) {
  switch (entityType) {
    case 'box':
      return 'Kartons';
    case 'box_item':
      return 'Kartoninhalte';
    case 'document':
      return 'Dokumente';
    case 'checklist':
      return 'Checkliste';
    case 'ledger':
      return 'Buchungen';
    case 'subscription':
      return 'Abos & Verträge';
    case 'handover':
      return 'Übergaben';
    case 'template_doc':
      return 'Vorlagen-Entwürfe';
    default:
      return 'Sonstige';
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
          showMessage(context, 'Karton nicht mehr vorhanden.');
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
          showMessage(context, 'Eintrag nicht mehr vorhanden.');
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
          showMessage(context, 'Aufgabe nicht mehr vorhanden.');
        }
      default:
        showMessage(context, 'Für diesen Treffer gibt es keine Detailseite.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final results = ref.watch(searchResultsProvider(_query));
    return Scaffold(
      appBar: AppBar(title: const Text('Suche')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Suchen',
                hintText: 'z. B. Küchenmaschine, Mietvertrag, Ummeldung …',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Die Suche läuft vollständig auf diesem Gerät (FTS5-Index). '
              'Es werden keine Daten gesendet.',
              style: TextStyle(fontSize: 12),
            ),
          ),
          Expanded(
            child: _query.trim().isEmpty
                ? const Center(
                    child: Text('Suchbegriff eingeben, um alle Module zu durchsuchen.'),
                  )
                : AsyncValueView<List<SearchHit>>(
                    value: results,
                    emptyText: 'Keine Treffer für „$_query“.',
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
                            SectionHeader(_typeLabel(type)),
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
