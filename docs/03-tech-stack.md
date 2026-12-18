# Jelajah Kisah: Rekomendasi Tech Stack

Versi 0.2 (draf). Bagian 0 berisi stack untuk prototipe, tahap yang sedang berjalan. Bagian 1 dan seterusnya berisi rencana untuk MVP. Pilihan backend, login, dan hosting di dalamnya masih berupa opsi, dan baru diputuskan setelah prototipe.

---

## 0. Stack untuk Prototipe

Prototipe hanya berisi aplikasi Flutter. Tidak ada backend, login, atau server. Ruang lingkupnya mengikuti bagian 5.1 di [02-PRD.md](02-PRD.md).

| Lapisan | Prototipe | Setelah prototipe |
|---|---|---|
| Aplikasi | Flutter + `flutter_riverpod` + `go_router` | Sama |
| Narasi | `just_audio`, file audio dibundel di aplikasi | Sama, audio diunduh dari CDN |
| Animasi dan mini-game | Rive, Flame (1 template: urutkan kejadian) | Sama, template ditambah |
| Data cerita | File JSON dan aset di folder `assets/`, memakai format `story.json` di bagian 5 | Paket cerita diunduh dari server |
| Progres dan koleksi | Drift (SQLite) di perangkat | Sama, ditambah outbox untuk sinkron (bagian 8) |
| Profil | Profil lokal di Drift: nama panggilan dan avatar | Akun, menunggu keputusan jenis akun |
| Backend, dashboard guru, CMS | Tidak ada | Opsi di bagian 9–11 |

**Supaya keputusan akun dan server bisa ditunda tanpa rombak ulang,** layar aplikasi tidak membaca file atau database secara langsung. Layar memanggil lapisan repository, misalnya `StoryRepository` dan `ProfileRepository`. Di prototipe, `StoryRepository` membaca dari `assets/`. Setelah server diputuskan, tim cukup menambah versi yang membaca dari paket unduhan, dan kode pembaca cerita tetap sama.

**Penanda waktu kata untuk 3 cerita prototipe** bisa dibuat semi-otomatis dengan menjalankan alat forced alignment sekali di laptop (bagian 11), lalu dikoreksi manual. Untuk 3 cerita, pekerjaan ini masih wajar dilakukan tanpa CMS.

**Yang tetap berlaku di prototipe:** aturan performa di bagian 6, tata letak HP dan tablet di bagian 7, dan larangan SDK iklan atau analitik di bagian 13.

---

## 1. Batasan dari PRD

Pilihan teknologi di bawah mengikuti batasan berikut:

- **Perangkat:** HP Android 8.0 ke atas dengan RAM 2 GB, sampai tablet 10 inci.
- **Offline:** membaca, kuis, koleksi, dan jurnal harus jalan tanpa internet.
- **Interaksi:** narasi dengan sorotan kata (selisih ≤ 150 ms), ilustrasi yang bisa disentuh, cerita bercabang, mini-game.
- **Dinamis:** cerita, kuis, dan mini-game baru bisa ditambahkan tanpa merilis ulang aplikasi.
- **iOS di Fase 3,** jadi kode sebaiknya bisa dipakai ulang.
- **Tim kecil:** 2 developer mobile, 1 backend, 1 web.
- **Data anak:** aplikasi tidak boleh mengirim ID iklan. Lokasi server belum diputuskan.

---

## 2. Ringkasan Rekomendasi

| Lapisan | Pilihan | Alasan utama |
|---|---|---|
| Aplikasi HP dan tablet | **Flutter** (Dart) | Satu kode untuk Android dan iOS nanti. Flutter menggambar UI sendiri, jadi tampilan buku, peta, dan animasi konsisten di semua versi Android. |
| Animasi interaktif | **Rive** | State machine bisa merespons sentuhan, dan ukuran filenya kecil. Cocok untuk hotspot dan maskot. |
| Mini-game | **Flame** | Game engine 2D untuk Flutter yang bisa disisipkan di halaman cerita. |
| Database lokal | **Drift** (SQLite) | Menyimpan progres, kuis, dan antrean sinkron secara offline. |
| Backend API (setelah prototipe) | **NestJS** (TypeScript) | Bahasa yang sama dengan dashboard web, jadi developer backend dan web bisa saling bantu. |
| Database server (setelah prototipe) | **PostgreSQL** | Relasi sekolah, kelas, dan siswa cocok dengan database relasional. Row-Level Security bisa menjadi lapisan kedua untuk aturan "guru hanya melihat kelasnya". |
| Dashboard guru dan CMS (setelah prototipe) | **Next.js** (React, TypeScript) | Cepat dibuka di browser HP. Ekosistem komponen tabel, grafik, dan editor sudah lengkap. |
| Pengolahan konten | **Worker Python** | Membuat penanda waktu per kata, mengonversi gambar dan audio, lalu menyusun paket cerita. |
| Hosting | **Ditunda.** Opsi: AWS (Jakarta, ap-southeast-3), GCP (Jakarta, asia-southeast2), atau Supabase (Singapura) | Diputuskan setelah prototipe, bersama hasil tinjauan hukum soal lokasi data anak. |

---

## 3. Aplikasi Mobile: Kenapa Flutter

### 3.1 Perbandingan

| Kriteria | Flutter | Kotlin + Compose Multiplatform | React Native | Unity |
|---|---|---|---|---|
| UI kustom (buku, peta, kartu) | Sangat cocok | Cocok | Cocok, perlu library tambahan untuk animasi berat | Cocok untuk game, lemah untuk teks dan aksesibilitas |
| Animasi interaktif dan mini-game | Rive dan Flame tersedia | Rive tersedia, game engine terbatas | Rive dan Skia tersedia | Sangat kuat |
| Performa di HP 2 GB | Baik, dengan disiplin memori gambar | Paling baik di Android | Baik dengan New Architecture | Berat (ukuran dan memori) |
| Ukuran aplikasi | Sedang | Paling kecil | Sedang | Besar |
| iOS dari kode yang sama | Ya | Ya, stabil sejak Compose Multiplatform 1.8.0 (Mei 2025) | Ya | Ya |
| Cocok untuk tim 2 developer | Ya | Ya, jika tim sudah mahir Kotlin | Ya, jika tim kuat di JavaScript | Kurang, butuh keahlian khusus |

**Rekomendasi: Flutter.** Hampir semua layar Jelajah Kisah berupa UI kustom, bukan form standar. Flutter menggambar setiap piksel sendiri, sehingga halaman buku dan animasi tampil sama di Android 8 sampai versi terbaru, di HP maupun tablet. Rive dan Flame juga berjalan di Flutter dalam satu pohon widget dengan teks dan audio.

**Pilihan kedua: Kotlin + Compose Multiplatform,** jika kedua developer mobile sudah mahir Kotlin. Hasilnya lebih ringan di Android, tetapi pilihan game engine untuk mini-game lebih terbatas.

### 3.2 Risiko Flutter dan cara mengatasinya

- **Mesin render berbeda per perangkat.** Flutter memakai Impeller di Android 10 (API 29) ke atas yang mendukung Vulkan. Android 8–9 dan perangkat tanpa Vulkan memakai renderer OpenGL lama ([dokumentasi Flutter](https://docs.flutter.dev/perf/impeller)). Uji kedua jalur ini di HP murah sungguhan, jangan hanya di emulator.
- **Ukuran aplikasi.** Rilis dalam format Android App Bundle supaya Play Store hanya mengirim kode untuk arsitektur prosesor HP pengguna. Cerita tidak dimasukkan ke dalam aplikasi, kecuali satu cerita contoh untuk onboarding offline.

### 3.3 Paket Flutter utama

| Kebutuhan | Paket |
|---|---|
| State management | `flutter_riverpod` |
| Navigasi | `go_router` |
| Database lokal | `drift` |
| Audio narasi | `just_audio` + `audio_session` |
| Animasi interaktif | `rive` |
| Animasi sederhana (opsional) | `lottie` |
| Mini-game | `flame` |
| Unduh di latar belakang | `background_downloader` |
| Sinkron berkala | `workmanager` |
| Status koneksi | `connectivity_plus` |
| Menyimpan token | `flutter_secure_storage` |
| Rekam suara (Fase 2) | `record` |
| Laporan crash | `sentry_flutter`, dengan pengiriman data pribadi dimatikan |
| Notifikasi | `firebase_messaging` saja, tanpa Firebase Analytics |

Cek status pemeliharaan setiap paket di pub.dev saat proyek dimulai.

---

## 4. Arsitektur

Diagram ini menggambarkan MVP. Prototipe hanya berisi kotak "HP atau tablet Android".

```mermaid
flowchart LR
    subgraph Perangkat["HP atau tablet Android"]
        APP["Aplikasi Flutter"]
        DB[("SQLite via Drift<br/>progres, kuis, outbox")]
        PACK["Paket cerita<br/>JSON, WebP, audio, Rive"]
        APP --- DB
        APP --- PACK
    end

    subgraph Browser["Browser"]
        DASH["Dashboard guru<br/>Next.js"]
        CMS["CMS kurator<br/>Next.js"]
    end

    subgraph Cloud["Cloud, lokasi belum diputuskan"]
        API["API NestJS<br/>REST + WebSocket"]
        PG[("PostgreSQL")]
        RD[("Redis")]
        OBJ[("Object storage")]
        CDN["CDN"]
        WRK["Worker Python<br/>alignment, encode, paket"]
    end

    APP -->|"sinkron outbox"| API
    APP -->|"unduh paket cerita"| CDN
    CDN --> OBJ
    DASH --> API
    CMS --> API
    API --> PG
    API --> RD
    API --> OBJ
    WRK --> OBJ
    WRK --> PG
```

---

## 5. Supaya Aplikasi Dinamis: Mesin Cerita Berbasis Data

Aplikasi tidak menyimpan cerita di dalam kode. Aplikasi berisi **mesin cerita** yang membaca file data, lalu menampilkan halaman, cabang, hotspot, kuis, dan mini-game sesuai isi file itu. Kurator menambah cerita lewat CMS, dan cerita baru muncul di aplikasi tanpa update di Play Store.

### 5.1 Isi paket cerita

```
timun-mas_id_v3_phone.zip
├── manifest.json     # id, versi, bahasa, jenjang, hash setiap file
├── story.json        # halaman, kata + waktu, cabang, hotspot, mini-game
├── quiz.json
├── img/p01.webp
├── audio/p01.m4a     # satu file audio per halaman
└── anim/raksasa.riv
```

- CDN menyediakan dua varian paket: `phone` (gambar lebih kecil) dan `tablet`. Aplikasi mengunduh varian yang sesuai layar.
- Satu file audio per halaman membuat cerita bercabang mudah disusun, karena setiap cabang cukup menunjuk halaman lain.
- Audio memakai AAC (`.m4a`) mono. Format ini didukung Android dan iOS, jadi paket yang sama bisa dipakai di Fase 3.
- Aplikasi memeriksa hash setiap file sebelum memakai paket, supaya paket yang rusak saat diunduh tidak membuat aplikasi crash.

### 5.2 Contoh `story.json`

Contoh ini diringkas. Spesifikasi lengkap dan aturan validasinya ada di [04-format-cerita.md](04-format-cerita.md).

```json
{
  "schemaVersion": 1,
  "id": "timun-mas",
  "lang": "id",
  "level": "B2",
  "startPage": "p01",
  "pages": {
    "p01": {
      "image": "img/p01.webp",
      "audio": "audio/p01.m4a",
      "words": [
        { "t": "Dahulu", "s": 0, "e": 420 },
        { "t": "kala", "s": 430, "e": 760, "dict": "kala" }
      ],
      "hotspots": [
        { "x": 0.62, "y": 0.40, "w": 0.15, "h": 0.20,
          "rive": "anim/raksasa.riv", "stateMachine": "main", "trigger": "tap" }
      ],
      "next": "p02"
    },
    "p07": {
      "choice": {
        "prompt": "Apa yang harus Timun Mas lakukan?",
        "options": [
          { "label": "Lari ke hutan", "next": "p08a" },
          { "label": "Bersembunyi di gubuk", "next": "p08b" }
        ]
      }
    }
  },
  "minigames": [
    { "afterPage": "p10", "template": "sequence",
      "params": { "items": [{ "id": "timun" }, { "id": "jarum" }, { "id": "garam" }, { "id": "terasi" }],
                  "correctOrder": ["timun", "jarum", "garam", "terasi"] } }
  ]
}
```

Koordinat hotspot memakai pecahan 0–1 dari lebar dan tinggi gambar. Dengan cara ini posisi hotspot tetap tepat di HP maupun tablet.

`schemaVersion` memungkinkan format paket berkembang. Jika aplikasi lama menerima paket dengan versi skema yang lebih baru, aplikasi meminta pengguna memperbarui aplikasi.

### 5.3 Mini-game sebagai template

Tiga template di PRD (hitung, urutkan, cari benda) dibuat sekali di Flame. Setiap cerita hanya mengisi parameter, misalnya urutan benda yang dilempar Timun Mas. Template baru tetap butuh update aplikasi, tetapi mini-game baru dari template lama tidak.

---

## 6. Supaya Lancar di HP 2 GB

| Area | Cara |
|---|---|
| Gambar | Decode gambar sesuai ukuran layar (`cacheWidth` atau `ResizeImage`). Muat lebih dulu hanya halaman berikutnya, lalu buang halaman yang sudah lewat dari memori. |
| Sorotan kata | Ambil posisi audio dari `just_audio`, lalu hitung posisi di antara update memakai `Ticker`, supaya sorotan bergerak mulus di 60 fps. Cari kata aktif dengan binary search pada daftar waktu kata. |
| Rebuild | Hanya widget teks yang mendengarkan posisi audio. Bungkus teks dengan `RepaintBoundary` supaya ilustrasi tidak ikut digambar ulang. |
| Animasi | Maksimal 2 animasi Rive aktif per halaman. Jeda animasi yang tidak terlihat di layar. |
| Pekerjaan berat | Buka zip dan parsing JSON di isolate terpisah (`Isolate.run`) supaya UI tidak tersendat. |
| Efek visual | Hindari blur, bayangan besar, dan `Opacity` bertumpuk di halaman cerita. |
| Pengukuran | Uji dalam mode profile di perangkat acuan. Anggaran waktu per frame 16 ms (60 fps). Pantau ANR dan frame lambat di Android vitals (Play Console) dan Sentry. |

**Perangkat uji:** sediakan minimal satu HP Android 8 atau 9, satu HP Android terbaru RAM 2–3 GB, satu tablet 8 inci, dan satu tablet 10 inci.

---

## 7. Tampilan HP dan Tablet

Aplikasi menentukan tata letak dari lebar layar, mengikuti window size class Material 3:

| Kelas | Lebar | Contoh | Tata letak pembaca cerita |
|---|---|---|---|
| Compact | < 600 dp | HP | Satu halaman: ilustrasi penuh, teks di bawah atau di atas ilustrasi |
| Medium | 600–839 dp | Tablet kecil, HP lipat | Satu halaman dengan ilustrasi lebih besar dan huruf lebih besar |
| Expanded | ≥ 840 dp | Tablet 10 inci lanskap | Dua halaman berdampingan seperti buku |

Aturan tambahan:
- Peta Nusantara bisa dicubit untuk zoom di HP. Di tablet, seluruh peta muat dalam satu layar.
- Area sentuh minimal 48 dp di semua ukuran layar (sesuai PRD).
- Dashboard guru di Next.js memakai breakpoint yang sama, supaya guru nyaman membukanya dari HP.

---

## 8. Offline dan Sinkronisasi

Aplikasi memakai **pola outbox**:

1. Setiap aksi anak (halaman dibaca, jawaban kuis, isi jurnal) disimpan sebagai event di tabel `outbox` di SQLite, lengkap dengan UUID dan waktu lokal.
2. `workmanager` mengirim antrean secara berkala dan setiap kali koneksi kembali.
3. Server menerima event secara idempoten: event dengan UUID yang sama tidak tercatat dua kali.
4. Server menerapkan aturan bentrok dari PRD (OFF-03): progres memakai halaman terjauh, semua percobaan kuis disimpan.
5. Untuk data dari server (tugas, daftar kelas, katalog cerita), aplikasi meminta perubahan sejak sinkron terakhir (`updated_since`).

Sebagian besar data Jelajah Kisah berupa event yang hanya ditambah, jarang diubah. Pola outbox sudah cukup untuk kebutuhan ini. Pertimbangkan mesin sinkron siap pakai seperti PowerSync hanya jika nanti banyak data yang bisa diedit dari dua perangkat sekaligus.

---

## 9. Backend

Backend belum dibutuhkan untuk prototipe. Isi bagian ini adalah opsi untuk MVP.

### 9.1 Komponen

- **NestJS** untuk REST API, didokumentasikan dengan OpenAPI. Klien Dart (aplikasi) dan TypeScript (dashboard) dibuat otomatis dari spesifikasi OpenAPI, jadi tipe data di ketiga sisi selalu sama.
- **PostgreSQL** sebagai database utama.
- **Redis** untuk pembatasan percobaan OTP dan login, antrean job (BullMQ), dan WebSocket Mode Kelas di Fase 2.
- **Object storage + CDN** untuk paket cerita dan rekaman.

### 9.2 Autentikasi

Cara login bergantung pada keputusan jenis akun. Tabel di bawah mengikuti usulan di PRD.

| Pengguna | Cara |
|---|---|
| Orang tua dan guru | OTP lewat SMS atau WhatsApp. Pilih penyedia OTP dengan rute lokal Indonesia. |
| Siswa | Kode kelas + kata sandi gambar. Server menerbitkan access token berumur pendek dan refresh token yang terikat ke perangkat. Profil terkunci setelah 3 kali salah (AKN-08). |

Aturan akses (GUR-09) dicek di dua tempat: di kode NestJS, dan di Row-Level Security PostgreSQL sebagai pengaman kedua.

### 9.3 Alternatif: Supabase

Supabase menyediakan PostgreSQL, autentikasi, storage, Row-Level Security, dan realtime dalam satu layanan, sehingga MVP bisa lebih cepat jadi. Ada dua catatan:

- Region terdekat yang tersedia adalah Singapura ([dokumentasi Supabase](https://supabase.com/docs/guides/platform/regions)). Pilihan ini hanya bisa dipakai jika tinjauan hukum mengizinkan data anak disimpan di luar Indonesia.
- Login siswa dengan kata sandi gambar tetap perlu kode kustom (misalnya Edge Function yang menerbitkan token).

Kedua jalur memakai PostgreSQL, jadi pindah dari Supabase ke backend sendiri nanti tetap mungkin.

---

## 10. Dashboard Guru dan CMS (Next.js)

| Kebutuhan | Library |
|---|---|
| Komponen UI | Tailwind CSS + shadcn/ui |
| Data dari API | TanStack Query |
| Tabel progres siswa | TanStack Table |
| Grafik hasil kuis | Recharts |
| Laporan Excel | ExcelJS |
| Laporan PDF | Render HTML ke PDF di server |
| Editor cabang cerita (CMS) | React Flow |
| Editor waktu kata (CMS) | wavesurfer.js dengan plugin regions |
| Penempatan hotspot (CMS) | Kanvas di atas gambar halaman, menyimpan koordinat 0–1 |

Dashboard guru dan CMS bisa berada di satu proyek Next.js dengan akses berbasis peran. Ini mengurangi jumlah proyek yang harus dirawat developer web.

---

## 11. Pengolahan Konten (Worker Python)

Saat kurator mengunggah naskah, gambar, dan audio, worker menjalankan langkah berikut:

1. **Penanda waktu per kata (forced alignment).** Teks cerita sudah diketahui, jadi worker cukup mencocokkan teks dengan audio narator. Kandidat alat: model MMS dari Meta (mendukung bahasa Indonesia, cek dukungan untuk tiap bahasa daerah) atau Montreal Forced Aligner. Kurator mengoreksi hasilnya di editor waktu kata.
2. **Gambar:** libvips mengubah ilustrasi ke WebP dalam dua ukuran (phone dan tablet).
3. **Audio:** ffmpeg mengubah audio ke AAC mono dengan bitrate rendah dan menyamakan volume.
4. **Paket:** worker menyusun zip per varian, menghitung hash, lalu mengunggahnya ke object storage.

---

## 12. Baca Nyaring (Fase 2): Rencana Uji Coba

Teks yang dibaca anak sudah diketahui. Masalahnya jadi lebih sederhana dari transkripsi bebas: sistem cukup memeriksa kata mana yang terbaca dan mana yang terlewat.

| Opsi | Kelebihan | Kekurangan |
|---|---|---|
| Di perangkat: model akustik kecil (turunan wav2vec2 atau MMS yang dikuantisasi) lewat ONNX Runtime atau LiteRT | Suara anak tidak keluar dari HP, bisa offline, tanpa biaya per menit | Ukuran model puluhan MB, kecepatan di HP 2 GB belum pasti |
| Di cloud: layanan speech-to-text dengan dukungan `id-ID` | Akurasi awal bisa lebih tinggi, tidak membebani HP | Butuh internet, biaya per menit, data suara anak dikirim ke pihak ketiga (perlu persetujuan dan perjanjian pemrosesan data) |

Uji kedua opsi dengan rekaman anak usia 6–10 tahun dari minimal 3 daerah, sesuai syarat NYR di PRD. Keputusan diambil dari angka akurasi dan kecepatan hasil uji.

---

## 13. Privasi di Level Teknis

- Google Play melarang aplikasi yang khusus menyasar anak mengirim pengenal seperti Advertising ID ([Data practices in Families apps](https://support.google.com/googleplay/android-developer/answer/11043825?hl=en-GB)). Jangan pasang SDK iklan atau analitik yang mengirim ID tersebut.
- Analitik memakai event first-party yang dikirim lewat jalur outbox yang sama ke backend sendiri.
- Sentry dipasang dengan pengiriman data pribadi dimatikan, atau di-host sendiri.
- Notifikasi hanya untuk laporan orang tua dan tugas dari guru.

---

## 14. DevOps

| Kebutuhan | Pilihan |
|---|---|
| Repositori dan CI | GitHub + GitHub Actions |
| Build dan tanda tangan aplikasi | Fastlane atau Codemagic |
| Distribusi pilot | Jalur internal testing dan closed testing di Google Play Console |
| Lingkungan | dev, staging, production |
| Menjalankan API dan worker | Container terkelola, lokasi menyusul |
| Database | PostgreSQL terkelola dengan backup harian |
| Pemantauan | Sentry untuk aplikasi dan web, log dan metrik server di layanan cloud yang dipilih |

---

## 15. Keputusan

**Perlu dicek sebelum prototipe dimulai:** keahlian tim mobile. Jika developer yang membangun prototipe lebih kuat di Kotlin daripada Dart, bandingkan ulang Flutter dengan Compose Multiplatform.

**Ditunda sampai prototipe selesai:**
1. Jenis akun dan cara login.
2. Lokasi server dan penyedia backend (backend sendiri atau Supabase).
3. Penyedia OTP SMS atau WhatsApp.
4. Cara memproses pengenalan suara (bagian 12).

---

## Sumber

- [Flutter: Impeller rendering engine](https://docs.flutter.dev/perf/impeller)
- [JetBrains: Compose Multiplatform 1.8.0, iOS stabil](https://blog.jetbrains.com/kotlin/2025/05/compose-multiplatform-1-8-0-released-compose-multiplatform-for-ios-is-stable-and-production-ready/)
- [Supabase: Available regions](https://supabase.com/docs/guides/platform/regions)
- [Google Play: Data practices in Families apps](https://support.google.com/googleplay/android-developer/answer/11043825?hl=en-GB)
