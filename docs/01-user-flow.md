# Jelajah Kisah: User Flow

Versi 0.2 (draf). Dokumen ini pendamping [02-PRD.md](02-PRD.md). Kode fitur di dalam kurung siku, misalnya `[BCA-03]`, merujuk ke daftar kebutuhan di PRD.

Label **(Fase 2)** menandai alur yang tidak masuk MVP.

**Untuk prototipe:** yang dibangun hanya Flow 2 (tanpa unduhan dan tugas guru) dan Flow 3 (tanpa baca nyaring dan fitur Fase 2), ditambah layar pilih profil lokal tanpa login. Flow 1 (onboarding dan akun) masih usulan dan menunggu keputusan jenis akun.

---

## 1. Peran Pengguna

| Peran | Perangkat utama | Cara masuk |
|---|---|---|
| Anak / siswa (5–12 tahun) | HP atau tablet Android, sering dipakai bergantian | Kode kelas + kata sandi gambar (akun sekolah), atau profil anak di akun orang tua (akun rumah) |
| Orang tua | HP Android | Nomor HP + OTP |
| Guru | Dashboard web responsif, dibuka dari browser HP, laptop, atau dari aplikasi Android | Nomor HP atau email + OTP, lalu verifikasi sekolah lewat NPSN |
| Kurator konten (internal) | Web CMS | Akun internal |

---

## 2. Peta Layar (Sitemap)

```mermaid
flowchart TD
    APP["Aplikasi Jelajah Kisah"] --> ANAK["Mode Anak"]
    APP --> ORT["Area Orang Tua<br/>(di balik gerbang orang tua)"]
    APP --> GURU["Dashboard Guru<br/>(web responsif)"]

    ANAK --> PETA["Peta Nusantara"]
    ANAK --> RAK["Rak Buku"]
    ANAK --> KOL["Koleksi"]
    ANAK --> KARYA["Karyaku"]

    RAK --> RAK1["Tugas dari guru"]
    RAK --> RAK2["Lanjutkan membaca"]
    RAK --> RAK3["Cerita diunduh"]

    KOL --> KOL1["Kartu tokoh"]
    KOL --> KOL2["Lencana daerah"]

    KARYA --> KAR1["Jurnal baca"]
    KARYA --> KAR2["Ending buatanku (Fase 2)"]
    KARYA --> KAR3["Rekaman suaraku (Fase 2)"]

    ORT --> ORT1["Progres anak"]
    ORT --> ORT2["Laporan mingguan"]
    ORT --> ORT3["Batas waktu layar"]
    ORT --> ORT4["Rekam dongeng keluarga (Fase 2)"]
    ORT --> ORT5["Privasi dan data"]

    GURU --> G1["Kelas dan siswa"]
    GURU --> G2["Tugas baca"]
    GURU --> G3["Pantau progres"]
    GURU --> G4["Moderasi karya (Fase 2)"]
    GURU --> G5["Mode kelas (Fase 2)"]
    GURU --> G6["Laporan"]
```

**Navigasi Mode Anak:** empat tombol besar di bagian bawah layar (Peta, Rak Buku, Koleksi, Karyaku). Setiap tombol memakai ikon dan suara, jadi anak yang belum lancar membaca tetap bisa berpindah menu.

---

## 3. Flow 1: Onboarding

### 1a. Orang tua mendaftarkan anak (akun rumah)

```mermaid
flowchart TD
    A["Buka aplikasi"] --> B{"Pilih peran"}
    B -->|"Saya orang tua"| C["Masukkan nomor HP"]
    C --> D["Verifikasi OTP"]
    D --> E["Baca ringkasan privasi<br/>dan setujui pemrosesan data anak"]
    E --> F["Buat profil anak:<br/>nama panggilan, kelas, avatar"]
    F --> G{"Ikut tes jenjang singkat?"}
    G -->|"Ya"| H["Anak membaca 3 teks pendek<br/>dan menjawab 3 soal"]
    G -->|"Lewati"| I["Jenjang awal ditebak dari kelas"]
    H --> J["Jenjang awal ditetapkan"]
    I --> J
    J --> K["Atur batas waktu layar harian"]
    K --> L{"Tambah anak lain?"}
    L -->|"Ya"| F
    L -->|"Tidak"| M["Masuk Mode Anak: Peta Nusantara"]
```

Aturan:
- Persetujuan orang tua wajib sebelum profil anak dibuat `[AKN-02]`.
- Aplikasi tidak meminta foto, tanggal lahir lengkap, atau lokasi anak. Cukup nama panggilan dan kelas `[AKN-03]`.
- Tes jenjang bisa diulang kapan saja dari Area Orang Tua.

### 1b. Guru membuat kelas

```mermaid
flowchart TD
    A["Pilih 'Saya guru'"] --> B["Daftar dengan nomor HP atau email + OTP"]
    B --> C["Masukkan NPSN sekolah"]
    C --> D{"Sekolah sudah terdaftar?"}
    D -->|"Ya"| E["Gabung ke sekolah"]
    D -->|"Belum"| F["Daftarkan sekolah,<br/>guru jadi admin sekolah"]
    E --> G["Buat kelas: nama dan tingkat"]
    F --> G
    G --> H{"Cara tambah siswa"}
    H -->|"Impor"| I["Unggah daftar siswa (Excel/CSV)"]
    H -->|"Manual"| J["Ketik nama panggilan siswa"]
    I --> K["Sistem membuat kode kelas, QR,<br/>dan kartu masuk berisi kata sandi gambar"]
    J --> K
    K --> L["Kirim tautan persetujuan ke orang tua<br/>(WhatsApp atau SMS)"]
    L --> M["Dashboard guru"]
```

Aturan:
- Sebelum orang tua menyetujui, akun siswa berjalan dalam **mode terbatas**: siswa bisa membaca dan mengerjakan kuis, tetapi fitur rekam suara dan unggah karya tertutup `[AKN-06]`.
- Kartu masuk bisa dicetak guru dan ditempel di buku siswa.

### 1c. Siswa masuk dengan kode kelas

```mermaid
flowchart TD
    A["Pilih 'Masuk dengan kode kelas'"] --> B["Ketik kode atau pindai QR"]
    B --> C["Pilih nama sendiri<br/>dari daftar avatar teman sekelas"]
    C --> D["Ketuk 3 gambar kata sandi"]
    D --> E{"Benar?"}
    E -->|"Salah, kurang dari 3 kali"| D
    E -->|"Salah 3 kali"| F["Tampil pesan: minta bantuan guru"]
    F --> G["Guru mereset kata sandi<br/>dari dashboard"]
    G --> D
    E -->|"Benar"| H["Beranda: Peta Nusantara"]
```

Aturan perangkat bersama `[AKN-05]`:
- Satu perangkat bisa menyimpan banyak profil siswa.
- Setelah 10 menit tanpa aktivitas, atau saat siswa menekan "Selesai", aplikasi kembali ke layar pilih nama.

---

## 4. Flow 2: Menemukan Cerita

```mermaid
flowchart TD
    A["Beranda"] --> B{"Masuk dari mana?"}
    B -->|"Peta"| C["Ketuk provinsi"]
    C --> D["Daftar cerita provinsi itu,<br/>diurutkan sesuai jenjang anak"]
    B -->|"Rak Buku: Tugas"| E["Daftar tugas dengan tenggat"]
    B -->|"Rak Buku: Lanjutkan"| F["Buka halaman terakhir"]
    D --> G["Detail cerita: sampul, durasi,<br/>jenjang, tema"]
    E --> G
    G --> H{"Sudah diunduh?"}
    H -->|"Belum, ada internet"| I["Unduh atau baca langsung"]
    H -->|"Belum, tanpa internet"| J["Tampil pesan: sambungkan internet<br/>untuk mengunduh"]
    H -->|"Sudah"| K{"Pilih mode"}
    I --> K
    K -->|"Dibacakan"| L["Pembaca Cerita"]
    K -->|"Baca sendiri"| L
    K -->|"Baca nyaring (Fase 2)"| N["Flow 3a"]
    F --> L
```

Aturan:
- Tidak ada cerita yang dikunci. Cerita di atas jenjang anak tetap bisa dibuka dan diberi tanda "Tantangan" `[BRD-03]`.
- Provinsi berubah warna saat anak menyelesaikan cerita pertamanya di provinsi itu. Peta menjadi tanda kemajuan, tidak menjadi gerbang.
- Tugas dari guru selalu tampil paling atas di Rak Buku.

---

## 5. Flow 3: Membaca Cerita (Alur Inti)

```mermaid
flowchart TD
    A["Halaman cerita tampil"] --> B["Narasi berjalan,<br/>kata yang dibacakan menyala"]
    B --> C{"Anak berinteraksi?"}
    C -->|"Ketuk kata"| D["Kamus: arti, gambar, pengucapan"]
    C -->|"Ketuk ilustrasi"| E["Animasi atau suara pendek"]
    C -->|"Tidak"| F{"Halaman ini titik cabang?"}
    D --> F
    E --> F
    F -->|"Ya"| G["Anak memilih tindakan tokoh"]
    G --> H["Cerita lanjut ke cabang pilihan"]
    F -->|"Tidak"| I{"Halaman ini mini-game?"}
    H --> I
    I -->|"Ya"| J["Mini-game: hitung, urutkan,<br/>atau cari benda"]
    I -->|"Tidak"| K{"Halaman terakhir?"}
    J --> K
    K -->|"Belum"| A
    K -->|"Ya"| L["Kuis 3–5 soal"]
    L --> M["Umpan balik per soal<br/>dengan penjelasan"]
    M --> N["Hadiah: kartu tokoh,<br/>provinsi berubah warna"]
    N --> O{"Isi jurnal?"}
    O -->|"Ya"| P["Pilih emoji perasaan,<br/>menggambar, atau rekam suara"]
    O -->|"Lewati"| Q{"Lanjut ke mana?"}
    P --> Q
    Q -->|"Baca lagi, pilih cabang lain"| A
    Q -->|"Kacamata Tokoh (Fase 2)"| R["Versi cerita dari tokoh lain"]
    Q -->|"Buat ending (Fase 2)"| S["Flow 4"]
    Q -->|"Kembali"| T["Peta Nusantara"]
```

Aturan:
- Keluar di tengah cerita menyimpan posisi halaman. Saat dibuka lagi, cerita lanjut dari halaman itu `[BCA-08]`.
- Mode "Baca sendiri" mematikan narasi otomatis. Anak masih bisa mengetuk kata untuk mendengar pengucapannya.
- Kuis tidak memakai tanda silang merah. Jawaban salah dijawab dengan penjelasan dan petunjuk halaman tempat jawabannya `[KUI-03]`.
- Kartu tokoh hanya diberikan sekali per cerita, supaya anak tidak mengulang cerita hanya demi hadiah.

### 3a. Mode Baca Nyaring (Fase 2)

```mermaid
flowchart TD
    A["Pilih mode Baca nyaring"] --> B{"Izin mikrofon dan<br/>persetujuan orang tua ada?"}
    B -->|"Tidak"| C["Tawarkan mode Dibacakan"]
    B -->|"Ya"| D["Halaman tampil, anak menekan tombol mikrofon"]
    D --> E["Anak membaca halaman"]
    E --> F["Sistem mencocokkan suara dengan teks"]
    F --> G["Kata terbaca: menyala hijau lembut.<br/>Kata terlewat: digaris bawahi"]
    G --> H{"Anak mengetuk kata bergaris?"}
    H -->|"Ya"| I["Dengar contoh pengucapan"]
    H -->|"Tidak"| J["Halaman berikutnya"]
    I --> J
    J --> K["Akhir cerita: anak mendapat bintang semangat"]
    K --> L["Kata per menit dan daftar kata sulit<br/>dikirim ke guru dan orang tua"]
```

Aturan:
- Anak tidak pernah melihat skor kelancaran berupa angka. Angka hanya tampil di dashboard guru dan Area Orang Tua `[NYR-04]`.
- Rekaman mentah diproses lalu dihapus sesuai kebijakan retensi di PRD bagian 7.

---

## 6. Flow 4: Berkreasi (Fase 2)

### 4a. Buat ending sendiri

```mermaid
flowchart TD
    A["Dari akhir cerita atau Karyaku"] --> B["Pilih halaman tempat ending baru dimulai"]
    B --> C["Editor: ketik teks, rekam suara,<br/>tempel stiker tokoh dan latar"]
    C --> D["Pratinjau"]
    D --> E{"Jenis akun"}
    E -->|"Akun sekolah"| F["Kirim ke guru"]
    F --> G{"Guru meninjau"}
    G -->|"Setujui"| H["Terbit di perpustakaan kelas"]
    G -->|"Minta perbaikan"| I["Siswa menerima catatan guru"]
    I --> C
    H --> J["Teman sekelas membaca<br/>dan memberi stiker apresiasi"]
    E -->|"Akun rumah"| K["Simpan di Karyaku"]
    K --> L["Orang tua melihat di Area Orang Tua"]
```

Aturan:
- Perpustakaan kelas hanya bisa dilihat siswa dan guru di kelas yang sama `[KRE-04]`.
- Teman hanya bisa memberi stiker apresiasi dari daftar yang sudah disediakan. Kolom komentar teks tidak ada.

### 4b. Jadi narator

```mermaid
flowchart TD
    A["Pilih cerita yang sudah selesai dibaca"] --> B["Rekam suara per halaman"]
    B --> C{"Puas dengan rekaman?"}
    C -->|"Belum"| B
    C -->|"Ya"| D["Simpan sebagai versi narasi sendiri"]
    D --> E["Muncul di Karyaku dan Area Orang Tua"]
```

Area Orang Tua punya versi yang sama untuk keluarga: kakek, nenek, atau orang tua merekam dongeng, lalu anak bisa memilih narasi "suara Nenek" saat membaca `[ORT-05]`.

---

## 7. Flow 5: Guru Memberi Tugas dan Memantau

```mermaid
flowchart TD
    A["Dashboard guru"] --> B["Pilih kelas"]
    B --> C["Buat tugas baca"]
    C --> D{"Sumber cerita"}
    D -->|"Cari sendiri"| E["Filter: jenjang, mata pelajaran,<br/>provinsi, tema"]
    D -->|"Paket siap pakai"| F["Pilih paket tugas per tema"]
    E --> G["Atur tugas: siswa penerima,<br/>tenggat, kuis wajib atau tidak"]
    F --> G
    G --> H["Terbitkan"]
    H --> I["Tugas muncul di Rak Buku siswa"]
    I --> J["Pantau progres: belum mulai,<br/>sedang membaca, selesai"]
    J --> K["Lihat hasil kuis per jenis soal:<br/>literal, inferensial, reflektif"]
    K --> L["Buka detail siswa"]
    L --> M{"Sistem menyarankan<br/>naik atau turun jenjang?"}
    M -->|"Guru setuju"| N["Ubah jenjang siswa"]
    M -->|"Guru menolak"| O["Jenjang tetap"]
    N --> P["Unduh laporan atau<br/>kirim ringkasan ke orang tua"]
    O --> P
```

Aturan:
- Guru hanya bisa melihat data siswa di kelas yang ia ajar `[GUR-09]`.
- Saran jenjang tidak pernah mengubah jenjang siswa secara otomatis. Keputusan tetap di tangan guru `[GUR-06]`.

---

## 8. Flow 6: Mode Kelas (Fase 2)

```mermaid
flowchart TD
    A["Guru memilih cerita"] --> B["Mulai Mode Kelas di web"]
    B --> C["Cerita tampil di proyektor atau TV"]
    C --> D["Guru membacakan atau memutar narasi"]
    D --> E{"Titik cabang"}
    E --> F{"Siswa punya perangkat?"}
    F -->|"Ya"| G["Siswa memilih lewat kode sesi"]
    F -->|"Tidak"| H["Guru memasukkan hasil angkat tangan"]
    G --> I["Hasil pilihan kelas tampil"]
    H --> I
    I --> J["Cerita lanjut ke cabang terbanyak"]
    J --> K{"Akhir cerita?"}
    K -->|"Belum"| D
    K -->|"Ya"| L["Pertanyaan diskusi untuk satu kelas"]
```

---

## 9. Flow 7: Area Orang Tua

```mermaid
flowchart TD
    A["Mode Anak"] --> B["Ketuk ikon orang tua"]
    B --> C["Gerbang orang tua:<br/>tahan tombol 3 detik + jawab soal hitung"]
    C --> D{"Benar?"}
    D -->|"Tidak"| A
    D -->|"Ya"| E["Area Orang Tua"]
    E --> F["Progres dan laporan mingguan"]
    E --> G["Batas waktu layar"]
    E --> H["Karya dan rekaman anak"]
    E --> I["Rekam dongeng keluarga (Fase 2)"]
    E --> J["Privasi: unduh data,<br/>hapus rekaman, hapus akun"]
```

Aturan batas waktu `[ORT-03]`:
- Lima menit sebelum batas habis, maskot memberi tahu anak.
- Saat waktu habis, anak boleh menyelesaikan halaman yang sedang dibaca, lalu layar "Waktunya istirahat" muncul.
- Hanya orang tua yang bisa menambah waktu, lewat gerbang orang tua.

---

## 10. Flow 8: Offline dan Sinkronisasi

```mermaid
flowchart TD
    A["Anak mengunduh cerita"] --> B{"Pengaturan unduhan"}
    B -->|"Wi-Fi saja (bawaan)"| C["Unduh saat tersambung Wi-Fi"]
    B -->|"Boleh pakai data seluler"| D["Unduh langsung"]
    C --> E["Cerita tersimpan di perangkat"]
    D --> E
    E --> F["Anak membaca tanpa internet"]
    F --> G["Progres, jawaban kuis, dan jurnal<br/>masuk antrean lokal"]
    G --> H{"Internet tersambung?"}
    H -->|"Belum"| G
    H -->|"Ya"| I["Antrean dikirim ke server"]
    I --> J{"Ada data bentrok?"}
    J -->|"Progres halaman"| K["Pakai halaman terjauh"]
    J -->|"Jawaban kuis"| L["Simpan semua percobaan dengan waktunya"]
    J -->|"Tidak ada"| M["Sinkron selesai"]
    K --> M
    L --> M
```

---

## 11. Kasus Khusus

| Situasi | Perilaku aplikasi |
|---|---|
| Penyimpanan HP hampir penuh | Tawarkan hapus cerita yang sudah selesai dibaca. Progres tetap tersimpan di server. |
| Siswa pindah kelas | Guru lama memindahkan siswa. Riwayat baca ikut pindah, karya di perpustakaan kelas lama tetap di kelas lama. |
| Tugas selesai offline sebelum tenggat, sinkron setelah tenggat | Tugas tercatat selesai tepat waktu jika waktu lokal di perangkat sebelum tenggat. Dashboard memberi tanda "selesai offline". |
| Orang tua menarik persetujuan | Akun anak kembali ke mode terbatas. Rekaman suara dihapus dalam 7 hari. |
| Satu anak punya akun rumah dan akun sekolah | MVP memperlakukan keduanya sebagai akun terpisah. Penggabungan akun masuk pertanyaan terbuka di PRD. |
| Narasi gagal diputar | Teks tetap tampil dan tombol "Baca sendiri" aktif. |
