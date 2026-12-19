import 'dart:async';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:just_audio/just_audio.dart';

import '../../../story/domain/story.dart';
import '../../domain/reader_settings.dart';
import '../../domain/word_index.dart';
import 'narration_service.dart';
import 'narration_speed.dart';

/// Narasi dari file audio halaman (D-004). Kata aktif dihitung dari posisi
/// audio dan `s`/`e` setiap kata. [Ticker] membaca posisi setiap frame,
/// karena `just_audio` hanya mengirim event sesekali; getter `position`
/// menghitung posisi di antara event itu.
class AudioFileNarration implements NarrationService {
  AudioFileNarration({required this.assetPath, AudioPlayer? player})
      : _player = player ?? AudioPlayer();

  /// Mengubah path relatif di story.json menjadi path aset lengkap.
  final String Function(String relativePath) assetPath;

  final AudioPlayer _player;
  final ValueNotifier<int> _active = ValueNotifier(-1);
  Ticker? _ticker;
  List<Word> _words = const [];
  Completer<void>? _done;
  bool _sessionReady = false;

  @override
  ValueListenable<int> get activeWordIndex => _active;

  Future<void> _ensureSession() async {
    if (_sessionReady) return;
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.speech());
    _sessionReady = true;
  }

  void _onTick(Duration _) {
    final index = wordIndexAt(_words, _player.position.inMilliseconds);
    if (_active.value != index) _active.value = index;
  }

  @override
  Future<void> playPage(StoryPage page) async {
    final audio = page.audio;
    if (audio == null) {
      throw NarrationFailure('halaman ${page.id} tidak punya audio');
    }
    await stop();
    final done = _done = Completer<void>();
    try {
      await _ensureSession();
      await _player.setAsset(assetPath(audio));
    } catch (e) {
      _done = null;
      throw NarrationFailure('audio $audio gagal dimuat', e);
    }
    _words = page.words;
    _ticker = Ticker(_onTick)..start();

    late final StreamSubscription<PlayerState> sub;
    sub = _player.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed && !done.isCompleted) {
        done.complete();
      }
    }, onError: (Object e) {
      if (!done.isCompleted) done.completeError(NarrationFailure('audio $audio gagal diputar', e));
    });
    unawaited(_player.play());
    try {
      await done.future;
    } finally {
      await sub.cancel();
      if (identical(_done, done)) {
        _ticker?.dispose();
        _ticker = null;
        _done = null;
        _active.value = -1;
      }
    }
  }

  @override
  Future<void> pause() async {
    _ticker?.muted = true;
    await _player.pause();
  }

  @override
  Future<void> resume() async {
    _ticker?.muted = false;
    unawaited(_player.play());
  }

  @override
  Future<void> stop() async {
    final done = _done;
    _done = null;
    _ticker?.dispose();
    _ticker = null;
    _active.value = -1;
    await _player.stop();
    if (done != null && !done.isCompleted) done.complete();
  }

  @override
  Future<void> setSpeed(NarrationSpeed speed) =>
      _player.setSpeed(audioSpeedFor(speed));

  /// File audio hanya untuk narasi halaman. Kata tunggal dibacakan TTS.
  @override
  Future<void> speak(String text) =>
      throw UnsupportedError('AudioFileNarration tidak membacakan teks bebas');

  @override
  Future<void> dispose() async {
    await stop();
    await _player.dispose();
    _active.dispose();
  }
}
