// Posisi baca per profil dan cerita (BCA-08). Dart murni.

class ReadingProgress {
  const ReadingProgress({
    required this.profileId,
    required this.storyId,
    required this.currentPageId,
    required this.path,
    required this.updatedAt,
    this.completedAt,
  });

  final String profileId;
  final String storyId;
  final String currentPageId;

  /// Halaman yang dilewati, dari startPage sampai halaman sekarang.
  final List<String> path;
  final DateTime? completedAt;
  final DateTime updatedAt;

  bool get isCompleted => completedAt != null;
}

abstract interface class ProgressRepository {
  Future<ReadingProgress?> get(String profileId, String storyId);

  Future<void> savePage(
    String profileId,
    String storyId,
    String pageId,
    List<String> path,
  );

  Future<void> markCompleted(String profileId, String storyId);

  Stream<List<ReadingProgress>> watchAll(String profileId);
}
