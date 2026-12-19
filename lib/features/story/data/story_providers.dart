import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/story_repository.dart';
import 'asset_story_repository.dart';

final storyRepositoryProvider =
    Provider<StoryRepository>((ref) => AssetStoryRepository());
