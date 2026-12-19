import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';

/// Ilustrasi halaman. Gambar yang belum ada diganti ilustrasi pengganti,
/// tidak membuat aplikasi crash (docs/04-format-cerita.md, mode draf).
class StoryIllustration extends StatelessWidget {
  const StoryIllustration({super.key, required this.assetPath});

  final String assetPath;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      // Decode sesuai ukuran tampil supaya hemat memori di HP RAM 2 GB.
      final dpr = MediaQuery.devicePixelRatioOf(context);
      final width = constraints.maxWidth.isFinite
          ? (constraints.maxWidth * dpr).round()
          : null;
      return Semantics(
        image: true,
        label: AppStrings.readerIllustration,
        child: Image.asset(
          assetPath,
          key: ValueKey(assetPath),
          fit: BoxFit.contain,
          cacheWidth: width,
          gaplessPlayback: true,
          errorBuilder: (context, error, stackTrace) =>
              const _PlaceholderIllustration(),
        ),
      );
    });
  }
}

class _PlaceholderIllustration extends StatelessWidget {
  const _PlaceholderIllustration();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.primaryContainer,
      child: Center(
        child: Icon(Icons.image_rounded, size: 96, color: scheme.primary),
      ),
    );
  }
}
