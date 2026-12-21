import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import '../../../core/widgets/error_view.dart';
import '../../profile/data/active_profile_provider.dart';
import '../../profile/domain/reading_level.dart';
import '../../reader/data/drift_progress_repository.dart';
import '../../story/data/story_providers.dart';
import '../../story/domain/catalog.dart';
import '../../story/domain/story_status.dart';
import '../../story/presentation/story_tile.dart';

/// Daftar cerita satu provinsi di `/province/:provinceId`, diurutkan dari
/// jenjang anak. Cerita di atas jenjang diberi label Tantangan (BRD-03).
class ProvinceScreen extends ConsumerWidget {
  const ProvinceScreen({super.key, required this.provinceId});

  final String provinceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalog = ref.watch(catalogProvider);
    final province = catalog.value?.provinces
        .where((p) => p.id == provinceId)
        .firstOrNull;
    return Scaffold(
      appBar: AppBar(title: Text(province?.name ?? '')),
      body: SafeArea(
        child: switch (catalog) {
          AsyncData(:final value) => _list(context, ref, value),
          AsyncError(:final error, :final stackTrace) => () {
              debugPrint('Katalog gagal dimuat: $error\n$stackTrace');
              return ErrorView(
                message: AppStrings.errorGeneric,
                actionLabel: AppStrings.backToMap,
                onAction: () => context.go('/map'),
              );
            }(),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }

  Widget _list(BuildContext context, WidgetRef ref, Catalog catalog) {
    final reader = ref.watch(activeProfileProvider).value?.readingLevel;
    final progress = ref.watch(profileProgressProvider).value ?? const [];
    final done = {for (final p in progress) if (p.isCompleted) p.storyId};
    final stories = storiesOfProvince(catalog, provinceId, reader);
    final repo = ref.read(storyRepositoryProvider);
    if (stories.isEmpty) {
      return ErrorView(
        message: AppStrings.provinceEmpty,
        actionLabel: AppStrings.backToMap,
        onAction: () => context.go('/map'),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: stories.length,
      separatorBuilder: (context, i) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final s = stories[i];
        return StoryTile(
          key: ValueKey('story-${s.id}'),
          story: s,
          coverPath: repo.assetPath(s.id, s.cover),
          challenge: reader != null && isChallenge(story: s.level, reader: reader),
          done: done.contains(s.id),
          onTap: () => context.push('/story/${s.id}'),
        );
      },
    );
  }
}
