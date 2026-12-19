import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';

/// Kartu tokoh. [imagePath] null menampilkan siluet untuk kartu yang belum
/// didapat; ceritanya tetap bisa dibuka (D-005).
class CharacterCardView extends StatelessWidget {
  const CharacterCardView({
    super.key,
    required this.title,
    required this.imagePath,
    this.subtitle,
    this.onTap,
  });

  final String title;
  final String? imagePath;
  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final image = imagePath;
    final locked = image == null;
    final placeholder = Icon(
      locked ? Icons.person_outline_rounded : Icons.person_rounded,
      size: 96,
      color: locked ? scheme.outline : scheme.primary,
    );
    return Semantics(
      button: onTap != null,
      label: locked ? '$title. ${AppStrings.collectionLocked}' : title,
      excludeSemantics: true,
      child: Card(
        clipBehavior: Clip.antiAlias,
        color: locked ? scheme.surfaceContainerHighest : scheme.primaryContainer,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(children: [
              Expanded(
                child: Center(
                  child: locked
                      ? placeholder
                      : LayoutBuilder(
                          builder: (context, c) => Image.asset(
                            image,
                            fit: BoxFit.contain,
                            cacheWidth: c.maxWidth.isFinite
                                ? (c.maxWidth * MediaQuery.devicePixelRatioOf(context)).round()
                                : null,
                            errorBuilder: (context, error, stackTrace) => placeholder,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 8),
              Text(title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.titleMedium),
              if (subtitle != null)
                Text(subtitle!, textAlign: TextAlign.center, style: text.bodyMedium),
            ]),
          ),
        ),
      ),
    );
  }
}
