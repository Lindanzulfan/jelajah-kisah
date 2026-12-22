import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/features/reader/domain/reader_settings.dart';
import 'package:jelajah_kisah/features/reader/presentation/reader_layout.dart';
import 'package:jelajah_kisah/features/reader/presentation/reader_settings_controller.dart';
import 'package:jelajah_kisah/features/reader/presentation/story_illustration.dart';
import 'package:material_ui/material_ui.dart';

import '../../../fakes/fixture_asset_bundle.dart';
import '../../minigame/sequence/solve_sequence.dart';
import 'reader_harness.dart';

void main() {
  group('readerLayoutFor', () {
    test('M8: compact potret bertumpuk, compact lanskap ilustrasi kiri 60%', () {
      final portrait = readerLayoutFor(const Size(360, 640));
      expect(portrait.arrangement, ReaderArrangement.stacked);
      expect(portrait.textScale, 1.0);
      final landscape = readerLayoutFor(const Size(640, 360));
      expect(landscape.arrangement, ReaderArrangement.sideBySide);
      expect(landscape.illustrationFlex / (landscape.illustrationFlex + landscape.textFlex), 0.6);
      expect(landscape.textScale, 1.0);
    });

    test('M8: medium memakai susunan compact dengan ilustrasi dan huruf lebih besar', () {
      final compact = readerLayoutFor(const Size(360, 640));
      final portrait = readerLayoutFor(const Size(800, 1280));
      expect(portrait.arrangement, ReaderArrangement.stacked);
      expect(portrait.textScale, greaterThan(1.0));
      expect(portrait.illustrationFlex / portrait.textFlex,
          greaterThan(compact.illustrationFlex / compact.textFlex));
      final landscape = readerLayoutFor(const Size(800, 600));
      expect(landscape.arrangement, ReaderArrangement.sideBySide);
      expect(landscape.textScale, greaterThan(1.0));
    });

    test('M8: expanded lanskap seperti buku terbuka, expanded potret dan HP lebar tidak', () {
      expect(readerLayoutFor(const Size(1280, 800)).arrangement, ReaderArrangement.book);
      expect(readerLayoutFor(const Size(900, 1400)).arrangement, ReaderArrangement.stacked);
      // HP besar lanskap: lebar expanded, tetapi tetap HP.
      final phone = readerLayoutFor(const Size(915, 412));
      expect(phone.arrangement, ReaderArrangement.sideBySide);
      expect(phone.textScale, 1.0);
    });
  });

  // Ukuran layar: HP potret, HP lanskap, tablet kecil lanskap, tablet
  // 10 inci potret, tablet 10 inci lanskap.
  const cases = [
    (Size(360, 640), 'reader-layout-stacked', 24.0),
    (Size(640, 360), 'reader-layout-side', 24.0),
    (Size(800, 600), 'reader-layout-side', 24.0 * 1.15),
    (Size(800, 1280), 'reader-layout-stacked', 24.0 * 1.25),
    (Size(1280, 800), 'reader-layout-book', 24.0 * 1.25),
  ];

  for (final (size, layoutKey, fontSize) in cases) {
    testWidgets('M8: tata letak pembaca dan ukuran huruf jenjang B di $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final h = ReaderHarness();
      await h.open(tester);
      expect(find.byKey(ValueKey(layoutKey)), findsOneWidget);
      expect(h.text(tester).style.fontSize, closeTo(fontSize, 0.01));
    });

    testWidgets('M8: huruf terbesar, cerita uji sampai akhir tanpa meluap di $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final h = ReaderHarness();
      await h.open(tester);
      h.container.read(readerSettingsProvider.notifier).setFontScale(FontScaleLevel.larger);
      await tester.pumpAndSettle();
      expect(h.text(tester).style.fontSize, closeTo(fontSize * 1.4, 0.01));

      await h.tapKey(tester, 'reader-next');
      await h.tapKey(tester, 'reader-next');
      await solveSequence(tester);
      final choice = find.byKey(const ValueKey('choice-1'));
      await tester.ensureVisible(choice);
      await tester.pumpAndSettle();
      await h.tapKey(tester, 'choice-1');
      await h.tapKey(tester, 'reader-next');
      for (final key in ['reader-finish', 'reader-back']) {
        final rect = tester.getRect(find.byKey(ValueKey(key)));
        expect(rect.height, greaterThanOrEqualTo(48), reason: key);
        expect(rect.right, lessThanOrEqualTo(size.width + 0.01), reason: key);
        expect(rect.bottom, lessThanOrEqualTo(size.height + 0.01), reason: key);
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('M8: ilustrasi di-decode selebar areanya, halaman berikutnya di-precache dengan ukuran sama',
      (tester) async {
    final bundle = FixtureAssetBundle();
    const p01 = 'assets/stories/cerita-uji/img/p01.webp';
    const p02 = 'assets/stories/cerita-uji/img/p02.webp';
    imageCache.clear();
    await tester.pumpWidget(MediaQuery(
      data: const MediaQueryData(size: Size(800, 600), devicePixelRatio: 2),
      child: DefaultAssetBundle(
        bundle: bundle,
        child: const Directionality(
          textDirection: TextDirection.ltr,
          child: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
                width: 300,
                height: 300,
                child: StoryIllustration(assetPath: p01, upcoming: [p02])),
          ),
        ),
      ),
    ));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pump();

    final shown = tester.widget<Image>(find.byKey(const ValueKey(p01))).image as ResizeImage;
    expect(shown.width, 600, reason: '300 dp x dpr 2');
    expect(shown.allowUpscaling, isFalse);
    expect(shown, illustrationImage(p01, 300, 2, bundle: bundle));
    Future<bool> cached(ImageProvider p) async =>
        imageCache.containsKey((await tester.runAsync(() => p.obtainKey(ImageConfiguration.empty)))!);
    expect(await cached(shown), isTrue);
    expect(await cached(illustrationImage(p02, 300, 2, bundle: bundle)), isTrue,
        reason: 'precache memakai ukuran yang sama dengan tampilan');
    expect(await cached(ExactAssetImage(p02, bundle: bundle)), isFalse,
        reason: 'gambar ukuran asli tidak ikut di-decode');
    expect(imageCache.currentSize, 2, reason: 'hanya halaman ini dan halaman berikutnya');
  });
}