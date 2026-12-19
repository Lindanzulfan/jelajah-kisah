import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/features/story/data/story_parser.dart';
import 'package:jelajah_kisah/features/story/domain/catalog.dart';
import 'package:jelajah_kisah/features/story/domain/quiz.dart';

import '../story_fixture.dart';

void main() {
  group('M1 story_parser: fixture valid', () {
    test('index.json fixture terbaca', () {
      final result = parseCatalog(readFixture('index.json'));
      expect(result.issues, isEmpty);
      final catalog = result.value!;
      expect(catalog.provinces.single.id, 'provinsi-uji');
      expect(catalog.provinces.single.mapX, 0.45);
      final entry = catalog.stories.single;
      expect(entry.id, 'cerita-uji');
      expect(entry.path, 'stories/cerita-uji');
      expect(entry.level, StoryLevel.b);
      expect(entry.durationMin, 5);
    });

    test('story.json fixture terbaca lengkap', () {
      final result =
          parseStory(readFixture('cerita-uji/story.json'), storyId: 'cerita-uji');
      expect(result.issues, isEmpty);
      final story = result.value!;
      expect(story.startPage, 'p01');
      expect(story.pages.keys,
          containsAll(['p01', 'p02', 'p03', 'p04a', 'p04b', 'p05b']));
      expect(story.characterCard.name, 'Tokoh Uji');
      expect(story.dictionary['sungai']!.meaning, isNotEmpty);

      final p01 = story.pages['p01']!;
      expect(p01.text, 'Tokoh Uji berjalan ke tepi sungai.');
      expect(p01.words.last.dictKey, 'sungai');
      expect(p01.hotspots.single.sound, 'audio/ketuk.m4a');
      expect(p01.next, 'p02');

      final p03 = story.pages['p03']!;
      expect(p03.choice!.options.map((o) => o.next), ['p04a', 'p04b']);
      expect(story.pages['p04a']!.isEnd, isTrue);

      final game = story.miniGames.single;
      expect(game.afterPage, 'p02');
      expect(game.items.map((i) => i.id), ['topi', 'tas', 'bekal']);
      expect(game.correctOrder, ['topi', 'tas', 'bekal']);
    });

    test('quiz.json fixture terbaca', () {
      final result =
          parseQuiz(readFixture('cerita-uji/quiz.json'), storyId: 'cerita-uji');
      expect(result.issues, isEmpty);
      final quiz = result.value!;
      expect(quiz.questions.map((q) => q.type), [
        QuestionType.literal,
        QuestionType.inferential,
        QuestionType.reflective,
      ]);
      expect(quiz.questions.first.answer, 0);
      expect(quiz.questions.last.answer, isNull);
    });
  });

  group('M1 story_parser: fixture tidak valid', () {
    test('teks bukan JSON gagal tanpa crash', () {
      final result = parseStory('{ ini bukan json', storyId: 'cerita-uji');
      expect(result.isSuccess, isFalse);
      expect(result.issues.single.toString(),
          startsWith('cerita-uji/story.json:'));
    });

    test('field wajib yang hilang disebut lengkap dengan path-nya', () {
      final json = fixtureJson('cerita-uji/story.json');
      page(json, 'p02').remove('image');
      (page(json, 'p03')['choice'] as Map)['options'][1].remove('next');
      final result = parseStory(jsonEncode(json), storyId: 'cerita-uji');
      expect(result.isSuccess, isFalse);
      final messages = result.issues.map((i) => i.toString()).toList();
      expect(messages, contains('cerita-uji/story.json: pages.p02.image wajib ada'));
      expect(messages,
          contains('cerita-uji/story.json: pages.p03.choice.options[1].next wajib ada'));
    });

    test('tipe yang salah dilaporkan', () {
      final json = fixtureJson('cerita-uji/story.json');
      page(json, 'p01')['words'][0]['t'] = 12;
      final result = parseStory(jsonEncode(json), storyId: 'cerita-uji');
      expect(result.issues.single.path, 'pages.p01.words[0].t');
      expect(result.issues.single.message, 'harus berupa teks');
    });

    test('level di luar A, B, C ditolak', () {
      final json = fixtureJson('index.json');
      json['stories'][0]['level'] = 'D';
      final result = parseCatalog(jsonEncode(json));
      expect(result.issues.single.path, 'stories[0].level');
    });

    test('tipe soal yang tidak dikenal ditolak', () {
      final json = fixtureJson('cerita-uji/quiz.json');
      json['questions'][0]['type'] = 'pilihan';
      final result = parseQuiz(jsonEncode(json), storyId: 'cerita-uji');
      expect(result.issues.single.path, 'questions[0].type');
    });

    test('template mini-game selain sequence ditolak', () {
      final json = fixtureJson('cerita-uji/story.json');
      json['minigames'][0]['template'] = 'puzzle';
      final result = parseStory(jsonEncode(json), storyId: 'cerita-uji');
      expect(result.issues.single.path, 'minigames[0].template');
    });

    test('semua masalah dilaporkan, tidak berhenti di yang pertama', () {
      final json = fixtureJson('cerita-uji/story.json');
      json.remove('title');
      page(json, 'p01').remove('words');
      page(json, 'p02').remove('image');
      final result = parseStory(jsonEncode(json), storyId: 'cerita-uji');
      expect(result.issues.map((i) => i.path),
          containsAll(['title', 'pages.p01.words', 'pages.p02.image']));
    });
  });
}
