// Aturan jumlah di docs/04-format-cerita.md bagian 5. Dart murni.

import '../domain/story.dart';
import '../domain/story_issue.dart';

/// Aturan 14: maksimal 3 akhir per cerita (PRD BCA-05, D-009).
const int kMaxEndings = 3;

/// Aturan 15: minimal 3 hotspot per cerita (PRD BCA-04, D-012).
const int kMinHotspots = 3;

List<StoryIssue> countRules(Story story) {
  final issues = <StoryIssue>[];
  void add(int rule, String message) => issues.add(StoryIssue(
      storyId: story.id, file: 'story.json', path: 'pages', message: message, rule: rule));

  final ends = [for (final p in story.pages.values) if (p.isEnd) p.id];
  if (ends.length > kMaxEndings) {
    add(14, 'paling banyak $kMaxEndings halaman end, ada ${ends.length} (${ends.join(', ')})');
  }

  final hotspots =
      story.pages.values.fold<int>(0, (sum, p) => sum + p.hotspots.length);
  if (hotspots < kMinHotspots) {
    add(15, 'minimal $kMinHotspots hotspot per cerita, ada $hotspots');
  }
  return issues;
}
