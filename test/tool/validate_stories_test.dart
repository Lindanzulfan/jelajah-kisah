import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/validate_stories.dart';

void main() {
  group('M1 tool/validate_stories.dart', () {
    test('fixture cerita uji: error hanya untuk file suara hotspot yang belum ada', () {
      final report = validateStoriesAt(
        indexPath: 'test/fixtures/stories/index.json',
        pubspecPath: null,
        draft: false,
      );
      expect(report.storyCount, 1);
      expect(report.errors.map((i) => i.toString()), unorderedEquals([
        for (final p in ['p01', 'p03', 'p04a'])
          'cerita-uji/story.json: pages.$p.hotspots[0].sound file "audio/ketuk.m4a" tidak ada',
      ]));
    });

    test('mode draf mengubah file yang belum ada menjadi peringatan', () {
      final report = validateStoriesAt(
        indexPath: 'test/fixtures/stories/index.json',
        pubspecPath: null,
        draft: true,
      );
      expect(report.errors, isEmpty);
      expect(report.warnings, hasLength(3));
      expect(report.warnings.every((i) => i.rule == 11), isTrue);
    });

    test('aturan 12: folder fixture tidak terdaftar di pubspec.yaml', () {
      final report = validateStoriesAt(
        indexPath: 'test/fixtures/stories/index.json',
        pubspecPath: 'pubspec.yaml',
        draft: true,
      );
      expect(report.errors.where((i) => i.rule == 12).map((i) => i.message),
          unorderedEquals([
        'folder "test/fixtures/stories/cerita-uji/" belum terdaftar',
        'folder "test/fixtures/stories/cerita-uji/img/" belum terdaftar',
      ]));
    });

    test('index.json yang tidak ada dilaporkan', () {
      final report = validateStoriesAt(
        indexPath: '${Directory.systemTemp.path}/tidak-ada/index.json',
        pubspecPath: null,
      );
      expect(report.errors.single.file, 'index.json');
    });

    test('katalog aplikasi saat ini valid (mode draf: aset gambar dan suara boleh belum ada)', () {
      // Ilustrasi, suara, dan Rive untuk 3 cerita asli belum dibuat
      // (docs/konten/README.md). Semua aturan data tetap diperiksa.
      final report =
          validateStoriesAt(indexPath: 'assets/stories/index.json', draft: true);
      expect(report.errors, isEmpty);
    });
  });
}
