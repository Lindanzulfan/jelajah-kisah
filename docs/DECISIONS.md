# Jelajah Kisah: Catatan Keputusan

File ini mencatat keputusan pemilik proyek. Isinya mengalahkan dokumen lain jika ada yang bertentangan.

**Aturan untuk AI agent:**
- Jangan mengubah, menghapus, atau membalik keputusan di file ini.
- Jika sebuah tugas butuh keputusan baru, atau bertentangan dengan keputusan yang ada, berhenti dan tanyakan ke pemilik proyek.
- Tambahkan entri baru hanya setelah pemilik proyek menyetujuinya di chat. Tulis "Disetujui pemilik proyek" di kolom Catatan.

---

## Keputusan Berlaku

| ID | Keputusan | Alasan | Kapan | Catatan |
|---|---|---|---|---|
| D-001 | Prototipe tidak memakai akun, login, OTP, atau kode kelas. Profil dibuat lokal di perangkat. | Fokus membuktikan alur inti membaca. Jenis akun belum diputuskan. | Perencanaan awal | Lihat Ditunda T-01 |
| D-002 | Prototipe tidak punya backend dan tidak melakukan panggilan jaringan. Semua cerita dibundel di `assets/`. | Lokasi server belum diputuskan. Aplikasi harus jalan offline. | Perencanaan awal | Lihat Ditunda T-02 |
| D-003 | Aplikasi memakai Flutter, `flutter_riverpod` tanpa code generation, `go_router`, dan Drift. | UI kustom yang konsisten di HP dan tablet, satu kode untuk iOS nanti. | Perencanaan awal | `docs/03-tech-stack.md` bagian 0 |
| D-004 | Narasi memakai file audio jika halaman punya `audio`, dan TTS bahasa Indonesia jika tidak. | Prototipe bisa dimulai sebelum narasi direkam. | Perencanaan awal | |
| D-005 | Tidak ada cerita yang dikunci. Peta hanya menjadi penanda kemajuan. | Anak tidak boleh terhalang membaca. | Perencanaan awal | PRD BRD-03 |
| D-006 | Kuis tanpa tanda silang merah dan tanpa kata "Salah". Jawaban keliru diberi penjelasan dan satu kesempatan lagi. | Anak tidak merasa dihukum. | Perencanaan awal | PRD KUI-03 |
| D-007 | Mode Anak tidak punya streak, papan peringkat, pembelian dalam aplikasi, iklan, atau SDK analitik. | Keamanan anak dan aturan Google Play Families. | Perencanaan awal | PRD KOL-03, bagian 7 |
| D-008 | Android 8.0 (API 26) ke atas, HP dan tablet. iOS belum. | Perangkat sekolah di Indonesia mayoritas Android. | Perencanaan awal | |
| D-009 | Validator cerita menolak cerita yang punya lebih dari 3 halaman `end` (aturan 14 di `docs/04-format-cerita.md`). | Menegakkan batas maksimal 3 akhir per cerita di PRD BCA-05. | 2026-12-20 | Disetujui pemilik proyek |
| D-012 | Validator cerita menolak cerita yang punya kurang dari 3 hotspot (aturan 15 di `docs/04-format-cerita.md`). | Menegakkan minimal 3 hotspot per cerita di PRD BCA-04. | 2026-12-20 | Disetujui pemilik proyek |
| D-010 | Memakai `flutter_riverpod` 3.x (tanpa code generation) dan `go_router` versi stable terbaru. | Versi terbaru saat proyek dibuat. Kode sudah ditulis dengan API Riverpod 3. | 2026-12-20 | Disetujui pemilik proyek. Melengkapi D-003. |
| D-013 | Konten prototipe ditambah dari 3 menjadi 8 cerita dari 7 provinsi: Danau Toba (A), Ande-Ande Lumut (B), Roro Jonggrang (B), Tangkuban Perahu (C), dan Rama dan Sinta (C). | Pemilik proyek meminta cerita Nusantara lain seperti Rama Sinta, Tangkuban Perahu, dan Roro Jonggrang. | 2026-12-23 | Diminta pemilik proyek. Isi, provinsi, dan bagian yang dihilangkan masih menunggu persetujuan (keputusan konten 5–9 di `docs/konten/README.md`). |
| D-011 | Memakai package resmi `material_ui` sebagai pengganti `package:flutter/material.dart`. | Flutter 3.50 menandai `package:flutter/material.dart` deprecated. Tanpa `material_ui`, `flutter analyze` tidak bersih. | 2026-12-20 | Disetujui pemilik proyek |

---

## Ditunda

Prototipe dibangun tanpa keputusan berikut. Jangan menulis kode yang mengasumsikan salah satu jawaban.

| ID | Pertanyaan | Diputuskan kapan |
|---|---|---|
| T-01 | Jenis akun: akun rumah, akun sekolah, atau keduanya? Bagaimana cara login? | Setelah prototipe diuji |
| T-02 | Lokasi server dan penyedia backend (backend sendiri atau Supabase)? | Setelah prototipe dan tinjauan hukum |
| T-03 | Penyedia OTP SMS atau WhatsApp | Setelah T-01 |
| T-04 | Pengenalan suara untuk baca nyaring: di perangkat atau di server? | Sebelum Fase 2 |
| T-05 | Model bisnis dan harga lisensi sekolah | Setelah pilot |
| T-06 | Bahasa daerah pertama untuk Fase 2 | Sebelum Fase 2 |

---

## Riwayat Perubahan

Catat di sini setiap keputusan yang diubah atau dibatalkan, beserta alasannya.

| Tanggal | ID | Perubahan | Alasan |
|---|---|---|---|
| | | | |
