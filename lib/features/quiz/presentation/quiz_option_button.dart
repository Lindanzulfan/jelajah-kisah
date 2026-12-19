import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/strings/app_strings.dart';

enum OptionLook {
  /// Bisa dipilih.
  normal,

  /// Sudah dicoba di soal ini. Netral, tanpa warna merah atau tanda silang.
  tried,

  /// Jawaban yang dipilih anak dan diterima (tepat atau reflektif).
  chosen,

  /// Jawaban yang tepat, ditunjukkan setelah dua kali keliru.
  revealed,

  /// Soal sudah selesai, pilihan lain dinonaktifkan.
  inactive,
}

/// Pilihan jawaban kuis, minimal 64 dp. Tidak memakai warna merah,
/// tanda silang, atau kata "Salah" (D-006). Status juga ditandai ikon dan
/// label, bukan warna saja.
class QuizOptionButton extends StatelessWidget {
  const QuizOptionButton({
    super.key,
    required this.label,
    required this.look,
    required this.onPressed,
  });

  final String label;
  final OptionLook look;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (IconData? icon, String? status, Color background, Color foreground) = switch (look) {
      OptionLook.normal => (null, null, scheme.surface, scheme.onSurface),
      OptionLook.tried => (Icons.replay_rounded, AppStrings.quizAlreadyTried,
          scheme.surfaceContainerHighest, scheme.onSurfaceVariant),
      OptionLook.chosen => (Icons.star_rounded, null, scheme.primaryContainer,
          scheme.onPrimaryContainer),
      OptionLook.revealed => (Icons.check_circle_rounded, AppStrings.quizRightAnswer,
          scheme.primaryContainer, scheme.onPrimaryContainer),
      OptionLook.inactive => (null, null, scheme.surface, scheme.onSurfaceVariant),
    };
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: status == null ? label : '$label. $status',
      excludeSemantics: true,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(kPrimaryButtonMinHeight),
          backgroundColor: background,
          foregroundColor: foreground,
          disabledBackgroundColor: background,
          disabledForegroundColor: foreground,
          side: BorderSide(
              color: look == OptionLook.revealed || look == OptionLook.chosen
                  ? scheme.primary
                  : scheme.outlineVariant,
              width: 2),
          // textStyle menggantikan gaya bawaan, jadi fontFamily wajib ditulis.
          textStyle: const TextStyle(
              fontFamily: AppTextStyles.fontFamily,
              fontSize: 20,
              fontWeight: FontWeight.w700),
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
        onPressed: onPressed,
        child: Row(children: [
          Expanded(child: Text(label)),
          if (icon != null) ...[
            const SizedBox(width: 8),
            Icon(icon, size: 28),
          ],
        ]),
      ),
    );
  }
}
