/// FTS5-Volltextsuche (Spezifikation §6.3). Der Index wird explizit bei
/// jedem Schreibvorgang in derselben Transaktion gepflegt (statt Triggern —
/// so ist das Verhalten testbar). Falls FTS5 in der gebündelten SQLite
/// fehlt, fällt die Suche auf LIKE zurück, statt abzustürzen.
library;

import 'package:drift/drift.dart';

import '../database.dart';

/// Ein Suchtreffer, gruppiert nach Entitätstyp anzeigbar.
class SearchHit {
  const SearchHit({
    required this.entityType,
    required this.entityId,
    required this.title,
    required this.body,
  });

  /// box | box_item | document | checklist | ledger | handover | subscription
  final String entityType;
  final String entityId;
  final String title;
  final String body;
}

class SearchDao {
  SearchDao(this._db);

  final AppDatabase _db;
  bool? _ftsAvailableCache;

  /// Prüft (und cached), ob die FTS5-Tabelle nutzbar ist.
  Future<bool> ftsAvailable() async {
    if (_ftsAvailableCache != null) return _ftsAvailableCache!;
    try {
      await _db.customSelect(
        'SELECT entity_id FROM $searchIndexTable LIMIT 1',
      ).get();
      _ftsAvailableCache = true;
    } catch (_) {
      _ftsAvailableCache = false;
    }
    return _ftsAvailableCache!;
  }

  /// Indexiert eine Entität neu (alte Zeile wird ersetzt).
  Future<void> indexEntity({
    required String entityType,
    required String entityId,
    required String title,
    String body = '',
  }) async {
    if (!await ftsAvailable()) return;
    await _db.transaction(() async {
      await _db.customStatement(
        'DELETE FROM $searchIndexTable WHERE entity_type = ? AND entity_id = ?',
        [entityType, entityId],
      );
      await _db.customInsert(
        'INSERT INTO $searchIndexTable (entity_type, entity_id, title, body) '
        'VALUES (?, ?, ?, ?)',
        variables: [
          Variable.withString(entityType),
          Variable.withString(entityId),
          Variable.withString(title),
          Variable.withString(body),
        ],
      );
    });
  }

  /// Entfernt eine Entität aus dem Index.
  Future<void> removeEntity({
    required String entityType,
    required String entityId,
  }) async {
    if (!await ftsAvailable()) return;
    await _db.customStatement(
      'DELETE FROM $searchIndexTable WHERE entity_type = ? AND entity_id = ?',
      [entityType, entityId],
    );
  }

  /// Leert den Index vollständig (für den Neuaufbau in den Einstellungen).
  Future<void> clearIndex() async {
    if (!await ftsAvailable()) return;
    await _db.customStatement('DELETE FROM $searchIndexTable');
  }

  /// Sucht mit FTS5 MATCH und Präfix ("wort*"); bei fehlendem FTS5 oder
  /// leerem Index greift der LIKE-Fallback über dieselbe Tabelle, falls sie
  /// existiert, sonst über die Haupttabellen der wichtigsten Entitäten.
  Future<List<SearchHit>> search(String rawQuery) async {
    final query = rawQuery.trim();
    if (query.isEmpty) return const [];
    if (await ftsAvailable()) {
      final match = _buildMatchExpression(query);
      try {
        final rows = await _db.customSelect(
          'SELECT entity_type, entity_id, title, body FROM $searchIndexTable '
          'WHERE $searchIndexTable MATCH ? ORDER BY rank LIMIT 100',
          variables: [Variable.withString(match)],
        ).get();
        if (rows.isNotEmpty) {
          return rows
              .map((r) => SearchHit(
                    entityType: r.read<String>('entity_type'),
                    entityId: r.read<String>('entity_id'),
                    title: r.read<String>('title'),
                    body: r.read<String>('body'),
                  ))
              .toList();
        }
      } catch (_) {
        // Fällt unten auf LIKE zurück.
      }
      return _likeSearch(query);
    }
    return _likeSearch(query);
  }

  String _buildMatchExpression(String query) {
    // Wörter säubern (FTS5-Sonderzeichen entfernen) und als Präfix suchen.
    final words = query
        .split(RegExp(r'\s+'))
        .map((w) => w.replaceAll(RegExp(r'["*():^]'), ''))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return '""';
    return words.map((w) => '"$w"*').join(' ');
  }

  Future<List<SearchHit>> _likeSearch(String query) async {
    final hits = <SearchHit>[];
    final pattern = '%${query.replaceAll('%', '').replaceAll('_', '')}%';
    Future<void> collect(
      String sql,
      String entityType,
    ) async {
      final rows = await _db.customSelect(
        sql,
        variables: [Variable.withString(pattern)],
      ).get();
      for (final r in rows) {
        hits.add(SearchHit(
          entityType: entityType,
          entityId: r.read<String>('id'),
          title: r.read<String>('title'),
          body: r.data['body']?.toString() ?? '',
        ));
      }
    }

    await collect(
      'SELECT id, title, notes AS body FROM vault_documents WHERE title LIKE ?1 OR notes LIKE ?1',
      'document',
    );
    await collect(
      'SELECT id, name AS title, notes AS body FROM box_items WHERE name LIKE ?1 OR notes LIKE ?1',
      'box_item',
    );
    await collect(
      "SELECT id, (label || ' ' || room) AS title, notes AS body FROM boxes WHERE label LIKE ?1 OR room LIKE ?1 OR notes LIKE ?1",
      'box',
    );
    await collect(
      'SELECT id, title, description AS body FROM checklist_items WHERE title LIKE ?1 OR description LIKE ?1',
      'checklist',
    );
    await collect(
      'SELECT id, title, notes AS body FROM ledger_entries WHERE title LIKE ?1 OR notes LIKE ?1',
      'ledger',
    );
    await collect(
      'SELECT id, title, notes AS body FROM subscriptions WHERE title LIKE ?1 OR provider LIKE ?1 OR notes LIKE ?1',
      'subscription',
    );
    return hits;
  }
}
