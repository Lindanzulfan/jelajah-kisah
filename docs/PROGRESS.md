# Jelajah Kisah: Progres Prototipe

File ini menjadi ingatan proyek di antara sesi chat. AI agent membaca file ini di awal setiap tugas dan memperbaruinya di akhir tugas.

Status yang dipakai: `belum`, `dikerjakan`, `selesai`, `terhambat`.

---

## Status Sekarang

- **Milestone aktif:** M7 (M3 dan M4 tinggal dicek di HP dengan audio dan file Rive sungguhan)
- **Terakhir diperbarui:** 2026-12-21
- **Langkah berikutnya:** commit M6, lalu kerjakan M7 (mini-game urutkan kejadian).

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
| M7 | Mini-game urutkan kejadian | BCA-06 | Mini-game muncul setelah `afterPage` dan cerita berlanjut | belum |
| M8 | Rapikan: tata letak tablet, performa, integration test, 3 cerita asli | PRD bagian 5.1 dan 7 | Kriteria selesai prototipe di PRD bagian 5.1 terpenuhi, `core_flow_test` lulus | belum |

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
| BCA-06 | Mini-game template urutkan kejadian | M7 | | | belum |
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
| (cerita 1) | | A | | belum | belum | TTS | belum | belum |
| (cerita 2) | | B | | belum | belum | TTS | belum | belum |
| (cerita 3) | | C | | belum | belum | TTS | belum | belum |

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
| 2026-12-19 | `just_audio` (media3) menambah izin `ACCESS_NETWORK_STATE` di manifest gabungan. Izin `INTERNET` hanya ada di manifest debug dan profile. | Tidak melanggar D-002, tetapi bisa dihapus lewat `tools:node="remove"` jika diinginkan | terbuka |

---

## Log Sesi

Entri terbaru di paling atas. Simpan 15 entri terakhir. Ringkas entri yang lebih lama menjadi satu baris di bagian bawah.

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
