---
name: catat-progres
description: Memperbarui docs/PROGRESS.md di akhir sesi kerja (status milestone, pelacakan kebutuhan PRD, konten, masalah terbuka, log sesi) supaya sesi chat berikutnya tetap punya konteks. Pakai saat pengguna ingin menyudahi sesi, sebelum commit, atau saat pengguna meminta mencatat progres.
---
# Catat Progres

## Langkah
1. Kumpulkan apa yang berubah di sesi ini:
   ```bash
   git status --porcelain
   git diff --stat HEAD
   git log --oneline -5
   ```
2. Jalankan `flutter analyze` dan `flutter test`, lalu catat hasilnya. Jangan menulis "lulus" tanpa menjalankannya.
3. Perbarui `docs/PROGRESS.md`:
   - **Status Sekarang:** milestone aktif, tanggal hari ini, langkah berikutnya yang konkret.
   - **Milestone:** ubah status hanya jika kriteria "Selesai jika" terpenuhi. Kriteria yang butuh HP sungguhan ditandai "perlu dicek di HP".
   - **Pelacakan Kebutuhan PRD:** isi File utama dan Test. Status `selesai` hanya jika ada test dengan kode kebutuhannya.
   - **Konten:** perbarui jika ada cerita atau aset baru.
   - **Masalah Terbuka:** tambah masalah baru, tutup yang sudah selesai.
   - **Log Sesi:** tambah entri di paling atas memakai templat di bagian bawah file. Jika entri lebih dari 15, ringkas yang paling lama.
4. Jika ada keputusan baru di chat sesi ini, **jangan menulisnya ke `docs/DECISIONS.md`**. Tulis di laporan dan sarankan pengguna memakai skill `ubah-lingkup`.
5. Sarankan pesan commit dalam format Conventional Commits, misalnya `feat(reader): sorotan kata saat narasi`.
6. Laporkan ringkasan perubahan di `docs/PROGRESS.md`.
