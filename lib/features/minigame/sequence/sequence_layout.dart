import 'dart:math';
import 'dart:ui';

/// Rasio tinggi : lebar kartu.
const double kSequenceCardAspect = 1.25;
const double _gap = 12;
const double _maxCardWidth = 180;

/// Letak slot jawaban (atas) dan kartu acak (bawah) untuk [count] kartu di
/// area [size]. Kartu dibuat sebesar mungkin, dengan 1 atau 2 baris per
/// bagian, supaya muat di HP potret, HP lanskap, dan tablet.
class SequenceLayout {
  SequenceLayout._(this.cardSize, this.slots, this.homes);

  factory SequenceLayout.of(Size size, int count) {
    var best = _grid(size, count, 1);
    if (count > 2) {
      final twoRows = _grid(size, count, 2);
      if (twoRows.width > best.width) best = twoRows;
    }
    final rows = best.rows;
    final cols = (count / rows).ceil();
    final card = Size(best.width, best.width * kSequenceCardAspect);
    final sectionHeight = size.height / 2;

    List<Rect> section(double top) {
      final gridHeight = rows * card.height + (rows - 1) * _gap;
      final y0 = top + (sectionHeight - gridHeight) / 2;
      return [
        for (var i = 0; i < count; i++)
          () {
            final row = i ~/ cols;
            final inRow = min(cols, count - row * cols);
            final rowWidth = inRow * card.width + (inRow - 1) * _gap;
            final x0 = (size.width - rowWidth) / 2;
            final col = i % cols;
            return Rect.fromLTWH(x0 + col * (card.width + _gap),
                y0 + row * (card.height + _gap), card.width, card.height);
          }(),
      ];
    }

    return SequenceLayout._(card, section(0), section(sectionHeight));
  }

  final Size cardSize;

  /// Slot ke-i untuk kartu ke-i dalam urutan benar.
  final List<Rect> slots;

  /// Tempat awal kartu ke-i dalam urutan acak.
  final List<Rect> homes;

  static ({int rows, double width}) _grid(Size size, int count, int rows) {
    final cols = max(1, (count / rows).ceil());
    final byWidth = (size.width - _gap * (cols + 1)) / cols;
    // Dua bagian (slot dan kartu), masing-masing [rows] baris.
    final byHeight =
        (size.height - _gap * (2 * rows + 2)) / (2 * rows) / kSequenceCardAspect;
    final width = max(0.0, min(_maxCardWidth, min(byWidth, byHeight)));
    return (rows: rows, width: width);
  }
}
