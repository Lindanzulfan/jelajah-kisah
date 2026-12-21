import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';

/// Pin satu provinsi di peta (BRD-01). Provinsi yang sudah dijelajahi berganti
/// warna dan diberi tanda centang, supaya tidak hanya ditandai lewat warna.
class ProvincePin extends StatelessWidget {
  const ProvincePin({
    super.key,
    required this.name,
    required this.done,
    required this.onTap,
  });

  final String name;
  final bool done;
  final VoidCallback onTap;

  /// Lebar area sentuh pin, termasuk label nama.
  static const double width = 120;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = done ? scheme.secondary : scheme.primary;
    return Semantics(
      button: true,
      label: done ? AppStrings.provinceDone(name) : AppStrings.provinceNotYet(name),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: width,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
              ),
              child: Icon(
                done ? Icons.check_rounded : Icons.auto_stories_rounded,
                key: ValueKey(done ? 'pin-done' : 'pin-todo'),
                color: done ? scheme.onSecondary : scheme.onPrimary,
                size: 32,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(name,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelLarge),
            ),
          ]),
        ),
      ),
    );
  }
}
