import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import '../../../core/widgets/coming_soon_view.dart';
import '../../story/data/story_providers.dart';
import 'character_card_view.dart';
import 'collection_providers.dart';

/// Tab Koleksi (KOL-01): kartu yang sudah didapat, dan siluet untuk kartu
/// yang belum. Cerita di balik siluet tetap bisa dibuka (D-005).
class CollectionScreen extends ConsumerWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(collectionEntriesProvider);
    final collected = ref.watch(collectedCardIdsProvider).value ?? const <String>{};
    final repo = ref.read(storyRepositoryProvider);
    return switch (entries) {
      AsyncData(:final value) when value.isEmpty =>
        const ComingSoonView(icon: Icons.style_rounded),
      AsyncData(:final value) => CustomScrollView(slivers: [
          if (collected.isEmpty)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              sliver: SliverToBoxAdapter(
                child: Text(AppStrings.collectionEmpty,
                    key: const ValueKey('collection-empty'),
                    style: Theme.of(context).textTheme.titleMedium),
              ),
            ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 220,
                childAspectRatio: 0.75,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemCount: value.length,
              itemBuilder: (context, i) {
                final e = value[i];
                final card = e.card;
                final owned = card != null && collected.contains(card.id);
                return CharacterCardView(
                  key: ValueKey('card-${e.story.id}'),
                  title: owned ? card.name : e.story.title,
                  subtitle: owned ? null : AppStrings.collectionLocked,
                  imagePath: owned ? repo.assetPath(e.story.id, card.image) : null,
                  onTap: () => context.go('/story/${e.story.id}/read'),
                );
              },
            ),
          ),
        ]),
      AsyncError(:final error) => () {
          debugPrint('Koleksi gagal dimuat: $error');
          return const ComingSoonView(icon: Icons.style_rounded);
        }(),
      _ => const Center(child: CircularProgressIndicator()),
    };
  }
}
