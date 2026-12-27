/// DAO für die PDF-Studio-Persistenz aus Paket 3: Stempel-Favoriten
/// (`stamp_favorites`) und Redaktions-Profile (`redaction_profiles`,
/// Schema v5). Regionen eines Profils liegen als JSON in der
/// `regionsJson`-Spalte; Kodierung/Dekodierung macht
/// `features/vault/domain/redaction_profile.dart` (rein, testbar).
library;

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../app/providers.dart' show databaseProvider;
import '../../../features/vault/domain/redaction_profile.dart';
import '../database.dart';

/// Provider dieser DAO — bewusst hier deklariert (Paket-3-Zuschnitt),
/// damit `app/providers.dart` unverändert bleibt.
final pdfStudioDaoProvider = Provider<PdfStudioDao>(
  (ref) => PdfStudioDao(ref.watch(databaseProvider)),
);

class PdfStudioDao {
  PdfStudioDao(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  int _now() => DateTime.now().millisecondsSinceEpoch;

  // --- Stempel-Favoriten -------------------------------------------------

  Future<List<StampFavoriteRow>> allStampFavorites() {
    return (_db.select(_db.stampFavorites)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  Stream<List<StampFavoriteRow>> watchStampFavorites() {
    return (_db.select(_db.stampFavorites)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Future<StampFavoriteRow> addStampFavorite({
    required String stampText,
    required int colorValue,
    String? id,
  }) async {
    final text = stampText.trim();
    if (text.isEmpty) {
      throw ArgumentError('Bitte einen Stempeltext eingeben.');
    }
    final favoriteId = id ?? _uuid.v4();
    await _db.into(_db.stampFavorites).insert(StampFavoritesCompanion.insert(
          id: favoriteId,
          stampText: text,
          colorValue: colorValue,
          createdAt: _now(),
        ));
    return (await (_db.select(_db.stampFavorites)
              ..where((t) => t.id.equals(favoriteId)))
            .getSingleOrNull()) ??
        (throw StateError('Stempel-Favorit wurde nicht gespeichert.'));
  }

  Future<void> deleteStampFavorite(String id) async {
    await (_db.delete(_db.stampFavorites)..where((t) => t.id.equals(id)))
        .go();
  }

  // --- Redaktions-Profile --------------------------------------------------

  Future<List<RedactionProfileRow>> allRedactionProfiles() {
    return (_db.select(_db.redactionProfiles)
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
  }

  Future<RedactionProfileRow?> getRedactionProfile(String id) {
    return (_db.select(_db.redactionProfiles)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Die Regionen eines Profils, dekodiert aus `regionsJson`.
  /// Wirft eine [FormatException], wenn der gespeicherte JSON-String
  /// beschädigt ist — Aufrufer zeigen das ehrlich an.
  List<RedactionRegion> regionsOf(RedactionProfileRow profile) =>
      decodeRedactionRegions(profile.regionsJson);

  Future<RedactionProfileRow> addRedactionProfile({
    required String name,
    required List<RedactionRegion> regions,
    String? id,
  }) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('Bitte einen Profilnamen eingeben.');
    }
    if (regions.isEmpty) {
      throw ArgumentError('Ein Profil braucht mindestens einen Bereich.');
    }
    final profileId = id ?? _uuid.v4();
    final now = _now();
    await _db
        .into(_db.redactionProfiles)
        .insert(RedactionProfilesCompanion.insert(
          id: profileId,
          name: trimmed,
          regionsJson: Value(encodeRedactionRegions(regions)),
          createdAt: now,
          updatedAt: now,
        ));
    return (await getRedactionProfile(profileId))!;
  }

  /// Ersetzt Name und Regionen eines bestehenden Profils.
  Future<void> updateRedactionProfile({
    required String id,
    required String name,
    required List<RedactionRegion> regions,
  }) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('Bitte einen Profilnamen eingeben.');
    }
    if (regions.isEmpty) {
      throw ArgumentError('Ein Profil braucht mindestens einen Bereich.');
    }
    await (_db.update(_db.redactionProfiles)..where((t) => t.id.equals(id)))
        .write(RedactionProfilesCompanion(
      name: Value(trimmed),
      regionsJson: Value(encodeRedactionRegions(regions)),
      updatedAt: Value(_now()),
    ));
  }

  Future<void> deleteRedactionProfile(String id) async {
    await (_db.delete(_db.redactionProfiles)..where((t) => t.id.equals(id)))
        .go();
  }
}
