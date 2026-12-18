---
name: ubah-lingkup
description: Menangani permintaan fitur baru atau perubahan perilaku yang berada di luar ruang lingkup prototipe atau bertentangan dengan PRD dan docs/DECISIONS.md. Skill ini menyusun usulan, menunggu persetujuan pengguna, lalu memperbarui PRD, DECISIONS, dan PROGRESS sebelum ada kode yang ditulis. Pakai saat pengguna meminta fitur yang tidak ada di PRD bagian 5.1, ingin mengubah keputusan, atau ingin mengubah format data.
argument-hint: "[fitur atau perubahan yang diinginkan]"
---
# Ubah Lingkup

Tujuan skill ini: PRD tetap menjadi sumber kebenaran. **Dokumen diperbarui dulu, kode belakangan.**

## Langkah
1. **Pahami permintaan.** Ulangi permintaan pengguna dalam satu atau dua kalimat.
2. **Cek dokumen:**
   - Apakah sudah ada di `docs/02-PRD.md`? Di fase mana (prototipe, MVP, Fase 2, Fase 3)?
   - Apakah bertentangan dengan keputusan di `docs/DECISIONS.md`, atau menyentuh pertanyaan yang ditunda (T-xx)?
   - Apakah mengubah format di `docs/04-format-cerita.md`?
3. **Susun usulan** di chat. Jangan mengubah file dulu.
   ```
   ## Usulan perubahan lingkup
   Permintaan: ...
   Status di PRD sekarang: ... (kode kebutuhan, fase)
   Bertentangan dengan: D-xxx / T-xx / tidak ada
   Dampak: milestone yang terpengaruh, file kode, format data, test
   Pilihan:
   A. ... (kelebihan, kekurangan)
   B. ...
   Rekomendasi: ...
   Dokumen yang akan diubah: ...
   ```
4. **Tunggu persetujuan eksplisit** dari pengguna, misalnya "setuju A". Jika pengguna belum menjawab dengan jelas, jangan lanjut.
5. Setelah disetujui, **perbarui dokumen**:
   - `docs/02-PRD.md`: tambah atau ubah baris kebutuhan dan ruang lingkup di bagian 5.1. Kebutuhan baru khusus prototipe memakai kode `PRO-xx` berikutnya.
   - `docs/DECISIONS.md`: tambah entri `D-xxx` baru dengan catatan "Disetujui pemilik proyek". Jika membalik keputusan lama, catat di Riwayat Perubahan.
   - `docs/04-format-cerita.md`: jika format data berubah.
   - `docs/PROGRESS.md`: tambah baris di tabel pelacakan dan milestone yang terkait.
   - `AGENTS.md` bagian 3: jika daftar "Kerjakan" atau "Jangan kerjakan" berubah.
6. **Laporkan** dokumen yang diubah. Sarankan pengguna memulai chat baru, lalu memakai skill `kerjakan-milestone` untuk menulis kodenya.

## Jangan
- Menulis kode fitur di skill ini.
- Mengubah dokumen sebelum pengguna menyetujui usulan.
- Menjawab pertanyaan yang ditunda (T-xx) atas nama pengguna.
