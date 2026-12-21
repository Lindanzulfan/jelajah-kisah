import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/speaker_button.dart';
import '../../profile/data/active_profile_provider.dart';
import '../../profile/domain/reading_level.dart';
import '../../reader/data/drift_progress_repository.dart';
import '../../reader/data/narration/narration_providers.dart';
import '../../reader/domain/progress_repository.dart';
import '../../story/data/story_providers.dart';
import '../../story/domain/catalog.dart';
import '../../story/domain/story_status.dart';
import '../../story/presentation/story_tile.dart';

/// Tab Rak Buku (PRD 5.1): Lanjutkan membaca dan Sudah selesai. Cerita yang
/// sedang dibaca langsung membuka pembaca di halaman terakhir (BCA-08).
class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalog = ref.watch(catalogProvider);
    final progress = ref.watch(profileProgressProvider);
    return switch ((catalog, progress)) {
      (AsyncData(value: final c), AsyncData(value: final p)) =>
        _body(context, ref, buildShelf(c, p)),
      (AsyncError(:final error), _) || (_, AsyncError(:final error)) => () {
          debugPrint('Rak Buku gagal dimuat: $error');
          return ErrorView(
            message: AppStrings.errorGeneric,
            actionLabel: AppStrings.retry,
            onAction: () => ref
              ..invalidate(catalogProvider)
              ..invalidate(profileProgressProvider),
          );
        }(),
      _ => const Center(child: CircularProgressIndicator()),
    };
  }

  Widget _body(BuildContext context, WidgetRef ref, Shelf shelf) {
    final reader = ref.watch(activeProfileProvider).value?.readingLevel;
    final repo = ref.read(storyRepositoryProvider);
    final text = Theme.of(context).textTheme;
    void speak(String s) => ref.read(speechProvider).speak(s);

    Widget heading(String label) => Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
          child: Row(children: [
            Expanded(child: Text(label, style: text.titleLarge)),
            SpeakerButton(onPressed: () => speak(label)),
          ]),
        );

    Widget tile(CatalogStory s, ReadingProgress p, {required bool resume}) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: StoryTile(
            key: ValueKey('${resume ? 'continue' : 'finished'}-${s.id}'),
            story: s,
            coverPath: repo.assetPath(s.id, s.cover),
            challenge: reader != null && isChallenge(story: s.level, reader: reader),
            done: p.isCompleted,
            onTap: () => context.push(resume ? '/story/${s.id}/read' : '/story/${s.id}'),
          ),
        );

    Widget empty(String label) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(label, style: text.bodyLarge),
        );

    if (shelf.isEmpty) {
      return ListView(padding: const EdgeInsets.all(8), children: [
        heading(AppStrings.libraryEmpty),
      ]);
    }
    return ListView(
      key: const ValueKey('library-list'),
      padding: const EdgeInsets.only(bottom: 16),
      children: [
        heading(AppStrings.libraryContinue),
        if (shelf.inProgress.isEmpty) empty(AppStrings.libraryNoneInProgress),
        for (final (s, p) in shelf.inProgress) tile(s, p, resume: true),
        heading(AppStrings.libraryFinished),
        if (shelf.finished.isEmpty) empty(AppStrings.libraryNoneFinished),
        for (final (s, p) in shelf.finished) tile(s, p, resume: false),
      ],
    );
  }
}
