import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import '../../../core/widgets/coming_soon_view.dart';

/// Layar kuis di `/story/:storyId/quiz`. Isinya dikerjakan di M5 (KUI-01).
class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key, required this.storyId});

  final String storyId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          iconSize: 32,
          tooltip: AppStrings.backToMap,
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.go('/map'),
        ),
      ),
      body: const SafeArea(child: ComingSoonView(icon: Icons.quiz_rounded)),
    );
  }
}
