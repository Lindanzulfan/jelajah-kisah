import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:jelajah_kisah/app/app.dart';
import 'package:jelajah_kisah/core/database/app_database.dart';
import 'package:jelajah_kisah/core/database/database_provider.dart';
import 'package:jelajah_kisah/features/story/data/story_providers.dart';
import 'package:material_ui/material_ui.dart';

/// Alur inti di HP atau emulator (testing.instructions.md): buat profil →
/// peta → setiap cerita di katalog → baca sampai akhir lewat pilihan
/// pertama di setiap cabang (dan mini-game jika ada) → kuis → kartu tokoh
/// muncul di Koleksi.
///
/// Memakai cerita sungguhan di `assets/stories/` dan database kosong di
/// memori, supaya data lama di perangkat tidak ikut. Butuh minimal satu
/// cerita di katalog.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('M8: core flow dari buat profil sampai kartu di Koleksi', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    final container = ProviderContainer(
        overrides: [appDatabaseProvider.overrideWithValue(db)]);
    addTearDown(() async {
      container.dispose();
      await db.close();
    });

    final repo = container.read(storyRepositoryProvider);
    final catalog = await repo.loadCatalog();
    expect(catalog.stories, isNotEmpty, reason: 'assets/stories/index.json kosong');

    await tester.pumpWidget(UncontrolledProviderScope(
        container: container, child: const JelajahKisahApp()));
    await tester.pumpAndSettle();

    Future<void> tap(String key) async {
      final finder = find.byKey(ValueKey(key));
      if (finder.evaluate().isEmpty) {
        await tester.scrollUntilVisible(finder, 200,
            scrollable: find.byType(Scrollable).first);
      }
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    /// Di HP peta lebih lebar dari layar, jadi pin bisa berada di luar
    /// layar. Geser peta seperti anak menggeser, lalu ketuk pinnya.
    Future<void> tapPin(String key) async {
      final pin = find.byKey(ValueKey(key));
      final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
      final viewer = find.byKey(const ValueKey('map-viewer'));
      for (var i = 0; i < 8 && viewer.evaluate().isNotEmpty; i++) {
        final x = tester.getCenter(pin).dx;
        if (x > 48 && x < screen.width - 48) break;
        await tester.drag(viewer, Offset((screen.width / 2 - x).clamp(-300.0, 300.0), 0));
        await tester.pumpAndSettle();
      }
      await tester.tap(pin);
      await tester.pumpAndSettle();
    }

    // Buat profil (database kosong, jadi aplikasi langsung ke Buat profil).
    await tester.enterText(find.byKey(const ValueKey('profile-nickname')), 'Uji');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    await tap('grade-2');
    await tap('profile-save');

    // Cerita di atas jenjang anak (Tantangan) tetap bisa dibuka (BRD-03).
    for (final entry in catalog.stories) {
      final story = (await tester.runAsync(() => repo.loadStory(entry.id)))!;
      final quiz = (await tester.runAsync(() => repo.loadQuiz(entry.id)))!;
      await tap('tab-map');
      await tapPin('province-${entry.provinceId}');
      await tap('story-${entry.id}');
      // Baca sendiri, supaya narasi tidak berjalan selama test.
      await tap('mode-self-read');

      // Baca sampai halaman end, lewat pilihan pertama di setiap cabang.
      var page = story.pages[story.startPage]!;
      for (var guard = 0; !page.isEnd; guard++) {
        expect(guard, lessThan(story.pages.length), reason: '${entry.id} berputar');
        final choice = page.choice;
        if (choice != null) {
          await tap('choice-0');
          page = story.pages[choice.options.first.next]!;
          continue;
        }
        await tap('reader-next');
        final game = story.miniGames.where((g) => g.afterPage == page.id).firstOrNull;
        if (game != null) {
          for (final id in game.correctOrder) {
            await tap('sequence-card-$id');
          }
          await tap('minigame-continue');
        }
        page = story.pages[page.next]!;
      }
      await tap('reader-finish');

      // Kuis: jawaban yang tepat, atau pilihan pertama untuk soal reflektif.
      for (final q in quiz.questions) {
        await tap('option-${q.answer ?? 0}');
        await tap('quiz-next');
      }

      // Kartu tokoh tersimpan dan muncul di Koleksi.
      await tap('reward-collection');
      expect(find.text(story.characterCard.name), findsWidgets, reason: entry.id);
      expect(find.byKey(const ValueKey('collection-empty')), findsNothing);
    }
  });
}
