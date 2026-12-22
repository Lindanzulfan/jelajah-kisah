// Aturan mini-game urutkan kejadian (BCA-06). Dart murni.
//
// Mini-game tidak bisa gagal: tidak ada skor, timer, atau batas percobaan.
// Kartu keliru hanya bergoyang. Setelah 3 kali keliru sejak kartu benar
// terakhir, kartu benar berikutnya menyala sebagai petunjuk.

import 'dart:math';

/// Jumlah ketukan keliru sebelum petunjuk menyala.
const int kSequenceHintAfter = 3;

enum SequenceOutcome {
  /// Kartu benar, pindah ke slot berikutnya.
  placed,

  /// Kartu benar terakhir. Urutan selesai.
  done,

  /// Bukan kartu berikutnya. Kartu bergoyang pelan.
  wrong,

  /// Kartu sudah ditempatkan, tidak dikenal, atau mini-game sudah selesai.
  ignored,
}

class SequenceSession {
  const SequenceSession._(this.correctOrder, this.placedCount, this.wrongStreak);

  SequenceSession(List<String> correctOrder)
      : this._(List.unmodifiable(correctOrder), 0, 0);

  final List<String> correctOrder;

  /// Jumlah kartu yang sudah ada di slot.
  final int placedCount;

  /// Ketukan keliru sejak kartu benar terakhir.
  final int wrongStreak;

  bool get isDone => placedCount >= correctOrder.length;

  /// Id kartu yang harus diketuk berikutnya. Null jika selesai.
  String? get expected => isDone ? null : correctOrder[placedCount];

  /// Kartu yang menyala sebagai petunjuk. Null jika belum perlu.
  String? get hintId => wrongStreak >= kSequenceHintAfter ? expected : null;

  bool isPlaced(String id) {
    final index = correctOrder.indexOf(id);
    return index >= 0 && index < placedCount;
  }

  (SequenceSession, SequenceOutcome) tap(String id) {
    if (isDone || !correctOrder.contains(id) || isPlaced(id)) {
      return (this, SequenceOutcome.ignored);
    }
    if (id != expected) {
      return (
        SequenceSession._(correctOrder, placedCount, wrongStreak + 1),
        SequenceOutcome.wrong,
      );
    }
    final next = SequenceSession._(correctOrder, placedCount + 1, 0);
    return (next, next.isDone ? SequenceOutcome.done : SequenceOutcome.placed);
  }
}

/// Urutan awal kartu di layar. Untuk 2 kartu atau lebih, hasilnya tidak
/// pernah sama dengan urutan benar, supaya anak tetap perlu mengurutkan.
List<String> shuffledOrder(List<String> correctOrder, Random random) {
  final ids = [...correctOrder];
  if (ids.length < 2) return ids;
  do {
    ids.shuffle(random);
  } while (_sameOrder(ids, correctOrder));
  return ids;
}

bool _sameOrder(List<String> a, List<String> b) {
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
