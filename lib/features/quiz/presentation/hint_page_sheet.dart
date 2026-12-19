import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_text_styles.dart';
import '../../reader/presentation/story_illustration.dart';
import '../../story/domain/story.dart';

/// Halaman petunjuk (hintPage) yang ditunjukkan setelah jawaban keliru
/// pertama (KUI-03). Hanya untuk dilihat; anak kembali ke soal setelahnya.
class HintPageSheet extends StatelessWidget {
  const HintPageSheet({
    super.key,
    required this.page,
    required this.level,
    required this.imagePath,
  });

  final StoryPage page;
  final StoryTextLevel level;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: height * 0.35,
              child: StoryIllustration(assetPath: imagePath),
            ),
            const SizedBox(height: 16),
            Text(page.text,
                key: const ValueKey('hint-text'),
                style: AppTextStyles.story(level)),
          ],
        ),
      ),
    );
  }
}
