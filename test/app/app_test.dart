import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/core/strings/app_strings.dart';
import 'package:material_ui/material_ui.dart';

import '../features/reader/presentation/reader_harness.dart';

void main() {
  void setSize(WidgetTester tester, Size size) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
  }

  for (final size in const [Size(360, 640), Size(1280, 800)]) {
    testWidgets('M0: aplikasi terbuka di layar profil dan pindah tab ($size)',
        (tester) async {
      setSize(tester, size);
      final h = ReaderHarness(withProfile: true, activateProfile: false);
      await h.open(tester, location: '/');
      expect(find.text(AppStrings.profileTitle), findsOneWidget);

      await h.tapKey(tester, 'profile-raka');
      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byKey(const ValueKey('province-provinsi-uji')), findsOneWidget);

      await h.tapKey(tester, 'tab-library');
      expect(find.text(AppStrings.libraryEmpty), findsOneWidget);

      await h.tapKey(tester, 'tab-collection');
      expect(find.byKey(const ValueKey('card-cerita-uji')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('PRO-01: tanpa profil, aplikasi membuka layar buat profil ($size)',
        (tester) async {
      setSize(tester, size);
      final h = ReaderHarness();
      await h.open(tester, location: '/');
      expect(h.currentPath, '/profile/new');
      expect(find.text(AppStrings.profileNewTitle), findsOneWidget);
      expect(find.byKey(const ValueKey('profile-cancel')), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('M0: tema memakai font Andika dan tanpa warna merah untuk error',
      (tester) async {
    setSize(tester, const Size(360, 640));
    final h = ReaderHarness();
    await h.open(tester, location: '/');
    final context = tester.element(find.text(AppStrings.profileNewTitle));
    final theme = Theme.of(context);
    expect(theme.textTheme.bodyMedium!.fontFamily, 'Andika');

    // Teks di tombol juga harus Andika, dan tombol utama minimal 64 dp.
    final save = find.byKey(const ValueKey('profile-save'));
    await tester.scrollUntilVisible(save, 200, scrollable: find.byType(Scrollable).first);
    final label = tester.widget<RichText>(find.descendant(
      of: find.text(AppStrings.profileSave),
      matching: find.byType(RichText),
    ));
    expect(label.text.style!.fontFamily, 'Andika');
    expect(tester.getSize(save).height, greaterThanOrEqualTo(64));

    // Tombol sekunder (OutlinedButton) memakai teks yang sama besar.
    final filledText = theme.filledButtonTheme.style!.textStyle!.resolve({})!;
    final outlinedText = theme.outlinedButtonTheme.style?.textStyle?.resolve({});
    expect(outlinedText?.fontFamily, 'Andika');
    expect(outlinedText?.fontSize, filledText.fontSize);
    final error = theme.colorScheme.error;
    // Merah dominan: komponen merah jauh di atas hijau dan biru.
    expect(error.r > 0.6 && error.g < 0.3 && error.b < 0.3, isFalse);
  });
}
