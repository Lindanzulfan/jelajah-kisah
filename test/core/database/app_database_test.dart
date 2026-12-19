import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/core/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> addProfile(String id) => db.into(db.profiles).insert(
        ProfilesCompanion.insert(
          id: id,
          nickname: 'Raka',
          avatarId: 'avatar-01',
          grade: 2,
          createdAt: DateTime(2026, 12, 19),
        ),
      );

  test('M0: semua tabel dibuat dan profil tersimpan dengan nilai bawaan', () async {
    await addProfile('p1');
    final row = await db.select(db.profiles).getSingle();
    expect(row.nickname, 'Raka');
    expect(row.fontScale, 1.0);
    expect(row.narrationSpeed, 1.0);
    expect(await db.select(db.readingProgress).get(), isEmpty);
    expect(await db.select(db.quizAttempts).get(), isEmpty);
    expect(await db.select(db.collectedCards).get(), isEmpty);
  });

  test('M0: kartu yang sama tidak bisa tersimpan dua kali per profil', () async {
    await addProfile('p1');
    final card = CollectedCardsCompanion.insert(
      profileId: 'p1',
      cardId: 'cerita-uji',
      storyId: 'cerita-uji',
      collectedAt: DateTime(2026, 12, 19),
    );
    await db.into(db.collectedCards).insert(card);
    await expectLater(db.into(db.collectedCards).insert(card), throwsA(anything));
    await db
        .into(db.collectedCards)
        .insert(card, mode: InsertMode.insertOrIgnore);
    expect(await db.select(db.collectedCards).get(), hasLength(1));
  });

  test('M0: progres baca wajib milik profil yang ada (foreign key)', () async {
    final progress = ReadingProgressCompanion.insert(
      profileId: 'tidak-ada',
      storyId: 'cerita-uji',
      currentPageId: 'p01',
      pathJson: '["p01"]',
      updatedAt: DateTime(2026, 12, 19),
    );
    await expectLater(
        db.into(db.readingProgress).insert(progress), throwsA(anything));
  });
}
