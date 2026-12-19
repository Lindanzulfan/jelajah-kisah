// Navigasi halaman di pembaca. Fungsi murni, Dart murni.
//
// Posisi baca disimpan sebagai daftar halaman yang dilewati. Halaman sekarang
// adalah elemen terakhir. Tombol Kembali mengikuti daftar ini, termasuk
// setelah memilih cabang (BCA-05).

import '../../story/domain/story.dart';

/// Posisi awal: hanya startPage.
List<String> startPath(Story story) => List.unmodifiable([story.startPage]);

/// Halaman berikutnya lewat `next`. Null jika halaman ini choice atau end.
List<String>? goNext(Story story, List<String> path) {
  final next = story.pages[path.last]?.next;
  if (next == null || !story.pages.containsKey(next)) return null;
  return List.unmodifiable([...path, next]);
}

/// Memilih cabang ke-[optionIndex]. Null jika halaman ini bukan choice atau
/// indeksnya di luar jumlah pilihan.
List<String>? choose(Story story, List<String> path, int optionIndex) {
  final options = story.pages[path.last]?.choice?.options;
  if (options == null || optionIndex < 0 || optionIndex >= options.length) {
    return null;
  }
  final target = options[optionIndex].next;
  if (!story.pages.containsKey(target)) return null;
  return List.unmodifiable([...path, target]);
}

/// Kembali satu halaman. Null jika sudah di halaman pertama.
List<String>? goBack(List<String> path) {
  if (path.length <= 1) return null;
  return List.unmodifiable(path.sublist(0, path.length - 1));
}

/// Memulihkan posisi tersimpan (BCA-08). Jika cerita sudah berubah sehingga
/// jalur lama tidak cocok lagi, mulai dari awal.
List<String> restorePath(Story story, List<String> saved) {
  if (saved.isEmpty || saved.first != story.startPage) return startPath(story);
  for (var i = 1; i < saved.length; i++) {
    final page = story.pages[saved[i - 1]];
    final allowed = <String?>{
      page?.next,
      ...?page?.choice?.options.map((o) => o.next),
    };
    if (!allowed.contains(saved[i]) || !story.pages.containsKey(saved[i])) {
      return startPath(story);
    }
  }
  return List.unmodifiable(saved);
}
