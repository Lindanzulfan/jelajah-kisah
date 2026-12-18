# Jelajah Kisah: Progres Prototipe

File ini menjadi ingatan proyek di antara sesi chat. AI agent membaca file ini di awal setiap tugas dan memperbaruinya di akhir tugas.

Status yang dipakai: `belum`, `dikerjakan`, `selesai`, `terhambat`.

---

## Status Sekarang

- **Milestone aktif:** M0
- **Terakhir diperbarui:** (belum ada sesi)
- **Langkah berikutnya:** buat proyek Flutter dan kerjakan M0.

---

## Milestone

| No | Milestone | Kode PRD | Selesai jika | Status |
|---|---|---|---|---|
| M0 | Setup: proyek Flutter, package, tema, font Andika, router kosong, Drift, `minSdk = 26` | - | `flutter analyze` dan `flutter test` bersih, aplikasi terbuka di HP | belum |
| M1 | Format cerita: domain, parser, validator, cerita uji, `tool/validate_stories.dart` | - | Setiap aturan di `docs/04-format-cerita.md` bagian 5 punya test | belum |
| M2 | Pembaca dasar: gambar, teks, Lanjut dan Kembali, cabang, simpan posisi | BCA-05, BCA-08 | Cerita uji bisa dibaca sampai halaman `end` lewat dua cabang berbeda | belum |
| M3 | Narasi: TTS, file audio, sorotan kata, mode Dibacakan dan Baca sendiri, kecepatan dan ukuran huruf | BCA-01, BCA-02, BCA-07 | Selisih sorotan kata ≤ 150 ms di HP acuan | belum |
| M4 | Interaksi: kamus sentuh, hotspot Rive | BCA-03, BCA-04 | Ketuk kata dan hotspot berjalan tanpa patah-patah | belum |
| M5 | Kuis, layar hadiah, Koleksi | KUI-01, KUI-02, KUI-03, KOL-01 | Aturan kuis dan kartu terpenuhi | belum |
| M6 | Profil lokal, Peta, layar provinsi, detail cerita, Rak Buku | BRD-01, BRD-03, BRD-05, PRO-01, PRO-02 | Alur dari buka aplikasi sampai membaca berjalan tanpa jalan pintas debug | belum |
| M7 | Mini-game urutkan kejadian | BCA-06 | Mini-game muncul setelah `afterPage` dan cerita berlanjut | belum |
| M8 | Rapikan: tata letak tablet, performa, integration test, 3 cerita asli | PRD bagian 5.1 dan 7 | Kriteria selesai prototipe di PRD bagian 5.1 terpenuhi, `core_flow_test` lulus | belum |

Jangan mulai milestone berikutnya sebelum kriteria "Selesai jika" terpenuhi, kecuali pemilik proyek memintanya.

---

## Pelacakan Kebutuhan PRD

Setiap kebutuhan punya minimal satu test yang namanya diawali kode PRD, misalnya `test('BCA-08: posisi halaman tersimpan saat pindah halaman', ...)`.

| Kode | Kebutuhan (ringkas) | Milestone | File utama | Test | Status |
|---|---|---|---|---|---|
| BRD-01 | Peta dengan pin provinsi, provinsi berubah warna setelah cerita pertama selesai | M6 | | | belum |
| BRD-03 | Tidak ada cerita dikunci, label "Tantangan" untuk cerita di atas jenjang | M6 | | | belum |
| BRD-05 | Navigasi bawah dengan ikon dan label suara. Prototipe: 3 tab (Peta, Rak Buku, Koleksi) | M6 | | | belum |
| BCA-01 | Narasi dengan sorotan kata | M3 | | | belum |
| BCA-02 | Mode Dibacakan dan Baca sendiri | M3 | | | belum |
| BCA-03 | Kamus sentuh: arti, gambar, pengucapan | M4 | | | belum |
| BCA-04 | Hotspot ilustrasi, minimal 3 per cerita | M4 | | | belum |
| BCA-05 | Cerita bercabang, maksimal 3 akhir | M2 | | | belum |
| BCA-06 | Mini-game template urutkan kejadian | M7 | | | belum |
| BCA-07 | Ukuran huruf 3 tingkat dan kecepatan narasi 0,75x / 1x / 1,25x | M3 | | | belum |
| BCA-08 | Simpan posisi halaman dan lanjutkan | M2 | | | belum |
| KUI-01 | Kuis 3–5 soal: literal, inferensial, reflektif | M5 | | | belum |
| KUI-02 | Soal dibacakan otomatis untuk jenjang A dan B | M5 | | | belum |
| KUI-03 | Tanpa tanda merah, penjelasan, petunjuk halaman, satu kesempatan lagi | M5 | | | belum |
| KOL-01 | Satu kartu tokoh per cerita, tidak bertambah saat cerita diulang | M5 | | | belum |
| PRO-01 | Profil lokal: nama panggilan, avatar, kelas, maksimal 6 profil | M6 | | | belum |
| PRO-02 | Jenjang awal dari kelas: TK → A, kelas 1–3 → B, kelas 4–6 → C | M6 | | | belum |

Kode `PRO-xx` khusus prototipe dan tidak ada di PRD.

---

## Konten

| Cerita | Provinsi | Jenjang | Bercabang | Teks | Ilustrasi | Audio | Tinjauan pedagogi | Tinjauan budaya |
|---|---|---|---|---|---|---|---|---|
| cerita-uji (fixture test) | - | B | Ya | selesai | pengganti | TTS | - | - |
| (cerita 1) | | A | | belum | belum | TTS | belum | belum |
| (cerita 2) | | B | | belum | belum | TTS | belum | belum |
| (cerita 3) | | C | | belum | belum | TTS | belum | belum |

---

## Masalah Terbuka

| Tanggal | Masalah | Dampak | Status |
|---|---|---|---|
| | | | |

---

## Log Sesi

Entri terbaru di paling atas. Simpan 15 entri terakhir. Ringkas entri yang lebih lama menjadi satu baris di bagian bawah.

<!-- Templat entri:
### [YYYY-MM-DD] Mx: judul singkat
- Dikerjakan:
- Kode PRD yang terpenuhi:
- Hasil perintah: flutter analyze (...), flutter test (...), validate_stories (...)
- Belum selesai / masalah:
- Langkah berikutnya:
-->
