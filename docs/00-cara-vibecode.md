# Cara Vibecode Jelajah Kisah di VS Code

Panduan ini untuk Anda, bukan untuk AI. Isinya cara memasang dokumen AI di proyek dan alur kerja supaya AI tetap mengikuti PRD.

---

## 1. Isi Kit

```
jelajah_kisah/                          ← root proyek Flutter (folder berisi pubspec.yaml)
├── README.md                           ← halaman depan repo
├── AGENTS.md                           ← aturan utama, selalu dibaca AI
├── CLAUDE.md                           ← memuat AGENTS.md untuk harness Claude
├── .vscode/extensions.json             ← rekomendasi ekstensi Dart dan Flutter
├── .github/
│   ├── instructions/                   ← aturan per area, otomatis aktif sesuai file yang disentuh AI
│   │   ├── flutter-dart.instructions.md     lib/**/*.dart
│   │   ├── ui-anak.instructions.md          layar, widget, tema
│   │   ├── reader.instructions.md           lib/features/reader/
│   │   ├── story-data.instructions.md       aset cerita, parser, validator
│   │   ├── database.instructions.md         Drift dan repository
│   │   ├── quiz-minigame.instructions.md    kuis, koleksi, mini-game
│   │   ├── testing.instructions.md          test/ dan integration_test/
│   │   ├── android.instructions.md          android/
│   │   └── dependencies.instructions.md     pubspec.yaml
│   └── skills/                         ← alur kerja yang dipanggil dengan /nama-skill
│       ├── kerjakan-milestone/
│       ├── cek-prd/
│       ├── tambah-cerita/
│       ├── perbaiki-bug/
│       ├── catat-progres/
│       └── ubah-lingkup/
└── docs/
    ├── 00-cara-vibecode.md             ← file ini
    ├── 01-user-flow.md
    ├── 02-PRD.md
    ├── 03-tech-stack.md
    ├── 04-format-cerita.md             ← spesifikasi data cerita
    ├── konten/                         ← naskah, brief ilustrasi, daftar aset 3 cerita
    ├── DECISIONS.md                    ← keputusan Anda, AI tidak boleh mengubahnya sendiri
    └── PROGRESS.md                     ← ingatan proyek di antara sesi chat
```

Cara kit ini menjaga AI tetap sesuai PRD:
- **`AGENTS.md`** selalu masuk ke setiap chat. Isinya ruang lingkup prototipe, larangan, dan urutan sumber kebenaran.
- **File `.instructions.md`** hanya aktif saat AI menyentuh file di areanya. Aturan detail tidak memenuhi setiap chat.
- **`DECISIONS.md`** mencegah AI memutuskan ulang hal yang sudah Anda putuskan atau tunda, misalnya akun dan server.
- **`PROGRESS.md`** membuat chat baru tahu milestone mana yang sedang dikerjakan.
- **Kode PRD di nama test** (misalnya `BCA-08: ...`) membuktikan setiap kebutuhan benar-benar dikerjakan.

---

## 2. Setup (Sekali Saja)

1. Pasang Flutter SDK, VS Code, dan GitHub Copilot.
2. Ambil repo dan tambahkan file Flutter ke dalamnya:
   ```bash
   git clone https://github.com/Lindanzulfan/jelajah-kisah.git jelajah_kisah
   cd jelajah_kisah
   flutter create --org id.jelajahkisah --platforms android --project-name jelajah_kisah .
   ```
   `flutter create .` hanya menambah file yang belum ada, jadi file kit (termasuk `README.md`) tidak tertimpa. Nama folder memakai garis bawah (`jelajah_kisah`) karena nama paket Dart tidak boleh memakai tanda hubung.
3. Commit file Flutter, supaya Anda selalu bisa kembali ke titik ini:
   ```bash
   git add .
   git commit -m "chore: proyek Flutter awal"
   git push
   ```
4. Jika kit ini tidak diambil dari GitHub, buat proyek dengan `flutter create --org id.jelajahkisah --platforms android jelajah_kisah`, lalu salin semua isi kit ke foldernya, termasuk folder tersembunyi `.github/` dan `.vscode/`.
5. Buka folder `jelajah_kisah/` di VS Code (**File > Open Folder**). Buka folder yang berisi `pubspec.yaml`, bukan folder induknya.
6. Pasang ekstensi yang direkomendasikan saat VS Code menawarkannya (Dart dan Flutter).
7. Di Chat view, pilih harness **Copilot**.
8. Cek apakah semua file terbaca: jalankan **Chat: Open Customizations** dari Command Palette (`Ctrl+Shift+P`).
   - Tab **Instructions** harus menampilkan `AGENTS.md` dan 9 file `.instructions.md`.
   - Tab **Skills** harus menampilkan 6 skill.

---

## 3. Alur Kerja Harian

```
Chat baru → /kerjakan-milestone Mx → cek hasil di HP → /cek-prd → /catat-progres → commit
```

1. **Buka chat baru untuk setiap milestone atau tugas.** Chat yang terlalu panjang membuat AI lupa aturan.
2. **Jalankan `/kerjakan-milestone M0`.** AI membaca PROGRESS, DECISIONS, dan PRD, menulis rencana, lalu mengerjakan dan menjalankan test.
3. **Cek hasilnya.** Baca ringkasan AI, lihat perubahan di tab Source Control, lalu jalankan `flutter run` di HP.
4. **Jalankan `/cek-prd`** sebelum commit. AI mencari pelanggaran PRD tanpa mengubah file.
5. **Jalankan `/catat-progres`**, lalu commit dengan pesan yang disarankan AI.

Mulai dari M0 dan kerjakan berurutan sampai M8. Daftarnya ada di `docs/PROGRESS.md`.

---

## 4. Daftar Skill

| Skill | Kapan dipakai | Contoh |
|---|---|---|
| `/kerjakan-milestone` | Mulai atau lanjut milestone | `/kerjakan-milestone M2` |
| `/cek-prd` | Sebelum commit, atau saat ragu kode masih sesuai PRD | `/cek-prd lib/features/quiz` |
| `/tambah-cerita` | Menambah cerita dari naskah | `/tambah-cerita Malin Kundang, Sumatera Barat, C` lalu tempel naskahnya |
| `/perbaiki-bug` | Ada error, crash, atau tampilan salah | `/perbaiki-bug aplikasi crash saat buka halaman p07` lalu tempel log |
| `/catat-progres` | Akhir sesi | `/catat-progres` |
| `/ubah-lingkup` | Ingin fitur di luar PRD atau mengubah keputusan | `/ubah-lingkup saya mau anak bisa login pakai kode kelas` |

---

## 5. Contoh Prompt

| Kurang jelas | Lebih baik |
|---|---|
| "Bikin halaman baca yang bagus" | `/kerjakan-milestone M2` |
| "Tambahin login" | `/ubah-lingkup anak login pakai kode kelas`. AI akan mengingatkan bahwa jenis akun masih ditunda (T-01). |
| "Kok error?" | `/perbaiki-bug` + langkah yang Anda lakukan + log error lengkap |
| "Rapikan semua kode" | "Rapikan `lib/features/reader/presentation/reader_screen.dart` saja, perilakunya jangan berubah, test harus tetap lulus" |
| "Lanjut" (di chat lama yang sudah panjang) | Chat baru, lalu `/kerjakan-milestone` |

Saat membahas fitur, lampirkan `docs/02-PRD.md` lewat **Add Context** (ikon +) di kolom chat. Tautan ke dokumen di dalam instruksi tidak menjamin isinya ikut terbaca AI.

---

## 6. Kalau AI Mulai Melenceng

Tanda-tandanya:
- Menambah package `http`, Firebase, atau package di luar daftar.
- Menulis kode login, akun, atau server.
- Menulis teks UI langsung di widget, bukan di `app_strings.dart`.
- Memakai warna merah atau kata "Salah" di kuis.
- Melewati test, atau mengubah test supaya lulus.
- Mengubah `docs/DECISIONS.md` tanpa bertanya.

Yang bisa Anda lakukan:
1. Hentikan dan tulis: "Baca ulang `AGENTS.md` bagian 3 dan `docs/DECISIONS.md`, lalu jelaskan bagian mana yang kamu langgar."
2. Jalankan `/cek-prd`.
3. Batalkan perubahan yang salah lewat tab Source Control, atau dengan `git restore <file>`.
4. Mulai chat baru.

---

## 7. Aturan Emas

- **Dokumen dulu, kode belakangan.** Ide fitur baru masuk lewat `/ubah-lingkup`, bukan langsung minta dikodekan.
- **Commit setiap kali test hijau.** Commit kecil membuat kesalahan AI mudah dibatalkan.
- **Satu chat, satu tugas.**
- **Hanya Anda yang memutuskan.** AI boleh mengusulkan, tetapi `docs/DECISIONS.md` hanya berubah setelah Anda setuju.
- **Uji di HP murah sungguhan.** AI tidak bisa mengecek performa dan suara TTS.

---

## 8. Harness Lain

| Harness | Yang terbaca |
|---|---|
| Copilot (bawaan) | `AGENTS.md`, `.github/instructions/`, `.github/skills/` |
| Claude | `CLAUDE.md` (memuat `AGENTS.md`). File di `.github/instructions/` dan `.github/skills/` tidak terbaca. Jika perlu, salin skill ke `.claude/skills/` dan instruksi ke `.claude/rules/` dengan frontmatter `paths`. |
| OpenAI Codex | `AGENTS.md` dan `.github/skills/`. File di `.github/instructions/` tidak tercantum di dokumentasi Codex. |

Kit ini tidak memakai prompt file (`.prompt.md`). Menurut dokumentasi VS Code, prompt file hanya jalan di harness Local, yang dijadwalkan dihapus paling lambat Februari 2027. Skill menggantikan fungsinya.

---

## 9. Jika Ada Masalah

| Masalah | Yang dicek |
|---|---|
| Instruksi atau skill tidak muncul di Customizations | Folder yang dibuka harus folder berisi `pubspec.yaml`. Nama file harus tepat. Nama skill di frontmatter harus sama dengan nama foldernya. |
| AI tidak mengikuti aturan | Lihat bagian **References** di jawaban AI untuk mengecek file instruksi mana yang ikut terbaca. Jika file yang dibutuhkan tidak ada, lampirkan lewat Add Context. |
| Skill tidak dipakai otomatis | Panggil langsung dengan `/nama-skill`. |

Sumber: [Custom instructions](https://code.visualstudio.com/docs/copilot/customization/custom-instructions), [Custom instructions reference](https://code.visualstudio.com/docs/agents/reference/custom-instructions-reference), [Agent Skills](https://code.visualstudio.com/docs/copilot/customization/agent-skills), [Agent Skills reference](https://code.visualstudio.com/docs/agents/reference/agent-skills-reference), [Prompt files](https://code.visualstudio.com/docs/copilot/customization/prompt-files).
