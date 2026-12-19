import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/app/app.dart';
import 'package:jelajah_kisah/core/strings/app_strings.dart';
import 'package:jelajah_kisah/features/story/data/asset_story_repository.dart';
import 'package:jelajah_kisah/features/story/data/story_providers.dart';
import 'package:material_ui/material_ui.dart';

import '../fakes/fixture_asset_bundle.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(overrides: [
      storyRepositoryProvider.overrideWithValue(AssetStoryRepository(
          bundle: FixtureAssetBundle(), useIsolate: false)),
    ], child: const JelajahKisahApp()));
    await tester.pumpAndSettle();
  }

  for (final size in const [Size(360, 640), Size(1280, 800)]) {
    testWidgets('M0: aplikasi terbuka di layar profil dan pindah tab ($size)',
        (tester) async {
      await pumpApp(tester, size);
      expect(find.text(AppStrings.profileTitle), findsOneWidget);

      await tester.tap(find.text(AppStrings.startReading));
      await tester.pumpAndSettle();
      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.text(AppStrings.tabMap), findsOneWidget);
      expect(find.byIcon(Icons.map_rounded), findsWidgets);

      await tester.tap(find.text(AppStrings.tabLibrary));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.menu_book_rounded), findsWidgets);

      await tester.tap(find.text(AppStrings.tabCollection));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.style_rounded), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('M0: tema memakai font Andika dan tanpa warna merah untuk error',
      (tester) async {
    await pumpApp(tester, const Size(360, 640));
    final context = tester.element(find.text(AppStrings.profileTitle));
    final theme = Theme.of(context);
    expect(theme.textTheme.bodyMedium!.fontFamily, 'Andika');

    // Teks di tombol juga harus Andika, dan tombol utama minimal 64 dp.
    final label = tester.widget<RichText>(find.descendant(
      of: find.text(AppStrings.startReading),
      matching: find.byType(RichText),
    ));
    expect(label.text.style!.fontFamily, 'Andika');
    expect(tester.getSize(find.byType(FilledButton)).height,
        greaterThanOrEqualTo(64));
    final error = theme.colorScheme.error;
    // Merah dominan: komponen merah jauh di atas hijau dan biru.
    expect(error.r > 0.6 && error.g < 0.3 && error.b < 0.3, isFalse);
  });
}
