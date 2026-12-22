import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/app/app.dart';
import 'package:jelajah_kisah/app/router.dart';
import 'package:jelajah_kisah/core/database/app_database.dart' hide ReadingProgress;
import 'package:jelajah_kisah/core/database/database_provider.dart';
import 'package:jelajah_kisah/core/strings/app_strings.dart';
import 'package:jelajah_kisah/features/profile/data/active_profile_provider.dart';
import 'package:jelajah_kisah/features/reader/data/narration/narration_providers.dart';
import 'package:jelajah_kisah/features/reader/presentation/highlighted_text.dart';
import 'package:jelajah_kisah/features/reader/data/drift_progress_repository.dart';
import 'package:jelajah_kisah/features/reader/presentation/choice_panel.dart';
import 'package:jelajah_kisah/features/story/data/asset_story_repository.dart';
import 'package:jelajah_kisah/features/story/data/story_providers.dart';
import 'package:material_ui/material_ui.dart';

import '../../../fakes/fake_narration_service.dart';
import '../../../fakes/fixture_asset_bundle.dart';
import '../../minigame/sequence/solve_sequence.dart';

void main() {
  late AppDatabase db;
  late ProviderContainer container;
  late FakeNarrationService narration;

  setUp(() async {
    narration = FakeNarrationService();
    db = AppDatabase(NativeDatabase.memory());
    await db.into(db.profiles).insert(ProfilesCompanion.insert(
        id: 'raka', nickname: 'Raka', avatarId: 'avatar-01', grade: 2,
        createdAt: DateTime(2026, 12, 19)));
  });

  tearDown(() async {
    container.dispose();
    await db.close();
  });

  Future<void> openReader(WidgetTester tester, {String? profileId = 'raka'}) async {
    container = ProviderContainer(overrides: [
      appDatabaseProvider.overrideWithValue(db),
      storyRepositoryProvider.overrideWithValue(AssetStoryRepository(
          bundle: FixtureAssetBundle(), useIsolate: false)),
      narrationProvider.overrideWith((ref, storyId) => narration),
      speechProvider.overrideWithValue(narration),
      ttsAvailableProvider.overrideWith((ref) async => true),
    ]);
    if (profileId != null) {
      container.read(activeProfileIdProvider.notifier).select(profileId);
    }
    await tester.pumpWidget(UncontrolledProviderScope(
        container: container, child: const JelajahKisahApp()));
    container.read(appRouterProvider).go('/story/cerita-uji/read');
    await tester.pumpAndSettle();
  }

  String currentPath() => container
      .read(appRouterProvider)
      .routerDelegate
      .currentConfiguration
      .uri
      .path;

  String pageText(WidgetTester tester) => tester
      .widget<HighlightedText>(find.byKey(const ValueKey('page-text')))
      .words
      .map((w) => w.text)
      .join(' ');

  Future<void> tapKey(WidgetTester tester, String key) async {
    await tester.tap(find.byKey(ValueKey(key)));
    await tester.pumpAndSettle();
  }

  testWidgets('BCA-05: cerita uji dibaca sampai end lewat cabang pertama',
      (tester) async {
    await openReader(tester);
    expect(pageText(tester), 'Tokoh Uji berjalan ke tepi sungai.');
    expect(find.byKey(const ValueKey('reader-back')), findsNothing);

    await tapKey(tester, 'reader-next');
    await tapKey(tester, 'reader-next');
    await solveSequence(tester);
    expect(pageText(tester), 'Ada dua jalan di depannya.');
    expect(find.byKey(const ValueKey('reader-next')), findsNothing,
        reason: 'kartu pilihan menggantikan tombol Lanjut');

    await tapKey(tester, 'choice-0');
    expect(pageText(tester), startsWith('Ia menyeberang lewat jembatan.'));
    expect(find.text(AppStrings.readerTheEnd), findsOneWidget);

    await tapKey(tester, 'reader-finish');
    expect(currentPath(),
        '/story/cerita-uji/quiz');
  });

  testWidgets('BCA-05: cerita uji dibaca sampai end lewat cabang kedua, lalu Kembali mengikuti riwayat',
      (tester) async {
    await openReader(tester);
    await tapKey(tester, 'reader-next');
    await tapKey(tester, 'reader-next');
    await solveSequence(tester);
    await tapKey(tester, 'choice-1');
    expect(pageText(tester), 'Ia naik perahu kecil.');
    await tapKey(tester, 'reader-next');
    expect(pageText(tester), startsWith('Perahu sampai di seberang.'));
    expect(find.byKey(const ValueKey('reader-finish')), findsOneWidget);

    await tapKey(tester, 'reader-back');
    await tapKey(tester, 'reader-back');
    expect(pageText(tester), 'Ada dua jalan di depannya.');
    expect(find.byType(ChoicePanel), findsOneWidget);
  });

  testWidgets('BCA-05: ChoicePanel menampilkan semua pilihan dengan tinggi minimal 64 dp',
      (tester) async {
    await openReader(tester);
    await tapKey(tester, 'reader-next');
    await tapKey(tester, 'reader-next');
    await solveSequence(tester);
    expect(find.text('Jalan mana yang dipilih Tokoh Uji?'), findsOneWidget);
    for (final label in ['Jalan ke jembatan', 'Jalan ke perahu']) {
      expect(find.text(label), findsOneWidget);
    }
    expect(tester.getSize(find.byKey(const ValueKey('choice-0'))).height,
        greaterThanOrEqualTo(64));
  });

  testWidgets('BCA-08: cerita yang dibuka lagi lanjut dari halaman terakhir',
      (tester) async {
    await openReader(tester);
    await tapKey(tester, 'reader-next');
    await tapKey(tester, 'reader-next');
    await solveSequence(tester);
    await tapKey(tester, 'choice-1');

    // Keluar dari cerita, lalu buka lagi.
    container.read(appRouterProvider).go('/map');
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/story/cerita-uji/read');
    await tester.pumpAndSettle();
    expect(pageText(tester), 'Ia naik perahu kecil.');

    // Kembali tetap mengikuti jalur yang tersimpan.
    await tapKey(tester, 'reader-back');
    expect(pageText(tester), 'Ada dua jalan di depannya.');

    final saved = await container
        .read(progressRepositoryProvider)
        .get('raka', 'cerita-uji');
    expect(saved!.path, ['p01', 'p02', 'p03']);
  });

  testWidgets('M2: tanpa profil aktif, cerita tetap bisa dibaca tanpa menyimpan posisi',
      (tester) async {
    await openReader(tester, profileId: null);
    await tapKey(tester, 'reader-next');
    expect(pageText(tester), startsWith('Ia membawa'));
    expect(await db.select(db.readingProgress).get(), isEmpty);
  });

  testWidgets('M2: cerita yang tidak ada menampilkan pesan ramah, bukan crash',
      (tester) async {
    await openReader(tester);
    container.read(appRouterProvider).go('/story/tidak-ada/read');
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.errorStoryLoad), findsOneWidget);
    await tester.tap(find.text(AppStrings.backToMap));
    await tester.pumpAndSettle();
    expect(currentPath(), '/map');
  });

  for (final size in const [Size(360, 640), Size(640, 360), Size(800, 600), Size(1280, 800)]) {
    testWidgets('M2: tombol Lanjut dan Kembali minimal 64 dp dan tidak meluap ($size)',
        (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await openReader(tester);
      await tapKey(tester, 'reader-next');
      for (final key in ['reader-next', 'reader-back']) {
        final box = tester.getSize(find.byKey(ValueKey(key)));
        final rect = tester.getRect(find.byKey(ValueKey(key)));
        expect(box.height, greaterThanOrEqualTo(64), reason: key);
        expect(rect.right, lessThanOrEqualTo(size.width), reason: key);
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('M2: gambar yang belum ada diganti ilustrasi pengganti, tampilan lanskap tidak meluap',
      (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await openReader(tester);
    expect(find.byIcon(Icons.image_rounded), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

