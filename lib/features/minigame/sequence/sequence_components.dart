import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';

/// Satu kartu kejadian. Gambar di atas jika ada, label di bawah. Tanpa
/// gambar, label ditaruh di tengah.
class SequenceCard extends PositionComponent {
  SequenceCard({required this.id, required this.label, this.sprite})
      : super(anchor: Anchor.center);

  final String id;
  final String label;
  final Sprite? sprite;

  /// Menyala sebagai petunjuk setelah 3 kali keliru.
  bool hinted = false;
  bool placed = false;
  bool _shaking = false;

  /// Urutan keliru: kartu bergoyang pelan ke kiri-kanan, lalu kembali ke
  /// tempatnya. Tidak ada warna merah atau tanda silang (D-006).
  void shake() {
    if (_shaking) return;
    _shaking = true;
    final dx = size.x * 0.06;
    add(SequenceEffect(
      [
        MoveByEffect(Vector2(dx, 0), EffectController(duration: 0.08)),
        MoveByEffect(Vector2(-2 * dx, 0), EffectController(duration: 0.16)),
        MoveByEffect(Vector2(dx, 0), EffectController(duration: 0.08)),
      ],
      onComplete: () => _shaking = false,
    ));
  }

  /// Kartu benar pindah ke slotnya.
  void moveTo(Vector2 center) {
    add(MoveToEffect(center, EffectController(duration: 0.3, curve: Curves.easeOut)));
  }

  /// Denyut pendek saat petunjuk muncul. Sengaja berhenti sendiri, supaya
  /// mesin game bisa berhenti saat tidak ada animasi.
  void pulse() {
    add(ScaleEffect.to(
        Vector2.all(1.08),
        EffectController(duration: 0.25, reverseDuration: 0.25, repeatCount: 2)));
  }

  @override
  void render(Canvas canvas) {
    final rect = size.toRect();
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(size.x * 0.12));
    final highlight = hinted && !placed;
    canvas.drawRRect(
        rrect,
        Paint()
          ..color = highlight ? const Color(0xFFFFF1CF) : AppColors.surface);
    canvas.drawRRect(
        rrect.deflate(highlight ? 3 : 1.5),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = highlight ? 6 : 3
          ..color = highlight
              ? AppColors.secondary
              : placed
                  ? AppColors.primary
                  : const Color(0xFFB9C4BE));

    final padding = size.x * 0.08;
    final image = sprite;
    if (image != null) {
      final imageSize = size.x - 2 * padding;
      image.render(canvas,
          position: Vector2(padding, padding), size: Vector2.all(imageSize));
      _renderLabel(canvas, Vector2(size.x / 2, (imageSize + padding + size.y) / 2));
    } else {
      _renderLabel(canvas, size / 2);
    }
  }

  void _renderLabel(Canvas canvas, Vector2 center) {
    final maxWidth = size.x * 0.86;
    var fontSize = (size.x * 0.2).clamp(14.0, 26.0);
    late TextPaint paint;
    while (true) {
      paint = TextPaint(
          style: TextStyle(
              fontFamily: AppTextStyles.fontFamily,
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
              color: AppColors.text));
      if (fontSize <= 12 || paint.getLineMetrics(label).width <= maxWidth) break;
      fontSize -= 1;
    }
    paint.render(canvas, label, center, anchor: Anchor.center);
  }
}

/// Slot bernomor tempat kartu diletakkan.
class SequenceSlot extends PositionComponent {
  SequenceSlot({required this.number});

  final int number;

  @override
  void render(Canvas canvas) {
    final rrect = RRect.fromRectAndRadius(size.toRect(), Radius.circular(size.x * 0.12));
    canvas.drawRRect(rrect, Paint()..color = const Color(0xFFEDE4D3));
    TextPaint(
            style: TextStyle(
                fontFamily: AppTextStyles.fontFamily,
                fontSize: (size.x * 0.35).clamp(18.0, 48.0),
                fontWeight: FontWeight.w700,
                color: const Color(0xFF6B5D4F)))
        .render(canvas, '$number', size / 2, anchor: Anchor.center);
  }
}
