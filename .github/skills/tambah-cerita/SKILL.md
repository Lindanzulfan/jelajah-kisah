---
name: tambah-cerita
description: Mengubah naskah cerita rakyat menjadi folder cerita Jelajah Kisah (story.json, quiz.json, entri index.json, pendaftaran aset di pubspec.yaml) lalu menjalankan validator. Pakai saat pengguna memberi naskah cerita baru atau meminta menambah cerita ke aplikasi.
argument-hint: "[judul] [provinsi] [jenjang A/B/C]"
---
# Tambah Cerita

## Yang dibutuhkan dari pengguna
- Judul, provinsi asal, dan jenjang (A, B, atau C).
- Naskah cerita, atau sumber yang boleh dipakai sebagai acuan.
- Apakah ada narasi rekaman. Jika tidak, halaman memakai TTS.
- Halaman mana yang menjadi titik cabang, jika cerita ini bercabang.

Jika salah satu belum ada, tanyakan dulu. **Jangan mengarang fakta budaya atau versi cerita.**

## Langkah
1. Baca `docs/04-format-cerita.md` seluruhnya.
2. Tentukan `id` dari judul: huruf kecil dan tanda hubung, misalnya `malin-kundang`.
3. Pecah naskah menjadi halaman sesuai acuan jenjang di `docs/04-format-cerita.md` bagian 6. Satu halaman berisi satu adegan.
4. Tulis ulang kalimat sesuai jenjang. Untuk jenjang A dan B, kurangi deskripsi kekerasan tanpa mengubah inti cerita.
5. Buat `story.json`:
   - `words` per halaman. Tanpa `s` dan `e` jika belum ada audio.
   - 3–6 kata sulit di `dictionary` dengan arti yang sederhana.
   - Usulan hotspot, minimal 3 per cerita. Jika file Rive belum ada, pakai `sound` atau tulis di daftar aset yang dibutuhkan.
   - `characterCard` untuk tokoh utama.
   - Cabang dan mini-game hanya jika pengguna memintanya.
6. Buat `quiz.json` berisi 3–5 soal: minimal 1 `literal`, 1 `inferential`, dan 1 `reflective`. Setiap `hintPage` menunjuk halaman tempat jawabannya.
7. Tambahkan entri cerita di `assets/stories/index.json`. Tambahkan provinsi jika belum ada, dengan `mapX` dan `mapY` perkiraan.
8. Daftarkan semua subfolder cerita di `pubspec.yaml`.
9. Jalankan `dart run tool/validate_stories.dart --draft` dan perbaiki semua masalah selain file yang belum ada.
10. Buat `docs/konten/<id>.md` dengan susunan yang sama seperti `docs/konten/timun-mas.md`: tabel ringkas, catatan untuk peninjau, naskah per halaman dengan brief ilustrasi dan zona hotspot, kamus, kuis, dan daftar aset. Tambahkan baris cerita di `docs/konten/README.md`.
11. Perbarui tabel Konten di `docs/PROGRESS.md`. Status tinjauan pedagogi dan budaya: `belum`.
12. Laporkan:
    - Jumlah halaman dan kata per halaman.
    - Daftar aset yang masih dibutuhkan (ilustrasi per halaman, gambar kamus, kartu tokoh, audio, Rive), lengkap dengan nama file.
    - Bagian naskah yang perlu dicek peninjau budaya.

## Jangan
- Menyalin teks dari buku atau situs. Tulis ulang.
- Mengubah format data. Jika format tidak cukup, pakai skill `ubah-lingkup`.
- Menghapus atau menimpa cerita yang sudah ada.
