---
name: 'Database dan repository'
description: 'Tabel Drift, migrasi, dan pola repository. Pakai saat mengubah database atau lapisan data.'
applyTo: 'lib/core/database/**,lib/features/**/data/**'
---
# Database dan Repository

## Tabel Drift
| Tabel | Kolom |
|---|---|
| `profiles` | `id` (UUID), `nickname`, `avatarId`, `grade` (0 = TK, 1–6), `fontScale`, `narrationSpeed`, `createdAt` |
| `reading_progress` | `profileId`, `storyId`, `currentPageId`, `pathJson` (daftar halaman yang dilewati), `completedAt` (boleh null), `updatedAt`. Primary key: `profileId` + `storyId` |
| `quiz_attempts` | `id`, `profileId`, `storyId`, `questionId`, `selectedIndex`, `isCorrect` (null untuk soal reflektif), `attemptNo`, `answeredAt` |
| `collected_cards` | `profileId`, `cardId`, `storyId`, `collectedAt`. Primary key: `profileId` + `cardId` |

- Setiap perubahan tabel wajib menaikkan `schemaVersion` dan menambah langkah migrasi di `MigrationStrategy`.
- Setelah mengubah tabel, jalankan `dart run build_runner build --delete-conflicting-outputs`.
- Jangan menyimpan data di luar perangkat. Tidak ada tabel atau kolom untuk akun, token, atau sinkronisasi (D-001, D-002).

## Aturan turunan (dihitung, tidak disimpan)
- Jenjang awal dari kelas: TK → A, kelas 1–3 → B, kelas 4–6 → C. Logikanya di `features/profile/domain/reading_level.dart` (PRO-02).
- Provinsi dianggap selesai jika minimal satu ceritanya punya `completedAt` (BRD-01).
- Maksimal 6 profil per perangkat (PRO-01).

## Repository
```dart
abstract interface class StoryRepository {
  Future<Catalog> loadCatalog();
  Future<Story> loadStory(String storyId);
  Future<Quiz> loadQuiz(String storyId);
  /// Mengubah path relatif di story.json menjadi path aset lengkap.
  String assetPath(String storyId, String relativePath);
}

abstract interface class ProgressRepository {
  Future<ReadingProgress?> get(String profileId, String storyId);
  Future<void> savePage(String profileId, String storyId, String pageId, List<String> path);
  Future<void> markCompleted(String profileId, String storyId);
  Stream<List<ReadingProgress>> watchAll(String profileId);
}
```

- `ProfileRepository`, `QuizAttemptRepository`, dan `CardRepository` mengikuti pola yang sama: interface di file `*_repository.dart`, implementasi Drift di file yang sama atau `drift_*_repository.dart`.
- Repository mengembalikan model domain, bukan baris Drift.
- `CardRepository.collect` tidak menambah kartu yang sudah ada (KOL-01).
