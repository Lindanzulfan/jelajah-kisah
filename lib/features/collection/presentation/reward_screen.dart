import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_theme.dart';
import '../../../core/strings/app_strings.dart';
import '../../../core/widgets/error_view.dart';
import '../../profile/data/active_profile_provider.dart';
import '../../reader/data/drift_progress_repository.dart';
import '../../story/data/story_providers.dart';
import 'character_card_view.dart';
import 'collection_providers.dart';

/// Layar hadiah di `/story/:storyId/reward` (KOL-01).
class RewardScreen extends ConsumerWidget {
  const RewardScreen({super.key, required this.storyId});

  final String storyId;

  Future<void> _readAgain(BuildContext context, WidgetRef ref, String startPage) async {
    // Baca lagi dari awal, misalnya untuk memilih cabang lain.
    final profileId = ref.read(activeProfileIdProvider);
    if (profileId != null) {
      await ref
          .read(progressRepositoryProvider)
          .savePage(profileId, storyId, startPage, [startPage]);
    }
    if (context.mounted) context.go('/story/$storyId/read');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reward = ref.watch(rewardProvider(storyId));
    return Scaffold(
      body: SafeArea(
        child: switch (reward) {
          AsyncData(:final value) => _body(context, ref, value),
          AsyncError(:final error, :final stackTrace) => () {
              debugPrint('Hadiah $storyId gagal dimuat: $error\n$stackTrace');
              return ErrorView(
                message: AppStrings.errorStoryLoad,
                actionLabel: AppStrings.backToMap,
                onAction: () => context.go('/map'),
              );
            }(),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }

  Widget _body(BuildContext context, WidgetRef ref, RewardResult result) {
    final card = result.story.characterCard;
    final text = Theme.of(context).textTheme;
    final hasCard = result.status != RewardStatus.notCompleted;
    final message = switch (result.status) {
      RewardStatus.newCard || RewardStatus.notSaved => AppStrings.rewardTitle,
      RewardStatus.alreadyOwned => AppStrings.rewardAlreadyOwned,
      RewardStatus.notCompleted => AppStrings.rewardNotYet,
    };
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(message,
                key: const ValueKey('reward-message'),
                textAlign: TextAlign.center,
                style: text.headlineSmall),
            const SizedBox(height: 16),
            SizedBox(
              height: 280,
              child: AspectRatio(
                aspectRatio: 0.75,
                child: CharacterCardView(
                  title: card.name,
                  imagePath: hasCard
                      ? ref.read(storyRepositoryProvider).assetPath(storyId, card.image)
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Wrap(spacing: 12, runSpacing: 12, alignment: WrapAlignment.center, children: [
              FilledButton.icon(
                key: const ValueKey('reward-collection'),
                onPressed: () => context.go('/collection'),
                icon: const Icon(Icons.style_rounded, size: 32),
                label: const Text(AppStrings.rewardToCollection),
              ),
              OutlinedButton.icon(
                key: const ValueKey('reward-read-again'),
                style: OutlinedButton.styleFrom(
                    minimumSize: const Size(88, kPrimaryButtonMinHeight)),
                onPressed: () => _readAgain(context, ref, result.story.startPage),
                icon: const Icon(Icons.replay_rounded, size: 32),
                label: const Text(AppStrings.rewardReadAgain),
              ),
              OutlinedButton.icon(
                key: const ValueKey('reward-map'),
                style: OutlinedButton.styleFrom(
                    minimumSize: const Size(88, kPrimaryButtonMinHeight)),
                onPressed: () => context.go('/map'),
                icon: const Icon(Icons.map_rounded, size: 32),
                label: const Text(AppStrings.backToMap),
              ),
            ]),
          ]),
        ),
      ),
    );
  }
}
