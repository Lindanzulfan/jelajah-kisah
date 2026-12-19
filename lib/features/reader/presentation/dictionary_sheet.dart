import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_theme.dart';
import '../../../core/strings/app_strings.dart';
import '../../story/domain/story.dart';
import '../domain/page_speech.dart';

/// Kamus sentuh (BCA-03): gambar, arti sederhana, dan tombol dengar.
class DictionarySheet extends StatelessWidget {
  const DictionarySheet({
    super.key,
    required this.entry,
    required this.word,
    required this.imagePath,
    required this.onListen,
  });

  final DictionaryEntry entry;

  /// Kata seperti tertulis di halaman, misalnya `sungai.`.
  final Word word;

  /// Path aset gambar, atau null jika entri tidak punya gambar.
  final String? imagePath;

  /// Null jika pengucapan tidak tersedia (tanpa audio dan tanpa TTS).
  final VoidCallback? onListen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final image = imagePath;
    final title = speakableWord(word.text);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (image != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: SizedBox(
                  height: 160,
                  child: Image.asset(
                    image,
                    key: const ValueKey('dictionary-image'),
                    fit: BoxFit.contain,
                    cacheHeight:
                        (160 * MediaQuery.devicePixelRatioOf(context)).round(),
                    errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.image_rounded,
                        size: 96,
                        color: theme.colorScheme.primary),
                  ),
                ),
              ),
            Text(title,
                key: const ValueKey('dictionary-word'),
                style: theme.textTheme.headlineMedium,
                textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(entry.meaning,
                key: const ValueKey('dictionary-meaning'),
                style: theme.textTheme.titleLarge,
                textAlign: TextAlign.center),
            if (onListen != null) ...[
              const SizedBox(height: 24),
              Center(
                child: FilledButton.icon(
                  key: const ValueKey('dictionary-listen'),
                  style: FilledButton.styleFrom(
                      minimumSize: const Size(160, kPrimaryButtonMinHeight)),
                  onPressed: onListen,
                  icon: const Icon(Icons.volume_up_rounded, size: 32),
                  label: const Text(AppStrings.dictionaryListen),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
