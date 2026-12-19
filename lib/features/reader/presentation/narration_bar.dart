import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import 'narration_controller.dart';

/// Tombol putar, jeda, dan ulangi narasi untuk mode Dibacakan, atau pesan
/// lembut jika narasi tidak tersedia.
class NarrationBar extends StatelessWidget {
  const NarrationBar({
    super.key,
    required this.state,
    this.notice,
    required this.onPlay,
    required this.onPause,
    required this.onResume,
  });

  final NarrationState state;

  /// Jika diisi, pesan ini tampil menggantikan tombol, misalnya saat narasi
  /// gagal dan halaman pindah ke Baca sendiri.
  final String? notice;
  final VoidCallback onPlay;
  final VoidCallback onPause;
  final VoidCallback onResume;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final message = notice;
    if (message != null) return _Notice(text: message, color: scheme.onSurface);

    final (icon, label, action) = switch (state.status) {
      NarrationStatus.playing => (Icons.pause_rounded, AppStrings.narrationPause, onPause),
      NarrationStatus.paused => (Icons.play_arrow_rounded, AppStrings.narrationPlay, onResume),
      NarrationStatus.idle => (Icons.replay_rounded, AppStrings.narrationReplay, onPlay),
    };
    return Align(
      alignment: Alignment.centerLeft,
      child: IconButton.filledTonal(
        key: const ValueKey('narration-toggle'),
        tooltip: label,
        iconSize: 36,
        constraints: const BoxConstraints(minWidth: 64, minHeight: 64),
        onPressed: action,
        icon: Icon(icon),
      ),
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.menu_book_rounded, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text,
              key: const ValueKey('narration-notice'),
              style: Theme.of(context).textTheme.bodyLarge),
        ),
      ],
    );
  }
}
