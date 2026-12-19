// Parser index.json, story.json, dan quiz.json. Dart murni, supaya bisa
// dipakai aplikasi dan tool/validate_stories.dart.
// Spesifikasi: docs/04-format-cerita.md.

import 'dart:convert';

import '../domain/catalog.dart';
import '../domain/quiz.dart';
import '../domain/story.dart';
import '../domain/story_issue.dart';
import 'json_reader.dart';
import 'story_page_parser.dart';
import 'story_validator.dart';

class ParseResult<T> {
  const ParseResult._(this.value, this.issues);

  factory ParseResult.success(T value) => ParseResult._(value, const []);
  factory ParseResult.failure(List<StoryIssue> issues) =>
      ParseResult._(null, List.unmodifiable(issues));

  /// Null jika parsing gagal.
  final T? value;
  final List<StoryIssue> issues;

  bool get isSuccess => value != null;
}

ParseResult<T> _run<T>(
  String source,
  JsonReader r,
  T? Function(Map<String, dynamic> json) build,
) {
  final Object? decoded;
  try {
    decoded = jsonDecode(source);
  } on FormatException catch (e) {
    r.error('', 'bukan JSON yang valid (${e.message})');
    return ParseResult.failure(r.issues);
  }
  final json = r.asMap(decoded, r'$');
  if (json == null) return ParseResult.failure(r.issues);

  // Aturan 1: skema yang tidak dikenal tidak dibaca lebih lanjut.
  final version = r.integer(json, 'schemaVersion', '');
  if (version == null) return ParseResult.failure(r.issues);
  final versionIssue = checkSchemaVersion(version, r.storyId, r.file);
  if (versionIssue != null) {
    return ParseResult.failure([...r.issues, versionIssue]);
  }

  final value = build(json);
  if (value == null || r.issues.isNotEmpty) {
    return ParseResult.failure(r.issues);
  }
  return ParseResult.success(value);
}

StoryLevel? _level(JsonReader r, Map<String, dynamic> json, String parent) {
  final code = r.string(json, 'level', parent);
  if (code == null) return null;
  final level = StoryLevel.fromCode(code);
  if (level == null) {
    r.error(JsonReader.join(parent, 'level'), '"$code" harus A, B, atau C');
  }
  return level;
}

/// Membaca `index.json`.
ParseResult<Catalog> parseCatalog(String source) {
  final r = JsonReader(storyId: '', file: 'index.json');
  return _run(source, r, (json) {
    final provinces = <Province>[];
    final rawProvinces = r.list(json, 'provinces', '') ?? const [];
    for (var i = 0; i < rawProvinces.length; i++) {
      final path = 'provinces[$i]';
      final p = r.asMap(rawProvinces[i], path);
      if (p == null) continue;
      final id = r.string(p, 'id', path);
      final name = r.string(p, 'name', path);
      final mapX = r.number(p, 'mapX', path);
      final mapY = r.number(p, 'mapY', path);
      if (id == null || name == null || mapX == null || mapY == null) continue;
      provinces.add(Province(id: id, name: name, mapX: mapX, mapY: mapY));
    }

    final stories = <CatalogStory>[];
    final rawStories = r.list(json, 'stories', '') ?? const [];
    for (var i = 0; i < rawStories.length; i++) {
      final path = 'stories[$i]';
      final s = r.asMap(rawStories[i], path);
      if (s == null) continue;
      final id = r.string(s, 'id', path);
      final storyPath = r.string(s, 'path', path);
      final title = r.string(s, 'title', path);
      final province = r.string(s, 'province', path);
      final level = _level(r, s, path);
      final duration = r.integer(s, 'durationMin', path);
      final cover = r.string(s, 'cover', path);
      if (id == null ||
          storyPath == null ||
          title == null ||
          province == null ||
          level == null ||
          duration == null ||
          cover == null) {
        continue;
      }
      stories.add(CatalogStory(
        id: id,
        path: storyPath,
        title: title,
        provinceId: province,
        level: level,
        durationMin: duration,
        cover: cover,
      ));
    }
    return Catalog(
      schemaVersion: kSchemaVersion,
      provinces: List.unmodifiable(provinces),
      stories: List.unmodifiable(stories),
    );
  });
}

/// Membaca `story.json`. [storyId] dipakai untuk pesan error. Kecocokan `id`
/// dengan index.json dicek validator (aturan 2).
ParseResult<Story> parseStory(String source, {required String storyId}) {
  final r = JsonReader(storyId: storyId, file: 'story.json');
  return _run(source, r, (json) {
    final id = r.string(json, 'id', '');
    final title = r.string(json, 'title', '');
    final lang = r.string(json, 'lang', '');
    final level = _level(r, json, '');
    final startPage = r.string(json, 'startPage', '');

    CharacterCard? card;
    final c = r.object(json, 'characterCard', '');
    if (c != null) {
      final cardId = r.string(c, 'id', 'characterCard');
      final name = r.string(c, 'name', 'characterCard');
      final image = r.string(c, 'image', 'characterCard');
      if (cardId != null && name != null && image != null) {
        card = CharacterCard(id: cardId, name: name, image: image);
      }
    }

    final dictionary = <String, DictionaryEntry>{};
    final d = r.object(json, 'dictionary', '', required: false) ?? const {};
    for (final key in d.keys) {
      final path = 'dictionary.$key';
      final e = r.asMap(d[key], path);
      if (e == null) continue;
      final meaning = r.string(e, 'meaning', path);
      if (meaning == null) continue;
      dictionary[key] = DictionaryEntry(
        key: key,
        meaning: meaning,
        image: r.string(e, 'image', path, required: false),
        audio: r.string(e, 'audio', path, required: false),
      );
    }

    final pages = <String, StoryPage>{};
    final p = r.object(json, 'pages', '') ?? const {};
    if (json['pages'] is Map && p.isEmpty) r.error('pages', 'tidak boleh kosong');
    for (final pageId in p.keys) {
      final page = parsePage(r, pageId, p[pageId]);
      if (page != null) pages[pageId] = page;
    }

    final miniGames = <MiniGame>[];
    final m = r.list(json, 'minigames', '', required: false) ?? const [];
    for (var i = 0; i < m.length; i++) {
      final game = parseMiniGame(r, 'minigames[$i]', m[i]);
      if (game != null) miniGames.add(game);
    }

    if (id == null ||
        title == null ||
        lang == null ||
        level == null ||
        startPage == null ||
        card == null) {
      return null;
    }
    return Story(
      schemaVersion: kSchemaVersion,
      id: id,
      title: title,
      lang: lang,
      level: level,
      startPage: startPage,
      characterCard: card,
      dictionary: Map.unmodifiable(dictionary),
      pages: Map.unmodifiable(pages),
      miniGames: List.unmodifiable(miniGames),
    );
  });
}

/// Membaca `quiz.json`. Kecocokan `storyId` dicek validator (aturan 2).
ParseResult<Quiz> parseQuiz(String source, {required String storyId}) {
  final r = JsonReader(storyId: storyId, file: 'quiz.json');
  return _run(source, r, (json) {
    final quizStoryId = r.string(json, 'storyId', '');
    final questions = <QuizQuestion>[];
    final raw = r.list(json, 'questions', '') ?? const [];
    for (var i = 0; i < raw.length; i++) {
      final path = 'questions[$i]';
      final q = r.asMap(raw[i], path);
      if (q == null) continue;
      final id = r.string(q, 'id', path);
      final typeName = r.string(q, 'type', path);
      final type = typeName == null ? null : QuestionType.fromName(typeName);
      if (typeName != null && type == null) {
        r.error('$path.type',
            '"$typeName" harus literal, inferential, atau reflective');
      }
      final prompt = r.string(q, 'prompt', path);
      final options = r.strings(q, 'options', path);
      if (id == null || type == null || prompt == null || options == null) {
        continue;
      }
      questions.add(QuizQuestion(
        id: id,
        type: type,
        prompt: prompt,
        options: List.unmodifiable(options),
        answer: r.integer(q, 'answer', path, required: false),
        explanation: r.string(q, 'explanation', path, required: false),
        hintPage: r.string(q, 'hintPage', path, required: false),
      ));
    }
    if (quizStoryId == null) return null;
    return Quiz(
      schemaVersion: kSchemaVersion,
      storyId: quizStoryId,
      questions: List.unmodifiable(questions),
    );
  });
}

