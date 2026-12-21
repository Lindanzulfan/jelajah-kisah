// Status cerita dan provinsi yang dihitung dari progres baca, tidak disimpan.
// Dart murni.

import '../../reader/domain/progress_repository.dart';
import 'catalog.dart';

/// BRD-01: provinsi dianggap selesai jika minimal satu ceritanya punya
/// `completedAt`.
Set<String> completedProvinceIds(Catalog catalog, List<ReadingProgress> progress) {
  final done = {for (final p in progress) if (p.isCompleted) p.storyId};
  return {
    for (final s in catalog.stories)
      if (done.contains(s.id)) s.provinceId,
  };
}

/// Isi Rak Buku. Cerita yang sudah selesai lalu dibaca ulang masuk
/// "Sudah selesai", karena kartu dan tanda selesainya tetap ada.
class Shelf {
  const Shelf({required this.inProgress, required this.finished});

  /// Sedang dibaca dan belum pernah selesai, terbaru di atas.
  final List<(CatalogStory, ReadingProgress)> inProgress;

  /// Sudah selesai, terbaru di atas.
  final List<(CatalogStory, ReadingProgress)> finished;

  bool get isEmpty => inProgress.isEmpty && finished.isEmpty;
}

/// [progress] diharapkan urut terbaru di atas, seperti
/// `ProgressRepository.watchAll`. Progres cerita yang tidak ada di katalog
/// dilewati.
Shelf buildShelf(Catalog catalog, List<ReadingProgress> progress) {
  final byId = {for (final s in catalog.stories) s.id: s};
  final inProgress = <(CatalogStory, ReadingProgress)>[];
  final finished = <(CatalogStory, ReadingProgress)>[];
  for (final p in progress) {
    final story = byId[p.storyId];
    if (story == null) continue;
    (p.isCompleted ? finished : inProgress).add((story, p));
  }
  return Shelf(inProgress: inProgress, finished: finished);
}

/// Cerita satu provinsi, diurutkan dari jenjang anak (BRD-02): jenjang yang
/// sama dulu, lalu jenjang terdekat, yang lebih mudah sebelum yang lebih sulit.
List<CatalogStory> storiesOfProvince(
    Catalog catalog, String provinceId, StoryLevel? reader) {
  final list = [for (final s in catalog.stories) if (s.provinceId == provinceId) s];
  if (reader == null) return list;
  int distance(CatalogStory s) => (s.level.index - reader.index).abs();
  // Daftar disalin supaya urutan katalog dipakai sebagai pemecah seri.
  final order = {for (final (i, s) in list.indexed) s.id: i};
  list.sort((a, b) {
    final byDistance = distance(a).compareTo(distance(b));
    if (byDistance != 0) return byDistance;
    final byLevel = a.level.index.compareTo(b.level.index);
    if (byLevel != 0) return byLevel;
    return order[a.id]!.compareTo(order[b.id]!);
  });
  return list;
}
