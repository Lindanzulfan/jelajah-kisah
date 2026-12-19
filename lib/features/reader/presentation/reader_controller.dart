import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../profile/data/active_profile_provider.dart';
import '../../story/data/story_providers.dart';
import '../../story/domain/story.dart';
import '../data/drift_progress_repository.dart';
import '../domain/reader_navigation.dart' as nav;

@immutable
class ReaderState {
  const ReaderState({required this.story, required this.path});

  final Story story;

  /// Halaman yang dilewati. Halaman sekarang = elemen terakhir.
  final List<String> path;

  StoryPage get page => story.pages[path.last]!;
  bool get canGoBack => path.length > 1;

  /// Halaman yang mungkin dibuka berikutnya, untuk precache gambar.
  List<StoryPage> get upcomingPages => [
        if (page.next != null) story.pages[page.next]!,
        ...?page.choice?.options.map((o) => story.pages[o.next]!),
      ];

  ReaderState withPath(List<String> path) =>
      ReaderState(story: story, path: path);
}

/// Logika pembaca: memuat cerita, memulihkan posisi (BCA-08), pindah halaman
/// lewat next, cabang (BCA-05), dan Kembali.
class ReaderController extends AsyncNotifier<ReaderState> {
  ReaderController(this.storyId);

  final String storyId;

  @override
  Future<ReaderState> build() async {
    final story = await ref.watch(storyRepositoryProvider).loadStory(storyId);
    final profileId = ref.read(activeProfileIdProvider);
    var path = nav.startPath(story);
    if (profileId != null) {
      final saved =
          await ref.read(progressRepositoryProvider).get(profileId, storyId);
      if (saved != null) path = nav.restorePath(story, saved.path);
    }
    return ReaderState(story: story, path: path);
  }

  Future<void> next() => _move((s) => nav.goNext(s.story, s.path));

  Future<void> choose(int optionIndex) =>
      _move((s) => nav.choose(s.story, s.path, optionIndex));

  Future<void> back() => _move((s) => nav.goBack(s.path));

  Future<void> _move(List<String>? Function(ReaderState s) step) async {
    final current = state.value;
    if (current == null) return;
    final path = step(current);
    if (path == null) return;
    state = AsyncData(current.withPath(path));
    await _save(path);
  }

  Future<void> _save(List<String> path) async {
    final profileId = ref.read(activeProfileIdProvider);
    if (profileId == null) return;
    try {
      await ref
          .read(progressRepositoryProvider)
          .savePage(profileId, storyId, path.last, path);
    } catch (e, st) {
      // Gagal menyimpan tidak boleh menghentikan anak membaca.
      debugPrint('Gagal menyimpan posisi $storyId: $e\n$st');
    }
  }
}

final readerControllerProvider = AsyncNotifierProvider.autoDispose
    .family<ReaderController, ReaderState, String>(
  ReaderController.new,
  // Cerita yang rusak tidak akan sembuh dengan dicoba ulang.
  retry: (retryCount, error) => null,
);
