// Sumber data cerita. Dart murni. Di prototipe datanya dari assets/ (D-002).

import 'catalog.dart';
import 'quiz.dart';
import 'story.dart';
import 'story_issue.dart';

abstract interface class StoryRepository {
  Future<Catalog> loadCatalog();

  /// Melempar [StoryLoadException] jika cerita tidak ada atau tidak valid.
  Future<Story> loadStory(String storyId);

  /// Melempar [StoryLoadException] jika kuis tidak ada atau tidak valid.
  Future<Quiz> loadQuiz(String storyId);

  /// Mengubah path relatif di story.json menjadi path aset lengkap.
  String assetPath(String storyId, String relativePath);
}

class StoryLoadException implements Exception {
  const StoryLoadException(this.storyId, this.issues);

  final String storyId;
  final List<StoryIssue> issues;

  @override
  String toString() =>
      'StoryLoadException($storyId):\n${issues.map((i) => '  $i').join('\n')}';
}
