import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:jelajah_kisah/features/reader/data/narration/narration_service.dart';
import 'package:jelajah_kisah/features/reader/data/narration/tts_narration.dart';
import 'package:jelajah_kisah/features/reader/domain/reader_settings.dart';
import 'package:jelajah_kisah/features/story/domain/story.dart';

/// FlutterTts palsu: setiap speak() menunggu sampai test memanggil done().
class _FakeTts extends Fake implements FlutterTts {
  final spoken = <String>[];
  String? language;
  double? rate;
  ProgressHandler? progress;
  Completer<void>? _speaking;
  bool failNext = false;
  Object languageAvailable = true;

  void done() => _speaking?.complete();
  void report(int start) => progress?.call(spoken.last, start, start + 1, '');

  @override
  Future<dynamic> setLanguage(String language) async => this.language = language;
  @override
  Future<dynamic> awaitSpeakCompletion(bool awaitCompletion) async => 1;
  @override
  void setProgressHandler(ProgressHandler callback) => progress = callback;
  @override
  void setErrorHandler(ErrorHandler handler) {}
  @override
  Future<dynamic> isLanguageAvailable(String language) async => languageAvailable;
  @override
  Future<dynamic> setSpeechRate(double rate) async => this.rate = rate;

  @override
  Future<dynamic> speak(String text, {bool focus = false}) async {
    if (failNext) throw Exception('engine mati');
    spoken.add(text);
    final c = _speaking = Completer<void>();
    await c.future;
    return 1;
  }

  @override
  Future<dynamic> stop() async {
    final c = _speaking;
    _speaking = null;
    if (c != null && !c.isCompleted) c.complete();
    return 1;
  }
}

void main() {
  late _FakeTts tts;
  late TtsNarration narration;
  const page = StoryPage(id: 'p01', image: 'img/p01.webp', words: [
    Word(text: 'Ia'), Word(text: 'pergi.'),
    Word(text: 'Lalu'), Word(text: 'ia'), Word(text: 'pulang.'),
  ]);

  setUp(() {
    tts = _FakeTts();
    narration = TtsNarration(tts: tts);
  });

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('BCA-01: TTS bahasa id-ID membacakan per kalimat dan menyorot kata dari progres', () async {
    final done = narration.playPage(page);
    await settle();
    expect(tts.language, 'id-ID');
    expect(tts.spoken, ['Ia pergi.']);
    expect(narration.activeWordIndex.value, 0);

    tts.report(3); // "pergi."
    expect(narration.activeWordIndex.value, 1);

    tts.done();
    await settle();
    expect(tts.spoken.last, 'Lalu ia pulang.');
    expect(narration.activeWordIndex.value, 2);
    tts.report(8); // "pulang." di kalimat kedua = kata ke-4 halaman
    expect(narration.activeWordIndex.value, 4);

    tts.done();
    await done;
    expect(narration.activeWordIndex.value, -1);
  });

  test('BCA-01: jeda lalu lanjutkan mengulang kalimat yang sedang dibaca', () async {
    final done = narration.playPage(page);
    await settle();
    await narration.pause();
    await settle();
    expect(tts.spoken, ['Ia pergi.']);
    await narration.resume();
    await settle();
    expect(tts.spoken, ['Ia pergi.', 'Ia pergi.']);
    tts.done();
    await settle();
    tts.done();
    await done;
    expect(tts.spoken.last, 'Lalu ia pulang.');
  });

  test('BCA-01: stop menghentikan halaman, kalimat berikutnya tidak dibacakan', () async {
    final done = narration.playPage(page);
    await settle();
    await narration.stop();
    await done;
    expect(tts.spoken, ['Ia pergi.']);
    expect(narration.activeWordIndex.value, -1);
  });

  test('BCA-07: kecepatan dikirim ke engine lewat narration_speed', () async {
    await narration.setSpeed(NarrationSpeed.slow);
    expect(tts.rate, 0.375);
  });

  test('M3: TTS yang gagal melempar NarrationFailure, bukan crash', () async {
    tts.failNext = true;
    await expectLater(narration.playPage(page), throwsA(isA<NarrationFailure>()));
  });

  test('M3: cek ketersediaan suara id-ID', () async {
    expect(await narration.isIndonesianAvailable(), isTrue);
    tts.languageAvailable = false;
    expect(await narration.isIndonesianAvailable(), isFalse);
  });
}
