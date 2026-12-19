import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/coming_soon_view.dart';

/// Tab Peta. Isi peta dikerjakan di M6 (BRD-01).
class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComingSoonView(icon: Icons.map_rounded);
  }
}
