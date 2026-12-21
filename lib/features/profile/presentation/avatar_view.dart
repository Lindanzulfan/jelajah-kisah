import 'package:material_ui/material_ui.dart';

/// Gambar avatar profil. File `assets/images/avatars/<id>.webp` belum ada,
/// jadi sementara tampil ikon dan warna yang berbeda per avatar.
class AvatarView extends StatelessWidget {
  const AvatarView({super.key, required this.avatarId, this.size = 72});

  final String avatarId;
  final double size;

  static const _icons = [
    Icons.pets_rounded,
    Icons.cruelty_free_rounded,
    Icons.emoji_nature_rounded,
    Icons.forest_rounded,
    Icons.local_florist_rounded,
    Icons.sailing_rounded,
    Icons.rocket_launch_rounded,
    Icons.star_rounded,
    Icons.wb_sunny_rounded,
    Icons.music_note_rounded,
    Icons.sports_soccer_rounded,
    Icons.palette_rounded,
  ];

  // Tanpa merah (D-006). Semua cukup gelap untuk ikon putih.
  static const _colors = [
    Color(0xFF1E6F5C),
    Color(0xFF8A5A00),
    Color(0xFF3B5BA9),
    Color(0xFF6A4C93),
    Color(0xFF00707A),
    Color(0xFF4F6D1F),
  ];

  int get _index {
    final n = int.tryParse(avatarId.split('-').last) ?? 1;
    return (n - 1).clamp(0, _icons.length - 1);
  }

  @override
  Widget build(BuildContext context) {
    final i = _index;
    final fallback = DecoratedBox(
      decoration: BoxDecoration(color: _colors[i % _colors.length], shape: BoxShape.circle),
      child: Center(child: Icon(_icons[i], size: size * 0.55, color: Colors.white)),
    );
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return SizedBox.square(
      dimension: size,
      child: ClipOval(
        child: Image.asset(
          'assets/images/avatars/$avatarId.webp',
          cacheWidth: (size * dpr).round(),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => fallback,
        ),
      ),
    );
  }
}
