// Jenjang baca turunan dari kelas (PRO-02) dan label Tantangan (BRD-03).
// Dart murni.

import '../../story/domain/catalog.dart';

/// Kelas terendah dan tertinggi. 0 berarti TK.
const int kMinGrade = 0;
const int kMaxGrade = 6;

/// PRO-02: TK → A, kelas 1–3 → B, kelas 4–6 → C.
StoryLevel readingLevelForGrade(int grade) {
  if (grade < kMinGrade || grade > kMaxGrade) {
    throw ArgumentError.value(grade, 'grade', 'harus $kMinGrade–$kMaxGrade');
  }
  if (grade == 0) return StoryLevel.a;
  if (grade <= 3) return StoryLevel.b;
  return StoryLevel.c;
}

/// BRD-03: cerita di atas jenjang anak diberi label Tantangan. Cerita tetap
/// bisa dibuka (D-005).
bool isChallenge({required StoryLevel story, required StoryLevel reader}) =>
    story.index > reader.index;
