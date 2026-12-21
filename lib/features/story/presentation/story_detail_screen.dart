import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_theme.dart';
import '../../../core/layout/window_size.dart';
import '../../../core/strings/app_strings.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/speaker_button.dart';
import '../../profile/data/active_profile_provider.dart';
import '../../profile/domain/reading_level.dart';
import '../../reader/data/drift_progress_repository.dart';
import '../../reader/data/narration/narration_providers.dart';
import '../../reader/domain/reader_settings.dart';
import '../../reader/presentation/reader_settings_controller.dart';
import '../data/story_providers.dart';
import '../domain/catalog.dart';
import 'story_badges.dart';
import 'story_cover.dart';

/// Detail cerita di `/story/:storyId`: sampul, jenjang, durasi, label
/// Tantangan (BRD-03), dan pilihan mode Dibacakan atau Baca sendiri (BCA-02).
/// Cerita selalu bisa dibuka (D-005).
class StoryDetailScreen extends ConsumerWidget {
  const StoryDetailScreen({super.key, required this.storyId});

  final String storyId;

  void _open(BuildContext context, WidgetRef ref, ReadingMode mode) {
    ref.read(readerSettingsProvider.notifier).setMode(mode);
    context.push('/story/$storyId/read');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalog = ref.watch(catalogProvider);
    final story = catalog.value?.stories.where((s) => s.id == storyId).firstOrNull;
    return Scaffold(
      appBar: AppBar(title: Text(story?.title ?? '')),
      body: SafeArea(
        child: switch (catalog) {
          AsyncData() when story != null => _body(context, ref, story),
          AsyncLoading() => const Center(child: CircularProgressIndicator()),
          _ => () {
              debugPrint('Detail cerita $storyId gagal dimuat: ${catalog.error}');
              return ErrorView(
                message: AppStrings.errorStoryLoad,
                actionLabel: AppStrings.backToMap,
                onAction: () => context.go('/map'),
              );
            }(),
        },
      ),
    );
  }

  Widget _body(BuildContext context, WidgetRef ref, CatalogStory story) {
    final reader = ref.watch(activeProfileProvider).value?.readingLevel;
    final progress = (ref.watch(profileProgressProvider).value ?? const [])
        .where((p) => p.storyId == storyId)
        .firstOrNull;
    final text = Theme.of(context).textTheme;
    final cover = StoryCover(
      assetPath: ref.read(storyRepositoryProvider).assetPath(storyId, story.cover),
      width: 200,
    );
    final info = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(story.title, style: text.headlineMedium),
      const SizedBox(height: 12),
      StoryBadges(
        story: story,
        challenge: reader != null && isChallenge(story: story.level, reader: reader),
        done: progress?.isCompleted ?? false,
      ),
      const SizedBox(height: 24),
      Row(children: [
        Expanded(child: Text(AppStrings.storyChooseMode, style: text.titleLarge)),
        SpeakerButton(
          onPressed: () => ref.read(speechProvider).speak(AppStrings.storyChooseMode),
        ),
      ]),
      const SizedBox(height: 12),
      _modeButton(
        key: 'mode-read-aloud',
        icon: Icons.headphones_rounded,
        label: AppStrings.modeReadAloud,
        filled: true,
        onPressed: () => _open(context, ref, ReadingMode.readAloud),
      ),
      const SizedBox(height: 12),
      _modeButton(
        key: 'mode-self-read',
        icon: Icons.menu_book_rounded,
        label: AppStrings.modeSelfRead,
        filled: false,
        onPressed: () => _open(context, ref, ReadingMode.selfRead),
      ),
    ]);
    final wide = windowSizeOf(context) != WindowSize.compact;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 840),
          child: wide
              ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  cover,
                  const SizedBox(width: 32),
                  Expanded(child: info),
                ])
              : Column(children: [cover, const SizedBox(height: 24), info]),
        ),
      ),
    );
  }

  Widget _modeButton({
    required String key,
    required IconData icon,
    required String label,
    required bool filled,
    required VoidCallback onPressed,
  }) {
    const size = Size.fromHeight(kPrimaryButtonMinHeight);
    final iconWidget = Icon(icon, size: 32);
    final labelWidget = Text(label);
    return filled
        ? FilledButton.icon(
            key: ValueKey(key),
            style: FilledButton.styleFrom(minimumSize: size),
            onPressed: onPressed,
            icon: iconWidget,
            label: labelWidget,
          )
        : OutlinedButton.icon(
            key: ValueKey(key),
            style: OutlinedButton.styleFrom(minimumSize: size),
            onPressed: onPressed,
            icon: iconWidget,
            label: labelWidget,
          );
  }
}
