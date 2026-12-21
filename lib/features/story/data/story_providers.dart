import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/catalog.dart';
import '../domain/story_repository.dart';
import 'asset_story_repository.dart';

final storyRepositoryProvider =
    Provider<StoryRepository>((ref) => AssetStoryRepository());

/// Katalog provinsi dan cerita dari index.json.
final catalogProvider = FutureProvider<Catalog>(
  (ref) => ref.watch(storyRepositoryProvider).loadCatalog(),
  retry: (retryCount, error) => null,
);
