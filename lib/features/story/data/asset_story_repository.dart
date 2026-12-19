import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../domain/catalog.dart';
import '../domain/quiz.dart';
import '../domain/story.dart';
import '../domain/story_issue.dart';
import '../domain/story_repository.dart';
import 'story_parser.dart';
import 'story_validator.dart';

/// Membaca cerita dari aset yang dibundel (D-002). Parsing dan validasi
/// (aturan 1–10, 13, dan 14) berjalan di isolate terpisah supaya UI tidak patah.
class AssetStoryRepository implements StoryRepository {
  AssetStoryRepository({
    AssetBundle? bundle,
    this.assetsRoot = 'assets',
    this.useIsolate = true,
  }) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  final String assetsRoot;

  /// Dimatikan di widget test, karena isolate tidak jalan di fake async.
  final bool useIsolate;

  Catalog? _catalog;

  Future<R> _run<R>(R Function() work) =>
      useIsolate ? Isolate.run(work) : Future.sync(work);

  Future<String> _read(String storyId, String file, String path) async {
    try {
      return await _bundle.loadString(path, cache: false);
    } on FlutterError {
      throw StoryLoadException(storyId, [
        StoryIssue(storyId: storyId, file: file, path: '', message: 'tidak ditemukan di $path'),
      ]);
    }
  }

  @override
  Future<Catalog> loadCatalog() async {
    final cached = _catalog;
    if (cached != null) return cached;
    final source = await _read('', 'index.json', '$assetsRoot/stories/index.json');
    final catalog = await _run(() {
      final result = parseCatalog(source);
      final value = result.value;
      if (value == null) throw StoryLoadException('', result.issues);
      final issues = validateCatalog(value);
      if (issues.isNotEmpty) throw StoryLoadException('', issues);
      return value;
    });
    return _catalog = catalog;
  }

  Future<CatalogStory> _entry(String storyId) async {
    final catalog = await loadCatalog();
    for (final entry in catalog.stories) {
      if (entry.id == storyId) return entry;
    }
    throw StoryLoadException(storyId, [
      StoryIssue(storyId: storyId, file: 'index.json', path: 'stories', message: 'cerita tidak ada di katalog'),
    ]);
  }

  /// Memuat dan memvalidasi story.json dan quiz.json sekaligus, karena
  /// beberapa aturan (2 dan 13) butuh keduanya.
  Future<(Story, Quiz)> _load(String storyId) async {
    final entry = await _entry(storyId);
    final dir = '$assetsRoot/${entry.path}';
    final storySource = await _read(storyId, 'story.json', '$dir/story.json');
    final quizSource = await _read(storyId, 'quiz.json', '$dir/quiz.json');
    return _run(() {
      final story = parseStory(storySource, storyId: storyId);
      final quiz = parseQuiz(quizSource, storyId: storyId);
      final s = story.value, q = quiz.value;
      if (s == null || q == null) {
        throw StoryLoadException(storyId, [...story.issues, ...quiz.issues]);
      }
      final issues = validateStory(s, entry: entry, quiz: q);
      if (issues.isNotEmpty) throw StoryLoadException(storyId, issues);
      return (s, q);
    });
  }

  @override
  Future<Story> loadStory(String storyId) async => (await _load(storyId)).$1;

  @override
  Future<Quiz> loadQuiz(String storyId) async => (await _load(storyId)).$2;

  @override
  String assetPath(String storyId, String relativePath) =>
      '$assetsRoot/stories/$storyId/$relativePath';
}
