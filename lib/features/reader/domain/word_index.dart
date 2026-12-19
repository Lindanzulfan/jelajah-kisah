// Indeks kata aktif untuk sorotan (BCA-01). Dart murni.

import '../../story/domain/story.dart';

/// Indeks kata yang sedang dibacakan pada [positionMs] audio, memakai
/// binary search pada `s` setiap kata.
///
/// - Sebelum kata pertama: -1.
/// - Di jeda antar kata: kata sebelumnya tetap menyala, supaya sorotan tidak
///   berkedip.
/// - Setelah `e` kata terakhir: -1.
/// Kata harus urut naik dan punya `s` dan `e` (aturan validasi 7).
int wordIndexAt(List<Word> words, int positionMs) {
  if (words.isEmpty) return -1;
  final last = words.last;
  if (positionMs >= (last.endMs ?? 0)) return -1;
  var lo = 0, hi = words.length - 1, found = -1;
  while (lo <= hi) {
    final mid = (lo + hi) >> 1;
    if ((words[mid].startMs ?? 0) <= positionMs) {
      found = mid;
      lo = mid + 1;
    } else {
      hi = mid - 1;
    }
  }
  return found;
}

/// Indeks kata pada [offset] karakter, jika kata ke-i mulai di
/// `wordOffsets[i]`. Dipakai untuk progres TTS dan ketukan pada teks.
int wordIndexAtOffset(List<int> wordOffsets, int offset) {
  if (wordOffsets.isEmpty || offset < 0) return -1;
  var lo = 0, hi = wordOffsets.length - 1, found = -1;
  while (lo <= hi) {
    final mid = (lo + hi) >> 1;
    if (wordOffsets[mid] <= offset) {
      found = mid;
      lo = mid + 1;
    } else {
      hi = mid - 1;
    }
  }
  return found;
}

/// Offset karakter awal setiap kata saat teks digabung dengan spasi
/// (sama seperti `StoryPage.text`).
List<int> wordOffsetsOf(List<Word> words) {
  final offsets = <int>[];
  var cursor = 0;
  for (final w in words) {
    offsets.add(cursor);
    cursor += w.text.length + 1;
  }
  return offsets;
}
