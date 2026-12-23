---
name: kerjakan-milestone
description: Mengerjakan, melanjutkan, atau menyelesaikan satu milestone prototipe Jelajah Kisah (M0 sampai M8) sesuai PRD, lalu menjalankan test dan memperbarui docs/PROGRESS.md. Pakai saat pengguna meminta mulai koding, lanjut milestone, atau mengerjakan fitur yang ada di daftar milestone.
argument-hint: "[M0-M8] [catatan tambahan]"
---
# Kerjakan Milestone

## Langkah

1. **Tentukan milestone.** Pakai argumen dari pengguna. Jika tidak ada, pakai "Milestone aktif" di `docs/PROGRESS.md`.
2. **Baca konteks** sebelum menulis kode:
   - `docs/PROGRESS.md`: status, log sesi terakhir, masalah terbuka.
   - `docs/DECISIONS.md`: keputusan berlaku dan yang ditunda.
   - Baris kebutuhan PRD untuk milestone ini di `docs/02-PRD.md` bagian 6 (lihat tabel di bawah).
   - Dokumen tambahan di kolom "Baca juga".
3. **Cek urutan.** Jika milestone sebelumnya belum `selesai`, beri tahu pengguna dan tanyakan apakah tetap lanjut.
4. **Tulis rencana singkat** di chat: file yang dibuat atau diubah, test yang ditulis, dan kode PRD yang dipenuhi. Jika rencana butuh sesuatu di luar ruang lingkup `AGENTS.md` bagian 3 atau bertentangan dengan `docs/DECISIONS.md`, berhenti dan tanyakan. Selain itu, lanjutkan.
5. **Kerjakan dalam langkah kecil.** Setelah setiap bagian, jalankan `flutter analyze` dan test yang terkait.
6. **Tulis test** dengan nama diawali kode PRD, misalnya `test('BCA-05: ...')`.
7. **Verifikasi akhir:** jalankan `flutter analyze`, `flutter test`, dan `dart run tool/validate_stories.dart` jika menyentuh cerita atau parser. Perbaiki sampai lulus.
8. **Cek kriteria "Selesai jika"** milestone di `docs/PROGRESS.md`. Kriteria yang butuh HP sungguhan (performa, selisih sorotan kata) tidak bisa dicek agent. Tandai sebagai "perlu dicek pemilik proyek di HP".
9. **Perbarui `docs/PROGRESS.md`:** status milestone, kolom File utama, Test, dan Status di tabel pelacakan, lalu tambah entri log sesi.
10. **Laporkan:** apa yang selesai, hasil setiap perintah, apa yang belum, dan apa yang perlu dicoba pemilik proyek di HP.

## Peta milestone

| Milestone | Kode PRD | Baca juga |
|---|---|---|
| M0 Setup | - | `docs/03-tech-stack.md` bagian 0, `.github/instructions/dependencies.instructions.md`, `.github/instructions/android.instructions.md`, blok `pubspec.yaml` di `docs/konten/README.md` |
| M1 Format cerita | - | `docs/04-format-cerita.md` seluruhnya. Semua cerita di `assets/stories/` harus lulus `dart run tool/validate_stories.dart --draft`. |
| M2 Pembaca dasar | BCA-05, BCA-08 | Flow 3 di `docs/01-user-flow.md` |
| M3 Narasi | BCA-01, BCA-02, BCA-07 | `.github/instructions/reader.instructions.md` |
| M4 Kamus dan hotspot | BCA-03, BCA-04 | `.github/instructions/reader.instructions.md` |
| M5 Kuis dan kartu | KUI-01, KUI-02, KUI-03, KOL-01 | `.github/instructions/quiz-minigame.instructions.md` |
| M6 Profil, peta, Rak Buku | BRD-01, BRD-03, BRD-05, PRO-01, PRO-02 | Flow 2 di `docs/01-user-flow.md`, `.github/instructions/ui-anak.instructions.md` |
| M7 Mini-game | BCA-06 | `.github/instructions/quiz-minigame.instructions.md` |
| M8 Rapikan | PRD bagian 5.1 dan 7 | `docs/03-tech-stack.md` bagian 6 dan 7 |

## Jangan
- Mengerjakan dua milestone sekaligus tanpa diminta.
- Menandai kebutuhan `selesai` tanpa test yang namanya memuat kodenya.
- Mengubah `docs/DECISIONS.md` atau ruang lingkup di PRD. Pakai skill `ubah-lingkup` untuk itu.
