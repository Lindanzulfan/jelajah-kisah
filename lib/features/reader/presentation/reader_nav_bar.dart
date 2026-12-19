import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';

/// Tombol Kembali dan Lanjut di bawah teks. Di halaman end, Lanjut diganti
/// tombol ke kuis.
class ReaderNavBar extends StatelessWidget {
  const ReaderNavBar({
    super.key,
    required this.canGoBack,
    required this.isEnd,
    required this.onBack,
    required this.onNext,
    required this.onFinish,
    this.showNext = true,
  });

  final bool canGoBack;
  final bool isEnd;

  /// False di halaman choice, karena kartu pilihan menggantikan Lanjut.
  final bool showNext;
  final VoidCallback onBack;
  final VoidCallback onNext;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      // Panel teks bisa sempit (HP lanskap). Tombol Kembali jadi ikon saja
      // supaya tombol utama tetap utuh.
      final compact = constraints.maxWidth < 400;
      return Row(
        children: [
          if (canGoBack) _backButton(compact),
          const SizedBox(width: 8),
          if (isEnd || showNext)
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: isEnd
                    ? FilledButton.icon(
                        key: const ValueKey('reader-finish'),
                        onPressed: onFinish,
                        icon: const Icon(Icons.emoji_events_rounded, size: 32),
                        label: const Text(AppStrings.readerToQuiz),
                      )
                    : FilledButton.icon(
                        key: const ValueKey('reader-next'),
                        onPressed: onNext,
                        icon: const Icon(Icons.arrow_forward_rounded, size: 32),
                        label: const Text(AppStrings.readerNext),
                      ),
              ),
            ),
        ],
      );
    });
  }

  Widget _backButton(bool compact) {
    return Semantics(
      button: true,
      label: AppStrings.readerBack,
      excludeSemantics: true,
      child: compact
          ? IconButton.outlined(
              key: const ValueKey('reader-back'),
              constraints: const BoxConstraints(minWidth: 64, minHeight: 64),
              iconSize: 32,
              onPressed: onBack,
              icon: const Icon(Icons.arrow_back_rounded),
            )
          : OutlinedButton.icon(
              key: const ValueKey('reader-back'),
              style: OutlinedButton.styleFrom(minimumSize: const Size(64, 64)),
              onPressed: onBack,
              icon: const Icon(Icons.arrow_back_rounded, size: 32),
              label: const Text(AppStrings.readerBack),
            ),
    );
  }
}
