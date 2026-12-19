import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../../../story/domain/story.dart';
import '../../domain/page_speech.dart';
import '../../domain/reader_settings.dart';
import 'narration_service.dart';
import 'narration_speed.dart';

/// Narasi TTS bahasa Indonesia untuk halaman tanpa audio (D-004).
///
/// Halaman dibacakan per kalimat, karena beberapa engine Android berhenti
/// mengirim progres setelah tanda titik. Jeda menghentikan kalimat yang
/// sedang dibaca, dan Lanjutkan mengulang kalimat itu dari awal.
class TtsNarration implements NarrationService {
  TtsNarration({FlutterTts? tts}) : _tts = tts ?? FlutterTts();

  static const language = 'id-ID';

  final FlutterTts _tts;
  final ValueNotifier<int> _active = ValueNotifier(-1);
  Future<void>? _ready;

  /// Naik setiap kali narasi baru dimulai atau dihentikan, supaya loop
  /// halaman yang lama berhenti.
  int _generation = 0;
  SpeechSentence? _current;
  Completer<void>? _resumed;

  @override
  ValueListenable<int> get activeWordIndex => _active;

  Future<void> _init() => _ready ??= () async {
        await _tts.setLanguage(language);
        await _tts.awaitSpeakCompletion(true);
        _tts.setProgressHandler((text, start, end, word) {
          final sentence = _current;
          if (sentence != null && sentence.text == text) {
            _active.value = sentence.pageWordIndexAt(start);
          }
        });
        _tts.setErrorHandler((message) => debugPrint('TTS error: $message'));
      }();

  /// Cek suara `id-ID` saat aplikasi dibuka. False jika tidak ada.
  Future<bool> isIndonesianAvailable() async {
    try {
      final available = await _tts.isLanguageAvailable(language);
      return available == true || available == 1;
    } catch (e) {
      debugPrint('Cek bahasa TTS gagal: $e');
      return false;
    }
  }

  @override
  Future<void> playPage(StoryPage page) async {
    await stop();
    final generation = ++_generation;
    try {
      await _init();
      for (final sentence in splitSentences(page.words)) {
        while (true) {
          if (generation != _generation) return;
          _current = sentence;
          _active.value = sentence.firstWord;
          await _tts.speak(sentence.text);
          final resumed = _resumed;
          if (resumed == null) break; // kalimat selesai
          await resumed.future; // dijeda: tunggu, lalu ulang kalimat ini
        }
      }
    } catch (e) {
      throw NarrationFailure('TTS gagal membacakan ${page.id}', e);
    } finally {
      if (generation == _generation) {
        _current = null;
        _active.value = -1;
      }
    }
  }

  @override
  Future<void> pause() async {
    if (_current == null || _resumed != null) return;
    _resumed = Completer<void>();
    await _tts.stop();
  }

  @override
  Future<void> resume() async {
    final resumed = _resumed;
    _resumed = null;
    resumed?.complete();
  }

  @override
  Future<void> stop() async {
    _generation++;
    _current = null;
    _active.value = -1;
    final resumed = _resumed;
    _resumed = null;
    resumed?.complete();
    await _tts.stop();
  }

  @override
  Future<void> setSpeed(NarrationSpeed speed) async {
    await _tts.setSpeechRate(ttsRateFor(speed));
  }

  @override
  Future<void> speak(String text) async {
    await stop();
    await _init();
    await _tts.speak(text);
  }

  @override
  Future<void> dispose() async {
    await stop();
    _active.dispose();
  }
}
