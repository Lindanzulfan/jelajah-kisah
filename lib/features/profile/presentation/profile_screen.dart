import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/strings/app_strings.dart';

/// Layar pilih profil di rute `/`. Daftar profil dan `/profile/new`
/// dikerjakan di M6 (PRO-01). Untuk sekarang hanya tombol Mulai ke Peta.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppStrings.profileTitle,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Semantics(
                button: true,
                label: AppStrings.startReading,
                child: FilledButton.icon(
                  onPressed: () => context.go('/map'),
                  icon: const Icon(Icons.play_arrow_rounded, size: 32),
                  label: const Text(AppStrings.startReading),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
