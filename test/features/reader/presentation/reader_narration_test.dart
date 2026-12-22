import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/core/strings/app_strings.dart';
import 'package:jelajah_kisah/features/reader/domain/reader_settings.dart';
import 'package:jelajah_kisah/features/reader/presentation/reader_settings_controller.dart';
import 'package:material_ui/material_ui.dart';

import '../../story/story_fixture.dart';
import 'reader_harness.dart';
import '../../minigame/sequence/solve_sequence.dart';

void main() {
  testWidgets('BCA-01: HighlightedText menyorot kata yang sedang dibacakan',
      (tester) async {
    final h = ReaderHarness();
    await h.open(tester);
    expect(h.wordStyle(tester, 2), isNull);

    h.narration.highlight(2);
    await tester.pump();
    final active = h.wordStyle(tester, 2)!;
    expect(active.backgroundColor, isNotNull);
    expect(active.decoration, TextDecoration.underline,
        reason: 'sorotan tidak hanya lewat warna');
    expect(h.wordStyle(tester, 1), isNull);

    h.narration.highlight(-1);
    await tester.pump();
    expect(h.wordStyle(tester, 2), isNull);
  });

  testWidgets('BCA-02: mode Dibacakan memutar narasi saat halaman dibuka, tanpa pindah halaman otomatis',
      (tester) async {
    final h = ReaderHarness();
    await h.open(tester);
    expect(h.narration.playedPages, ['p01']);

    h.narration.finishPage();
    await tester.pumpAndSettle();
    expect(h.pageText(tester), startsWith('Tokoh Uji'), reason: 'anak menekan Lanjut sendiri');

    await h.tapKey(tester, 'reader-next');
    expect(h.narration.playedPages, ['p01', 'p02']);
    await h.tapKey(tester, 'reader-back');
    expect(h.narration.playedPages, ['p01', 'p02', 'p01']);
  });

  testWidgets('BCA-05: di mode Dibacakan, pertanyaan dan pilihan cabang ikut dibacakan',
      (tester) async {
    final h = ReaderHarness();
    await h.open(tester);
    await h.tapKey(tester, 'reader-next');
    await h.tapKey(tester, 'reader-next');
    await solveSequence(tester);
    // Ucapan mini-game (perintah, nama kartu) bukan bagian test ini.
    h.narration.spoken.clear();
    expect(h.narration.playedPages.last, 'p03');
    expect(h.narration.spoken, isEmpty, reason: 'menunggu narasi halaman selesai');

    h.narration.finishPage();
    await tester.pumpAndSettle();
    expect(h.narration.spoken, [
      'Jalan mana yang dipilih Tokoh Uji?',
      'Jalan ke jembatan',
      'Jalan ke perahu',
    ]);
  });

  testWidgets('BCA-02: tombol jeda, lanjutkan, dan ulangi narasi', (tester) async {
    final h = ReaderHarness();
    await h.open(tester);
    expect(find.byTooltip(AppStrings.narrationPause), findsOneWidget);

    await h.tapKey(tester, 'narration-toggle');
    expect(h.narration.calls.last, 'pause');
    expect(find.byTooltip(AppStrings.narrationPlay), findsOneWidget);

    await h.tapKey(tester, 'narration-toggle');
    expect(h.narration.calls.last, 'resume');

    h.narration.finishPage();
    await tester.pumpAndSettle();
    expect(find.byTooltip(AppStrings.narrationReplay), findsOneWidget);
    await h.tapKey(tester, 'narration-toggle');
    expect(h.narration.playedPages, ['p01', 'p01']);
  });

  testWidgets('BCA-02: mode Baca sendiri mematikan narasi, kata yang diketuk dibacakan',
      (tester) async {
    final h = ReaderHarness();
    await h.open(tester);
    await h.tapKey(tester, 'reader-settings');
    await h.tapKey(tester, 'setting-selfRead');
    expect(h.narration.calls.last, 'stop');
    await tester.tapAt(const Offset(10, 10)); // tutup lembar pengaturan
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('narration-toggle')), findsNothing);
    await h.tapKey(tester, 'reader-next');
    expect(h.narration.playedPages, ['p01'], reason: 'halaman baru tidak dibacakan');

    // Ketuk kata pertama ("Ia").
    final topLeft = tester.getTopLeft(find.byKey(const ValueKey('page-text')));
    await tester.tapAt(topLeft + const Offset(8, 12));
    await tester.pumpAndSettle();
    expect(h.narration.spoken, ['Ia']);

    // Kembali ke Dibacakan memutar halaman sekarang.
    h.container.read(readerSettingsProvider.notifier).setMode(ReadingMode.readAloud);
    await tester.pumpAndSettle();
    expect(h.narration.playedPages, ['p01', 'p02']);
  });

  testWidgets('BCA-07: ukuran huruf 3 tingkat dan kecepatan narasi dari pengaturan',
      (tester) async {
    // Ukuran HP. Di tablet huruf dibesarkan lagi (reader_layout_test.dart).
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final h = ReaderHarness();
    await h.open(tester);
    expect(h.text(tester).style.fontSize, 24, reason: 'jenjang B');
    expect(h.narration.speed, NarrationSpeed.normal);

    await h.tapKey(tester, 'reader-settings');
    await h.tapKey(tester, 'setting-large');
    expect(h.text(tester).style.fontSize, closeTo(28.8, 0.01));
    await h.tapKey(tester, 'setting-larger');
    expect(h.text(tester).style.fontSize, closeTo(33.6, 0.01));

    await h.tapKey(tester, 'setting-slow');
    expect(h.narration.speed, NarrationSpeed.slow);
    await h.tapKey(tester, 'setting-fast');
    expect(h.narration.speed, NarrationSpeed.fast);
    expect(tester.takeException(), isNull);
  });

  testWidgets('BCA-01: audio yang gagal membuat halaman pindah ke Baca sendiri tanpa crash',
      (tester) async {
    final story = fixtureJson('cerita-uji/story.json');
    page(story, 'p01')['audio'] = 'audio/p01.m4a';
    final words = page(story, 'p01')['words'] as List;
    for (var i = 0; i < words.length; i++) {
      (words[i] as Map)['s'] = i * 300;
      words[i]['e'] = i * 300 + 250;
    }
    final h = ReaderHarness(
      failPages: {'p01'},
      overrides: {'assets/stories/cerita-uji/story.json': jsonEncode(story)},
    );
    await h.open(tester);
    expect(find.text(AppStrings.narrationFailed), findsOneWidget);
    expect(h.text(tester).onWordTap, isNotNull, reason: 'kata bisa diketuk');
    expect(tester.takeException(), isNull);

    await h.tapKey(tester, 'reader-next');
    expect(find.text(AppStrings.narrationFailed), findsNothing);
    expect(h.narration.playedPages, ['p02']);
  });

  testWidgets('M3: tanpa suara id-ID, halaman TTS memakai Baca sendiri dengan pesan',
      (tester) async {
    final h = ReaderHarness(ttsAvailable: false);
    await h.open(tester);
    expect(find.text(AppStrings.ttsUnavailable), findsOneWidget);
    expect(h.narration.playedPages, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('M3: menutup pembaca menghentikan narasi', (tester) async {
    final h = ReaderHarness();
    await h.open(tester);
    expect(h.narration.isPlaying, isTrue);
    await tester.tap(find.byTooltip(AppStrings.readerClose));
    await tester.pumpAndSettle();
    expect(h.narration.isPlaying, isFalse);
  });
}
