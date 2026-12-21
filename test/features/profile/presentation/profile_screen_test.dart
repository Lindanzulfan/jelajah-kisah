import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/core/database/app_database.dart' hide ReadingProgress;
import 'package:jelajah_kisah/core/strings/app_strings.dart';
import 'package:jelajah_kisah/features/profile/data/active_profile_provider.dart';
import 'package:jelajah_kisah/features/reader/domain/reader_settings.dart';
import 'package:jelajah_kisah/features/reader/presentation/reader_settings_controller.dart';
import 'package:material_ui/material_ui.dart';

import '../../reader/presentation/reader_harness.dart';

Future<void> addProfile(AppDatabase db, String id, {int grade = 2, int order = 0}) =>
    db.into(db.profiles).insert(ProfilesCompanion.insert(
        id: id, nickname: 'Anak $id', avatarId: 'avatar-02', grade: grade,
        createdAt: DateTime(2026, 12, 21, 0, order)));

void main() {
  testWidgets('PRO-01: membuat profil dengan nama, avatar, dan kelas lalu masuk ke Peta',
      (tester) async {
    final h = ReaderHarness();
    await h.open(tester, location: '/');
    expect(h.currentPath, '/profile/new');

    final save = find.byKey(const ValueKey('profile-save'));
    await tester.enterText(find.byKey(const ValueKey('profile-nickname')), '  Sari ');
    await h.tapKey(tester, 'avatar-avatar-03');
    await tester.scrollUntilVisible(save, 200, scrollable: find.byType(Scrollable).first);
    expect(tester.widget<FilledButton>(save).onPressed, isNull,
        reason: 'kelas belum dipilih');
    await tester.ensureVisible(find.byKey(const ValueKey('grade-0')));
    await h.tapKey(tester, 'grade-0');
    await tester.ensureVisible(save);
    await h.tapKey(tester, 'profile-save');

    expect(h.currentPath, '/map');
    final row = await h.db.select(h.db.profiles).getSingle();
    expect((row.nickname, row.avatarId, row.grade), ('Sari', 'avatar-03', 0));
    expect(h.container.read(activeProfileIdProvider), row.id);
    expect(h.container.read(activeProfileProvider).value!.readingLevel.code, 'A',
        reason: 'PRO-02: TK menjadi jenjang A');
  });

  testWidgets('PRO-01: memilih profil membuka Peta, Ganti pembaca kembali ke daftar',
      (tester) async {
    final h = ReaderHarness(withProfile: true, activateProfile: false);
    await h.open(tester, location: '/');
    await addProfile(h.db, 'sari', order: 1);
    await tester.pumpAndSettle();
    expect(find.text('Raka'), findsOneWidget);
    expect(find.text('Anak sari'), findsOneWidget);
    expect(find.bySemanticsLabel(AppStrings.profileSelect('Raka')), findsOneWidget);

    await h.tapKey(tester, 'profile-sari');
    expect(h.currentPath, '/map');
    expect(h.container.read(activeProfileIdProvider), 'sari');

    await h.tapKey(tester, 'profile-switch');
    expect(h.currentPath, '/');
    expect(h.container.read(activeProfileIdProvider), isNull);
    await h.tapKey(tester, 'profile-add');
    expect(h.currentPath, '/profile/new');
    await h.tapKey(tester, 'profile-cancel');
    expect(h.currentPath, '/');
  });

  testWidgets('PRO-01: setelah 6 profil, tombol tambah hilang', (tester) async {
    final h = ReaderHarness(withProfile: true, activateProfile: false);
    await h.open(tester, location: '/');
    expect(find.byKey(const ValueKey('profile-add')), findsOneWidget);
    for (var i = 1; i < 6; i++) {
      await addProfile(h.db, 'p$i', order: i);
    }
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('profile-add')), findsNothing);
    expect(find.byKey(const ValueKey('profile-full')), findsOneWidget);
  });

  testWidgets('BCA-07: ukuran huruf dan kecepatan narasi tersimpan per profil',
      (tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester, location: '/map');
    await addProfile(h.db, 'sari', order: 1);
    final settings = h.container.read(readerSettingsProvider.notifier);
    settings.setFontScale(FontScaleLevel.larger);
    settings.setSpeed(NarrationSpeed.slow);
    await tester.pumpAndSettle();
    final raka = await (h.db.select(h.db.profiles)..where((t) => t.id.equals('raka')))
        .getSingle();
    expect((raka.fontScale, raka.narrationSpeed), (1.4, 0.75));

    // Profil lain memakai pengaturannya sendiri.
    h.container.read(activeProfileIdProvider.notifier).select('sari');
    await tester.pumpAndSettle();
    expect(h.container.read(readerSettingsProvider).fontScale, FontScaleLevel.normal);
    expect(h.container.read(readerSettingsProvider).speed, NarrationSpeed.normal);

    // Kembali ke Raka: pengaturannya dibaca lagi dari database.
    await (h.db.update(h.db.profiles)..where((t) => t.id.equals('raka')))
        .write(const ProfilesCompanion(fontScale: Value(1.2)));
    h.container.read(activeProfileIdProvider.notifier).select('raka');
    await tester.pumpAndSettle();
    expect(h.container.read(readerSettingsProvider).fontScale, FontScaleLevel.large);
    expect(h.container.read(readerSettingsProvider).speed, NarrationSpeed.slow);
  });
}
