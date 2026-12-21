// Penyimpanan profil lokal (PRO-01). Dart murni.

import 'profile.dart';

abstract interface class ProfileRepository {
  /// Semua profil, urut dari yang paling dulu dibuat.
  Stream<List<Profile>> watchAll();

  Stream<Profile?> watch(String id);

  Future<Profile?> get(String id);

  /// Membuat profil baru. Melempar [ProfileLimitException] jika sudah ada
  /// [kMaxProfiles] profil, dan [ArgumentError] jika data tidak sah.
  Future<Profile> create({
    required String nickname,
    required String avatarId,
    required int grade,
  });

  /// Menyimpan ukuran huruf dan kecepatan narasi profil (BCA-07).
  Future<void> updateReadingSettings(
    String id, {
    double? fontScale,
    double? narrationSpeed,
  });
}
