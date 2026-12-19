import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/reader_settings.dart';

/// Pengaturan baca yang sedang dipakai (BCA-02, BCA-07). Disimpan di memori
/// saja sampai profil dibuat di M6. Setelah itu ukuran huruf dan kecepatan
/// diambil dari kolom `fontScale` dan `narrationSpeed` di tabel profiles.
class ReaderSettingsController extends Notifier<ReaderSettings> {
  @override
  ReaderSettings build() => const ReaderSettings();

  void setMode(ReadingMode mode) => state = state.copyWith(mode: mode);

  void setFontScale(FontScaleLevel level) =>
      state = state.copyWith(fontScale: level);

  void setSpeed(NarrationSpeed speed) => state = state.copyWith(speed: speed);
}

final readerSettingsProvider =
    NotifierProvider<ReaderSettingsController, ReaderSettings>(
        ReaderSettingsController.new);
