import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import '../domain/catalog.dart';

/// Label jenjang, durasi, Tantangan (BRD-03), dan Sudah selesai. Setiap
/// label punya ikon dan teks, tidak hanya warna.
class StoryBadges extends StatelessWidget {
  const StoryBadges({
    super.key,
    required this.story,
    required this.challenge,
    required this.done,
  });

  final CatalogStory story;
  final bool challenge;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Wrap(spacing: 8, runSpacing: 8, children: [
      _badge(context, Icons.school_rounded, AppStrings.levelLabel(story.level.code),
          scheme.surfaceContainerHighest, scheme.onSurface),
      _badge(context, Icons.schedule_rounded, AppStrings.durationLabel(story.durationMin),
          scheme.surfaceContainerHighest, scheme.onSurface),
      if (challenge)
        _badge(context, Icons.terrain_rounded, AppStrings.challenge,
            scheme.secondaryContainer, scheme.onSecondaryContainer,
            key: const ValueKey('badge-challenge')),
      if (done)
        _badge(context, Icons.check_circle_rounded, AppStrings.storyDone,
            scheme.primaryContainer, scheme.onPrimaryContainer,
            key: const ValueKey('badge-done')),
    ]);
  }

  Widget _badge(BuildContext context, IconData icon, String label, Color bg, Color fg,
      {Key? key}) {
    return Container(
      key: key,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 20, color: fg),
        const SizedBox(width: 4),
        // Flexible: di HP kecil label turun baris, tidak meluap dari kartu.
        Flexible(
          child: Text(label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(color: fg)),
        ),
      ]),
    );
  }
}
