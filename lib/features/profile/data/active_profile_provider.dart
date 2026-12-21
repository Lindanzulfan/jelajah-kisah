import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/profile.dart';
import 'drift_profile_repository.dart';

/// Id profil yang sedang membaca (PRO-01). Null sebelum anak memilih profil.
/// Selama null, posisi baca, jawaban kuis, dan kartu tidak disimpan.
class ActiveProfileController extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String profileId) => state = profileId;

  void clear() => state = null;
}

final activeProfileIdProvider =
    NotifierProvider<ActiveProfileController, String?>(
        ActiveProfileController.new);

/// Data profil aktif, ikut berubah saat pengaturan profil disimpan.
final activeProfileProvider = StreamProvider<Profile?>((ref) {
  final id = ref.watch(activeProfileIdProvider);
  if (id == null) return Stream.value(null);
  return ref.watch(profileRepositoryProvider).watch(id);
});

/// Semua profil di perangkat, untuk layar pilih profil.
final profilesProvider = StreamProvider<List<Profile>>(
    (ref) => ref.watch(profileRepositoryProvider).watchAll());
