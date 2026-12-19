import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../story/data/story_providers.dart';
import '../../../story/domain/story.dart';
import '../../domain/reader_settings.dart';
import 'audio_file_narration.dart';
import 'narration_service.dart';
import 'tts_narration.dart';

/// Memilih engine per halaman (D-004): file audio jika halaman punya
/// `audio`, TTS jika tidak. Teks bebas ([speak]) selalu lewat TTS.
class PageNarration implements NarrationService {
  PageNarration({required this.tts, required this.audio}) {
    tts.activeWordIndex.addListener(_forwardTts);
    audio.activeWordIndex.addListener(_forwardAudio);
  }

  final NarrationService tts;
  final NarrationService audio;
  final ValueNotifier<int> _active = ValueNotifier(-1);
  NarrationService? _current;

  void _forwardTts() {
    if (identical(_current, tts)) _active.value = tts.activeWordIndex.value;
  }

  void _forwardAudio() {
    if (identical(_current, audio)) _active.value = audio.activeWordIndex.value;
  }

  @override
  ValueListenable<int> get activeWordIndex => _active;

  @override
  Future<void> playPage(StoryPage page) async {
    await stop();
    final engine = _current = page.audio != null ? audio : tts;
    await engine.playPage(page);
  }

  @override
  Future<void> pause() async => _current?.pause();

  @override
  Future<void> resume() async => _current?.resume();

  @override
  Future<void> stop() async {
    await Future.wait([tts.stop(), audio.stop()]);
    _current = null;
    _active.value = -1;
  }

  @override
  Future<void> setSpeed(NarrationSpeed speed) =>
      Future.wait([tts.setSpeed(speed), audio.setSpeed(speed)]);

  @override
  Future<void> speak(String text) async {
    await stop();
    _current = tts;
    await tts.speak(text);
  }

  /// Hanya membuang engine audio. Engine TTS dipakai bersama seluruh
  /// aplikasi dan dibuang oleh providernya.
  @override
  Future<void> dispose() async {
    tts.activeWordIndex.removeListener(_forwardTts);
    audio.activeWordIndex.removeListener(_forwardAudio);
    await stop();
    await audio.dispose();
    _active.dispose();
  }
}

/// Satu engine TTS untuk seluruh aplikasi.
final ttsNarrationProvider = Provider<TtsNarration>((ref) {
  final tts = TtsNarration();
  ref.onDispose(tts.dispose);
  return tts;
});

/// Suara TTS untuk teks bebas di luar pembaca, misalnya soal kuis (KUI-02).
/// Lewat interface supaya test bisa memakai narasi palsu.
final speechProvider =
    Provider<NarrationService>((ref) => ref.watch(ttsNarrationProvider));

/// Hasil cek suara `id-ID`. Dibaca saat aplikasi dibuka.
final ttsAvailableProvider = FutureProvider<bool>(
  (ref) => ref.watch(ttsNarrationProvider).isIndonesianAvailable(),
  retry: (retryCount, error) => null,
);

/// Narasi untuk satu cerita. Dibuang saat pembaca ditutup.
final narrationProvider =
    Provider.autoDispose.family<NarrationService, String>((ref, storyId) {
  final repo = ref.watch(storyRepositoryProvider);
  final narration = PageNarration(
    tts: ref.watch(ttsNarrationProvider),
    audio: AudioFileNarration(
      assetPath: (relative) => repo.assetPath(storyId, relative),
    ),
  );
  ref.onDispose(narration.dispose);
  return narration;
});
