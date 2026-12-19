// Memvalidasi semua cerita terhadap docs/04-format-cerita.md bagian 5.
//
// Pemakaian:
//   dart run tool/validate_stories.dart                 # assets/stories/index.json
//   dart run tool/validate_stories.dart --draft         # file belum ada = peringatan
//   dart run tool/validate_stories.dart <index.json> --skip-pubspec
//
// Keluar dengan kode 1 jika ada error.

import 'dart:io';

import 'package:jelajah_kisah/features/story/data/story_asset_rules.dart';
import 'package:jelajah_kisah/features/story/data/story_parser.dart';
import 'package:jelajah_kisah/features/story/data/story_validator.dart';
import 'package:jelajah_kisah/features/story/domain/story_issue.dart';

class ValidationReport {
  const ValidationReport({required this.storyCount, required this.issues});

  final int storyCount;
  final List<StoryIssue> issues;

  List<StoryIssue> get errors => issues.where((i) => i.isError).toList();
  List<StoryIssue> get warnings => issues.where((i) => !i.isError).toList();
}

String _norm(String path) => path.replaceAll('\\', '/');

/// [indexPath] menunjuk ke `<folder aset>/stories/index.json`. Path cerita di
/// index.json relatif terhadap `<folder aset>`. Jika [pubspecPath] null,
/// aturan 12 dilewati.
ValidationReport validateStoriesAt({
  required String indexPath,
  String? pubspecPath = 'pubspec.yaml',
  bool draft = false,
}) {
  final issues = <StoryIssue>[];
  final indexFile = File(indexPath);
  if (!indexFile.existsSync()) {
    return ValidationReport(storyCount: 0, issues: [
      StoryIssue(
          storyId: '', file: 'index.json', path: '', message: 'tidak ditemukan di $indexPath'),
    ]);
  }
  final catalogResult = parseCatalog(indexFile.readAsStringSync());
  final catalog = catalogResult.value;
  if (catalog == null) {
    return ValidationReport(storyCount: 0, issues: catalogResult.issues);
  }
  issues.addAll(validateCatalog(catalog));

  List<String>? registered;
  if (pubspecPath != null) {
    registered = parsePubspecAssets(File(pubspecPath).readAsStringSync());
  }

  final assetsRoot = _norm(indexFile.parent.parent.path);
  for (final entry in catalog.stories) {
    final storyDir = '$assetsRoot/${entry.path}';
    String? read(String name) {
      final file = File('$storyDir/$name');
      if (file.existsSync()) return file.readAsStringSync();
      issues.add(StoryIssue(
          storyId: entry.id, file: name, path: '', message: 'tidak ditemukan di $storyDir'));
      return null;
    }

    final storySource = read('story.json');
    final quizSource = read('quiz.json');
    if (storySource == null || quizSource == null) continue;

    final storyResult = parseStory(storySource, storyId: entry.id);
    final quizResult = parseQuiz(quizSource, storyId: entry.id);
    issues
      ..addAll(storyResult.issues)
      ..addAll(quizResult.issues);
    final story = storyResult.value;
    final quiz = quizResult.value;
    if (story == null || quiz == null) continue;

    issues.addAll(validateStory(story, entry: entry, quiz: quiz));

    // Aturan 11. Mode draf: file belum ada menjadi peringatan.
    final missing = missingFiles(
        story, entry, (relative) => File('$storyDir/$relative').existsSync());
    issues.addAll(draft ? missing.map((i) => i.asWarning()) : missing);

    // Aturan 12.
    if (registered != null) {
      final folders = [
        '$storyDir/',
        for (final e in Directory(storyDir).listSync(recursive: true))
          if (e is Directory) '${_norm(e.path)}/',
      ];
      issues.addAll(unregisteredFolders(entry.id, folders, registered));
    }
  }
  return ValidationReport(storyCount: catalog.stories.length, issues: issues);
}

void main(List<String> args) {
  final draft = args.contains('--draft');
  final skipPubspec = args.contains('--skip-pubspec');
  final positional = args.where((a) => !a.startsWith('--')).toList();
  final indexPath =
      positional.isEmpty ? 'assets/stories/index.json' : positional.first;

  final report = validateStoriesAt(
    indexPath: indexPath,
    pubspecPath: skipPubspec ? null : 'pubspec.yaml',
    draft: draft,
  );

  for (final issue in report.errors) {
    stdout.writeln('ERROR   $issue');
  }
  for (final issue in report.warnings) {
    stdout.writeln('PERINGATAN $issue');
  }
  if (skipPubspec) stdout.writeln('Aturan 12 (pubspec.yaml) dilewati.');
  stdout.writeln('${report.storyCount} cerita diperiksa: '
      '${report.errors.length} error, ${report.warnings.length} peringatan.');
  if (report.errors.isNotEmpty) exitCode = 1;
}
