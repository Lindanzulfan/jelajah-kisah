import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/core/strings/app_strings.dart';
import 'package:material_ui/material_ui.dart';

import '../features/minigame/sequence/solve_sequence.dart';
import '../features/reader/presentation/reader_harness.dart';

/// M6: alur dari buka aplikasi sampai Koleksi hanya lewat ketukan, tanpa
/// memilih profil atau rute lewat kode.
void main() {
  Future<void> tap(WidgetTester tester, ReaderHarness h, String key) async {
    final finder = find.byKey(ValueKey(key));
    if (finder.evaluate().isEmpty) {
      await tester.scrollUntilVisible(finder, 200,
          scrollable: find.byType(Scrollable).first);
    }
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await h.tapKey(tester, key);
  }

  for (final size in const [Size(360, 640), Size(1280, 800)]) {
    testWidgets('M6: buat profil → peta → provinsi → detail → baca → kuis → kartu di Koleksi ($size)',
        (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final h = ReaderHarness();
      await h.open(tester, location: '/');

      // Buat profil.
      expect(h.currentPath, '/profile/new');
      await tester.enterText(find.byKey(const ValueKey('profile-nickname')), 'Raka');
      await tap(tester, h, 'grade-2');
      await tap(tester, h, 'profile-save');

      // Peta → provinsi → detail → baca.
      expect(h.currentPath, '/map');
      await tap(tester, h, 'province-provinsi-uji');
      await tap(tester, h, 'story-cerita-uji');
      await tap(tester, h, 'mode-read-aloud');
      expect(h.currentPath, '/story/cerita-uji/read');

      // Baca lewat cabang pertama sampai akhir.
      await tap(tester, h, 'reader-next');
      await tap(tester, h, 'reader-next');

      // Mini-game setelah p02 (BCA-06).
      expect(h.currentPath, '/story/cerita-uji/minigame/p02');
      await solveSequence(tester);
      expect(h.currentPath, '/story/cerita-uji/read');
      await tap(tester, h, 'choice-0');
      await tap(tester, h, 'reader-finish');

      // Kuis.
      expect(h.currentPath, '/story/cerita-uji/quiz');
      await tap(tester, h, 'option-0');
      await tap(tester, h, 'quiz-next');
      await tap(tester, h, 'option-0');
      await tap(tester, h, 'quiz-next');
      await tap(tester, h, 'option-2');
      await tap(tester, h, 'quiz-next');

      // Kartu baru dan tersimpan.
      expect(h.currentPath, '/story/cerita-uji/reward');
      expect(find.text(AppStrings.rewardTitle), findsOneWidget);
      await tap(tester, h, 'reward-collection');
      expect(h.currentPath, '/collection');
      expect(find.text('Tokoh Uji'), findsOneWidget);
      expect(find.byKey(const ValueKey('collection-empty')), findsNothing);

      // Rak Buku dan Peta ikut berubah.
      await tap(tester, h, 'tab-library');
      expect(find.byKey(const ValueKey('finished-cerita-uji')), findsOneWidget);
      await tap(tester, h, 'tab-map');
      expect(find.byKey(const ValueKey('pin-done')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
