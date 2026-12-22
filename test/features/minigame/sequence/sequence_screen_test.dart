import 'dart:io';

import 'package:flame/effects.dart';
import 'package:flame/game.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/core/strings/app_strings.dart';
import 'package:jelajah_kisah/features/minigame/sequence/sequence_components.dart';
import 'package:jelajah_kisah/features/minigame/sequence/sequence_game.dart';
import 'package:jelajah_kisah/features/reader/data/drift_progress_repository.dart';
import 'package:material_ui/material_ui.dart';

import '../../reader/presentation/reader_harness.dart';
import 'solve_sequence.dart';

const _prompt = 'Urutkan barang yang dibawa Tokoh Uji!';

void main() {
  /// Pembaca cerita uji sampai mini-game setelah p02 terbuka.
  Future<ReaderHarness> openMiniGame(WidgetTester tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester);
    await h.tapKey(tester, 'reader-next');
    expect(h.pageText(tester), startsWith('Ia membawa'));
    await h.tapKey(tester, 'reader-next');
    return h;
  }

  SequenceGame gameOf(WidgetTester tester) =>
      tester.widget<GameWidget<SequenceGame>>(find.byType(GameWidget<SequenceGame>)).game!;

  SequenceCard cardOf(WidgetTester tester, String id) =>
      gameOf(tester).children.whereType<SequenceCard>().firstWhere((c) => c.id == id);

  Future<void> tapCard(WidgetTester tester, String id) async {
    await tester.tap(find.byKey(ValueKey('sequence-card-$id')));
    await tester.pumpAndSettle();
  }

  testWidgets('BCA-06: mini-game muncul setelah afterPage, perintah dibacakan, lalu cerita lanjut ke next',
      (tester) async {
    final h = await openMiniGame(tester);
    expect(h.currentPath, '/story/cerita-uji/minigame/p02');
    expect(find.text(_prompt), findsOneWidget);
    expect(h.narration.spoken, contains(_prompt));
    expect(find.byKey(const ValueKey('minigame-continue')), findsNothing);

    await tapCard(tester, 'topi');
    expect(h.narration.spoken.last, AppStrings.sequencePlaced('Topi', 1));
    await tapCard(tester, 'tas');
    await tapCard(tester, 'bekal');
    expect(find.text(AppStrings.sequenceDone), findsOneWidget);
    expect(h.narration.spoken.last, AppStrings.sequenceDone);

    await h.tapKey(tester, 'minigame-continue');
    expect(h.currentPath, '/story/cerita-uji/read');
    expect(h.pageText(tester), 'Ada dua jalan di depannya.');
    final saved = await h.container.read(progressRepositoryProvider).get('raka', 'cerita-uji');
    expect(saved!.currentPageId, 'p03');
  });

  testWidgets('BCA-06: urutan keliru membuat kartu bergoyang lalu kembali, tanpa skor dan tanpa gagal',
      (tester) async {
    final h = await openMiniGame(tester);
    final card = cardOf(tester, 'bekal');
    final home = card.position.clone();

    await tester.tap(find.byKey(const ValueKey('sequence-card-bekal')));
    await tester.pump(const Duration(milliseconds: 16));
    expect(card.children.whereType<SequenceEffect>(), isNotEmpty, reason: 'kartu bergoyang');
    await tester.pumpAndSettle();
    expect(card.position.x, closeTo(home.x, 0.01));
    expect(card.position.y, closeTo(home.y, 0.01));
    expect(card.placed, isFalse);
    expect(find.byKey(const ValueKey('sequence-card-bekal')), findsOneWidget,
        reason: 'kartu keliru tetap bisa diketuk');

    await solveSequence(tester);
    expect(h.pageText(tester), 'Ada dua jalan di depannya.');
  });

  testWidgets('BCA-06: setelah 3 kali keliru, kartu benar berikutnya menyala sebagai petunjuk',
      (tester) async {
    await openMiniGame(tester);
    final semantics = tester.ensureSemantics();
    await tapCard(tester, 'topi');
    for (var i = 0; i < 2; i++) {
      await tapCard(tester, 'bekal');
    }
    expect(cardOf(tester, 'tas').hinted, isFalse);
    expect(find.bySemanticsLabel('Tas. ${AppStrings.sequenceHint}'), findsNothing);

    await tapCard(tester, 'bekal');
    expect(cardOf(tester, 'tas').hinted, isTrue);
    expect(cardOf(tester, 'bekal').hinted, isFalse);
    expect(find.bySemanticsLabel('Tas. ${AppStrings.sequenceHint}'), findsOneWidget);

    await tapCard(tester, 'tas');
    expect(cardOf(tester, 'tas').hinted, isFalse);
    semantics.dispose();
  });

  testWidgets('BCA-06: menutup mini-game kembali ke halaman yang sama tanpa melewatinya',
      (tester) async {
    final h = await openMiniGame(tester);
    await h.tapKey(tester, 'minigame-close');
    expect(h.currentPath, '/story/cerita-uji/read');
    expect(h.pageText(tester), startsWith('Ia membawa'));

    await h.tapKey(tester, 'reader-next');
    expect(h.currentPath, '/story/cerita-uji/minigame/p02', reason: 'dibuka lagi');
  });

  testWidgets('BCA-06: mesin game berhenti saat tidak ada animasi', (tester) async {
    await openMiniGame(tester);
    expect(gameOf(tester).paused, isTrue);
    await tester.tap(find.byKey(const ValueKey('sequence-card-topi')));
    await tester.pump(const Duration(milliseconds: 16));
    expect(gameOf(tester).paused, isFalse, reason: 'kartu sedang pindah');
    await tester.pumpAndSettle();
    expect(gameOf(tester).paused, isTrue);
  });

  testWidgets('BCA-06: gambar kartu yang belum ada diganti label, tanpa error', (tester) async {
    final story = File('test/fixtures/stories/cerita-uji/story.json')
        .readAsStringSync()
        .replaceFirst('{ "id": "topi", "label": "Topi" }',
            '{ "id": "topi", "label": "Topi", "image": "img/mg/belum-ada.webp" }');
    final h = ReaderHarness(
        withProfile: true,
        overrides: {'assets/stories/cerita-uji/story.json': story});
    await h.open(tester);
    await h.tapKey(tester, 'reader-next');
    await h.tapKey(tester, 'reader-next');
    expect(h.currentPath, '/story/cerita-uji/minigame/p02');
    expect(cardOf(tester, 'topi').sprite, isNull);
    await solveSequence(tester);
    expect(h.pageText(tester), 'Ada dua jalan di depannya.');
    expect(tester.takeException(), isNull);
  });

  for (final size in const [Size(360, 640), Size(640, 360), Size(1280, 800)]) {
    testWidgets('BCA-06: kartu muat di layar, area sentuh minimal 48 dp, tidak meluap ($size)',
        (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await openMiniGame(tester);
      final area = tester.getRect(find.byType(GameWidget<SequenceGame>));
      for (final id in kFixtureSequence) {
        final rect = tester.getRect(find.byKey(ValueKey('sequence-card-$id')));
        expect(rect.width, greaterThanOrEqualTo(48), reason: id);
        expect(rect.height, greaterThanOrEqualTo(48), reason: id);
        expect(area.inflate(0.01).contains(rect.topLeft) &&
            area.inflate(0.01).contains(rect.bottomRight), isTrue, reason: id);
        // Lapisan ketuk tepat di atas kartu yang digambar Flame.
        final card = cardOf(tester, id);
        expect(rect.center.dx - area.left, closeTo(card.position.x, 0.5), reason: id);
        expect(rect.center.dy - area.top, closeTo(card.position.y, 0.5), reason: id);
      }
      await solveSequence(tester);
      expect(tester.takeException(), isNull);
    });
  }
}
