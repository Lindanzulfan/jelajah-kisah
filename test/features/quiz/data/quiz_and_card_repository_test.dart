import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/core/database/app_database.dart';
import 'package:jelajah_kisah/features/collection/data/card_repository.dart';
import 'package:jelajah_kisah/features/quiz/data/drift_quiz_attempt_repository.dart';

void main() {
  late AppDatabase db;
  final now = DateTime(2026, 12, 20, 9);

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    for (final id in ['raka', 'nadia']) {
      await db.into(db.profiles).insert(ProfilesCompanion.insert(
          id: id, nickname: id, avatarId: 'avatar-01', grade: 2, createdAt: now));
    }
  });
  tearDown(() => db.close());

  test('KUI-03: setiap percobaan kuis tersimpan, reflektif dengan isCorrect null', () async {
    final repo = DriftQuizAttemptRepository(db, clock: () => now);
    await repo.record(profileId: 'raka', storyId: 'cerita-uji', questionId: 'q1',
        selectedIndex: 1, isCorrect: false, attemptNo: 1);
    await repo.record(profileId: 'raka', storyId: 'cerita-uji', questionId: 'q1',
        selectedIndex: 0, isCorrect: true, attemptNo: 2);
    await repo.record(profileId: 'raka', storyId: 'cerita-uji', questionId: 'q3',
        selectedIndex: 2, isCorrect: null, attemptNo: 1);

    final rows = await db.select(db.quizAttempts).get();
    expect(rows.map((r) => (r.questionId, r.attemptNo, r.isCorrect)), [
      ('q1', 1, false),
      ('q1', 2, true),
      ('q3', 1, null),
    ]);
    expect(rows.first.answeredAt, now);
  });

  test('KOL-01: kartu yang sama tidak bertambah saat cerita diulang', () async {
    final repo = DriftCardRepository(db, clock: () => now);
    expect(await repo.collect('raka', 'cerita-uji', 'cerita-uji'), isTrue);
    expect(await repo.collect('raka', 'cerita-uji', 'cerita-uji'), isFalse);
    expect(await repo.collect('nadia', 'cerita-uji', 'cerita-uji'), isTrue,
        reason: 'profil lain mendapat kartunya sendiri');

    final raka = await repo.watchAll('raka').first;
    expect(raka.single.cardId, 'cerita-uji');
    expect(raka.single.collectedAt, now);
    expect(await db.select(db.collectedCards).get(), hasLength(2));
  });
}
