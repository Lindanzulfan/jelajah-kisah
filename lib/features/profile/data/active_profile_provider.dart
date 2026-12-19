import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Profil yang sedang membaca. Null sampai pemilihan profil dibuat di M6
/// (PRO-01). Selama null, posisi baca tidak disimpan.
class ActiveProfileController extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String profileId) => state = profileId;

  void clear() => state = null;
}

final activeProfileIdProvider =
    NotifierProvider<ActiveProfileController, String?>(
        ActiveProfileController.new);
