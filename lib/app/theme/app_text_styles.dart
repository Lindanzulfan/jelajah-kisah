import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Ukuran dasar teks cerita per jenjang dalam sp, sebelum dikali fontScale.
enum StoryTextLevel {
  a(28),
  b(24),
  c(20);

  const StoryTextLevel(this.baseSize);
  final double baseSize;
}

abstract final class AppTextStyles {
  static const String fontFamily = 'Andika';

  /// Gaya teks cerita: jenjang A 28, B 24, C 20 sp, dikali fontScale profil
  /// (1,0 / 1,2 / 1,4). Tinggi baris 1,5.
  static TextStyle story(StoryTextLevel level, {double fontScale = 1.0}) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: level.baseSize * fontScale,
      height: 1.5,
      color: AppColors.text,
    );
  }
}
