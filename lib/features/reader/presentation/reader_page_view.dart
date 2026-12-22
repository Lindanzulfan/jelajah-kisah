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
import 'reader_layout.dart';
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
    required this.onNext,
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

  /// Lanjut dari halaman `next`. Pemanggil yang membuka mini-game jika
  /// halaman ini punya mini-game (BCA-06).
  final VoidCallback onNext;
  final VoidCallback onFinish;

  /// Membuka kamus sentuh untuk kata yang punya `dict` (BCA-03).
  final void Function(Word word, DictionaryEntry entry) onOpenDictionary;

  /// Memutar suara hotspot (BCA-04). Menerima path aset lengkap.
  final ValueChanged<String> onSound;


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
      // Hanya halaman berikutnya, atau semua tujuan cabang.
      upcoming: [for (final p in state.upcomingPages) assetPath(p.image)],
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

    Widget textPanel(double textScale) => Padding(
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
                        fontScale: settings.fontScale.factor * textScale),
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
            onNext: onNext,
            onFinish: onFinish,
          ),
        ],
      ),
    );

    return LayoutBuilder(builder: (context, constraints) {
      final layout = readerLayoutFor(MediaQuery.sizeOf(context));
      final text = textPanel(layout.textScale);
      return switch (layout.arrangement) {
        ReaderArrangement.book => _BookSpread(left: illustration, right: text),
        ReaderArrangement.sideBySide => Row(
            key: const ValueKey('reader-layout-side'),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(flex: layout.illustrationFlex, child: illustration),
              Expanded(flex: layout.textFlex, child: text),
            ],
          ),
        ReaderArrangement.stacked => Column(
            key: const ValueKey('reader-layout-stacked'),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(flex: layout.illustrationFlex, child: illustration),
              Expanded(flex: layout.textFlex, child: text),
            ],
          ),
      };
    });
  }
}

/// Dua halaman berdampingan seperti buku terbuka (tablet lanskap). Tanpa
/// bayangan besar, supaya ringan digambar.
class _BookSpread extends StatelessWidget {
  const _BookSpread({required this.left, required this.right});

  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      key: const ValueKey('reader-layout-book'),
      padding: const EdgeInsets.all(16),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: scheme.outlineVariant, width: 2),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(
              child: Padding(padding: const EdgeInsets.all(16), child: left),
            ),
            // Lipatan tengah buku.
            Container(width: 2, color: scheme.outlineVariant),
            Expanded(child: right),
          ]),
        ),
      ),
    );
  }
}