import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// Profil anak, dibuat lokal di perangkat (D-001, PRO-01).
@DataClassName('ProfileRow')
class Profiles extends Table {
  TextColumn get id => text()(); // UUID
  TextColumn get nickname => text()();
  TextColumn get avatarId => text()();
  IntColumn get grade => integer()(); // 0 = TK, 1–6
  RealColumn get fontScale => real().withDefault(const Constant(1.0))();
  RealColumn get narrationSpeed => real().withDefault(const Constant(1.0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Posisi baca per profil dan cerita (BCA-08).
@DataClassName('ReadingProgressRow')
class ReadingProgress extends Table {
  TextColumn get profileId => text().references(Profiles, #id)();
  TextColumn get storyId => text()();
  TextColumn get currentPageId => text()();
  TextColumn get pathJson => text()(); // daftar halaman yang dilewati
  DateTimeColumn get completedAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {profileId, storyId};
}

/// Setiap percobaan menjawab soal kuis (KUI-03).
@DataClassName('QuizAttemptRow')
class QuizAttempts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get profileId => text().references(Profiles, #id)();
  TextColumn get storyId => text()();
  TextColumn get questionId => text()();
  IntColumn get selectedIndex => integer()();
  BoolColumn get isCorrect => boolean().nullable()(); // null untuk reflektif
  IntColumn get attemptNo => integer()();
  DateTimeColumn get answeredAt => dateTime()();
}

/// Kartu tokoh yang sudah didapat. Satu kartu per cerita (KOL-01).
@DataClassName('CollectedCardRow')
class CollectedCards extends Table {
  TextColumn get profileId => text().references(Profiles, #id)();
  TextColumn get cardId => text()();
  TextColumn get storyId => text()();
  DateTimeColumn get collectedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {profileId, cardId};
}

@DriftDatabase(tables: [Profiles, ReadingProgress, QuizAttempts, CollectedCards])
class AppDatabase extends _$AppDatabase {
  /// [executor] diisi `NativeDatabase.memory()` di test.
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'jelajah_kisah'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}
