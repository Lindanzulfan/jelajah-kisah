import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import '../../../core/widgets/error_view.dart';
import '../../story/data/story_providers.dart';
import '../../story/domain/story.dart';
import '../data/narration/narration_providers.dart';
import '../data/sound_player_provider.dart';
import 'dictionary_sheet.dart';
import 'narration_controller.dart';
import 'reader_controller.dart';
import 'reader_page_view.dart';
import 'reader_settings_controller.dart';
import 'reader_settings_sheet.dart';

/// Layar pembaca di `/story/:storyId/read` (Flow 3).
class ReaderScreen extends ConsumerWidget {
  const ReaderScreen({super.key, required this.storyId});

  final String storyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reader = ref.watch(readerControllerProvider(storyId));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          iconSize: 32,
          tooltip: AppStrings.readerClose,
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.go('/map'),
        ),
        title: Text(reader.value?.story.title ?? ''),
        actions: [
          if (reader.hasValue)
            IconButton(
              key: const ValueKey('reader-settings'),
              iconSize: 32,
              tooltip: AppStrings.settingsOpen,
              icon: const Icon(Icons.tune_rounded),
              onPressed: () => ReaderSettingsSheet.show(context),
            ),
        ],
      ),
      body: SafeArea(
        child: switch (reader) {
          AsyncData(:final value) => _Loaded(storyId: storyId, state: value),
          AsyncError(:final error, :final stackTrace) =>
            _error(context, error, stackTrace),
          _ => Center(
              child: Semantics(
                label: AppStrings.readerLoading,
                child: const CircularProgressIndicator(),
              ),
            ),
        },
      ),
    );
  }

  Widget _error(BuildContext context, Object error, StackTrace stackTrace) {
    debugPrint('Cerita $storyId gagal dimuat: $error\n$stackTrace');
    return ErrorView(
      message: AppStrings.errorStoryLoad,
      actionLabel: AppStrings.backToMap,
      onAction: () => context.go('/map'),
    );
  }
}

/// Menghubungkan provider dengan [ReaderPageView].
class _Loaded extends ConsumerWidget {
  const _Loaded({required this.storyId, required this.state});

  final String storyId;
  final ReaderState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final narrationState = ref.watch(narrationControllerProvider(storyId));
    final narration = ref.read(narrationControllerProvider(storyId).notifier);
    final settings = ref.watch(readerSettingsProvider);
    final repo = ref.read(storyRepositoryProvider);
    return ReaderPageView(
      state: state,
      settings: settings,
      narrationState: narrationState,
      activeWordIndex: ref.watch(narrationProvider(storyId)).activeWordIndex,
      assetPath: (relative) => repo.assetPath(storyId, relative),
      reader: ref.read(readerControllerProvider(storyId).notifier),
      narration: narration,
      onNext: () => _next(context, ref),
      onFinish: () => context.go('/story/$storyId/quiz'),
      onOpenDictionary: (word, entry) => _openDictionary(context, ref, word, entry),
      onSound: (path) => ref.read(soundPlayerProvider).play(path),
    );
  }

  /// Lanjut dari halaman `next`. Jika halaman ini punya mini-game (BCA-06),
  /// mini-game dibuka dulu, dan cerita baru lanjut setelah urutannya benar.
  /// Menutup mini-game membuat anak tetap di halaman ini.
  Future<void> _next(BuildContext context, WidgetRef ref) async {
    final reader = ref.read(readerControllerProvider(storyId).notifier);
    final pageId = state.page.id;
    if (!state.story.miniGames.any((g) => g.afterPage == pageId)) {
      await reader.next();
      return;
    }
    await ref.read(narrationControllerProvider(storyId).notifier).stop();
    if (!context.mounted) return;
    final solved = await context.push<bool>('/story/$storyId/minigame/$pageId');
    if (solved == true && context.mounted) await reader.next();
  }

  /// Mengetuk kata kamus menjeda narasi dan membuka kamus (BCA-03). Setelah
  /// kamus ditutup, narasi yang dijeda dilanjutkan.
  Future<void> _openDictionary(BuildContext context, WidgetRef ref, Word word,
      DictionaryEntry entry) async {
    final provider = narrationControllerProvider(storyId);
    final narration = ref.read(provider.notifier);
    final wasPlaying = ref.read(provider).status == NarrationStatus.playing;
    await narration.pause();
    if (!context.mounted) return;

    final repo = ref.read(storyRepositoryProvider);
    final sound = ref.read(soundPlayerProvider);
    final audio = entry.audio;
    final image = entry.image;
    final VoidCallback? listen = audio != null
        ? () => sound.play(repo.assetPath(storyId, audio))
        : ref.read(provider).ttsUnavailable
            ? null
            : () => narration.speakWord(Word(text: entry.key));

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => DictionarySheet(
        entry: entry,
        word: word,
        imagePath: image == null ? null : repo.assetPath(storyId, image),
        onListen: listen,
      ),
    );
    if (!context.mounted) return;
    if (wasPlaying && ref.read(provider).status == NarrationStatus.paused) {
      await narration.resume();
    }
  }
}
