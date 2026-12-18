---
name: cek-prd
description: Memeriksa perubahan kode yang belum di-commit terhadap PRD, ruang lingkup prototipe, keputusan di docs/DECISIONS.md, dan aturan proyek, tanpa mengubah file. Pakai sebelum commit, setelah sesi vibecoding panjang, atau saat pengguna bertanya apakah kode masih sesuai PRD.
argument-hint: "[opsional: folder atau file]"
---
# Cek Kesesuaian dengan PRD

Skill ini hanya membaca dan melaporkan. **Jangan mengubah file apa pun.**

## Langkah

1. Kumpulkan file yang berubah:
   ```bash
   git status --porcelain
   git diff --stat HEAD
   ```
   Jika pengguna memberi folder atau file, periksa itu saja.
2. Baca `AGENTS.md` bagian 3, `docs/DECISIONS.md`, dan baris PRD untuk kode kebutuhan yang disentuh perubahan.
3. Jalankan pemeriksaan otomatis:
   ```bash
   # Jaringan, analitik, iklan (D-002, D-007)
   grep -rnE "package:(http|dio|firebase_|google_mobile_ads)|HttpClient|WebSocket" lib/ pubspec.yaml
   grep -n "android.permission.INTERNET" android/app/src/main/AndroidManifest.xml
   # Teks UI di luar app_strings.dart
   grep -rnE "Text\(\s*['\"]" lib/ --include=*.dart | grep -v "core/strings/app_strings.dart"
   # Widget membaca aset atau database langsung
   grep -rnE "rootBundle|AppDatabase\(" lib/features/*/presentation/
   # Warna merah di kuis (D-006)
   grep -rnE "Colors\.red|redAccent" lib/features/quiz/
   # Akun dan login (D-001)
   grep -rniE "login|password|otp|signIn|auth" lib/
   ```
4. Untuk setiap kebutuhan berstatus `selesai` di `docs/PROGRESS.md`, pastikan ada test yang namanya memuat kodenya:
   ```bash
   grep -rn "BCA-01:" test/ integration_test/
   ```
5. Baca diff dan periksa hal yang tidak bisa dicek grep:
   - Aturan UX di `.github/instructions/ui-anak.instructions.md` dan `quiz-minigame.instructions.md`.
   - Struktur folder dan arah dependensi di `AGENTS.md` bagian 7.
   - Perilaku yang berbeda dari PRD atau `docs/01-user-flow.md`.
6. Jalankan `flutter analyze` dan `flutter test`.

## Format laporan

```
## Hasil cek PRD

Ringkasan: X masalah wajib diperbaiki, Y saran.

| Tingkat | File:baris | Aturan yang dilanggar | Saran perbaikan |
|---|---|---|---|
| Wajib | lib/features/quiz/presentation/quiz_screen.dart:42 | D-006: jawaban keliru memakai Colors.red | Pakai warna netral dari app_colors.dart |

Kebutuhan PRD tanpa test: ...
Hasil flutter analyze: ...
Hasil flutter test: ...
Yang sudah diperiksa dan aman: ...
```

Tingkat **Wajib** untuk pelanggaran ruang lingkup, `docs/DECISIONS.md`, atau aturan keamanan anak. Tingkat **Saran** untuk gaya kode dan struktur. Hasil grep bisa keliru, jadi periksa setiap temuan sebelum melaporkannya.
