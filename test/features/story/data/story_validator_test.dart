import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/features/story/data/story_parser.dart';
import 'package:jelajah_kisah/features/story/data/story_validator.dart';
import 'package:jelajah_kisah/features/story/domain/catalog.dart';

import '../story_fixture.dart';

// Satu group per aturan di docs/04-format-cerita.md bagian 5 (aturan 1–15).
// Aturan 11 dan 12 ada di story_asset_rules_test.dart dan validate_stories_test.dart.
void main() {
  test('M1: fixture cerita uji lolos semua aturan', () {
    expect(validateFixture(), isEmpty);
    expect(validateCatalog(fixtureCatalog()), isEmpty);
  });

  group('M1 aturan 1: schemaVersion dikenal', () {
    for (final file in ['index.json', 'cerita-uji/story.json', 'cerita-uji/quiz.json']) {
      test('$file versi 2 ditolak', () {
        final json = fixtureJson(file)..['schemaVersion'] = 2;
        final source = jsonEncode(json);
        final issues = switch (file) {
          'index.json' => parseCatalog(source).issues,
          'cerita-uji/story.json' => parseStory(source, storyId: 'cerita-uji').issues,
          _ => parseQuiz(source, storyId: 'cerita-uji').issues,
        };
        expect(issues.single.rule, 1);
        expect(issues.single.path, 'schemaVersion');
      });
    }
  });

  group('M1 aturan 2: id, title, level sama dengan index.json', () {
    test('id, title, dan level yang berbeda dilaporkan', () {
      final issues = validateFixture(editStory: (s) {
        s['id'] = 'cerita-lain';
        s['title'] = 'Judul Lain';
        s['level'] = 'C';
      });
      expect(ofRule(issues, 2).map((i) => i.path), ['id', 'title', 'level']);
    });

    test('storyId di quiz.json yang berbeda dilaporkan', () {
      final issues = validateFixture(editQuiz: (q) => q['storyId'] = 'lain');
      expect(ofRule(issues, 2).single.file, 'quiz.json');
    });
  });

  group('M1 aturan 3: startPage ada di pages', () {
    test('startPage tidak ada', () {
      final issues = validateFixture(editStory: (s) => s['startPage'] = 'p99');
      expect(ofRule(issues, 3).single.path, 'startPage');
    });
  });

  group('M1 aturan 4: tepat satu dari next, choice, end', () {
    test('halaman dengan next dan end sekaligus', () {
      final issues = validateFixture(editStory: (s) => page(s, 'p01')['end'] = true);
      expect(ofRule(issues, 4).single.path, 'pages.p01');
    });

    test('halaman tanpa next, choice, atau end', () {
      final issues = validateFixture(editStory: (s) => page(s, 'p02').remove('next'));
      expect(ofRule(issues, 4).single.path, 'pages.p02');
    });
  });

  group('M1 aturan 5: tujuan ada dan choice berisi 2–3 pilihan', () {
    test('next ke halaman yang tidak ada', () {
      final issues = validateFixture(editStory: (s) => page(s, 'p01')['next'] = 'p09');
      expect(ofRule(issues, 5).single.toString(),
          'cerita-uji/story.json: pages.p01.next menunjuk ke "p09" yang tidak ada');
    });

    test('pilihan cabang ke halaman yang tidak ada', () {
      final issues = validateFixture(editStory: (s) {
        (page(s, 'p03')['choice'] as Map)['options'][1]['next'] = 'p09';
      });
      expect(ofRule(issues, 5).single.path, 'pages.p03.choice.options[1].next');
    });

    test('choice dengan 1 pilihan atau 4 pilihan', () {
      for (final count in [1, 4]) {
        final issues = validateFixture(editStory: (s) {
          final choice = page(s, 'p03')['choice'] as Map;
          choice['options'] = List.generate(
              count, (i) => {'label': 'Pilihan $i', 'next': 'p04a'});
        });
        expect(ofRule(issues, 5).map((i) => i.path),
            contains('pages.p03.choice.options'));
      }
    });
  });

  group('M1 aturan 6: semua halaman tercapai dan berakhir di end', () {
    test('halaman yatim tidak bisa dicapai', () {
      final issues = validateFixture(editStory: (s) {
        (s['pages'] as Map)['p99'] = {
          'image': 'img/p01.webp',
          'words': [{'t': 'Sendiri.'}],
          'end': true,
        };
      });
      expect(ofRule(issues, 6).single.path, 'pages.p99');
    });

    test('putaran tanpa akhir', () {
      final issues = validateFixture(editStory: (s) {
        page(s, 'p05b')
          ..remove('end')
          ..['next'] = 'p04b';
      });
      final loop = ofRule(issues, 6).map((i) => i.message).join();
      expect(loop, contains('putaran'));
    });

    test('tidak ada halaman end yang tercapai', () {
      final none = validateFixture(editStory: (s) {
        page(s, 'p04a')
          ..remove('end')
          ..['next'] = 'p01';
        page(s, 'p05b')
          ..remove('end')
          ..['next'] = 'p01';
      });
      expect(ofRule(none, 6).map((i) => i.path), contains('pages'));
    });
  });

  group('M1 aturan 7: waktu kata untuk halaman beraudio', () {
    void withAudio(Map<String, dynamic> s, List<Map<String, Object>> words) {
      page(s, 'p02')
        ..['audio'] = 'audio/p02.m4a'
        ..['words'] = words;
    }

    test('waktu yang benar lolos', () {
      final issues = validateFixture(editStory: (s) => withAudio(s, [
            {'t': 'Ia', 's': 0, 'e': 300},
            {'t': 'pergi.', 's': 300, 'e': 800},
          ]));
      expect(ofRule(issues, 7), isEmpty);
    });

    test('kata tanpa s dan e', () {
      final issues = validateFixture(editStory: (s) => withAudio(s, [
            {'t': 'Ia', 's': 0, 'e': 300},
            {'t': 'pergi.'},
          ]));
      expect(ofRule(issues, 7).single.path, 'pages.p02.words[1]');
    });

    test('s tidak lebih kecil dari e', () {
      final issues = validateFixture(editStory: (s) => withAudio(s, [
            {'t': 'Ia', 's': 300, 'e': 300},
          ]));
      expect(ofRule(issues, 7), hasLength(1));
    });

    test('kata tumpang tindih atau tidak urut', () {
      final issues = validateFixture(editStory: (s) => withAudio(s, [
            {'t': 'Ia', 's': 0, 'e': 500},
            {'t': 'pergi.', 's': 400, 'e': 900},
          ]));
      expect(ofRule(issues, 7).single.path, 'pages.p02.words[1]');
    });
  });

  group('M1 aturan 8: koordinat hotspot 0–1', () {
    Map<String, dynamic> hotspot(Map<String, dynamic> s) =>
        (page(s, 'p01')['hotspots'] as List).first as Map<String, dynamic>;

    test('x + w melebihi 1', () {
      final issues = validateFixture(editStory: (s) => hotspot(s)['x'] = 0.9);
      expect(ofRule(issues, 8).single.message, 'x + w melebihi 1');
    });

    test('y + h melebihi 1', () {
      final issues = validateFixture(editStory: (s) => hotspot(s)['y'] = 0.95);
      expect(ofRule(issues, 8).single.message, 'y + h melebihi 1');
    });

    test('nilai negatif', () {
      final issues = validateFixture(editStory: (s) => hotspot(s)['x'] = -0.1);
      expect(ofRule(issues, 8), isNotEmpty);
    });

    test('hotspot tanpa rive maupun sound', () {
      final issues = validateFixture(editStory: (s) => hotspot(s).remove('sound'));
      expect(ofRule(issues, 8).single.message, 'harus punya rive atau sound');
    });

    test('rive tanpa stateMachine dan trigger', () {
      final issues = validateFixture(editStory: (s) => hotspot(s)['rive'] = 'anim/a.riv');
      expect(ofRule(issues, 8).single.message,
          'rive wajib disertai stateMachine dan trigger');
    });

    test('pin provinsi di luar 0–1', () {
      final json = fixtureJson('index.json');
      json['provinces'][0]['mapX'] = 1.2;
      final catalog = parseCatalog(jsonEncode(json)).value!;
      expect(validateCatalog(catalog).single.path, 'provinces[0]');
    });
  });

  group('M1 aturan 9: setiap dict ada di dictionary', () {
    test('kunci kamus yang tidak ada', () {
      final issues = validateFixture(
          editStory: (s) => page(s, 'p02')['words'][0]['dict'] = 'gunung');
      expect(ofRule(issues, 9).single.path, 'pages.p02.words[0].dict');
    });
  });

  group('M1 aturan 10: mini-game', () {
    Map<String, dynamic> game(Map<String, dynamic> s) =>
        (s['minigames'] as List).first as Map<String, dynamic>;

    test('afterPage tidak ada', () {
      final issues = validateFixture(editStory: (s) => game(s)['afterPage'] = 'p99');
      expect(ofRule(issues, 10).single.path, 'minigames[0].afterPage');
    });

    test('afterPage halaman choice atau end', () {
      for (final target in ['p03', 'p04a']) {
        final issues = validateFixture(editStory: (s) => game(s)['afterPage'] = target);
        expect(ofRule(issues, 10).single.path, 'minigames[0].afterPage');
      }
    });

    test('correctOrder tidak berisi semua item', () {
      final issues = validateFixture(
          editStory: (s) => game(s)['params']['correctOrder'] = ['topi', 'tas']);
      expect(ofRule(issues, 10).single.path, 'minigames[0].params.correctOrder');
    });

    test('correctOrder berisi id ganda', () {
      final issues = validateFixture(editStory: (s) =>
          game(s)['params']['correctOrder'] = ['topi', 'tas', 'tas']);
      expect(ofRule(issues, 10).single.path, 'minigames[0].params.correctOrder');
    });
  });

  group('M1 aturan 13: kuis', () {
    Map<String, dynamic> question(Map<String, dynamic> q, int i) =>
        (q['questions'] as List)[i] as Map<String, dynamic>;

    test('kurang dari 3 atau lebih dari 5 soal', () {
      final few = validateFixture(
          editQuiz: (q) => (q['questions'] as List).removeLast());
      expect(ofRule(few, 13).single.path, 'questions');

      final many = validateFixture(editQuiz: (q) {
        final list = q['questions'] as List;
        list.addAll([for (var i = 0; i < 3; i++) Map.of(list.last as Map)]);
      });
      expect(ofRule(many, 13).single.path, 'questions');
    });

    test('literal tanpa answer, explanation, dan hintPage', () {
      final issues = validateFixture(editQuiz: (q) {
        question(q, 0)
          ..remove('answer')
          ..remove('explanation')
          ..remove('hintPage');
      });
      expect(ofRule(issues, 13).map((i) => i.path), [
        'questions[0].answer',
        'questions[0].explanation',
        'questions[0].hintPage',
      ]);
    });

    test('answer di luar jumlah pilihan', () {
      final issues = validateFixture(editQuiz: (q) => question(q, 1)['answer'] = 3);
      expect(ofRule(issues, 13).single.path, 'questions[1].answer');
    });

    test('hintPage ke halaman yang tidak ada', () {
      final issues =
          validateFixture(editQuiz: (q) => question(q, 1)['hintPage'] = 'p99');
      expect(ofRule(issues, 13).single.path, 'questions[1].hintPage');
    });

    test('reflective tidak boleh punya answer', () {
      final issues = validateFixture(editQuiz: (q) => question(q, 2)['answer'] = 0);
      expect(ofRule(issues, 13).single.path, 'questions[2].answer');
    });
  });

  group('BCA-05 aturan 14: paling banyak 3 akhir per cerita', () {
    // Menambah cabang ketiga di p03 yang langsung berakhir.
    void addEnding(Map<String, dynamic> s, String id) {
      (s['pages'] as Map)[id] = {
        'image': 'img/p04a.webp',
        'words': [{'t': 'Tamat.'}],
        'end': true,
      };
      ((page(s, 'p03')['choice'] as Map)['options'] as List)
          .add({'label': 'Pilihan $id', 'next': id});
    }

    test('BCA-05: 2 dan 3 akhir lolos', () {
      expect(ofRule(validateFixture(), 14), isEmpty);
      expect(ofRule(validateFixture(editStory: (s) => addEnding(s, 'p04c')), 14),
          isEmpty);
    });

    test('BCA-05: 4 akhir ditolak dan semua halaman end disebut', () {
      final issues = validateFixture(editStory: (s) {
        addEnding(s, 'p04c');
        // Akhir keempat lewat p04b, yang tadinya lanjut ke p05b.
        page(s, 'p04b')
          ..remove('next')
          ..['choice'] = {
            'prompt': 'Lalu?',
            'options': [
              {'label': 'Ke seberang', 'next': 'p05b'},
              {'label': 'Pulang', 'next': 'p05c'},
            ],
          };
        (s['pages'] as Map)['p05c'] = {
          'image': 'img/p05b.webp',
          'words': [{'t': 'Pulang.'}],
          'end': true,
        };
      });
      final issue = ofRule(issues, 14).single;
      expect(issue.path, 'pages');
      expect(issue.message, contains('ada 4'));
      expect(issue.message, contains('p05c'));
      expect(issues.where((i) => i.rule != 14), isEmpty,
          reason: 'cerita ini hanya melanggar aturan 14');
    });
  });

  group('BCA-04 aturan 15: minimal 3 hotspot per cerita', () {
    test('BCA-04: fixture dengan 3 hotspot di halaman berbeda lolos', () {
      expect(ofRule(validateFixture(), 15), isEmpty);
    });

    test('BCA-04: 2 hotspot ditolak', () {
      final issues = validateFixture(editStory: (s) => page(s, 'p04a').remove('hotspots'));
      final issue = ofRule(issues, 15).single;
      expect(issue.path, 'pages');
      expect(issue.message, 'minimal 3 hotspot per cerita, ada 2');
      expect(issues.where((i) => i.rule != 15), isEmpty);
    });

    test('BCA-04: cerita tanpa hotspot ditolak', () {
      final issues = validateFixture(editStory: (s) {
        for (final p in (s['pages'] as Map).values) {
          (p as Map).remove('hotspots');
        }
      });
      expect(ofRule(issues, 15).single.message, contains('ada 0'));
    });
  });

  group('M1 index.json', () {
    test('provinsi cerita harus ada dan path = stories/<id>', () {
      final json = fixtureJson('index.json');
      json['stories'][0]['province'] = 'tidak-ada';
      json['stories'][0]['path'] = 'stories/lain';
      final catalog = parseCatalog(jsonEncode(json)).value!;
      expect(validateCatalog(catalog).map((i) => i.path),
          ['stories[0].path', 'stories[0].province']);
    });

    test('level enum terbaca dari kode', () {
      expect(StoryLevel.fromCode('C'), StoryLevel.c);
      expect(StoryLevel.fromCode('c'), isNull);
    });
  });
}
