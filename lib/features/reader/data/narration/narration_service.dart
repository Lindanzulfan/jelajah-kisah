import 'package:flutter/foundation.dart';

import '../../../story/domain/story.dart';
import '../../domain/reader_settings.dart';

/// Narasi satu halaman (BCA-01). Implementasi: [AudioFileNarration] untuk
/// halaman dengan `audio`, [TtsNarration] untuk halaman tanpa audio (D-004).
abstract interface class NarrationService {
  /// Indeks kata yang sedang dibacakan. -1 jika tidak ada.
  ValueListenable<int> get activeWordIndex;

  /// Selesai saat narasi halaman selesai atau dihentikan.
  /// Melempar [NarrationFailure] jika narasi tidak bisa diputar.
  Future<void> playPage(StoryPage page);

  Future<void> pause();
  Future<void> resume();
  Future<void> stop();
  Future<void> setSpeed(NarrationSpeed speed);

  /// Untuk kata kamus, pilihan cabang, dan soal kuis.
  Future<void> speak(String text);

  Future<void> dispose();
}

class NarrationFailure implements Exception {
  const NarrationFailure(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => 'NarrationFailure: $message${cause == null ? '' : ' ($cause)'}';
}
