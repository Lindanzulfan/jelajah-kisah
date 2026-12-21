// Profil anak yang dibuat lokal di perangkat (PRO-01, D-001). Dart murni.

import '../../story/domain/catalog.dart';
import 'reading_level.dart';

/// Batas profil per perangkat (PRO-01).
const int kMaxProfiles = 6;

/// Panjang maksimal nama panggilan.
const int kMaxNicknameLength = 16;

/// Avatar bawaan: `avatar-01` sampai `avatar-12`.
const int kAvatarCount = 12;

final List<String> avatarIds = List.unmodifiable([
  for (var i = 1; i <= kAvatarCount; i++) 'avatar-${i.toString().padLeft(2, '0')}',
]);

class Profile {
  const Profile({
    required this.id,
    required this.nickname,
    required this.avatarId,
    required this.grade,
    required this.createdAt,
    this.fontScale = 1.0,
    this.narrationSpeed = 1.0,
  });

  final String id;
  final String nickname;
  final String avatarId;

  /// 0 = TK, 1–6 = kelas.
  final int grade;
  final double fontScale;
  final double narrationSpeed;
  final DateTime createdAt;

  StoryLevel get readingLevel => readingLevelForGrade(grade);
}

/// Nama panggilan dirapikan, atau null jika kosong.
String? normalizeNickname(String raw) {
  final value = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (value.isEmpty) return null;
  return value.length > kMaxNicknameLength
      ? value.substring(0, kMaxNicknameLength).trimRight()
      : value;
}

/// Dilempar saat sudah ada [kMaxProfiles] profil.
class ProfileLimitException implements Exception {
  const ProfileLimitException();

  @override
  String toString() => 'ProfileLimitException: maksimal $kMaxProfiles profil';
}
