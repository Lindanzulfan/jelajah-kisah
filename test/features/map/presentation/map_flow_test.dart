import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/app/router.dart';
import 'package:jelajah_kisah/core/database/app_database.dart' hide ReadingProgress;
import 'package:jelajah_kisah/core/strings/app_strings.dart';
import 'package:jelajah_kisah/features/profile/data/active_profile_provider.dart';
import 'package:jelajah_kisah/features/reader/data/drift_progress_repository.dart';
import 'package:jelajah_kisah/features/reader/domain/reader_settings.dart';
import 'package:jelajah_kisah/features/reader/presentation/reader_settings_controller.dart';
import 'package:material_ui/material_ui.dart';

import '../../reader/presentation/reader_harness.dart';

Future<void> addToddler(AppDatabase db) => db.into(db.profiles).insert(
    ProfilesCompanion.insert(
        id: 'tk', nickname: 'Dika', avatarId: 'avatar-05', grade: 0,
        createdAt: DateTime(2026, 12, 21)));

void main() {
  for (final size in const [Size(360, 640), Size(1280, 800)]) {
    testWidgets('BRD-01: pin provinsi berubah setelah cerita pertamanya selesai ($size)',
        (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final h = ReaderHarness(withProfile: true);
      await h.open(tester, location: '/map');

      final pin = find.byKey(const ValueKey('province-provinsi-uji'));
      expect(pin, findsOneWidget);
      expect(find.descendant(of: pin, matching: find.byKey(const ValueKey('pin-todo'))),
          findsOneWidget);
      expect(find.bySemanticsLabel(AppStrings.provinceNotYet('Provinsi Uji')), findsOneWidget);
      // Pin sepenuhnya terlihat dan cukup besar untuk jari anak.
      final rect = tester.getRect(pin);
      expect(rect.width, greaterThanOrEqualTo(48));
      expect(rect.height, greaterThanOrEqualTo(48));
      expect(tester.getRect(find.byType(NavigationBar)).top, greaterThan(rect.top));

      final repo = h.container.read(progressRepositoryProvider);
      await repo.savePage('raka', 'cerita-uji', 'p02', ['p01', 'p02']);
      await tester.pumpAndSettle();
      expect(find.descendant(of: pin, matching: find.byKey(const ValueKey('pin-todo'))),
          findsOneWidget, reason: 'baru dibaca, belum selesai');

      await repo.markCompleted('raka', 'cerita-uji');
      await tester.pumpAndSettle();
      expect(find.descendant(of: pin, matching: find.byKey(const ValueKey('pin-done'))),
          findsOneWidget);
      expect(find.bySemanticsLabel(AppStrings.provinceDone('Provinsi Uji')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('BRD-01: status selesai milik profil masing-masing', (tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester, location: '/map');
    await addToddler(h.db);
    final repo = h.container.read(progressRepositoryProvider);
    await repo.savePage('raka', 'cerita-uji', 'p01', ['p01']);
    await repo.markCompleted('raka', 'cerita-uji');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('pin-done')), findsOneWidget);

    h.container.read(activeProfileIdProvider.notifier).select('tk');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('pin-todo')), findsOneWidget);
  });

  testWidgets('BRD-03: cerita di atas jenjang anak diberi label Tantangan dan tetap bisa dibuka',
      (tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester, location: '/map');
    await h.tapKey(tester, 'province-provinsi-uji');
    expect(h.currentPath, '/province/provinsi-uji');
    expect(find.byKey(const ValueKey('story-cerita-uji')), findsOneWidget);
    expect(find.byKey(const ValueKey('badge-challenge')), findsNothing,
        reason: 'kelas 2 (B) membaca cerita B');

    // Anak TK (jenjang A) melihat cerita B sebagai Tantangan.
    await addToddler(h.db);
    h.container.read(activeProfileIdProvider.notifier).select('tk');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('badge-challenge')), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(AppStrings.challenge)), findsOneWidget);

    await h.tapKey(tester, 'story-cerita-uji');
    expect(h.currentPath, '/story/cerita-uji');
    expect(find.byKey(const ValueKey('badge-challenge')), findsOneWidget);
    expect(find.byIcon(Icons.lock_rounded), findsNothing);
    expect(find.byIcon(Icons.lock), findsNothing);
    await h.tapKey(tester, 'mode-read-aloud');
    expect(h.currentPath, '/story/cerita-uji/read');
    expect(h.pageText(tester), startsWith('Tokoh Uji berjalan'));
  });

  testWidgets('BCA-02: detail cerita membuka pembaca dengan mode yang dipilih',
      (tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester, location: '/story/cerita-uji');
    for (final key in ['mode-read-aloud', 'mode-self-read']) {
      expect(tester.getSize(find.byKey(ValueKey(key))).height, greaterThanOrEqualTo(64));
    }
    await h.tapKey(tester, 'mode-self-read');
    expect(h.currentPath, '/story/cerita-uji/read');
    expect(h.container.read(readerSettingsProvider).mode, ReadingMode.selfRead);
    expect(h.narration.playedPages, isEmpty);

    h.container.read(appRouterProvider).pop();
    await tester.pumpAndSettle();
    expect(h.currentPath, '/story/cerita-uji');
    await h.tapKey(tester, 'mode-read-aloud');
    expect(h.container.read(readerSettingsProvider).mode, ReadingMode.readAloud);
    expect(h.narration.playedPages, ['p01']);
  });

  testWidgets('BRD-05: tab bawah punya ikon dan label yang dibacakan saat diketuk',
      (tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester, location: '/map');
    for (final (key, icon) in [
      ('tab-map', Icons.map_rounded),
      ('tab-library', Icons.menu_book_rounded),
      ('tab-collection', Icons.style_rounded),
    ]) {
      final tab = find.byKey(ValueKey(key));
      expect(find.descendant(of: tab, matching: find.byIcon(icon)), findsOneWidget);
      expect(tester.getSize(tab).height, greaterThanOrEqualTo(64));
    }
    await h.tapKey(tester, 'tab-library');
    await h.tapKey(tester, 'tab-collection');
    await h.tapKey(tester, 'tab-map');
    expect(h.narration.spoken,
        [AppStrings.tabLibrary, AppStrings.tabCollection, AppStrings.tabMap]);
    expect(find.byType(NavigationDestination), findsNWidgets(3));
  });
}
