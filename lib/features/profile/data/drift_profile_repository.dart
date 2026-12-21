import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../domain/profile.dart';
import '../domain/profile_repository.dart';
import '../domain/reading_level.dart';

/// Implementasi [ProfileRepository] dengan Drift. Data hanya di perangkat
/// (D-001, D-002).
class DriftProfileRepository implements ProfileRepository {
  DriftProfileRepository(this._db, {DateTime Function()? clock, String Function()? newId})
      : _clock = clock ?? DateTime.now,
        _newId = newId ?? const Uuid().v4;

  final AppDatabase _db;
  final DateTime Function() _clock;
  final String Function() _newId;

  Profile _toDomain(ProfileRow row) => Profile(
        id: row.id,
        nickname: row.nickname,
        avatarId: row.avatarId,
        grade: row.grade,
        fontScale: row.fontScale,
        narrationSpeed: row.narrationSpeed,
        createdAt: row.createdAt,
      );

  SimpleSelectStatement<$ProfilesTable, ProfileRow> _byId(String id) =>
      _db.select(_db.profiles)..where((t) => t.id.equals(id));

  @override
  Stream<List<Profile>> watchAll() {
    final query = _db.select(_db.profiles)
      ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]);
    return query.watch().map((rows) => rows.map(_toDomain).toList());
  }

  @override
  Stream<Profile?> watch(String id) =>
      _byId(id).watchSingleOrNull().map((row) => row == null ? null : _toDomain(row));

  @override
  Future<Profile?> get(String id) async {
    final row = await _byId(id).getSingleOrNull();
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<Profile> create({
    required String nickname,
    required String avatarId,
    required int grade,
  }) {
    final name = normalizeNickname(nickname);
    if (name == null) throw ArgumentError.value(nickname, 'nickname', 'kosong');
    if (!avatarIds.contains(avatarId)) {
      throw ArgumentError.value(avatarId, 'avatarId', 'tidak dikenal');
    }
    if (grade < kMinGrade || grade > kMaxGrade) {
      throw ArgumentError.value(grade, 'grade', 'harus $kMinGrade–$kMaxGrade');
    }
    return _db.transaction(() async {
      final count = await _db.profiles.count().getSingle();
      if (count >= kMaxProfiles) throw const ProfileLimitException();
      final profile = Profile(
        id: _newId(),
        nickname: name,
        avatarId: avatarId,
        grade: grade,
        createdAt: _clock(),
      );
      await _db.into(_db.profiles).insert(ProfilesCompanion.insert(
            id: profile.id,
            nickname: profile.nickname,
            avatarId: profile.avatarId,
            grade: profile.grade,
            createdAt: profile.createdAt,
          ));
      return profile;
    });
  }

  @override
  Future<void> updateReadingSettings(
    String id, {
    double? fontScale,
    double? narrationSpeed,
  }) async {
    await (_db.update(_db.profiles)..where((t) => t.id.equals(id))).write(
      ProfilesCompanion(
        fontScale: fontScale == null ? const Value.absent() : Value(fontScale),
        narrationSpeed:
            narrationSpeed == null ? const Value.absent() : Value(narrationSpeed),
      ),
    );
  }
}

final profileRepositoryProvider = Provider<ProfileRepository>(
    (ref) => DriftProfileRepository(ref.watch(appDatabaseProvider)));
