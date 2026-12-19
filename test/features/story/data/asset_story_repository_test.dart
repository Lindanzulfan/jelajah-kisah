import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/features/story/data/asset_story_repository.dart';
import 'package:jelajah_kisah/features/story/domain/story_repository.dart';

import '../../../fakes/fixture_asset_bundle.dart';
import '../story_fixture.dart';

void main() {
  AssetStoryRepository repoWith([Map<String, String> overrides = const {}]) =>
      AssetStoryRepository(
        bundle: FixtureAssetBundle(overrides: overrides),
        useIsolate: false,
      );

  test('M2: katalog, cerita, dan kuis uji termuat lewat aset', () async {
    final repo = repoWith();
    final catalog = await repo.loadCatalog();
    expect(catalog.stories.single.id, 'cerita-uji');
    final story = await repo.loadStory('cerita-uji');
    expect(story.pages, hasLength(6));
    final quiz = await repo.loadQuiz('cerita-uji');
    expect(quiz.questions, hasLength(3));
    expect(repo.assetPath('cerita-uji', 'img/p01.webp'),
        'assets/stories/cerita-uji/img/p01.webp');
  });

  test('M2: parsing berjalan di isolate terpisah', () async {
    final repo = AssetStoryRepository(bundle: FixtureAssetBundle());
    final story = await repo.loadStory('cerita-uji');
    expect(story.startPage, 'p01');
  });

  test('M2: cerita yang tidak ada di katalog melempar StoryLoadException', () async {
    await expectLater(repoWith().loadStory('tidak-ada'),
        throwsA(isA<StoryLoadException>()));
  });

  test('M2: cerita yang melanggar aturan validasi ditolak saat dimuat', () async {
    final broken = fixtureJson('cerita-uji/story.json');
    page(broken, 'p01')['next'] = 'p99';
    final repo = repoWith({
      'assets/stories/cerita-uji/story.json': jsonEncode(broken),
    });
    await expectLater(
      repo.loadStory('cerita-uji'),
      throwsA(isA<StoryLoadException>().having(
          (e) => e.issues.map((i) => i.toString()),
          'issues',
          contains('cerita-uji/story.json: pages.p01.next menunjuk ke "p99" yang tidak ada'))),
    );
  });

  test('M2: index.json yang hilang melempar StoryLoadException, bukan crash', () async {
    final repo = AssetStoryRepository(
      bundle: FixtureAssetBundle(root: 'test/fixtures/kosong'),
      useIsolate: false,
    );
    await expectLater(repo.loadCatalog(), throwsA(isA<StoryLoadException>()));
  });
}
