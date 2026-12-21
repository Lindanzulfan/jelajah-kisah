import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/features/reader/domain/progress_repository.dart';
import 'package:jelajah_kisah/features/story/domain/catalog.dart';
import 'package:jelajah_kisah/features/story/domain/story_status.dart';

CatalogStory _story(String id, String province, StoryLevel level) => CatalogStory(
    id: id, path: 'stories/$id', title: id, provinceId: province, level: level,
    durationMin: 5, cover: 'img/cover.webp');

ReadingProgress _progress(String storyId, {bool done = false, int minute = 0}) =>
    ReadingProgress(
      profileId: 'raka',
      storyId: storyId,
      currentPageId: 'p01',
      path: const ['p01'],
      updatedAt: DateTime(2026, 12, 20, 0, minute),
      completedAt: done ? DateTime(2026, 12, 20) : null,
    );

void main() {
  final catalog = Catalog(schemaVersion: 1, provinces: const [
    Province(id: 'jateng', name: 'Jawa Tengah', mapX: 0.4, mapY: 0.8),
    Province(id: 'riau', name: 'Riau', mapX: 0.2, mapY: 0.3),
  ], stories: [
    _story('timun-mas', 'jateng', StoryLevel.b),
    _story('kancil', 'jateng', StoryLevel.a),
    _story('lancang', 'riau', StoryLevel.c),
    _story('roro', 'jateng', StoryLevel.c),
  ]);

  test('BRD-01: provinsi selesai setelah satu ceritanya selesai', () {
    expect(completedProvinceIds(catalog, []), isEmpty);
    expect(completedProvinceIds(catalog, [_progress('timun-mas')]), isEmpty,
        reason: 'baru dibaca, belum selesai');
    expect(completedProvinceIds(catalog, [_progress('kancil', done: true)]), {'jateng'});
    expect(
        completedProvinceIds(catalog,
            [_progress('kancil', done: true), _progress('lancang', done: true)]),
        {'jateng', 'riau'});
    expect(completedProvinceIds(catalog, [_progress('tidak-ada', done: true)]), isEmpty);
  });

  test('Rak Buku: dibagi menjadi Lanjutkan membaca dan Sudah selesai', () {
    final shelf = buildShelf(catalog, [
      _progress('timun-mas', minute: 3),
      _progress('kancil', done: true, minute: 2),
      _progress('tidak-ada', minute: 1),
      _progress('lancang', minute: 0),
    ]);
    expect(shelf.inProgress.map((e) => e.$1.id), ['timun-mas', 'lancang']);
    expect(shelf.finished.map((e) => e.$1.id), ['kancil']);
    expect(buildShelf(catalog, []).isEmpty, isTrue);
  });

  test('BRD-02: cerita provinsi diurutkan dari jenjang anak', () {
    List<String> order(StoryLevel? level) =>
        storiesOfProvince(catalog, 'jateng', level).map((s) => s.id).toList();
    expect(order(StoryLevel.b), ['timun-mas', 'kancil', 'roro']);
    expect(order(StoryLevel.a), ['kancil', 'timun-mas', 'roro']);
    expect(order(StoryLevel.c), ['roro', 'timun-mas', 'kancil']);
    expect(order(null), ['timun-mas', 'kancil', 'roro']);
  });
}
