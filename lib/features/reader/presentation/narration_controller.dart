import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../story/domain/story.dart';
import '../data/narration/narration_providers.dart';
import '../data/narration/narration_service.dart';
import '../domain/page_speech.dart';
import '../domain/reader_settings.dart';
import 'reader_controller.dart';
import 'reader_settings_controller.dart';

enum NarrationStatus { idle, playing, paused }

@immutable
class NarrationState {
  const NarrationState({
    this.status = NarrationStatus.idle,
    this.failedPageId,
    this.ttsUnavailable = false,
  });

  final NarrationStatus status;

  /// Halaman yang narasinya gagal diputar. Halaman ini memakai mode Baca
  /// sendiri tanpa crash (PRD 6.3, kriteria penerimaan).
  final String? failedPageId;

  /// Suara `id-ID` tidak ada di perangkat. Halaman tanpa audio memakai
  /// mode Baca sendiri.
  final bool ttsUnavailable;

  NarrationState copyWith({
    NarrationStatus? status,
    String? Function()? failedPageId,
    bool? ttsUnavailable,
  }) =>
      NarrationState(
        status: status ?? this.status,
        failedPageId: failedPageId == null ? this.failedPageId : failedPageId(),
        ttsUnavailable: ttsUnavailable ?? this.ttsUnavailable,
      );
}

/// Menjalankan narasi sesuai halaman dan pengaturan (BCA-01, BCA-02, BCA-07).
/// Mode Dibacakan memutar narasi saat halaman dibuka. Halaman tidak
/// berpindah otomatis; anak menekan Lanjut.
class NarrationController extends Notifier<NarrationState> {
  NarrationController(this.storyId);

  final String storyId;
  late NarrationService _narration;
  StoryPage? _page;
  int _token = 0;

  @override
  NarrationState build() {
    _narration = ref.watch(narrationProvider(storyId));
    _page = null;
    // Menutup pembaca menghentikan narasi.
    final narration = _narration;
    ref.onDispose(() {
      _token++;
      unawaited(narration.stop());
    });

    ref.listen(readerSettingsProvider, (previous, next) {
      if (previous?.speed != next.speed) unawaited(_narration.setSpeed(next.speed));
      if (previous?.mode != next.mode) {
        next.mode == ReadingMode.readAloud ? _autoPlay() : unawaited(stop());
      }
    });

    ref.listen(ttsAvailableProvider, (previous, next) {
      if (next.value != false || state.ttsUnavailable) return;
      state = state.copyWith(ttsUnavailable: true);
      if (_page?.audio == null) unawaited(stop());
    });

    ref.listen(readerControllerProvider(storyId), (previous, next) {
      final page = next.value?.page;
      if (page == null || page.id == _page?.id) return;
      _page = page;
      state = state.copyWith(failedPageId: () => null);
      _autoPlay();
    });

    unawaited(_narration.setSpeed(ref.read(readerSettingsProvider).speed));
    final firstPage = ref.read(readerControllerProvider(storyId)).value?.page;
    if (firstPage != null) {
      _page = firstPage;
      // Mulai setelah build selesai, karena play() mengubah state.
      Future.microtask(_autoPlay);
    }
    return NarrationState(
        ttsUnavailable: ref.read(ttsAvailableProvider).value == false);
  }

  bool _canNarrate(StoryPage page) =>
      page.audio != null || !state.ttsUnavailable;

  void _autoPlay() {
    final page = _page;
    if (page == null || !ref.mounted) return;
    if (ref.read(readerSettingsProvider).mode != ReadingMode.readAloud) {
      unawaited(stop());
      return;
    }
    unawaited(play());
  }

  /// Memutar narasi halaman sekarang dari awal.
  Future<void> play() async {
    final page = _page;
    if (page == null || !_canNarrate(page)) return;
    final token = ++_token;
    state = state.copyWith(status: NarrationStatus.playing);
    try {
      await _narration.playPage(page);
      // Halaman cabang: pertanyaan dan setiap pilihan ikut dibacakan.
      final choice = page.choice;
      if (choice != null && !state.ttsUnavailable) {
        for (final text in [choice.prompt, ...choice.options.map((o) => o.label)]) {
          if (!ref.mounted || token != _token) return;
          await _narration.speak(text);
        }
      }
    } on NarrationFailure catch (e) {
      debugPrint('Narasi ${page.id} gagal, pindah ke Baca sendiri: $e');
      if (ref.mounted && token == _token) {
        state = state.copyWith(failedPageId: () => page.id);
      }
    } finally {
      if (ref.mounted && token == _token) {
        state = state.copyWith(status: NarrationStatus.idle);
      }
    }
  }

  Future<void> pause() async {
    if (state.status != NarrationStatus.playing) return;
    state = state.copyWith(status: NarrationStatus.paused);
    await _narration.pause();
  }

  Future<void> resume() async {
    if (state.status != NarrationStatus.paused) return;
    state = state.copyWith(status: NarrationStatus.playing);
    await _narration.resume();
  }

  Future<void> stop() async {
    _token++;
    state = state.copyWith(status: NarrationStatus.idle);
    await _narration.stop();
  }

  /// Baca sendiri: mengetuk kata membacakan kata itu saja (BCA-02).
  Future<void> speakWord(Word word) async {
    if (state.ttsUnavailable) return;
    _token++;
    state = state.copyWith(status: NarrationStatus.idle);
    final text = speakableWord(word.text);
    if (text.isEmpty) return;
    try {
      await _narration.speak(text);
    } catch (e) {
      debugPrint('Gagal membacakan kata "$text": $e');
    }
  }
}

final narrationControllerProvider = NotifierProvider.autoDispose
    .family<NarrationController, NarrationState, String>(
        NarrationController.new);
