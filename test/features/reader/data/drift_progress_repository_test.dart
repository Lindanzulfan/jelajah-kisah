import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/core/database/app_database.dart' hide ReadingProgress;
import 'package:jelajah_kisah/features/reader/data/drift_progress_repository.dart';

void main() {
  late AppDatabase db;
  late DriftProgressRepository repo;
  var now = DateTime(2026, 12, 19, 8);

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftProgressRepository(db, clock: () => now);
    await db.into(db.profiles).insert(ProfilesCompanion.insert(
          id: 'raka',
          nickname: 'Raka',
          avatarId: 'avatar-01',
          grade: 2,
          createdAt: now,
        ));
  });
  tearDown(() => db.close());

  test('BCA-08: posisi halaman tersimpan saat pindah halaman', () async {
    expect(await repo.get('raka', 'cerita-uji'), isNull);
    await repo.savePage('raka', 'cerita-uji', 'p01', ['p01']);
    now = now.add(const Duration(minutes: 1));
    await repo.savePage('raka', 'cerita-uji', 'p03', ['p01', 'p02', 'p03']);

    final saved = await repo.get('raka', 'cerita-uji');
    expect(saved!.currentPageId, 'p03');
    expect(saved.path, ['p01', 'p02', 'p03']);
    expect(saved.updatedAt, now);
    expect(saved.isCompleted, isFalse);
    expect(await db.select(db.readingProgress).get(), hasLength(1));
  });

  test('BCA-08: cerita selesai tetap tercatat selesai saat dibaca ulang', () async {
    await repo.savePage('raka', 'cerita-uji', 'p04a', ['p01', 'p02', 'p03', 'p04a']);
    await repo.markCompleted('raka', 'cerita-uji');
    final completedAt = (await repo.get('raka', 'cerita-uji'))!.completedAt;
    expect(completedAt, isNotNull);

    now = now.add(const Duration(days: 1));
    await repo.savePage('raka', 'cerita-uji', 'p01', ['p01']);
    await repo.markCompleted('raka', 'cerita-uji');
    final again = (await repo.get('raka', 'cerita-uji'))!;
    expect(again.currentPageId, 'p01');
    expect(again.completedAt, completedAt, reason: 'waktu selesai pertama tidak ditimpa');
  });

  test('BCA-08: watchAll mengirim progres terbaru lebih dulu, hanya milik profil itu', () async {
    await db.into(db.profiles).insert(ProfilesCompanion.insert(
        id: 'nadia', nickname: 'Nadia', avatarId: 'avatar-02', grade: 5, createdAt: now));
    await repo.savePage('raka', 'cerita-a', 'p01', ['p01']);
    now = now.add(const Duration(minutes: 5));
    await repo.savePage('raka', 'cerita-b', 'p02', ['p01', 'p02']);
    await repo.savePage('nadia', 'cerita-a', 'p01', ['p01']);

    final list = await repo.watchAll('raka').first;
    expect(list.map((p) => p.storyId), ['cerita-b', 'cerita-a']);
  });
}
