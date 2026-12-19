import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:jelajah_kisah/features/reader/data/narration/narration_service.dart';
import 'package:jelajah_kisah/features/reader/domain/reader_settings.dart';
import 'package:jelajah_kisah/features/story/domain/story.dart';

/// Narasi palsu untuk test. Tidak memutar suara. Test mengatur kata aktif
/// lewat [highlight] dan menyelesaikan halaman lewat [finishPage].
class FakeNarrationService implements NarrationService {
  FakeNarrationService({this.failPages = const {}});

  /// Halaman yang narasinya dibuat gagal.
  final Set<String> failPages;

  final ValueNotifier<int> _active = ValueNotifier(-1);
  final List<String> calls = [];
  final List<String> spoken = [];
  final List<String> playedPages = [];
  NarrationSpeed? speed;
  Completer<void>? _page;

  @override
  ValueListenable<int> get activeWordIndex => _active;

  void highlight(int index) => _active.value = index;

  void finishPage() {
    _active.value = -1;
    final page = _page;
    _page = null;
    if (page != null && !page.isCompleted) page.complete();
  }

  bool get isPlaying => _page != null;

  @override
  Future<void> playPage(StoryPage page) {
    calls.add('playPage:${page.id}');
    if (failPages.contains(page.id)) {
      return Future.error(NarrationFailure('gagal (test) ${page.id}'));
    }
    playedPages.add(page.id);
    finishPage();
    final completer = _page = Completer<void>();
    return completer.future;
  }

  @override
  Future<void> pause() async => calls.add('pause');

  @override
  Future<void> resume() async => calls.add('resume');

  @override
  Future<void> stop() async {
    calls.add('stop');
    finishPage();
  }

  @override
  Future<void> setSpeed(NarrationSpeed speed) async {
    calls.add('setSpeed:${speed.name}');
    this.speed = speed;
  }

  @override
  Future<void> speak(String text) async {
    calls.add('speak:$text');
    spoken.add(text);
  }

  @override
  Future<void> dispose() async {
    finishPage();
  }
}
