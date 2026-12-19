// Masalah yang ditemukan parser atau validator. Dart murni.

enum IssueSeverity { error, warning }

class StoryIssue {
  const StoryIssue({
    required this.storyId,
    required this.file,
    required this.path,
    required this.message,
    this.rule,
    this.severity = IssueSeverity.error,
  });

  /// Kosong untuk masalah di index.json yang tidak terkait satu cerita.
  final String storyId;

  /// Misalnya `story.json`, `quiz.json`, `index.json`, `pubspec.yaml`.
  final String file;

  /// Path field, misalnya `pages.p07.choice.options[1].next`.
  final String path;
  final String message;

  /// Nomor aturan di docs/04-format-cerita.md bagian 5. Null untuk masalah
  /// bentuk JSON (field hilang atau tipe salah).
  final int? rule;
  final IssueSeverity severity;

  bool get isError => severity == IssueSeverity.error;

  StoryIssue asWarning() => StoryIssue(
        storyId: storyId,
        file: file,
        path: path,
        message: message,
        rule: rule,
        severity: IssueSeverity.warning,
      );

  /// Contoh: `timun-mas/story.json: pages.p07.next menunjuk ke "p09" yang tidak ada`.
  @override
  String toString() {
    final prefix = storyId.isEmpty ? file : '$storyId/$file';
    final location = path.isEmpty ? '' : ' $path';
    return '$prefix:$location $message';
  }
}
