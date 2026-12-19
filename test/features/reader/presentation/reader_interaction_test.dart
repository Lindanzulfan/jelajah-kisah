import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/core/strings/app_strings.dart';
import 'package:jelajah_kisah/features/reader/domain/reader_settings.dart';
import 'package:jelajah_kisah/features/reader/presentation/dictionary_sheet.dart';
import 'package:jelajah_kisah/features/reader/presentation/hotspot_layer.dart';
import 'package:jelajah_kisah/features/reader/presentation/reader_settings_controller.dart';
import 'package:jelajah_kisah/features/reader/presentation/story_illustration.dart';
import 'package:jelajah_kisah/features/story/domain/story.dart';
import 'package:material_ui/material_ui.dart';

import '../../story/story_fixture.dart';
import 'reader_harness.dart';

/// Indeks kata "sungai." (kata kamus) di halaman p01 cerita uji.
const sungai = 5;

String storyWith(void Function(Map<String, dynamic> story) edit) {
  final story = fixtureJson('cerita-uji/story.json');
  edit(story);
  return jsonEncode(story);
}

void main() {
  group('BCA-03: kamus sentuh', () {
    testWidgets('BCA-03: kata kamus diberi garis bawah putus-putus', (tester) async {
      final h = ReaderHarness();
      await h.open(tester);
      final style = h.wordStyle(tester, sungai)!;
      expect(style.decoration, TextDecoration.underline);
      expect(style.decorationStyle, TextDecorationStyle.dashed);
      expect(h.wordStyle(tester, 0), isNull, reason: 'kata biasa tanpa garis');
    });

    testWidgets('BCA-03: mengetuk kata kamus menjeda narasi, membuka arti, lalu narasi lanjut',
        (tester) async {
      final h = ReaderHarness();
      await h.open(tester);
      await h.tapWord(tester, sungai);

      expect(h.narration.calls, contains('pause'));
      expect(find.byType(DictionarySheet), findsOneWidget);
      expect(find.byKey(const ValueKey('dictionary-word')), findsOneWidget);
      expect(find.text('sungai'), findsOneWidget, reason: 'tanpa tanda titik');
      expect(find.text('Aliran air yang panjang dan besar.'), findsOneWidget);

      Navigator.of(tester.element(find.byType(DictionarySheet))).pop();
      await tester.pumpAndSettle();
      expect(find.byType(DictionarySheet), findsNothing);
      expect(h.narration.calls.last, 'resume');
    });

    testWidgets('BCA-03: tombol Dengar membacakan kata lewat TTS jika tidak ada audio',
        (tester) async {
      final h = ReaderHarness();
      await h.open(tester);
      await h.tapWord(tester, sungai);
      await h.tapKey(tester, 'dictionary-listen');
      expect(h.narration.spoken, ['sungai']);
      expect(tester.getSize(find.byKey(const ValueKey('dictionary-listen'))).height,
          greaterThanOrEqualTo(64));
    });

    testWidgets('BCA-03: entri dengan audio dan gambar memutar file audio dan menampilkan gambar',
        (tester) async {
      final h = ReaderHarness(overrides: {
        'assets/stories/cerita-uji/story.json': storyWith((s) {
          (s['dictionary'] as Map)['sungai'] = {
            'meaning': 'Aliran air yang panjang dan besar.',
            'image': 'img/dict/sungai.webp',
            'audio': 'audio/dict/sungai.m4a',
          };
        }),
      });
      await h.open(tester);
      await h.tapWord(tester, sungai);
      expect(find.byKey(const ValueKey('dictionary-image')), findsOneWidget);
      await h.tapKey(tester, 'dictionary-listen');
      expect(h.sound.played, ['assets/stories/cerita-uji/audio/dict/sungai.m4a']);
      expect(h.narration.spoken, isEmpty);
      expect(tester.takeException(), isNull, reason: 'gambar kamus yang belum ada tidak crash');
    });

    testWidgets('BCA-03: kata kamus tetap bisa diketuk di mode Baca sendiri, kata biasa dibacakan',
        (tester) async {
      final h = ReaderHarness();
      await h.open(tester);
      h.container.read(readerSettingsProvider.notifier).setMode(ReadingMode.selfRead);
      await tester.pumpAndSettle();

      await h.tapWord(tester, 2); // "berjalan"
      expect(h.narration.spoken, ['berjalan']);
      expect(find.byType(DictionarySheet), findsNothing);

      await h.tapWord(tester, sungai);
      expect(find.byType(DictionarySheet), findsOneWidget);
    });

    testWidgets('BCA-03: di mode Dibacakan, mengetuk kata biasa tidak melakukan apa-apa',
        (tester) async {
      final h = ReaderHarness();
      await h.open(tester);
      await h.tapWord(tester, 2);
      expect(h.narration.spoken, isEmpty);
      expect(find.byType(DictionarySheet), findsNothing);
    });
  });

  group('BCA-04: hotspot ilustrasi', () {
    testWidgets('BCA-04: mengetuk hotspot memutar suaranya', (tester) async {
      final h = ReaderHarness();
      await h.open(tester);
      expect(find.bySemanticsLabel(AppStrings.hotspotLabel), findsOneWidget);
      await h.tapKey(tester, 'hotspot-0');
      expect(h.sound.played, ['assets/stories/cerita-uji/audio/ketuk.m4a']);
      expect(h.narration.calls, isNot(contains('stop')),
          reason: 'suara hotspot tidak menghentikan narasi');
    });

    testWidgets('BCA-04: hotspot menempel di area gambar, di HP dan tablet lanskap',
        (tester) async {
      for (final size in const [Size(360, 640), Size(1280, 800)]) {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        final h = ReaderHarness();
        await h.open(tester);
        final image = tester.getRect(find.byType(AspectRatio).first);
        final hotspot = tester.getRect(find.byKey(const ValueKey('hotspot-0')));
        expect(image.width / image.height, closeTo(kFallbackIllustrationAspect, 0.01));
        // Fixture: x 0.5, y 0.4, w 0.2, h 0.2.
        expect(hotspot.left, closeTo(image.left + 0.5 * image.width, 0.5), reason: '$size');
        expect(hotspot.top, closeTo(image.top + 0.4 * image.height, 0.5), reason: '$size');
        expect(hotspot.width, closeTo(0.2 * image.width, 0.5), reason: '$size');
      }
      tester.view.reset();
    });

    testWidgets('BCA-04: animasi Rive dipicu saat disentuh, paling banyak 2 per halaman',
        (tester) async {
      final h = ReaderHarness(overrides: {
        'assets/stories/cerita-uji/story.json': storyWith((s) {
          page(s, 'p01')['hotspots'] = [
            for (var i = 0; i < 3; i++)
              {
                'x': 0.1 + i * 0.3, 'y': 0.1, 'w': 0.2, 'h': 0.2,
                'rive': 'anim/a$i.riv', 'stateMachine': 'main', 'trigger': 'tap',
                if (i == 1) 'sound': 'audio/ketuk.m4a',
              },
          ];
        }),
      });
      await h.open(tester);
      expect(h.animations.built.toSet(), {
        'assets/stories/cerita-uji/anim/a0.riv',
        'assets/stories/cerita-uji/anim/a1.riv',
      });

      await h.tapKey(tester, 'hotspot-1');
      expect(h.animations.fired, ['assets/stories/cerita-uji/anim/a1.riv#main/tap']);
      expect(h.sound.played, ['assets/stories/cerita-uji/audio/ketuk.m4a'],
          reason: 'hotspot boleh punya animasi dan suara');

      await h.tapKey(tester, 'hotspot-2');
      expect(h.animations.fired, hasLength(1), reason: 'animasi ketiga tidak dijalankan');
      expect(find.byKey(const ValueKey('hotspot-2')), findsOneWidget,
          reason: 'hotspot ketiga tetap bisa disentuh');
    });

    testWidgets('BCA-04: pindah halaman membuang hotspot halaman sebelumnya', (tester) async {
      final h = ReaderHarness();
      await h.open(tester);
      await h.tapKey(tester, 'reader-next');
      expect(find.byType(HotspotLayer), findsNothing, reason: 'p02 tanpa hotspot');
      expect(find.byType(StoryIllustration), findsOneWidget);
    });
  });

  group('BCA-04: hotspotTouchRect', () {
    const size = Size(400, 300);

    test('BCA-04: pecahan 0–1 diubah ke piksel ilustrasi', () {
      const h = Hotspot(x: 0.5, y: 0.5, w: 0.25, h: 0.5, sound: 'a.m4a');
      expect(hotspotTouchRect(h, size), const Rect.fromLTWH(200, 150, 100, 150));
    });

    test('BCA-04: hotspot kecil diperbesar sampai 48 dp di sekitar pusatnya', () {
      const h = Hotspot(x: 0.5, y: 0.5, w: 0.01, h: 0.01, sound: 'a.m4a');
      final rect = hotspotTouchRect(h, size);
      expect(rect.size, const Size(kMinTouchTarget, kMinTouchTarget));
      expect(rect.center.dx, closeTo(202, 0.01));
      expect(rect.center.dy, closeTo(151.5, 0.01));
    });

    test('BCA-04: hotspot kecil di tepi tidak keluar dari ilustrasi', () {
      const h = Hotspot(x: 0.99, y: 0.0, w: 0.01, h: 0.01, sound: 'a.m4a');
      final rect = hotspotTouchRect(h, size);
      expect(rect.right, lessThanOrEqualTo(size.width));
      expect(rect.top, 0);
      expect(rect.width, kMinTouchTarget);
    });
  });
}
