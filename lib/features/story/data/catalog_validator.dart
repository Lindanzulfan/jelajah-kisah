// Pemeriksaan index.json. Dart murni.

import '../domain/catalog.dart';
import '../domain/story_issue.dart';

/// Nilai pecahan 0–1 (pin peta dan hotspot).
bool inUnitRange(double v) => v >= 0 && v <= 1;

/// Pemeriksaan index.json: id unik, provinsi ada, pin peta 0–1,
/// folder cerita bernama sama dengan id.
List<StoryIssue> validateCatalog(Catalog catalog) {
  final issues = <StoryIssue>[];
  void add(String path, String message) => issues.add(
      StoryIssue(storyId: '', file: 'index.json', path: path, message: message));

  final provinceIds = <String>{};
  for (var i = 0; i < catalog.provinces.length; i++) {
    final p = catalog.provinces[i];
    if (!provinceIds.add(p.id)) add('provinces[$i].id', '"${p.id}" ganda');
    if (!inUnitRange(p.mapX) || !inUnitRange(p.mapY)) {
      add('provinces[$i]', 'mapX dan mapY harus di rentang 0–1');
    }
  }
  final storyIds = <String>{};
  for (var i = 0; i < catalog.stories.length; i++) {
    final s = catalog.stories[i];
    if (!storyIds.add(s.id)) add('stories[$i].id', '"${s.id}" ganda');
    if (!RegExp(r'^[a-z0-9]+(-[a-z0-9]+)*$').hasMatch(s.id)) {
      add('stories[$i].id', '"${s.id}" harus huruf kecil dan tanda hubung');
    }
    if (s.path != 'stories/${s.id}') {
      add('stories[$i].path', 'harus "stories/${s.id}" (nama folder = id)');
    }
    if (!provinceIds.contains(s.provinceId)) {
      add('stories[$i].province', '"${s.provinceId}" tidak ada di provinces');
    }
  }
  return issues;
}
