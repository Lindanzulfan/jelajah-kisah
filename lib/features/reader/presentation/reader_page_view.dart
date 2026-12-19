import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_text_styles.dart';
import '../../../core/strings/app_strings.dart';
import '../../story/domain/story.dart';
import '../domain/reader_settings.dart';
import 'choice_panel.dart';
import 'highlighted_text.dart';
import 'hotspot_layer.dart';
import 'narration_bar.dart';
import 'narration_controller.dart';
import 'reader_controller.dart';
import 'reader_nav_bar.dart';
import 'story_illustration.dart';

/// Satu halaman cerita: ilustrasi, teks dengan sorotan, narasi, dan
/// navigasi. Potret: ilustrasi di atas. Lanskap: ilustrasi kiri sekitar 60%.
class ReaderPageView extends StatelessWidget {
  const ReaderPageView({
    super.key,
    required this.state,
    required this.settings,
    required this.narrationState,
    required this.activeWordIndex,
    required this.assetPath,
    required this.reader,
    required this.narration,
    required this.onFinish,
    required this.onOpenDictionary,
    required this.onSound,
  });

  final ReaderState state;
  final ReaderSettings settings;
  final NarrationState narrationState;
  final ValueListenable<int> activeWordIndex;
  final String Function(String relative) assetPath;
  final ReaderController reader;
  final NarrationController narration;
  final VoidCallback onFinish;

  /// Membuka kamus sentuh untuk kata yang punya `dict` (BCA-03).
  final void Function(Word word, DictionaryEntry entry) onOpenDictionary;

  /// Memutar suara hotspot (BCA-04). Menerima path aset lengkap.
  final ValueChanged<String> onSound;

  void _precacheUpcoming(BuildContext context) {
    // Hanya halaman berikutnya, atau semua tujuan cabang.
    for (final page in state.upcomingPages) {
      precacheImage(AssetImage(assetPath(page.image)), context,
          onError: (error, stackTrace) {});
    }
  }

  /// Pesan pengganti tombol narasi, atau null jika tombol tampil.
  String? _narrationNotice() {
    final page = state.page;
    if (narrationState.failedPageId == page.id) return AppStrings.narrationFailed;
    if (narrationState.ttsUnavailable && page.audio == null) {
      return AppStrings.ttsUnavailable;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => context.mounted ? _precacheUpcoming(context) : null);

    final page = state.page;
    final choice = page.choice;
    final level = StoryTextLevel.values[state.story.level.index];
    final notice = _narrationNotice();
    final readAloud = settings.mode == ReadingMode.readAloud && notice == null;
    // Baca sendiri, atau narasi halaman ini tidak tersedia: ketuk kata untuk
    // mendengarnya (BCA-02).
    final canTapWords = !readAloud && !narrationState.ttsUnavailable;

    final illustration = StoryIllustration(
      key: ValueKey('illustration-${page.id}'),
      assetPath: assetPath(page.image),
      overlay: page.hotspots.isEmpty
          ? null
          : HotspotLayer(
              key: ValueKey('hotspots-${page.id}'),
              hotspots: page.hotspots,
              assetPath: assetPath,
              onSound: onSound,
            ),
    );

    void onWordTap(int i) {
      final word = page.words[i];
      final entry = state.story.dictionary[word.dictKey];
      if (entry != null) {
        onOpenDictionary(word, entry);
      } else if (canTapWords) {
        narration.speakWord(word);
      }
    }

    final textPanel = Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (settings.mode == ReadingMode.readAloud) ...[
            NarrationBar(
              state: narrationState,
              notice: notice,
              onPlay: narration.play,
              onPause: narration.pause,
              onResume: narration.resume,
            ),
            const SizedBox(height: 8),
          ],
          Expanded(
            child: SingleChildScrollView(
              key: ValueKey('text-${page.id}'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HighlightedText(
                    key: const ValueKey('page-text'),
                    words: page.words,
                    activeWordIndex: activeWordIndex,
                    style: AppTextStyles.story(level,
                        fontScale: settings.fontScale.factor),
                    onWordTap: onWordTap,
                  ),
                  if (choice != null) ...[
                    const SizedBox(height: 24),
                    ChoicePanel(choice: choice, onChoose: reader.choose),
                  ],
                  if (page.isEnd) ...[
                    const SizedBox(height: 16),
                    Text(AppStrings.readerTheEnd,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ReaderNavBar(
            canGoBack: state.canGoBack,
            isEnd: page.isEnd,
            showNext: choice == null,
            onBack: reader.back,
            onNext: reader.next,
            onFinish: onFinish,
          ),
        ],
      ),
    );

    return OrientationBuilder(builder: (context, orientation) {
      if (orientation == Orientation.landscape) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(flex: 6, child: illustration),
            Expanded(flex: 4, child: textPanel),
          ],
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(flex: 5, child: illustration),
          Expanded(flex: 5, child: textPanel),
        ],
      );
    });
  }
}
