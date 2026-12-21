import 'package:drift/native.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/app/app.dart';
import 'package:jelajah_kisah/app/router.dart';
import 'package:jelajah_kisah/core/database/app_database.dart' hide ReadingProgress;
import 'package:jelajah_kisah/core/database/database_provider.dart';
import 'package:jelajah_kisah/features/profile/data/active_profile_provider.dart';
import 'package:jelajah_kisah/features/reader/data/narration/narration_providers.dart';
import 'package:jelajah_kisah/features/reader/data/sound_player_provider.dart';
import 'package:jelajah_kisah/features/reader/domain/word_index.dart';
import 'package:jelajah_kisah/features/reader/presentation/hotspot_animation.dart';
import 'package:jelajah_kisah/features/reader/presentation/highlighted_text.dart';
import 'package:jelajah_kisah/features/story/data/asset_story_repository.dart';
import 'package:jelajah_kisah/features/story/data/story_providers.dart';
import 'package:material_ui/material_ui.dart';

import '../../../fakes/fake_narration_service.dart';
import '../../../fakes/fake_sound_player.dart';
import '../../../fakes/fixture_asset_bundle.dart';

/// Membuka pembaca cerita uji dengan narasi palsu dan database in-memory.
class ReaderHarness {
  ReaderHarness({
    Set<String> failPages = const {},
    this.ttsAvailable = true,
    this.overrides = const {},
    this.withProfile = false,
    this.activateProfile = true,
  }) : narration = FakeNarrationService(failPages: failPages);

  final FakeNarrationService narration;
  final FakeSoundPlayer sound = FakeSoundPlayer();
  final FakeHotspotAnimations animations = FakeHotspotAnimations();
  final bool ttsAvailable;

  /// Isi pengganti file fixture, misalnya story.json dengan halaman beraudio.
  final Map<String, String> overrides;

  /// Membuat profil `raka` (kelas 2, jenjang B) dan, jika [activateProfile],
  /// menjadikannya profil aktif.
  final bool withProfile;
  final bool activateProfile;
  late final AppDatabase db;
  late final ProviderContainer container;

  Future<void> open(WidgetTester tester,
      {String location = '/story/cerita-uji/read'}) async {
    db = AppDatabase(NativeDatabase.memory());
    if (withProfile) {
      await db.into(db.profiles).insert(ProfilesCompanion.insert(
          id: 'raka', nickname: 'Raka', avatarId: 'avatar-01', grade: 2,
          createdAt: DateTime(2026, 12, 20)));
    }
    container = ProviderContainer(overrides: [
      appDatabaseProvider.overrideWithValue(db),
      storyRepositoryProvider.overrideWithValue(AssetStoryRepository(
          bundle: FixtureAssetBundle(overrides: overrides), useIsolate: false)),
      narrationProvider.overrideWith((ref, storyId) => narration),
      speechProvider.overrideWithValue(narration),
      ttsAvailableProvider.overrideWith((ref) async => ttsAvailable),
      soundPlayerProvider.overrideWithValue(sound),
      hotspotAnimationBuilderProvider.overrideWithValue(animations.builder),
    ]);
    addTearDown(() async {
      container.dispose();
      await db.close();
    });
    if (withProfile && activateProfile) {
      container.read(activeProfileIdProvider.notifier).select('raka');
    }
    await tester.pumpWidget(UncontrolledProviderScope(
        container: container, child: const JelajahKisahApp()));
    await go(tester, location);
  }

  Future<void> go(WidgetTester tester, String location) async {
    container.read(appRouterProvider).go(location);
    await tester.pumpAndSettle();
  }

  /// Lokasi layar paling atas, termasuk rute yang dibuka lewat `push`.
  String get currentPath =>
      container.read(appRouterProvider).state.matchedLocation;

  HighlightedText text(WidgetTester tester) =>
      tester.widget<HighlightedText>(find.byKey(const ValueKey('page-text')));

  String pageText(WidgetTester tester) =>
      text(tester).words.map((w) => w.text).join(' ');

  Future<void> tapKey(WidgetTester tester, String key) async {
    await tester.tap(find.byKey(ValueKey(key)));
    await tester.pumpAndSettle();
  }

  /// Mengetuk tengah kata ke-[index] di teks halaman.
  Future<void> tapWord(WidgetTester tester, int index) async {
    final paragraph = tester.renderObject<RenderParagraph>(find.descendant(
        of: find.byKey(const ValueKey('page-text')),
        matching: find.byType(RichText)));
    final words = text(tester).words;
    final start = wordOffsetsOf(words)[index];
    final box = paragraph
        .getBoxesForSelection(TextSelection(
            baseOffset: start, extentOffset: start + words[index].text.length))
        .first
        .toRect();
    await tester.tapAt(paragraph.localToGlobal(box.center));
    await tester.pumpAndSettle();
  }

  /// Gaya kata ke-[index] di teks halaman.
  TextStyle? wordStyle(WidgetTester tester, int index) {
    final rich = tester.widget<RichText>(find.descendant(
        of: find.byKey(const ValueKey('page-text')),
        matching: find.byType(RichText)));
    final words = (rich.text as TextSpan)
        .children!
        .cast<TextSpan>()
        .where((s) => s.text != ' ')
        .toList();
    return words[index].style;
  }
}
