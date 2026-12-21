import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/core/database/app_database.dart';
import 'package:jelajah_kisah/features/profile/data/drift_profile_repository.dart';
import 'package:jelajah_kisah/features/profile/domain/profile.dart';
import 'package:jelajah_kisah/features/profile/domain/reading_level.dart';
import 'package:jelajah_kisah/features/story/domain/catalog.dart';

void main() {
  group('reading_level', () {
    test('PRO-02: TK → A, kelas 1–3 → B, kelas 4–6 → C', () {
      expect(readingLevelForGrade(0), StoryLevel.a);
      for (final g in [1, 2, 3]) {
        expect(readingLevelForGrade(g), StoryLevel.b, reason: 'kelas $g');
      }
      for (final g in [4, 5, 6]) {
        expect(readingLevelForGrade(g), StoryLevel.c, reason: 'kelas $g');
      }
    });

    test('PRO-02: kelas di luar 0–6 ditolak', () {
      expect(() => readingLevelForGrade(-1), throwsArgumentError);
      expect(() => readingLevelForGrade(7), throwsArgumentError);
    });

    test('BRD-03: hanya cerita di atas jenjang anak yang menjadi Tantangan', () {
      expect(isChallenge(story: StoryLevel.c, reader: StoryLevel.b), isTrue);
      expect(isChallenge(story: StoryLevel.b, reader: StoryLevel.a), isTrue);
      expect(isChallenge(story: StoryLevel.b, reader: StoryLevel.b), isFalse);
      expect(isChallenge(story: StoryLevel.a, reader: StoryLevel.c), isFalse);
    });
  });

  test('PRO-01: nama panggilan dirapikan, kosong ditolak, panjang dipotong', () {
    expect(normalizeNickname('  Raka   Putra '), 'Raka Putra');
    expect(normalizeNickname('   '), isNull);
    expect(normalizeNickname('a' * 30), hasLength(kMaxNicknameLength));
  });

  group('DriftProfileRepository', () {
    late AppDatabase db;
    late DriftProfileRepository repo;
    var nextId = 0;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      nextId = 0;
      repo = DriftProfileRepository(db,
          clock: () => DateTime(2026, 12, 20, 0, 0, nextId),
          newId: () => 'p${++nextId}');
    });
    tearDown(() => db.close());

    test('PRO-01: profil tersimpan dengan nama, avatar, dan kelas', () async {
      final created =
          await repo.create(nickname: ' Sari ', avatarId: 'avatar-03', grade: 0);
      final loaded = await repo.get(created.id);
      expect(loaded!.nickname, 'Sari');
      expect(loaded.avatarId, 'avatar-03');
      expect(loaded.grade, 0);
      expect(loaded.readingLevel, StoryLevel.a);
      expect(loaded.fontScale, 1.0);
      expect(loaded.narrationSpeed, 1.0);
    });

    test('PRO-01: maksimal 6 profil per perangkat', () async {
      for (var i = 0; i < kMaxProfiles; i++) {
        await repo.create(nickname: 'Anak $i', avatarId: 'avatar-01', grade: 1);
      }
      await expectLater(
          repo.create(nickname: 'Ketujuh', avatarId: 'avatar-01', grade: 1),
          throwsA(isA<ProfileLimitException>()));
      expect(await repo.watchAll().first, hasLength(kMaxProfiles));
    });

    test('PRO-01: data tidak sah ditolak', () {
      expect(() => repo.create(nickname: ' ', avatarId: 'avatar-01', grade: 1),
          throwsArgumentError);
      expect(() => repo.create(nickname: 'Raka', avatarId: 'kucing', grade: 1),
          throwsArgumentError);
      expect(() => repo.create(nickname: 'Raka', avatarId: 'avatar-01', grade: 9),
          throwsArgumentError);
    });

    test('PRO-01: daftar profil urut dari yang pertama dibuat', () async {
      await repo.create(nickname: 'Raka', avatarId: 'avatar-01', grade: 2);
      await repo.create(nickname: 'Sari', avatarId: 'avatar-02', grade: 5);
      final names = (await repo.watchAll().first).map((p) => p.nickname);
      expect(names, ['Raka', 'Sari']);
    });

    test('BCA-07: ukuran huruf dan kecepatan narasi tersimpan per profil', () async {
      final a = await repo.create(nickname: 'Raka', avatarId: 'avatar-01', grade: 2);
      final b = await repo.create(nickname: 'Sari', avatarId: 'avatar-02', grade: 5);
      await repo.updateReadingSettings(a.id, fontScale: 1.4);
      await repo.updateReadingSettings(a.id, narrationSpeed: 0.75);
      final loadedA = await repo.get(a.id);
      final loadedB = await repo.get(b.id);
      expect(loadedA!.fontScale, 1.4);
      expect(loadedA.narrationSpeed, 0.75);
      expect(loadedB!.fontScale, 1.0);
      expect(loadedB.narrationSpeed, 1.0);
    });
  });
}
