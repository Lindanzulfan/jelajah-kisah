import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/features/reader/domain/reader_navigation.dart';

import '../../story/story_fixture.dart';

void main() {
  final story = storyFrom(fixtureJson('cerita-uji/story.json'));

  group('BCA-05: navigasi cerita bercabang', () {
    test('BCA-05: lanjut lewat next sampai halaman choice', () {
      var path = startPath(story);
      expect(path, ['p01']);
      path = goNext(story, path)!;
      path = goNext(story, path)!;
      expect(path, ['p01', 'p02', 'p03']);
      expect(goNext(story, path), isNull, reason: 'p03 halaman choice');
    });

    test('BCA-05: dua cabang berbeda sampai ke halaman end', () {
      final atChoice = ['p01', 'p02', 'p03'];
      final branchA = choose(story, atChoice, 0)!;
      expect(branchA.last, 'p04a');
      expect(story.pages[branchA.last]!.isEnd, isTrue);
      expect(goNext(story, branchA), isNull, reason: 'halaman end');

      var branchB = choose(story, atChoice, 1)!;
      branchB = goNext(story, branchB)!;
      expect(branchB, ['p01', 'p02', 'p03', 'p04b', 'p05b']);
      expect(story.pages[branchB.last]!.isEnd, isTrue);
    });

    test('BCA-05: pilihan di luar jangkauan atau di halaman bukan choice ditolak', () {
      expect(choose(story, ['p01', 'p02', 'p03'], 2), isNull);
      expect(choose(story, ['p01', 'p02', 'p03'], -1), isNull);
      expect(choose(story, ['p01'], 0), isNull);
    });

    test('BCA-05: Kembali mengikuti riwayat, termasuk setelah memilih cabang', () {
      final path = ['p01', 'p02', 'p03', 'p04b', 'p05b'];
      expect(goBack(path), ['p01', 'p02', 'p03', 'p04b']);
      expect(goBack(goBack(path)!), ['p01', 'p02', 'p03']);
      expect(goBack(['p01']), isNull);
    });
  });

  group('BCA-08: memulihkan posisi tersimpan', () {
    test('BCA-08: jalur tersimpan yang valid dipulihkan apa adanya', () {
      expect(restorePath(story, ['p01', 'p02', 'p03', 'p04b']),
          ['p01', 'p02', 'p03', 'p04b']);
    });

    test('BCA-08: jalur yang tidak cocok lagi dengan cerita mulai dari awal', () {
      expect(restorePath(story, const []), ['p01']);
      expect(restorePath(story, ['p02']), ['p01']);
      expect(restorePath(story, ['p01', 'p03']), ['p01']);
      expect(restorePath(story, ['p01', 'p02', 'p99']), ['p01']);
    });
  });
}
