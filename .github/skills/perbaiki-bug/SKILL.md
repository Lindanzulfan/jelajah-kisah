---
name: perbaiki-bug
description: Memperbaiki bug di prototipe Jelajah Kisah dengan cara mereproduksinya lewat test lebih dulu, lalu membuat perbaikan sekecil mungkin. Pakai saat pengguna melaporkan error, crash, tampilan salah, atau perilaku yang tidak sesuai PRD.
argument-hint: "[deskripsi bug atau pesan error]"
---
# Perbaiki Bug

## Langkah
1. **Pahami laporan.** Jika belum jelas, tanyakan: layar mana, langkah apa yang dilakukan, apa yang terjadi, apa yang diharapkan, di HP atau tablet, dan pesan error lengkapnya.
2. **Cek apakah ini memang bug.** Bandingkan dengan PRD, `docs/01-user-flow.md`, dan `docs/DECISIONS.md`. Jika perilaku sekarang sudah sesuai dokumen dan pengguna ingin perilaku lain, ini perubahan lingkup. Pakai skill `ubah-lingkup`.
3. **Cari penyebab.** Baca kode terkait dan jelaskan penyebabnya dalam 1–3 kalimat sebelum mengubah apa pun.
4. **Tulis test yang gagal** dan membuktikan bug. Beri kode PRD di nama test jika bug menyangkut sebuah kebutuhan. Jalankan dan pastikan test itu memang gagal.
5. **Perbaiki sekecil mungkin.** Jangan merapikan kode lain di sekitarnya.
6. **Verifikasi:** test baru lulus, lalu jalankan `flutter analyze` dan `flutter test`.
7. **Catat** di log sesi `docs/PROGRESS.md`. Jika bug menyangkut hal yang belum terselesaikan, tambahkan ke Masalah Terbuka.
8. **Laporkan** penyebab, perbaikan, test yang ditambahkan, dan cara pengguna mengecek di HP.

Jika bug hanya muncul di HP sungguhan (performa, TTS, audio) dan tidak bisa direproduksi lewat test, jelaskan dugaan penyebabnya, tambahkan `debugPrint` yang membantu diagnosis, dan minta pengguna menjalankan `flutter run` lalu mengirim log-nya.

## Jangan
- Menghapus atau melemahkan test supaya lulus.
- Menangkap error lalu mengabaikannya tanpa penanganan yang jelas.
