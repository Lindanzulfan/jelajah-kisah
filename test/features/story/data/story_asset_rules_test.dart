import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/features/story/data/story_asset_rules.dart';

import '../story_fixture.dart';

void main() {
  group('M1 aturan 11: file yang dirujuk ada', () {
    test('semua jenis rujukan file terkumpul', () {
      final json = fixtureJson('cerita-uji/story.json');
      (json['dictionary'] as Map)['sungai']['image'] = 'img/dict/sungai.webp';
      page(json, 'p02')['audio'] = 'audio/p02.m4a';
      for (final w in page(json, 'p02')['words'] as List) {
        final i = (page(json, 'p02')['words'] as List).indexOf(w);
        (w as Map)['s'] = i * 100;
        w['e'] = i * 100 + 90;
      }
      final hotspots = page(json, 'p01')['hotspots'] as List;
      hotspots.add({
        'x': 0.1, 'y': 0.1, 'w': 0.1, 'h': 0.1,
        'rive': 'anim/a.riv', 'stateMachine': 'main', 'trigger': 'tap',
      });
      json['minigames'][0]['params']['items'][0]['image'] = 'img/mg/topi.webp';

      final files = referencedFiles(storyFrom(json), fixtureEntry())
          .map((r) => r.relativePath)
          .toSet();
      expect(files, containsAll([
        'img/cover.webp',
        'img/card.webp',
        'img/dict/sungai.webp',
        'img/p01.webp',
        'img/p05b.webp',
        'audio/p02.m4a',
        'audio/ketuk.m4a',
        'anim/a.riv',
        'img/mg/topi.webp',
      ]));
    });

    test('file yang tidak ada dilaporkan dengan path field', () {
      final story = storyFrom(fixtureJson('cerita-uji/story.json'));
      final issues = missingFiles(
          story, fixtureEntry(), (relative) => relative != 'img/p03.webp');
      expect(issues.single.rule, 11);
      expect(issues.single.toString(),
          'cerita-uji/story.json: pages.p03.image file "img/p03.webp" tidak ada');
    });
  });

  group('M1 aturan 12: folder cerita terdaftar di pubspec.yaml', () {
    const pubspec = '''
name: contoh
dependencies:
  flutter:
    sdk: flutter

flutter:
  uses-material-design: true
  assets:
    - assets/stories/
    - assets/stories/timun-mas/
    - "assets/stories/timun-mas/img/"
  fonts:
    - family: Andika
''';

    test('daftar assets terbaca dari pubspec', () {
      expect(parsePubspecAssets(pubspec), [
        'assets/stories/',
        'assets/stories/timun-mas/',
        'assets/stories/timun-mas/img/',
      ]);
    });

    test('subfolder yang belum terdaftar dilaporkan', () {
      final issues = unregisteredFolders(
        'timun-mas',
        [
          'assets/stories/timun-mas/',
          'assets/stories/timun-mas/img',
          'assets/stories/timun-mas/audio/',
        ],
        parsePubspecAssets(pubspec),
      );
      expect(issues.single.rule, 12);
      expect(issues.single.message,
          'folder "assets/stories/timun-mas/audio/" belum terdaftar');
    });
  });
}
