import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/strings/app_strings.dart';
import '../features/profile/data/active_profile_provider.dart';
import '../features/profile/presentation/avatar_view.dart';
import '../features/reader/data/narration/narration_providers.dart';

/// Kerangka tiga tab bawah: Peta, Rak Buku, Koleksi (BRD-05). Setiap tab
/// punya ikon besar, dan namanya dibacakan saat tab diketuk, supaya anak
/// yang belum lancar membaca tetap bisa berpindah menu.
class HomeShell extends ConsumerWidget {
  const HomeShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const tabLabels = [
    AppStrings.tabMap,
    AppStrings.tabLibrary,
    AppStrings.tabCollection,
  ];

  void _switchProfile(BuildContext context, WidgetRef ref) {
    ref.read(activeProfileIdProvider.notifier).clear();
    context.go('/');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(activeProfileProvider).value;
    return Scaffold(
      appBar: AppBar(
        title: Text(tabLabels[navigationShell.currentIndex]),
        actions: [
          if (profile != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Semantics(
                button: true,
                label: '${AppStrings.profileSwitch}. ${profile.nickname}',
                excludeSemantics: true,
                child: InkWell(
                  key: const ValueKey('profile-switch'),
                  borderRadius: BorderRadius.circular(32),
                  onTap: () => _switchProfile(context, ref),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      AvatarView(avatarId: profile.avatarId, size: 40),
                      const SizedBox(width: 8),
                      Text(profile.nickname,
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(width: 4),
                      const Icon(Icons.swap_horiz_rounded, size: 28),
                    ]),
                  ),
                ),
              ),
            ),
        ],
      ),
      body: SafeArea(child: navigationShell),
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          ref.read(speechProvider).speak(tabLabels[index]);
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const [
          NavigationDestination(
            key: ValueKey('tab-map'),
            icon: Icon(Icons.map_rounded),
            label: AppStrings.tabMap,
          ),
          NavigationDestination(
            key: ValueKey('tab-library'),
            icon: Icon(Icons.menu_book_rounded),
            label: AppStrings.tabLibrary,
          ),
          NavigationDestination(
            key: ValueKey('tab-collection'),
            icon: Icon(Icons.style_rounded),
            label: AppStrings.tabCollection,
          ),
        ],
      ),
    );
  }
}
