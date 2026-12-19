import 'package:material_ui/material_ui.dart';

import '../strings/app_strings.dart';

/// Isi sementara untuk layar yang belum dibuat.
class ComingSoonView extends StatelessWidget {
  const ComingSoonView({super.key, required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 96, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 16),
          Text(
            AppStrings.comingSoon,
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
