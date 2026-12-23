# AGENTS.md: Jelajah Kisah (Prototipe)

Petunjuk utama untuk AI coding agent. File ini berlaku untuk seluruh proyek dan selalu dibaca.

Aturan khusus per area ada di `.github/instructions/` dan otomatis berlaku saat agent menyentuh file di area itu. Alur kerja siap pakai ada di `.github/skills/` dan bisa dipanggil dengan `/nama-skill`.

---

## 1. Proyek

Jelajah Kisah adalah aplikasi Android untuk membaca cerita rakyat Nusantara, ditujukan untuk anak usia 5–12 tahun. Anak memilih cerita di peta Indonesia, membaca dengan narasi dan sorotan kata, menyentuh ilustrasi, memilih jalan cerita, menjawab kuis, lalu mendapat kartu tokoh.

**Tahap sekarang: prototipe.** Tujuannya membuktikan bahwa alur inti menarik untuk anak dan lancar di HP Android RAM 2 GB serta tablet.

```
Pilih profil → Peta → Provinsi → Detail cerita → Membaca → (Mini-game) → Kuis → Kartu tokoh → Koleksi
```

---

## 2. Sumber Kebenaran

Jika dokumen saling bertentangan, ikuti urutan ini:

1. `docs/DECISIONS.md`: keputusan pemilik proyek.
2. `docs/02-PRD.md` bagian 5.1: apa yang dibangun di prototipe.
3. File ini dan `.github/instructions/`: cara membangunnya.
4. `docs/01-user-flow.md`, `docs/03-tech-stack.md`, `docs/04-format-cerita.md`: rujukan detail.

Jika menemukan pertentangan, **berhenti dan tanyakan** ke pemilik proyek. Jangan memilih sendiri.

Kode seperti `BCA-01` merujuk ke tabel kebutuhan di PRD bagian 6. Sebelum mengerjakan sebuah fitur, baca baris kebutuhannya di PRD.

---

## 3. Ruang Lingkup Prototipe

### Kerjakan

| Area | Isi | Kode PRD |
|---|---|---|
| Profil | Profil lokal: nama panggilan, avatar, kelas. Maksimal 6 profil per perangkat. | PRO-01, PRO-02 |
| Beranda | Peta dengan pin provinsi, Rak Buku (Lanjutkan membaca, Sudah selesai), Koleksi | BRD-01, BRD-03, BRD-05 |
| Membaca | Narasi + sorotan kata, mode Dibacakan dan Baca sendiri, kamus sentuh, hotspot, cerita bercabang, ukuran huruf dan kecepatan narasi, simpan posisi | BCA-01 s.d. BCA-05, BCA-07, BCA-08 |
| Mini-game | 1 template: urutkan kejadian | BCA-06 |
| Setelah membaca | Kuis 3–5 soal tanpa tanda merah, kartu tokoh sekali per cerita | KUI-01 s.d. KUI-03, KOL-01 |
| Konten | 8 cerita draf dari 7 provinsi (2 jenjang A, 3 B, 3 C), 3 bercabang, dibundel di `assets/`. Daftar dan status tinjauannya di `docs/konten/README.md` (D-013). | - |
| Platform | Android 8.0 (API 26) ke atas, HP dan tablet | - |

### Jangan kerjakan

- Login, akun, OTP, kode kelas (keputusan D-001, ditunda T-01).
- Backend, panggilan HTTP, sinkronisasi, unduh cerita (D-002, T-02).
- Dashboard guru, Area Orang Tua, CMS.
- SDK iklan, analitik, Firebase, pembelian dalam aplikasi (D-007).
- Fitur Fase 2: baca nyaring, buat ending, rekam suara, Kacamata Tokoh, bahasa daerah.
- Streak, papan peringkat, timer yang menekan anak, cerita yang dikunci (D-005).

Jika sebuah tugas butuh salah satu hal di atas, berhenti dan tanyakan.

---

## 4. Peta Dokumen

| File | Isi | Baca saat |
|---|---|---|
| `docs/PROGRESS.md` | Milestone aktif, pelacakan kebutuhan PRD, log sesi | Awal dan akhir setiap tugas |
| `docs/DECISIONS.md` | Keputusan yang berlaku dan yang ditunda | Awal setiap tugas |
| `docs/02-PRD.md` | Kebutuhan produk, kode kebutuhan, kriteria penerimaan | Sebelum mengerjakan fitur |
| `docs/01-user-flow.md` | Alur layar dan kasus khusus | Sebelum membuat atau mengubah layar |
| `docs/03-tech-stack.md` | Alasan pilihan teknologi, aturan performa | Sebelum menambah package atau mengubah arsitektur |
| `docs/04-format-cerita.md` | Spesifikasi `index.json`, `story.json`, `quiz.json` | Sebelum menyentuh data cerita, parser, atau validator |
| `docs/konten/` | Naskah, brief ilustrasi, dan daftar aset 3 cerita prototipe | Sebelum mengubah isi cerita atau aset |

---

## 5. Tech Stack

| Kebutuhan | Pilihan |
|---|---|
| Framework | Flutter stable terbaru, Dart null safety |
| Widget Material | `material_ui`, bukan `package:flutter/material.dart` (D-011) |
| State | `flutter_riverpod` 3.x, tanpa code generation (D-010) |
| Navigasi | `go_router` |
| Database lokal | `drift`, `drift_flutter` (dev: `drift_dev`, `build_runner`) |
| Narasi | `just_audio` + `audio_session` untuk file audio, `flutter_tts` jika halaman tanpa audio |
| Animasi hotspot | `rive` |
| Mini-game | `flame` |
| ID profil | `uuid` |
| Font | Andika (SIL OFL) di `assets/fonts/` |
| Lint | `flutter_lints` |

Package lain hanya boleh ditambah setelah pemilik proyek setuju. Daftar lengkapnya ada di `.github/instructions/dependencies.instructions.md`.

---

## 6. Perintah

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs  # setelah mengubah tabel Drift
dart run tool/validate_stories.dart                       # tambah --draft jika aset belum lengkap
flutter analyze                                           # harus 0 masalah
flutter test
flutter test integration_test                             # butuh emulator atau HP
flutter run --profile                                     # cek performa di HP sungguhan
flutter build apk --split-per-abi
```

---

## 7. Struktur Folder

```
jelajah_kisah/
├── AGENTS.md
├── CLAUDE.md                              # memuat AGENTS.md untuk harness Claude
├── .vscode/extensions.json               # rekomendasi ekstensi Dart dan Flutter
├── .github/
│   ├── instructions/                      # aturan per area (applyTo)
│   └── skills/                            # alur kerja /nama-skill
├── docs/                                  # PRD, user flow, tech stack, format cerita, progres, keputusan
├── android/                               # minSdk = 26
├── assets/
│   ├── fonts/                             # Andika
│   ├── images/avatars/                    # avatar-01.webp ... avatar-12.webp
│   ├── images/ui/                         # maskot, ikon besar, ilustrasi pengganti
│   ├── map/peta-indonesia.webp
│   ├── sfx/
│   └── stories/
│       ├── index.json
│       └── <id-cerita>/                   # story.json, quiz.json, img/, audio/, anim/
├── lib/
│   ├── main.dart
│   ├── app/
│   │   ├── app.dart                       # MaterialApp.router
│   │   ├── router.dart
│   │   └── theme/                         # app_colors.dart, app_text_styles.dart, app_theme.dart
│   ├── core/
│   │   ├── database/app_database.dart     # tabel Drift (+ .g.dart hasil generate)
│   │   ├── layout/window_size.dart        # compact / medium / expanded
│   │   ├── strings/app_strings.dart       # semua teks UI
│   │   └── widgets/                       # BigButton, SpeakerButton, ErrorView, ...
│   └── features/
│       ├── profile/    {domain, data, presentation}
│       ├── map/        {presentation}
│       ├── library/    {presentation}     # Rak Buku
│       ├── story/      {domain, data, presentation}
│       │               # data: story_repository.dart, asset_story_repository.dart,
│       │               #       story_parser.dart, story_validator.dart
│       ├── reader/     {domain, data, presentation}
│       │               # data/narration: narration_service.dart, audio_file_narration.dart,
│       │               #                 tts_narration.dart, narration_speed.dart
│       ├── minigame/sequence/
│       ├── quiz/       {domain, data, presentation}
│       └── collection/ {data, presentation}
├── test/
│   ├── fixtures/stories/cerita-uji/
│   ├── fakes/                             # FakeNarrationService, repository palsu
│   └── features/                          # cermin lib/features/
├── integration_test/core_flow_test.dart
└── tool/validate_stories.dart
```

Aturan struktur:
- Kode dikelompokkan per fitur. Arah dependensi: `presentation` → `domain` ← `data`.
- Widget tidak boleh membaca aset, file, atau database secara langsung. Widget mengambil data lewat provider repository.
- `core/` tidak boleh meng-import `features/`.
- `domain/`, `story_parser.dart`, dan `story_validator.dart` ditulis dalam Dart murni, tanpa import `package:flutter`.
- Satu widget publik per file. Usahakan setiap file ≤ 300 baris.
- Nama file dan folder aset memakai huruf kecil dan tanda hubung.

---

## 8. Arsitektur Singkat

- **Repository:** `StoryRepository`, `ProgressRepository`, `ProfileRepository`, `QuizAttemptRepository`, `CardRepository`. Di prototipe, data berasal dari `assets/` dan Drift. Lapisan ini memungkinkan keputusan akun dan server ditunda.
- **Narasi:** interface `NarrationService` dengan dua implementasi, `AudioFileNarration` dan `TtsNarration`. Rinciannya ada di `.github/instructions/reader.instructions.md`.
- **Rute:**

| Path | Layar |
|---|---|
| `/` | Pilih profil, atau `/profile/new` jika belum ada profil |
| `/map`, `/library`, `/collection` | Tab bawah dalam `StatefulShellRoute` |
| `/province/:provinceId` | Daftar cerita satu provinsi |
| `/story/:storyId` | Detail cerita dan pilihan mode |
| `/story/:storyId/read` | Pembaca |
| `/story/:storyId/minigame/:pageId` | Mini-game |
| `/story/:storyId/quiz` | Kuis |
| `/story/:storyId/reward` | Kartu tokoh |

---

## 9. Cara Bekerja

1. Baca `docs/PROGRESS.md` dan `docs/DECISIONS.md` sebelum menulis kode.
2. Baca baris kebutuhan PRD yang terkait tugas, dan alurnya di `docs/01-user-flow.md`.
3. Kerjakan perubahan kecil yang fokus pada satu tugas. Jangan merapikan kode di luar tugas tanpa diminta.
4. Tulis atau perbarui test bersama kodenya. Nama test diawali kode PRD jika terkait kebutuhan.
5. Jalankan `flutter analyze` dan `flutter test`, ditambah `dart run tool/validate_stories.dart` jika menyentuh cerita atau parser. Perbaiki sampai lulus.
6. Perbarui `docs/PROGRESS.md`: status milestone, tabel pelacakan, dan log sesi.
7. Laporkan apa yang selesai, hasil setiap perintah, dan apa yang belum.

Jika kebutuhan tidak jelas, berhenti dan tanyakan. Jangan menebak. Jangan menghapus atau menimpa aset cerita, audio, atau file Rive tanpa diminta.

### Checklist sebelum selesai

- [ ] `flutter analyze` bersih dan `flutter test` lulus
- [ ] Tidak ada teks UI di luar `app_strings.dart`
- [ ] Tidak ada panggilan jaringan, SDK analitik, atau SDK iklan
- [ ] Widget mengambil data hanya lewat provider repository
- [ ] Tidak ada yang bertentangan dengan `docs/DECISIONS.md`
- [ ] `docs/PROGRESS.md` sudah diperbarui
