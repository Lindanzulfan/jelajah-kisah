// Pemutar suara pendek untuk hotspot dan pengucapan kamus. Dart murni.

abstract interface class SoundPlayer {
  /// Memutar satu file suara aset. Suara sebelumnya dihentikan.
  /// Kegagalan dicatat, tidak dilempar, supaya anak tetap bisa membaca.
  Future<void> play(String assetPath);

  Future<void> stop();

  Future<void> dispose();
}
