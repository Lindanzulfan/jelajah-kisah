import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import '../domain/catalog.dart';
import 'story_badges.dart';
import 'story_cover.dart';

/// Satu cerita di daftar provinsi dan Rak Buku. Seluruh kartu bisa diketuk.
class StoryTile extends StatelessWidget {
  const StoryTile({
    super.key,
    required this.story,
    required this.coverPath,
    required this.challenge,
    required this.done,
    required this.onTap,
  });

  final CatalogStory story;
  final String coverPath;
  final bool challenge;
  final bool done;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = [
      story.title,
      AppStrings.levelLabel(story.level.code),
      if (challenge) AppStrings.challenge,
      if (done) AppStrings.storyDone,
    ].join('. ');
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              StoryCover(assetPath: coverPath, width: 96),
              const SizedBox(width: 16),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(story.title, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  StoryBadges(story: story, challenge: challenge, done: done),
                ]),
              ),
              const Icon(Icons.chevron_right_rounded, size: 32),
            ]),
          ),
        ),
      ),
    );
  }
}
