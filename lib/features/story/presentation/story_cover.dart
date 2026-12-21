import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';

/// Sampul cerita. Gambar yang belum ada diganti ikon buku.
class StoryCover extends StatelessWidget {
  const StoryCover({super.key, required this.assetPath, this.width = 120});

  final String assetPath;
  final double width;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fallback = ColoredBox(
      color: scheme.primaryContainer,
      child: Center(
        child: Icon(Icons.auto_stories_rounded, size: width * 0.4, color: scheme.primary),
      ),
    );
    return Semantics(
      image: true,
      label: AppStrings.storyCover,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: width,
          child: AspectRatio(
            aspectRatio: 3 / 4,
            child: Image.asset(
              assetPath,
              fit: BoxFit.cover,
              cacheWidth: (width * MediaQuery.devicePixelRatioOf(context)).round(),
              errorBuilder: (context, error, stackTrace) => fallback,
            ),
          ),
        ),
      ),
    );
  }
}
