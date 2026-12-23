# Jelajah Kisah: Progres Prototipe

File ini menjadi ingatan proyek di antara sesi chat. AI agent membaca file ini di awal setiap tugas dan memperbaruinya di akhir tugas.

Status yang dipakai: `belum`, `dikerjakan`, `selesai`, `terhambat`.

---

## Status Sekarang

- **Milestone aktif:** M8 (M3 dan M4 tinggal dicek di HP dengan audio dan file Rive sungguhan)
- **Terakhir diperbarui:** 2026-12-23
- **Langkah berikutnya:** commit M7 dan M8. Sisa M8 di luar kode: putuskan cara menangani pin peta yang bertumpuk (Masalah Terbuka 2026-12-23), setujui keputusan konten 1–9 di `docs/konten/README.md`, buat 220 file aset, tinjauan pedagogi dan budaya, cek di HP RAM 2 GB dan tablet, uji dengan 5–10 anak.

---

## Milestone

| No | Milestone | Kode PRD | Selesai jika | Status |
|---|---|---|---|---|
| M0 | Setup: proyek Flutter, package, tema, font Andika, router kosong, Drift, `minSdk = 26` | - | `flutter analyze` dan `flutter test` bersih, aplikasi terbuka di HP | selesai (dicek di emulator Pixel 4 Android 17; HP Android 8 RAM 2 GB dicek di M8) |
| M1 | Format cerita: domain, parser, validator, cerita uji, `tool/validate_stories.dart` | - | Setiap aturan di `docs/04-format-cerita.md` bagian 5 punya test | selesai |
| M2 | Pembaca dasar: gambar, teks, Lanjut dan Kembali, cabang, simpan posisi | BCA-05, BCA-08 | Cerita uji bisa dibaca sampai halaman `end` lewat dua cabang berbeda | selesai (widget test; belum ada cerita di `assets/` untuk dicoba di emulator) |
| M3 | Narasi: TTS, file audio, sorotan kata, mode Dibacakan dan Baca sendiri, kecepatan dan ukuran huruf | BCA-01, BCA-02, BCA-07 | Selisih sorotan kata ≤ 150 ms di HP acuan | dikerjakan (fitur dan test selesai; selisih ≤ 150 ms perlu dicek di HP acuan dengan audio rekaman) |
| M4 | Interaksi: kamus sentuh, hotspot Rive | BCA-03, BCA-04 | Ketuk kata dan hotspot berjalan tanpa patah-patah | dikerjakan (fitur dan test selesai; kelancaran dan animasi Rive sungguhan perlu dicek di HP dengan file .riv) |
| M5 | Kuis, layar hadiah, Koleksi | KUI-01, KUI-02, KUI-03, KOL-01 | Aturan kuis dan kartu terpenuhi | selesai (penyimpanan kartu di aplikasi menunggu profil di M6) |
| M6 | Profil lokal, Peta, layar provinsi, detail cerita, Rak Buku | BRD-01, BRD-03, BRD-05, PRO-01, PRO-02 | Alur dari buka aplikasi sampai membaca berjalan tanpa jalan pintas debug | selesai (widget test `core_flow_widget_test.dart` di HP dan tablet; dicek di emulator Pixel 4) |
| M7 | Mini-game urutkan kejadian | BCA-06 | Mini-game muncul setelah `afterPage` dan cerita berlanjut | selesai (widget test di HP, HP lanskap, dan tablet; dicek di emulator Pixel 4) |
| M8 | Rapikan: tata letak tablet, performa, integration test, 3 cerita asli | PRD bagian 5.1 dan 7 | Kriteria selesai prototipe di PRD bagian 5.1 terpenuhi, `core_flow_test` lulus | dikerjakan (kode selesai: tata letak tablet, APK ≤ 40 MB, 3 cerita draf di `assets/stories/`, `core_flow_test` lulus di emulator untuk ketiganya. 2026-12-23: 5 cerita tambahan masuk (D-013), belum dicoba di emulator. Belum: 220 file aset, tinjauan konten, cek di HP RAM 2 GB dan tablet, uji dengan 5–10 anak) |

Jangan mulai milestone berikutnya sebelum kriteria "Selesai jika" terpenuhi, kecuali pemilik proyek memintanya.

---

## Pelacakan Kebutuhan PRD

Setiap kebutuhan punya minimal satu test yang namanya diawali kode PRD, misalnya `test('BCA-08: posisi halaman tersimpan saat pindah halaman', ...)`.

| Kode | Kebutuhan (ringkas) | Milestone | File utama | Test | Status |
|---|---|---|---|---|---|
| BRD-01 | Peta dengan pin provinsi, provinsi berubah warna setelah cerita pertama selesai | M6 | `map/presentation/map_screen.dart`, `province_pin.dart`, `story/domain/story_status.dart` | `map_flow_test.dart`, `story_status_test.dart`, `core_flow_widget_test.dart` | selesai (gambar `peta-indonesia.webp` belum ada, peta memakai latar pengganti) |
| BRD-03 | Tidak ada cerita dikunci, label "Tantangan" untuk cerita di atas jenjang | M6 | `profile/domain/reading_level.dart`, `story/presentation/story_badges.dart`, `story_tile.dart`, `map/presentation/province_screen.dart` | `profile_repository_test.dart`, `map_flow_test.dart` | selesai |
| BRD-05 | Navigasi bawah dengan ikon dan label suara. Prototipe: 3 tab (Peta, Rak Buku, Koleksi) | M6 | `app/home_shell.dart` | `map_flow_test.dart`, `app_test.dart` | selesai |
| BCA-01 | Narasi dengan sorotan kata | M3 | `reader/data/narration/`, `reader/domain/word_index.dart`, `page_speech.dart`, `highlighted_text.dart`, `narration_controller.dart` | `word_index_test.dart`, `tts_narration_test.dart`, `reader_narration_test.dart` | selesai (selisih ≤ 150 ms perlu dicek di HP) |
| BCA-02 | Mode Dibacakan dan Baca sendiri | M3 | `reader/domain/reader_settings.dart`, `narration_controller.dart`, `reader_settings_sheet.dart` | `reader_narration_test.dart`, `word_index_test.dart` | selesai |
| BCA-03 | Kamus sentuh: arti, gambar, pengucapan | M4 | `reader/presentation/dictionary_sheet.dart`, `highlighted_text.dart`, `reader_screen.dart` | `reader_interaction_test.dart` | selesai |
| BCA-04 | Hotspot ilustrasi, minimal 3 per cerita | M4 | `reader/presentation/hotspot_layer.dart`, `hotspot_animation.dart`, `story_illustration.dart`, `reader/data/sound_player_provider.dart`, `story/data/story_count_rules.dart` | `reader_interaction_test.dart`, `story_validator_test.dart` | selesai (aturan 15; animasi Rive sungguhan perlu dicek di HP) |
| BCA-05 | Cerita bercabang, maksimal 3 akhir | M2 | `reader/domain/reader_navigation.dart`, `reader/presentation/reader_controller.dart`, `choice_panel.dart`, `story_validator.dart` (aturan 14) | `reader_navigation_test.dart`, `reader_screen_test.dart`, `story_validator_test.dart` | selesai |
| BCA-06 | Mini-game template urutkan kejadian | M7 | `minigame/sequence/sequence_rules.dart`, `sequence_layout.dart`, `sequence_game.dart`, `sequence_components.dart`, `sequence_screen.dart`, `reader_screen.dart` (`_next`) | `sequence_rules_test.dart`, `sequence_screen_test.dart`, `core_flow_widget_test.dart` | selesai (prototipe: 1 template, PRD menyebut 3) |
| BCA-07 | Ukuran huruf 3 tingkat dan kecepatan narasi 0,75x / 1x / 1,25x | M3 | `reader/data/narration/narration_speed.dart`, `reader_settings_controller.dart`, `reader_settings_sheet.dart` | `word_index_test.dart`, `tts_narration_test.dart`, `reader_narration_test.dart` | selesai |
| BCA-08 | Simpan posisi halaman dan lanjutkan | M2 | `reader/data/drift_progress_repository.dart`, `reader_controller.dart` | `drift_progress_repository_test.dart`, `reader_navigation_test.dart`, `reader_screen_test.dart` | selesai |
| KUI-01 | Kuis 3–5 soal: literal, inferensial, reflektif | M5 | `quiz/domain/quiz_rules.dart`, `quiz/presentation/quiz_controller.dart`, `quiz_screen.dart` | `quiz_rules_test.dart`, `quiz_flow_test.dart` | selesai |
| KUI-02 | Soal dibacakan otomatis untuk jenjang A dan B | M5 | `quiz_controller.dart` (`autoRead`), `narration_providers.dart` (`speechProvider`) | `quiz_flow_test.dart` | selesai |
| KUI-03 | Tanpa tanda merah, penjelasan, petunjuk halaman, satu kesempatan lagi | M5 | `quiz_rules.dart`, `quiz_feedback.dart`, `quiz_option_button.dart`, `hint_page_sheet.dart`, `quiz/data/drift_quiz_attempt_repository.dart` | `quiz_rules_test.dart`, `quiz_and_card_repository_test.dart`, `quiz_flow_test.dart` | selesai |
| KOL-01 | Satu kartu tokoh per cerita, tidak bertambah saat cerita diulang | M5 | `collection/data/card_repository.dart`, `collection/presentation/collection_providers.dart`, `reward_screen.dart`, `collection_screen.dart` | `quiz_and_card_repository_test.dart`, `quiz_flow_test.dart` | selesai |
| PRO-01 | Profil lokal: nama panggilan, avatar, kelas, maksimal 6 profil | M6 | `profile/domain/profile.dart`, `profile/data/drift_profile_repository.dart`, `active_profile_provider.dart`, `profile_screen.dart`, `new_profile_screen.dart` | `profile_repository_test.dart`, `profile_screen_test.dart`, `app_test.dart` | selesai |
| PRO-02 | Jenjang awal dari kelas: TK → A, kelas 1–3 → B, kelas 4–6 → C | M6 | `profile/domain/reading_level.dart` | `profile_repository_test.dart` | selesai |

Kode `PRO-xx` khusus prototipe dan tidak ada di PRD.

---

## Konten

| Cerita | Provinsi | Jenjang | Bercabang | Teks | Ilustrasi | Audio | Tinjauan pedagogi | Tinjauan budaya |
|---|---|---|---|---|---|---|---|---|
| cerita-uji (fixture test) | provinsi-uji | B | Ya | selesai | pengganti (WebP 1×1) | TTS, `audio/ketuk.m4a` (3 hotspot) sengaja belum ada | - | - |
| Gerong dan Ora (`gerong-dan-ora`) | Nusa Tenggara Timur | A | Tidak | draf (12 halaman, 8–12 kata) | belum | TTS | belum | belum |
| Timun Mas (`timun-mas`), ada mini-game | Jawa Tengah | B | Tidak | draf (13 halaman, 21–35 kata) | belum | TTS | belum | belum |
| Malin Kundang (`malin-kundang`) | Sumatera Barat | C | Ya, di p11, 2 akhir | draf (18 halaman, 61–70 kata) | belum | TTS | belum | belum |
| Danau Toba (`danau-toba`) | Sumatera Utara | A | Tidak | draf (12 halaman, 9–15 kata) | belum | TTS | belum | belum |
| Ande-Ande Lumut (`ande-ande-lumut`) | Jawa Timur | B | Tidak | draf (14 halaman, 26–36 kata) | belum | TTS | belum | belum |
| Roro Jonggrang (`roro-jonggrang`), ada mini-game | Jawa Tengah | B | Ya, di p06, cabang sudut pandang, 1 akhir | draf (14 halaman, 24–35 kata) | belum | TTS | belum | belum |
| Tangkuban Perahu (`tangkuban-perahu`) | Jawa Barat | C | Tidak | draf (16 halaman, 62–70 kata) | belum | TTS | belum | belum |
| Rama dan Sinta (`rama-dan-sinta`), ada mini-game | Bali | C | Ya, di p09, cabang sudut pandang, 1 akhir | draf (18 halaman, 61–68 kata) | belum | TTS | belum | belum |

Naskah, brief ilustrasi, dan daftar 220 file aset per cerita ada di `docs/konten/`. Keputusan konten 1–9 di `docs/konten/README.md` masih menunggu persetujuan pemilik proyek. Untuk cerita tambahan, yang terpenting: Rama dan Sinta berasal dari India, provinsi Roro Jonggrang dan Rama dan Sinta, serta bagian yang dihilangkan dari Tangkuban Perahu dan Ramayana.

---

## Masalah Terbuka

| Tanggal | Masalah | Dampak | Status |
|---|---|---|---|
| 2026-12-19 | `flutter pub add` memasang `flutter_riverpod` 3.5 dan `go_router` 18 (versi stable terbaru). Pemilik proyek belum mengonfirmasi Riverpod 3. | API provider di M2 dan seterusnya mengikuti Riverpod 3 | selesai 2026-12-20: disetujui (D-010) |
| 2026-12-19 | Flutter 3.50 menandai `package:flutter/material.dart` deprecated. Kode memakai package resmi `material_ui`, yang belum ada di daftar `dependencies.instructions.md`. | Tanpa package ini `flutter analyze` tidak bersih | selesai 2026-12-20: disetujui (D-011) |
| 2026-12-19 | Skrip setup `rive_native` gagal di Windows karena path folder pengguna mengandung spasi. Diakali dengan mengunduh library native Rive langsung ke pub cache. | Build Android gagal lagi di komputer lain atau setelah pub cache dibersihkan | terbuka |
| 2026-12-19 | BCA-05 membatasi maksimal 3 akhir per cerita, tetapi aturan ini tidak ada di `docs/04-format-cerita.md` bagian 5, jadi validator belum mengeceknya. Menambah aturan validasi berarti mengubah spesifikasi format. | Cerita dengan 4 akhir atau lebih tetap lolos validator | selesai 2026-12-20: aturan 14 ditambahkan (D-009) |
| 2026-12-20 | Di emulator, beberapa kali ketukan berbasis koordinat lewat `adb` membuat aplikasi pindah ke layar lain (Peta, hadiah) di tengah kuis. Kejadian ini tidak muncul lagi saat diulang dengan log navigasi menyala dan ketukan tepat di tombol; seluruh alur kuis sampai Koleksi berjalan benar. Penyebab belum ditemukan, kemungkinan ketukan mendarat di layar yang sudah berganti. | Bisa jadi bug navigasi yang belum terbukti | selesai 2026-12-21: bukan bug aplikasi. Saat terulang dan direkam dengan `getevent`, ketukan "nyasar" tercatat di perangkat sentuh virtual emulator (`/dev/input/event2`), yang diisi dari jendela emulator di komputer (klik atau scroll mouse). `adb shell input tap` tidak lewat perangkat itu. |
| 2026-12-20 | Tanpa profil aktif (sampai M6), jawaban kuis, tanda selesai, dan kartu tidak disimpan. Layar hadiah tetap menampilkan kartu, tetapi Koleksi kosong. | KOL-01 hanya terbukti lewat test sampai M6 | selesai 2026-12-21: profil ada (M6), kartu muncul di Koleksi di `core_flow_widget_test.dart` |
| 2026-12-20 | BCA-04 meminta minimal 3 hotspot per cerita, tetapi aturan ini tidak ada di `docs/04-format-cerita.md`. Menambahnya berarti mengubah spesifikasi format, dan fixture `cerita-uji` (1 hotspot) juga harus diubah. | Cerita dengan kurang dari 3 hotspot tetap lolos validator | selesai 2026-12-20: aturan 15 ditambahkan (D-012) |
| 2026-12-20 | `RiveHotspotAnimation` belum dicoba dengan file `.riv` sungguhan, karena belum ada file animasi. Test memakai animasi palsu, karena Rive butuh library native. File `.riv` yang tidak ada sudah dicoba di emulator dan tidak membuat crash. | Pemicu trigger Rive belum terbukti | terbuka |
| 2026-12-20 | `AudioFileNarration` (`just_audio` + `Ticker`) belum punya test otomatis dan belum dicoba, karena belum ada file audio rekaman. Logika sorotannya (`wordIndexAt`) sudah ditest. | Selisih ≤ 150 ms belum terbukti | terbuka |
| 2026-12-20 | Ukuran huruf dan kecepatan narasi disimpan di memori saja. Penyimpanan ke kolom `fontScale` dan `narrationSpeed` di tabel profiles menunggu profil di M6. | Pengaturan kembali ke bawaan saat aplikasi dibuka ulang | selesai 2026-12-21: ukuran huruf dan kecepatan disimpan per profil. Mode baca tetap di memori karena tabel profiles tidak punya kolomnya |
| 2026-12-19 | Posisi baca hanya disimpan jika ada profil aktif. Pemilihan profil baru dibuat di M6, jadi sebelum itu aplikasi tidak menyimpan posisi. | BCA-08 hanya terbukti lewat test sampai M6 selesai | selesai 2026-12-21: Lanjutkan membaca di Rak Buku membuka halaman terakhir (`library_screen_test.dart`) |
| 2026-12-21 | Ketukan dari jendela emulator muncul lagi saat M7 dicek (sekitar 1 kali per detik, 10 ketukan dalam 6 detik), lalu berhenti sendiri. Tidak ada program lain yang tersambung ke konsol emulator atau port adb selain adb server dan emulator itu sendiri. Kemungkinan dari mouse atau touchpad di atas jendela emulator. | Pengecekan di emulator bisa tercampur ketukan yang tidak disengaja | perlu dicek pemilik proyek: jauhkan kursor dari jendela emulator saat agent mengecek |
| 2026-12-21 | Di HP potret, peta lebih lebar dari layar dan dibuka di tengah, jadi dari 3 pin hanya Nusa Tenggara Timur yang langsung terlihat. Sumatera Barat dan Jawa Tengah baru terlihat setelah peta digeser. Belum ada petunjuk bahwa peta bisa digeser. | Anak bisa mengira hanya ada satu cerita | perlu keputusan pemilik proyek (misalnya buka peta dalam keadaan muat satu layar di HP, atau beri petunjuk geser) |
| 2026-12-21 | Waktu buka aplikasi release di emulator naik dari 1,6–2,4 detik (katalog kosong, laptop lebih lowong) menjadi 2,9–3,9 detik setelah 3 cerita masuk. Saat diukur ulang, laptop sedang menjalankan aplikasi lain dan load emulator 3–10. `TotalTime` diukur sampai frame pertama, sebelum katalog dibaca (katalog diparse di isolate), jadi kenaikan ini kemungkinan dari beban laptop. Pengukuran pembanding dengan katalog kosong gagal dipasang (version code lebih rendah). Satu ANR "Application does not have a focused window" muncul saat build debug dibuka tepat setelah integration test. | Target ≤ 3 detik belum terbukti | perlu dicek pemilik proyek di HP RAM 2 GB dengan APK release |
| 2026-12-21 | Setelah `flutter test integration_test`, `flutter build apk --release` gagal karena `GeneratedPluginRegistrant.java` masih memuat plugin `integration_test`. | Build release gagal sampai `flutter pub get` dijalankan lagi | terbuka (jalankan `flutter pub get` sebelum build release) |
| 2026-12-23 | Dengan 7 provinsi, pin Jawa Barat, Jawa Tengah, Jawa Timur, dan Bali berjarak sekitar 45 dp di tablet potret (lebar 800 dp), padahal area sentuh pin selebar 120 dp. Test sementara dengan katalog asli: di 800×1280, ketukan pin Jawa Barat membuka Jawa Tengah, Jawa Tengah membuka Jawa Timur, dan Jawa Timur membuka Bali. Di HP lanskap (640×360) peta hanya setinggi ~200 dp, jadi 5 pin salah buka, termasuk Sumatera Utara yang membuka Sumatera Barat. Di 360×640, 393×830, dan 1280×800 semua pin benar. | Anak di tablet potret atau HP lanskap bisa membuka provinsi yang salah | perlu keputusan pemilik proyek: misalnya peta bisa digeser dan dicubit juga di tablet potret dan HP lanskap, atau label pin disembunyikan sampai peta diperbesar. Pilihan pertama mengubah aturan "di tablet seluruh peta muat dalam satu layar" (`ui-anak.instructions.md`) |
| 2026-12-19 | `just_audio` (media3) menambah izin `ACCESS_NETWORK_STATE` di manifest gabungan. Izin `INTERNET` hanya ada di manifest debug dan profile. | Tidak melanggar D-002, tetapi bisa dihapus lewat `tools:node="remove"` jika diinginkan | terbuka |

---

## Log Sesi

Entri terbaru di paling atas. Simpan 15 entri terakhir. Ringkas entri yang lebih lama menjadi satu baris di bagian bawah.

### [2026-12-23] Konten: 5 cerita tambahan (draf), D-013
- Dikerjakan: Danau Toba (A, Sumatera Utara), Ande-Ande Lumut (B, Jawa Timur), Roro Jonggrang (B, Jawa Tengah, cabang sudut pandang dan mini-game), Tangkuban Perahu (C, Jawa Barat), Rama dan Sinta (C, Bali, cabang sudut pandang, mini-game, hotspot Rive). `index.json` mendapat 4 provinsi baru, pin Jawa Tengah digeser dari 0,33 ke 0,32. 24 folder aset baru didaftarkan di `pubspec.yaml`. Naskah dan brief ilustrasi di `docs/konten/`. `docs/04-format-cerita.md` sekarang menyebut bahwa jalur cabang boleh bergabung lagi.
- Kode PRD yang terpenuhi: tidak ada perubahan kode.
- Hasil perintah: validate_stories `--draft` (8 cerita, 0 error, 220 peringatan file belum ada), flutter analyze (No issues found), flutter test (semua lulus). Test sementara (tidak di-commit) dengan katalog asli: setiap cerita dibaca lewat setiap pilihan cabang sampai layar hadiah dan Koleksi tanpa error; pin peta benar di 360×640, 393×830, dan 1280×800, salah di 800×1280 dan 640×360 (Masalah Terbuka 2026-12-23).
- Belum selesai / masalah: pin peta bertumpuk, keputusan konten 5–9, aset, tinjauan, `flutter test integration_test` di emulator untuk 8 cerita.
- Langkah berikutnya: putuskan cara menangani pin peta, lalu jalankan integration test di emulator.

### [2026-12-21] M8: 3 cerita draf masuk aplikasi
- Dikerjakan: `assets/stories/` (index.json, story.json, quiz.json untuk `gerong-dan-ora`, `timun-mas`, `malin-kundang`) dan `docs/konten/` diambil dari commit `27c4f08` di `origin/setup/dokumen-ai`. Isi cerita tidak diubah. Bagian lain commit itu (aturan isi cerita di `story-data.instructions.md`, langkah 10 di skill `tambah-cerita`, baris `docs/konten/` di `AGENTS.md`) ditempel manual; `PROGRESS.md`, `README.md`, dan skill `kerjakan-milestone` dari commit itu tidak diambil karena sudah usang (masih M0). Folder cerita didaftarkan di `pubspec.yaml`. Folder `assets/map/`, `assets/images/`, `assets/sfx/` belum didaftarkan karena belum ada di repo lokal.
- Bug yang ditemukan dan diperbaiki: gambar kartu mini-game yang belum ada (`img/mg/*.webp` Timun Mas) membuat error tak tertangkap. Cache gambar Flame menyimpan future yang gagal, dan errornya lolos dari `try/catch`. Gambar kartu sekarang dimuat langsung dari asset bundle; kartu tanpa gambar memakai label saja. Test baru terbukti gagal dengan kode lama.
- `integration_test/core_flow_test.dart` sekarang membaca setiap cerita di katalog (bukan hanya yang pertama) dan menggeser peta jika pin di luar layar.
- Test `validate_stories_test` "katalog aplikasi saat ini valid" sekarang memakai mode draf, karena 81 file aset belum ada. Semua aturan data tetap diperiksa.
- Hasil perintah: flutter analyze (No issues found), flutter test (230 lulus), validate_stories `--draft` (3 cerita, 0 error, 81 peringatan file belum ada), validate_stories tanpa `--draft` (81 error, semuanya file belum ada), `flutter test integration_test` di emulator Pixel 4 (lulus, 1 menit 47 detik untuk 3 cerita, termasuk mini-game Timun Mas dan cabang Malin Kundang), APK release split-per-abi tidak berubah (25,6 / 28,6 / 30,3 MB).
- Belum selesai / masalah: persetujuan keputusan konten, 81 file aset, tinjauan pedagogi dan budaya, pin peta di HP (lihat Masalah Terbuka), waktu buka di HP RAM 2 GB.
- Langkah berikutnya: commit M7 dan M8.

### [2026-12-21] M8 bagian kode: tablet, integration test, performa, ukuran APK
- Dikerjakan:
  - Pembaca di tablet (`reader_layout.dart`): tablet potret memakai ilustrasi lebih besar dan huruf x1,25; tablet kecil lanskap memakai ilustrasi kiri 60% dan huruf x1,15; tablet 10 inci lanskap tampil seperti buku terbuka (ilustrasi kiri, teks kanan, lipatan di tengah) dengan huruf x1,25. HP tidak dibesarkan, termasuk HP lebar dalam posisi lanskap (sisi terpendek < 600 dp).
  - Bug yang ditemukan dan diperbaiki: tombol "Main kuis" hanya setinggi 46 dp di HP lanskap 640×360 dengan huruf terbesar, karena seluruh tombol dikecilkan `FittedBox`. Sekarang tinggi tombol tetap, ikon disembunyikan di panel sempit, dan hanya teksnya yang mengecil jika perlu.
  - `screen_sizes_test.dart`: 11 rute dibuka di HP potret, HP lanskap, tablet potret 800×1280, dan tablet lanskap 1280×800 tanpa luapan; pin provinsi terlihat dan bisa diketuk; di tablet seluruh peta muat dalam satu layar. Lulus tanpa perubahan kode.
  - `integration_test/core_flow_test.dart`: memakai cerita pertama di katalog `assets/` dan database kosong di memori. Alurnya buat profil → peta → provinsi → detail → Baca sendiri → baca lewat pilihan pertama di setiap cabang (mini-game diselesaikan jika ada) → kuis → kartu di Koleksi.
  - Performa: ilustrasi sekarang di-decode selebar areanya (`ResizeImage`), dan halaman berikutnya di-precache dengan ukuran yang sama. Sebelumnya precache memakai gambar ukuran asli, jadi gambar di-decode dua kali dan memakan memori penuh. Test terbukti gagal dengan kode lama. Cek statis lain sesuai `03-tech-stack.md` bagian 6: parsing cerita di `Isolate.run`, teks dibungkus `RepaintBoundary`, tidak ada blur, `Opacity`, atau bayangan besar di halaman cerita, mesin mini-game berhenti saat diam.
- Hasil perintah: flutter analyze (No issues found), flutter test (229 lulus), validate_stories (0 cerita, 0 error), `flutter test integration_test` di emulator Pixel 4 dengan salinan sementara cerita uji (lulus, 22 detik; salinan sudah dihapus), `flutter build apk --release --split-per-abi` (armeabi-v7a 25,6 MB, arm64-v8a 28,6 MB, x86_64 30,3 MB, semua ≤ 40 MB; manifest release tanpa izin `INTERNET`).
- Waktu buka aplikasi release di emulator (`am start -W`, cold start): 2,4 / 1,7 / 1,6 detik. Emulator di laptop tidak mewakili HP RAM 2 GB.
- Belum selesai / masalah: 3 cerita asli menunggu naskah dari pemilik proyek. Cek di HP RAM 2 GB dan tablet sungguhan (buka ≤ 3 detik, pindah halaman ≤ 300 ms, `flutter run --profile`) perlu dilakukan pemilik proyek.
- Langkah berikutnya: naskah 3 cerita (skill `tambah-cerita`).

### [2026-12-21] M7: mini-game urutkan kejadian
- Dikerjakan: `sequence_rules.dart` (Dart murni): kartu benar masuk slot berikutnya, kartu keliru hanya bergoyang, tanpa skor, timer, atau batas percobaan; setelah 3 kali keliru sejak kartu benar terakhir, kartu benar berikutnya menyala; urutan acak tidak pernah sama dengan urutan benar. `sequence_layout.dart`: slot bernomor di atas, kartu acak di bawah, 1 atau 2 baris dipilih otomatis supaya kartu sebesar mungkin. `SequenceGame` (Flame) menggambar dan menganimasikan kartu (goyang, pindah ke slot, denyut petunjuk); mesin game berhenti saat tidak ada animasi supaya layar diam tidak digambar ulang terus. Ketukan dan label `Semantics` lewat lapisan widget di atas `GameWidget` dengan tata letak yang sama. `SequenceScreen` di `/story/:storyId/minigame/:pageId`: perintah dibacakan saat dibuka, tombol speaker, nama kartu dibacakan saat ditempatkan, tombol Lanjut membaca setelah selesai. Di pembaca, Lanjut di halaman `afterPage` menghentikan narasi lalu membuka mini-game; cerita lanjut ke `next` hanya jika urutan selesai. Tombol tutup kembali ke halaman yang sama.
- Kode PRD yang terpenuhi: BCA-06 (1 template sesuai PRD 5.1).
- Test lama yang diubah: test yang membaca cerita uji melewati p02 sekarang menyelesaikan mini-game lewat helper `solveSequence` (fixture memang punya mini-game setelah p02). Satu test BCA-05 mengosongkan daftar ucapan palsu setelah mini-game, karena yang diperiksa hanya ucapan cabang.
- Hasil perintah: flutter analyze (No issues found), flutter test (205 lulus; test petunjuk terbukti gagal saat batas diubah ke 4, test tombol tutup terbukti gagal saat tutup dibuat melewati halaman), validate_stories (0 cerita, 0 error).
- Dicek di emulator Pixel 4 dengan salinan sementara cerita uji (sudah dihapus): mini-game terbuka setelah p02, kartu dan slot tampil dengan Andika, Topi masuk slot 1, setelah 3 kali keliru kartu Tas menyala kuning. Setelah itu ketukan dari jendela emulator muncul lagi (lihat Masalah Terbuka) dan membawa aplikasi sampai layar hadiah.
- Belum selesai / masalah: gambar kartu (`items[].image`) belum dicoba dengan file sungguhan; fixture tidak punya gambar. Kembali dari halaman setelah mini-game lalu menekan Lanjut lagi membuka mini-game lagi.
- Langkah berikutnya: M8.

### [2026-12-21] M6: profil lokal, Peta, provinsi, detail cerita, Rak Buku
- Dikerjakan: melanjutkan kode M6 yang belum di-commit dari sesi sebelumnya. Profil lokal (`Profile`, `ProfileRepository` + Drift, maksimal 6, jenjang dari kelas), layar pilih profil dan buat profil, tombol Ganti pembaca. Peta dengan pin provinsi (berubah setelah cerita pertama selesai), layar provinsi (urut dari jenjang anak, label Tantangan), detail cerita dengan pilihan mode, Rak Buku (Lanjutkan membaca, Sudah selesai). Ukuran huruf dan kecepatan narasi disimpan per profil. `SpeakerButton` di `core/widgets/`.
- Bug yang ditemukan dan diperbaiki sesi ini: (1) label di `StoryBadges` meluap 19–75 px di HP 360 dp saat label "Sudah selesai" muncul (ketahuan dari `core_flow_widget_test`); teks label kini `Flexible`. (2) Tombol `OutlinedButton` (Baca sendiri, Kembali, Baca lagi) memakai teks bawaan yang jauh lebih kecil dari tombol utama; `outlinedButtonTheme` ditambah di `app_theme.dart`, test di `app_test.dart` gagal sebelum perbaikan.
- Kode PRD yang terpenuhi: BRD-01, BRD-03, BRD-05, PRO-01, PRO-02.
- Hasil perintah: flutter analyze (No issues found), flutter test (177 lulus), validate_stories (0 cerita, 0 error).
- Dicek di emulator Pixel 4 dengan salinan sementara cerita uji (sudah dihapus): buat profil → Peta → provinsi → detail → pembaca berjalan, pilih profil setelah aplikasi dibuka ulang berjalan. Ketukan "nyasar" dari masalah terbuka 2026-12-20 terulang dan terbukti berasal dari jendela emulator, bukan dari aplikasi.
- Belum selesai / masalah: `peta-indonesia.webp` belum ada (peta memakai latar pengganti). Mode baca (Dibacakan/Baca sendiri) belum disimpan per profil karena tabel profiles tidak punya kolomnya.
- Langkah berikutnya: M7.

### [2026-12-20] M5: kuis, hadiah, Koleksi
- Dikerjakan: `quiz_rules.dart` (fungsi murni `evaluateAnswer`, `isCorrectFor`, `QuizSession`): jawaban tepat, keliru pertama (penjelasan + tombol halaman petunjuk + satu kesempatan lagi, pilihan yang dicoba ditandai netral), keliru kedua (jawaban tepat ditunjukkan dengan nada menyemangati), reflektif (terima kasih). `QuizController`: soal dan pilihan dibacakan otomatis untuk jenjang A dan B, tombol speaker untuk semua jenjang, umpan balik dibacakan, setiap percobaan disimpan di `quiz_attempts`, cerita ditandai selesai setelah soal terakhir. `RewardScreen`: kartu tokoh hanya jika `completedAt` ada, "Kartu ini sudah ada di koleksimu" saat cerita diulang, tombol Lihat koleksi, Baca lagi (mulai dari awal), Kembali ke peta. `CollectionScreen`: kartu yang didapat, siluet untuk yang belum, cerita tetap bisa dibuka. `CardRepository` dan `QuizAttemptRepository` dengan Drift.
- Kode PRD yang terpenuhi: KUI-01, KUI-02, KUI-03, KOL-01.
- Hasil perintah: flutter analyze (No issues found), flutter test (148 lulus; pemeriksaan tanpa-merah terbukti gagal saat kotak umpan balik diberi warna merah, test KOL-01 terbukti gagal saat kartu ganda diizinkan), validate_stories (0 error).
- Dicek di emulator dengan salinan sementara cerita uji (sudah dibatalkan): kuis sampai hadiah dan Koleksi berjalan. Bug ditemukan dan diperbaiki: label pilihan kuis tidak memakai Andika (test ditambah).
- Langkah berikutnya: M6.

### [2026-12-20] Format cerita: aturan 15 (minimal 3 hotspot)
- Dikerjakan: disetujui pemilik proyek (D-012). Aturan 15 di `docs/04-format-cerita.md`, `story-data.instructions.md`, dan `story_count_rules.dart` (aturan 14 ikut dipindah ke file ini, `story_validator.dart` 288 baris). Fixture `cerita-uji` diberi hotspot tambahan di p03 dan p04a (total 3).
- Hasil perintah: flutter analyze (No issues found), flutter test (132 lulus; test aturan 15 terbukti gagal saat batas diubah ke 2), validate_stories fixture `--draft` (0 error, 3 peringatan file suara).

### [2026-12-20] M4: kamus sentuh dan hotspot
- Dikerjakan: kata kamus bergaris bawah putus-putus; mengetuk kata kamus (di kedua mode) menjeda narasi dan membuka `DictionarySheet` (gambar, arti, tombol Dengar lewat file `audio` atau TTS), narasi lanjut setelah ditutup. `HotspotLayer` di atas ilustrasi: koordinat 0–1 dipetakan ke area gambar (`StoryIllustration` kini membaca rasio gambar), kotak sentuh minimal 48 dp, penanda kecil ikon sentuh, label Semantics. Hotspot `sound` diputar lewat `SoundPlayer` terpisah dari narasi; hotspot `rive` memicu trigger lewat data binding atau input state machine, paling banyak 2 animasi per halaman. File Rive yang hilang dicatat tanpa crash.
- Kode PRD yang terpenuhi: BCA-03, BCA-04 (kecuali aturan minimal 3 hotspot).
- Hasil perintah: flutter analyze (No issues found), flutter test (129 lulus; test batas 2 animasi terbukti gagal saat batas diubah ke 3), validate_stories (0 error).
- Dicek di emulator dengan salinan sementara cerita uji (sudah dibatalkan): hotspot tampil dan bisa diketuk, file `.riv` dan suara yang tidak ada tidak membuat crash (bug error tak tertangkap dari loader Rive ditemukan dan diperbaiki), kamus "sungai" terbuka dengan arti dan tombol Dengar.
- Langkah berikutnya: M5.

### [2026-12-20] Keputusan: Riverpod 3 dan material_ui
- Dikerjakan: pemilik proyek menyetujui Riverpod 3 (D-010) dan `material_ui` (D-011). `docs/DECISIONS.md`, `AGENTS.md` bagian 5, dan `dependencies.instructions.md` diperbarui. Kode tidak berubah.
- Langkah berikutnya: M4.

### [2026-12-20] Format cerita: aturan 14 (maksimal 3 akhir)
- Dikerjakan: pemilik proyek menyetujui aturan batas 3 akhir per cerita (D-009). Aturan 14 ditambahkan di `docs/04-format-cerita.md` bagian 5, `story-data.instructions.md`, dan `story_validator.dart` (`kMaxEndings = 3`). Pemeriksaan `index.json` dipindah ke `catalog_validator.dart`, jadi `story_validator.dart` turun dari 315 ke 296 baris. Fixture cerita uji tidak berubah (2 akhir).
- Kode PRD yang terpenuhi: BCA-05 (batas akhir).
- Hasil perintah: flutter analyze (No issues found), flutter test (116 lulus; test aturan 14 terbukti gagal saat batas diubah ke 4), validate_stories (0 error).
- Langkah berikutnya: M4.

### [2026-12-20] M3: narasi dan sorotan kata
- Dikerjakan: `NarrationService` dengan `TtsNarration` (`id-ID`, dibacakan per kalimat supaya progres tidak berhenti setelah tanda titik, jeda mengulang kalimat), `AudioFileNarration` (`just_audio` + `audio_session`, `Ticker` untuk posisi per frame), `PageNarration` (memilih audio atau TTS per halaman, D-004), `narration_speed.dart`. Fungsi murni `wordIndexAt` (binary search), pemetaan offset TTS ke kata, `speakableWord`. `NarrationController`: putar otomatis di mode Dibacakan, tanpa pindah halaman otomatis, jeda/lanjut/ulangi, pertanyaan dan pilihan cabang ikut dibacakan, narasi gagal membuat halaman pindah ke Baca sendiri, cek suara `id-ID`. `HighlightedText` (`ValueListenableBuilder` + `RepaintBoundary`, sorotan latar + garis bawah, ketuk kata di mode Baca sendiri). `ReaderSettingsSheet` untuk mode, ukuran huruf, dan kecepatan. `FakeNarrationService` di `test/fakes/`.
- Kode PRD yang terpenuhi: BCA-01 (kecuali cek selisih di HP), BCA-02, BCA-07.
- Hasil perintah: flutter analyze (No issues found), flutter test (114 lulus), validate_stories (0 cerita, 0 error).
- Dicek di emulator Pixel 4 (Android 17), memakai salinan cerita uji di `assets/` yang sudah dibatalkan dan tidak di-commit: TTS bahasa Indonesia berbunyi, sorotan berpindah dari kata pertama ke kata terakhir, lembar pengaturan berfungsi, huruf "Lebih besar" dan mode Baca sendiri diterapkan.
- Belum selesai / masalah: selisih sorotan ≤ 150 ms dengan audio rekaman (butuh file audio dan HP acuan). Pengaturan belum disimpan per profil (M6).
- Langkah berikutnya: M4.

### [2026-12-19] M2: pembaca dasar
- Dikerjakan: `StoryRepository` + `AssetStoryRepository` (parse dan validasi di `Isolate.run`), `ProgressRepository` + `DriftProgressRepository`, navigasi murni `reader_navigation.dart` (next, cabang, kembali, pulihkan jalur), `ReaderController` (AsyncNotifier family), `ReaderScreen` (potret: ilustrasi atas; lanskap: ilustrasi kiri 60%), `ChoicePanel`, `ReaderNavBar`, `StoryIllustration` dengan ilustrasi pengganti, `ErrorView`, precache gambar halaman berikutnya. Rute `/story/:storyId/read` dan `/story/:storyId/quiz` (kuis masih kosong, M5). `activeProfileIdProvider` sementara bernilai null sampai M6.
- Kode PRD yang terpenuhi: BCA-05, BCA-08.
- Hasil perintah: flutter analyze (No issues found), flutter test (89 lulus), validate_stories (0 cerita, 0 error).
- Belum selesai / masalah: mini-game setelah `afterPage` (M7), narasi (M3). Pembaca belum bisa dicoba di emulator karena `assets/stories/` belum berisi cerita. `story_validator.dart` 315 baris, sedikit di atas batas 300.
- Langkah berikutnya: M3.

### [2026-12-19] M0: cek di emulator
- Dikerjakan: APK debug dipasang di emulator Pixel 4 (Android 17). Layar profil tampil, tombol Mulai membuka Peta, ketiga tab bisa dibuka, dan tampilan lanskap tidak terpotong. Bug yang ditemukan: label tombol tidak memakai Andika, karena `textStyle` tombol menggantikan font bawaan tema. Bug diperbaiki di `app_theme.dart`, dan test di `app_test.dart` sekarang memeriksa font serta tinggi tombol minimal 64 dp. Test ini gagal sebelum perbaikan dan lulus sesudahnya.
- Hasil perintah: flutter analyze (No issues found), flutter test (64 lulus), tidak ada error Flutter di logcat.
- Catatan: tombol Kembali di tab Peta menutup aplikasi, karena tombol Mulai memakai `context.go`. Alur pilih profil yang sebenarnya dikerjakan di M6.
- Langkah berikutnya: M2.

### [2026-12-19] M0 dan M1: setup proyek dan format cerita
- Dikerjakan:
  - Audit kode sesi sebelumnya: proyek Flutter belum dibuat, versi package tidak ada di pub.dev, dan banyak error kompilasi. File lama dibackup di luar repo sebelum diubah.
  - M0: `flutter create`, dependensi dipasang ulang lewat `flutter pub add`, font Andika, tema (`lib/app/theme/`), `window_size.dart`, router `/` dan 3 tab (`StatefulShellRoute`), 4 tabel Drift (`lib/core/database/`), `minSdk = 26`, query TTS di manifest.
  - M1: model domain (`catalog.dart`, `story.dart`, `quiz.dart`, `story_issue.dart`), `story_parser.dart` dan `story_page_parser.dart` dengan pesan error berpath, `story_validator.dart` (aturan 1–10, 13), `story_asset_rules.dart` (aturan 11, 12), `tool/validate_stories.dart` dengan `--draft` dan `--skip-pubspec`, fixture `cerita-uji` baru di `test/fixtures/stories/`.
- Kode PRD yang terpenuhi: belum ada (M0 dan M1 tidak punya kode PRD).
- Hasil perintah: flutter analyze (No issues found), flutter test (64 lulus), validate_stories (0 cerita, 0 error; fixture `--draft`: 0 error, 1 peringatan), flutter build apk --debug (berhasil, `sdkVersion:'26'`).
- Belum selesai / masalah: M0 perlu dicek di HP. Empat masalah terbuka di atas.
- Langkah berikutnya: `flutter run` di HP, putuskan Riverpod 3 dan `material_ui`, lalu `/kerjakan-milestone M2`.

<!-- Templat entri:
### [YYYY-MM-DD] Mx: judul singkat
- Dikerjakan:
- Kode PRD yang terpenuhi:
- Hasil perintah: flutter analyze (...), flutter test (...), validate_stories (...)
- Belum selesai / masalah:
- Langkah berikutnya:
-->
