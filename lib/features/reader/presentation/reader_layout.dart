import 'package:flutter/widgets.dart';

import '../../../core/layout/window_size.dart';

/// Susunan halaman pembaca (reader.instructions.md, tata letak pembaca).
enum ReaderArrangement {
  /// Ilustrasi di atas, teks di bawah.
  stacked,

  /// Ilustrasi kiri sekitar 60%, teks kanan.
  sideBySide,

  /// Seperti buku terbuka: ilustrasi di halaman kiri, teks di halaman kanan.
  book,
}

@immutable
class ReaderLayout {
  const ReaderLayout({
    required this.arrangement,
    required this.textScale,
    required this.illustrationFlex,
    required this.textFlex,
  });

  final ReaderArrangement arrangement;

  /// Pengali ukuran huruf cerita di atas `fontScale` profil.
  final double textScale;
  final int illustrationFlex;
  final int textFlex;
}

/// Sisi terpendek layar tablet. HP lanskap (misalnya 640�360) lebarnya
/// masuk kelas medium, tetapi tetap HP, jadi hurufnya tidak dibesarkan.
const double kTabletShortestSide = 600;

/// Tata letak pembaca dari ukuran layar ([MediaQuery.sizeOf]).
/// - HP: potret bertumpuk, lanskap ilustrasi kiri 60%.
/// - Tablet (medium): seperti HP, ilustrasi dan huruf lebih besar.
/// - Tablet expanded lanskap: buku terbuka. Expanded potret memakai
///   susunan medium, karena dua halaman berdampingan terlalu sempit.
ReaderLayout readerLayoutFor(Size size) {
  final landscape = size.width > size.height;
  final large = size.shortestSide >= kTabletShortestSide;
  final window = windowSizeForWidth(size.width);
  if (large && window == WindowSize.expanded && landscape) {
    return const ReaderLayout(
        arrangement: ReaderArrangement.book,
        textScale: 1.25,
        illustrationFlex: 1,
        textFlex: 1);
  }
  if (landscape) {
    return ReaderLayout(
        arrangement: ReaderArrangement.sideBySide,
        textScale: large ? 1.15 : 1.0,
        illustrationFlex: 6,
        textFlex: 4);
  }
  return ReaderLayout(
      arrangement: ReaderArrangement.stacked,
      textScale: large ? 1.25 : 1.0,
      illustrationFlex: large ? 6 : 5,
      textFlex: 5);
}
