import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../core/strings/app_strings.dart';

/// Kerangka tiga tab bawah: Peta, Rak Buku, Koleksi (BRD-05).
/// Label suara untuk setiap tab dikerjakan di M6.
class HomeShell extends StatelessWidget {
  const HomeShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: navigationShell),
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.map_rounded),
            label: AppStrings.tabMap,
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_rounded),
            label: AppStrings.tabLibrary,
          ),
          NavigationDestination(
            icon: Icon(Icons.style_rounded),
            label: AppStrings.tabCollection,
          ),
        ],
      ),
    );
  }
}
