import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';

/// Kartu tokoh yang sudah didapat satu profil.
class CollectedCard {
  const CollectedCard({
    required this.cardId,
    required this.storyId,
    required this.collectedAt,
  });

  final String cardId;
  final String storyId;
  final DateTime collectedAt;
}

abstract interface class CardRepository {
  /// Menambah kartu ke koleksi. Mengembalikan false jika kartu sudah ada;
  /// kartu tidak bertambah saat cerita diulang (KOL-01).
  Future<bool> collect(String profileId, String cardId, String storyId);

  Stream<List<CollectedCard>> watchAll(String profileId);
}

class DriftCardRepository implements CardRepository {
  DriftCardRepository(this._db, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final AppDatabase _db;
  final DateTime Function() _clock;

  @override
  Future<bool> collect(String profileId, String cardId, String storyId) {
    return _db.transaction(() async {
      final existing = await (_db.select(_db.collectedCards)
            ..where((t) => t.profileId.equals(profileId) & t.cardId.equals(cardId)))
          .getSingleOrNull();
      if (existing != null) return false;
      await _db.into(_db.collectedCards).insert(CollectedCardsCompanion.insert(
            profileId: profileId,
            cardId: cardId,
            storyId: storyId,
            collectedAt: _clock(),
          ));
      return true;
    });
  }

  @override
  Stream<List<CollectedCard>> watchAll(String profileId) {
    final query = _db.select(_db.collectedCards)
      ..where((t) => t.profileId.equals(profileId))
      ..orderBy([(t) => OrderingTerm.asc(t.collectedAt)]);
    return query.watch().map((rows) => [
          for (final r in rows)
            CollectedCard(cardId: r.cardId, storyId: r.storyId, collectedAt: r.collectedAt),
        ]);
  }
}

final cardRepositoryProvider = Provider<CardRepository>(
    (ref) => DriftCardRepository(ref.watch(appDatabaseProvider)));
