import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../profile/data/active_profile_provider.dart';
import '../../reader/data/drift_progress_repository.dart';
import '../../story/data/story_providers.dart';
import '../../story/domain/catalog.dart';
import '../../story/domain/story.dart';
import '../data/card_repository.dart';

enum RewardStatus {
  /// Kartu baru masuk koleksi.
  newCard,

  /// Kartu sudah ada; cerita diulang tidak memberi kartu baru (KOL-01).
  alreadyOwned,

  /// Kuis belum selesai, jadi kartu belum diberikan.
  notCompleted,

  /// Belum ada profil (sampai M6), kartu ditampilkan tetapi tidak disimpan.
  notSaved,
}

class RewardResult {
  const RewardResult({required this.story, required this.status});

  final Story story;
  final RewardStatus status;
}

/// Memberi kartu tokoh setelah kuis selesai, sekali per cerita (KOL-01).
final rewardProvider =
    FutureProvider.autoDispose.family<RewardResult, String>((ref, storyId) async {
  final story = await ref.read(storyRepositoryProvider).loadStory(storyId);
  final profileId = ref.read(activeProfileIdProvider);
  if (profileId == null) {
    return RewardResult(story: story, status: RewardStatus.notSaved);
  }
  final progress = await ref.read(progressRepositoryProvider).get(profileId, storyId);
  if (progress?.completedAt == null) {
    return RewardResult(story: story, status: RewardStatus.notCompleted);
  }
  final isNew = await ref
      .read(cardRepositoryProvider)
      .collect(profileId, story.characterCard.id, storyId);
  return RewardResult(
      story: story, status: isNew ? RewardStatus.newCard : RewardStatus.alreadyOwned);
}, retry: (retryCount, error) => null);

/// Satu cerita di Koleksi beserta kartunya. [card] null jika cerita gagal dimuat.
class CollectionEntry {
  const CollectionEntry({required this.story, required this.card});

  final CatalogStory story;
  final CharacterCard? card;
}

/// Semua kartu yang bisa didapat, satu per cerita di katalog.
final collectionEntriesProvider =
    FutureProvider.autoDispose<List<CollectionEntry>>((ref) async {
  final repo = ref.read(storyRepositoryProvider);
  final catalog = await repo.loadCatalog();
  return [
    for (final entry in catalog.stories)
      CollectionEntry(
        story: entry,
        card: await repo
            .loadStory(entry.id)
            .then<CharacterCard?>((s) => s.characterCard, onError: (Object _) => null),
      ),
  ];
}, retry: (retryCount, error) => null);

/// Id kartu yang sudah didapat profil aktif.
final collectedCardIdsProvider = StreamProvider.autoDispose<Set<String>>((ref) {
  final profileId = ref.watch(activeProfileIdProvider);
  if (profileId == null) return Stream.value(const {});
  return ref
      .watch(cardRepositoryProvider)
      .watchAll(profileId)
      .map((cards) => {for (final c in cards) c.cardId});
});
