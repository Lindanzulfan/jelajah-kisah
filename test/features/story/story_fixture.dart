import 'dart:convert';
import 'dart:io';

import 'package:jelajah_kisah/features/story/data/story_parser.dart';
import 'package:jelajah_kisah/features/story/data/story_validator.dart';
import 'package:jelajah_kisah/features/story/domain/catalog.dart';
import 'package:jelajah_kisah/features/story/domain/quiz.dart';
import 'package:jelajah_kisah/features/story/domain/story.dart';
import 'package:jelajah_kisah/features/story/domain/story_issue.dart';

const fixtureRoot = 'test/fixtures/stories';
const fixtureStoryDir = '$fixtureRoot/cerita-uji';

String readFixture(String relative) =>
    File('$fixtureRoot/$relative').readAsStringSync();

/// Salinan JSON fixture yang boleh diubah di dalam test.
Map<String, dynamic> fixtureJson(String relative) =>
    jsonDecode(readFixture(relative)) as Map<String, dynamic>;

Catalog fixtureCatalog() => parseCatalog(readFixture('index.json')).value!;

CatalogStory fixtureEntry() => fixtureCatalog().stories.single;

Story storyFrom(Map<String, dynamic> json) {
  final result = parseStory(jsonEncode(json), storyId: 'cerita-uji');
  if (result.value == null) {
    throw StateError('Fixture gagal diparse: ${result.issues.join('\n')}');
  }
  return result.value!;
}

Quiz quizFrom(Map<String, dynamic> json) {
  final result = parseQuiz(jsonEncode(json), storyId: 'cerita-uji');
  if (result.value == null) {
    throw StateError('Fixture gagal diparse: ${result.issues.join('\n')}');
  }
  return result.value!;
}

/// Menjalankan validator pada fixture setelah [editStory] dan [editQuiz]
/// mengubah salinan JSON-nya.
List<StoryIssue> validateFixture({
  void Function(Map<String, dynamic> story)? editStory,
  void Function(Map<String, dynamic> quiz)? editQuiz,
  CatalogStory? entry,
}) {
  final story = fixtureJson('cerita-uji/story.json');
  final quiz = fixtureJson('cerita-uji/quiz.json');
  editStory?.call(story);
  editQuiz?.call(quiz);
  return validateStory(
    storyFrom(story),
    entry: entry ?? fixtureEntry(),
    quiz: quizFrom(quiz),
  );
}

Map<String, dynamic> page(Map<String, dynamic> story, String id) =>
    (story['pages'] as Map<String, dynamic>)[id] as Map<String, dynamic>;

Iterable<StoryIssue> ofRule(List<StoryIssue> issues, int rule) =>
    issues.where((i) => i.rule == rule);
