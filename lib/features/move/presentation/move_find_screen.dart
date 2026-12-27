/// „Wo ist X?" (Paket 3): umzugs-lokale, strukturierte Suche über
/// Kartons und Gegenstände. Jeder Treffer zeigt den Standort
/// (Karton-Nr./Label, Zielraum, Karton-Status) und den Item-Status —
/// inklusive der Zugangsnotizen (Türbreite, Treppenhaus, Demontage).
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../core/database/daos/move_dao.dart';
import 'box_detail_screen.dart';
import 'boxes_screen.dart';

class MoveFindScreen extends ConsumerStatefulWidget {
  const MoveFindScreen({super.key, required this.moveId});

  final String moveId;

  @override
  ConsumerState<MoveFindScreen> createState() => _MoveFindScreenState();
}

class _MoveFindScreenState extends ConsumerState<MoveFindScreen> {
  final _controller = TextEditingController();
  Future<List<MoveFindHit>>? _results;
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _runSearch(String query) {
    setState(() {
      _query = query.trim();
      _results = ref.read(moveDaoProvider).findInMove(widget.moveId, query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wo ist …?')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              autofocus: true,
              decoration: InputDecoration(
                labelText: 'Gegenstand, Raum oder Notiz suchen',
                hintText: 'z. B. Bohrmaschine, Küche, Treppenhaus',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _controller.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _controller.clear();
                          _runSearch('');
                        },
                      ),
              ),
              onChanged: _runSearch,
              onSubmitted: _runSearch,
            ),
          ),
          Expanded(
            child: _results == null
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Suchbegriff eingeben — gesucht wird in Kartons, '
                        'Gegenständen und ihren Notizen (auch Türbreite, '
                        'Treppenhaus und Demontage). Alles offline.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : FutureBuilder<List<MoveFindHit>>(
                    future: _results,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return const Center(
                          child: Text(
                            'Die Suche konnte nicht ausgeführt werden.',
                          ),
                        );
                      }
                      final hits = snapshot.data ?? const <MoveFindHit>[];
                      if (hits.isEmpty) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              'Nichts gefunden für „$_query".',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        );
                      }
                      return ListView.builder(
                        itemCount: hits.length,
                        itemBuilder: (context, index) {
                          final hit = hits[index];
                          final box = hit.box;
                          return Card(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ListTile(
                                  leading: const Icon(
                                    Icons.inventory_2_outlined,
                                  ),
                                  title: Text(
                                    'Karton ${box.boxNumber}'
                                    '${box.label.isNotEmpty ? ' — ${box.label}' : ''}'
                                    '${box.openFirst ? ' · Sofort öffnen' : ''}',
                                  ),
                                  subtitle: Text(
                                    'Standort: '
                                    '${box.room.isNotEmpty ? 'Zielraum ${box.room}' : 'kein Zielraum'}'
                                    ' · Karton ${boxStatusLabel(box.status)}',
                                  ),
                                  trailing: const Icon(Icons.chevron_right),
                                  onTap: () => context.go(
                                    '/move/${widget.moveId}/boxes/${box.id}',
                                  ),
                                ),
                                for (final item in hit.matchingItems)
                                  ListTile(
                                    dense: true,
                                    leading: Icon(
                                      item.status == 'damaged'
                                          ? Icons.broken_image_outlined
                                          : item.status == 'missing'
                                          ? Icons.help_outline
                                          : Icons.check_circle_outline,
                                      size: 20,
                                    ),
                                    title: Text(
                                      '${item.name} (×${item.quantity})',
                                    ),
                                    subtitle: Text(
                                      'Status: ${itemStatusLabel(item.status)}'
                                      '${item.doorWidthCm != null ? ' · Türbreite ${item.doorWidthCm} cm' : ''}'
                                      '${item.stairsNote.isNotEmpty ? '\nTreppenhaus/Zugang: ${item.stairsNote}' : ''}'
                                      '${item.disassemblyNote.isNotEmpty ? '\nDemontage: ${item.disassemblyNote}' : ''}'
                                      '${item.notes.isNotEmpty ? '\n${item.notes}' : ''}',
                                    ),
                                    onTap: () => context.go(
                                      '/move/${widget.moveId}/boxes/${box.id}',
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
