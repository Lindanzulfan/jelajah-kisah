import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../profile/data/active_profile_provider.dart';
import '../../profile/data/drift_profile_repository.dart';
import '../../profile/domain/profile_repository.dart';
import '../domain/reader_settings.dart';

/// Pengaturan baca yang sedang dipakai (BCA-02, BCA-07). Ukuran huruf dan
/// kecepatan diambil dari profil aktif dan disimpan ke kolom `fontScale` dan
/// `narrationSpeed`. Mode baca hanya di memori, karena tabel profiles tidak
/// punya kolomnya.
class ReaderSettingsController extends Notifier<ReaderSettings> {
  @override
  ReaderSettings build() {
    final profile = ref.watch(activeProfileProvider).value;
    final mode = stateOrNull?.mode ?? ReadingMode.readAloud;
    if (profile == null) {
      return stateOrNull ?? const ReaderSettings();
    }
    return ReaderSettings(
      mode: mode,
      fontScale: fontScaleLevelOf(profile.fontScale),
      speed: narrationSpeedOf(profile.narrationSpeed),
    );
  }

  void setMode(ReadingMode mode) => state = state.copyWith(mode: mode);

  void setFontScale(FontScaleLevel level) {
    state = state.copyWith(fontScale: level);
    _persist((repo, id) => repo.updateReadingSettings(id, fontScale: level.factor));
  }

  void setSpeed(NarrationSpeed speed) {
    state = state.copyWith(speed: speed);
    _persist((repo, id) =>
        repo.updateReadingSettings(id, narrationSpeed: speed.multiplier));
  }

  void _persist(Future<void> Function(ProfileRepository repo, String id) save) {
    final id = ref.read(activeProfileIdProvider);
    if (id == null) return;
    unawaited(save(ref.read(profileRepositoryProvider), id).catchError((Object e) {
      // Gagal menyimpan tidak boleh mengganggu anak membaca.
      debugPrint('Gagal menyimpan pengaturan baca: $e');
    }));
  }
}

/// Tingkat ukuran huruf terdekat dari nilai yang tersimpan.
FontScaleLevel fontScaleLevelOf(double factor) => FontScaleLevel.values.reduce(
    (a, b) => (a.factor - factor).abs() <= (b.factor - factor).abs() ? a : b);

/// Kecepatan narasi terdekat dari nilai yang tersimpan.
NarrationSpeed narrationSpeedOf(double multiplier) => NarrationSpeed.values.reduce(
    (a, b) => (a.multiplier - multiplier).abs() <= (b.multiplier - multiplier).abs()
        ? a
        : b);

final readerSettingsProvider =
    NotifierProvider<ReaderSettingsController, ReaderSettings>(
        ReaderSettingsController.new);
