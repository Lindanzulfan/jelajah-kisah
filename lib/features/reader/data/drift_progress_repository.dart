import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart' hide ReadingProgress;
import '../../../core/database/database_provider.dart';
import '../../profile/data/active_profile_provider.dart';
import '../domain/progress_repository.dart';

/// Implementasi [ProgressRepository] dengan Drift. Data hanya di perangkat.
class DriftProgressRepository implements ProgressRepository {
  DriftProgressRepository(this._db, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final AppDatabase _db;
  final DateTime Function() _clock;

  ReadingProgress _toDomain(ReadingProgressRow row) => ReadingProgress(
        profileId: row.profileId,
        storyId: row.storyId,
        currentPageId: row.currentPageId,
        path: List.unmodifiable(
            (jsonDecode(row.pathJson) as List).cast<String>()),
        completedAt: row.completedAt,
        updatedAt: row.updatedAt,
      );

  SimpleSelectStatement<$ReadingProgressTable, ReadingProgressRow> _query(
          String profileId, String storyId) =>
      _db.select(_db.readingProgress)
        ..where((t) => t.profileId.equals(profileId) & t.storyId.equals(storyId));

  @override
  Future<ReadingProgress?> get(String profileId, String storyId) async {
    final row = await _query(profileId, storyId).getSingleOrNull();
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<void> savePage(
    String profileId,
    String storyId,
    String pageId,
    List<String> path,
  ) async {
    // completedAt tidak disentuh, supaya cerita yang dibaca ulang tetap
    // tercatat selesai.
    await _db.into(_db.readingProgress).insert(
          ReadingProgressCompanion.insert(
            profileId: profileId,
            storyId: storyId,
            currentPageId: pageId,
            pathJson: jsonEncode(path),
            updatedAt: _clock(),
          ),
          onConflict: DoUpdate(
            (old) => ReadingProgressCompanion(
              currentPageId: Value(pageId),
              pathJson: Value(jsonEncode(path)),
              updatedAt: Value(_clock()),
            ),
          ),
        );
  }

  @override
  Future<void> markCompleted(String profileId, String storyId) async {
    final now = _clock();
    await (_db.update(_db.readingProgress)
          ..where((t) =>
              t.profileId.equals(profileId) &
              t.storyId.equals(storyId) &
              t.completedAt.isNull()))
        .write(ReadingProgressCompanion(
            completedAt: Value(now), updatedAt: Value(now)));
  }

  @override
  Stream<List<ReadingProgress>> watchAll(String profileId) {
    final query = _db.select(_db.readingProgress)
      ..where((t) => t.profileId.equals(profileId))
      ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]);
    return query.watch().map((rows) => rows.map(_toDomain).toList());
  }
}

final progressRepositoryProvider = Provider<ProgressRepository>(
    (ref) => DriftProgressRepository(ref.watch(appDatabaseProvider)));

/// Semua progres baca profil aktif, terbaru di atas. Kosong tanpa profil.
final profileProgressProvider = StreamProvider<List<ReadingProgress>>((ref) {
  final profileId = ref.watch(activeProfileIdProvider);
  if (profileId == null) return Stream.value(const []);
  return ref.watch(progressRepositoryProvider).watchAll(profileId);
});
