import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// Tinggi minimum tombol utama (Lanjut, Putar, pilihan cabang, jawaban kuis).
const double kPrimaryButtonMinHeight = 64;

abstract final class AppTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.surface,
      onSurface: AppColors.text,
      // Jangan pakai merah untuk kesalahan (D-006).
      error: AppColors.gentleAttention,
    );

    const buttonSize = Size(88, kPrimaryButtonMinHeight);
    // textStyle tombol menggantikan gaya bawaan, jadi fontFamily wajib ditulis.
    const buttonText = TextStyle(
      fontFamily: AppTextStyles.fontFamily,
      fontSize: 22,
      fontWeight: FontWeight.w700,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: AppTextStyles.fontFamily,
      scaffoldBackgroundColor: AppColors.background,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: buttonSize,
          textStyle: buttonText,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: buttonSize,
          textStyle: buttonText,
        ),
      ),
      // Tombol sekunder (Baca sendiri, Kembali, Baca lagi) sama besar dengan
      // tombol utama, supaya mudah dibaca dan diketuk anak.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: buttonSize,
          textStyle: buttonText,
        ),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        height: 80,
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        iconTheme: WidgetStatePropertyAll(IconThemeData(size: 32)),
      ),
    );
  }
}
