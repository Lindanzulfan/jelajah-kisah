import 'package:material_ui/material_ui.dart';

/// Palet warna aplikasi. Tidak ada merah untuk menandai kesalahan (D-006).
abstract final class AppColors {
  static const Color primary = Color(0xFF1E6F5C); // hijau daun
  static const Color secondary = Color(0xFFE29E21); // kuning kunyit
  static const Color background = Color(0xFFFFF8EC); // kertas krem
  static const Color surface = Color(0xFFFFFFFF);
  static const Color text = Color(0xFF2B2118); // cokelat tua, kontras AA di atas krem

  /// Dipakai untuk pesan "belum tepat" dan error. Sengaja bukan merah.
  static const Color gentleAttention = Color(0xFF8A5A00);
}
