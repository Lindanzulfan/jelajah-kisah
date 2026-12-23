# PRD: Jelajah Kisah

| | |
|---|---|
| Versi | 0.2 (draf untuk diskusi) |
| Status | Belum ditinjau. Tahap prototipe. |
| Pemilik produk | (isi) |
| Dokumen terkait | [01-user-flow.md](01-user-flow.md) |

---

## 1. Ringkasan

Jelajah Kisah adalah aplikasi baca cerita untuk anak usia 5–12 tahun. Anak memilih cerita lewat peta Indonesia, membaca dengan narasi dan fitur interaktif, lalu menjawab kuis dan mengoleksi kartu tokoh. Guru memakai dashboard web untuk memberi tugas baca dan memantau kemampuan membaca siswa. Orang tua mengatur batas waktu layar dan melihat progres anak.

MVP fokus pada cerita rakyat Nusantara dari 6 provinsi, berjalan offline di HP Android kelas bawah, dan diuji coba di 3 sekolah.

**Tahap saat ini: prototipe.** Prototipe hanya membuktikan alur inti membaca (bagian 5.1). Jenis akun, cara login, dan lokasi server belum diputuskan, dan prototipe bisa dibangun tanpa keputusan itu.

---

## 2. Latar Belakang

### 2.1 Kondisi literasi

Skor membaca Indonesia di PISA 2022 adalah 359, turun dari 371 di PISA 2018. Rata-rata negara OECD adalah 476 ([OECD, PISA 2022 Country Note Indonesia](https://www.oecd.org/content/dam/oecd/en/publications/reports/2023/11/pisa-2022-results-volume-i-and-ii-country-notes_2fca04b9/indonesia_0e09c072/c2e1ae0e-en.pdf); [OECD, Reading literacy](https://www.oecd.org/en/topics/reading-literacy.html)). Perbarui angka ini jika hasil PISA 2025 sudah terbit.

### 2.2 Aplikasi sejenis

| Aplikasi | Kekuatan | Celah yang bisa diisi Jelajah Kisah |
|---|---|---|
| Let's Read | Buku bergambar gratis, banyak bahasa | Tidak punya alat tugas dan pantau untuk guru |
| Epic! | Koleksi besar, ada fitur untuk guru | Berbayar, konten berfokus pada pasar AS |
| iPusnas | Koleksi perpustakaan nasional | Dibuat untuk meminjam e-book, tidak dirancang untuk anak |

### 2.3 Hipotesis masalah

Tahap discovery (bagian 11) perlu memvalidasi hipotesis berikut sebelum pengembangan dimulai.

1. **Anak** jarang menemukan bacaan digital berkonten lokal yang sesuai kemampuan membacanya dan cukup menarik untuk dibaca sampai habis.
2. **Guru** tidak punya waktu mendengarkan 30 siswa membaca satu per satu, dan kesulitan mencari bahan baca berjenjang yang siap dipakai.
3. **Orang tua** ragu memberi HP ke anak karena iklan, konten tidak aman, dan waktu layar yang sulit dikendalikan.
4. **Sekolah di daerah** punya perangkat terbatas dan internet yang tidak stabil, sehingga aplikasi yang butuh internet terus-menerus tidak bisa dipakai.

---

## 3. Tujuan dan Non-Tujuan

### 3.1 Tujuan

| ID | Tujuan | Ukuran keberhasilan saat pilot |
|---|---|---|
| T1 | Anak membaca lebih sering | Rata-rata ≥ 2 cerita selesai per anak aktif per minggu |
| T2 | Guru memakai aplikasi sebagai alat kelas | ≥ 70% guru pilot menerbitkan minimal 1 tugas per minggu |
| T3 | Aplikasi berjalan di kondisi sekolah sebenarnya | Semua fitur MVP jalan offline di HP Android RAM 2 GB |
| T4 | Aman untuk anak sejak rilis pertama | Lolos tinjauan hukum UU PDP dan PP Tunas sebelum pilot |

### 3.2 Non-tujuan

- Chat antarpengguna atau chat AI bebas dengan anak.
- Iklan dalam bentuk apa pun.
- Feed publik atau fitur media sosial.
- Menggantikan penilaian resmi guru. Data kelancaran membaca berfungsi sebagai petunjuk, bukan nilai rapor.
- Versi iOS dan novel anak berseri di MVP. Keduanya masuk Fase 3.

---

## 4. Pengguna

### 4.1 Persona

**Raka, 7 tahun, kelas 2 SD di Bekasi.** Raka baru lancar membaca suku kata dan lebih suka dibacakan. Ia butuh narasi, ikon yang jelas, dan cerita pendek.

**Nadia, 10 tahun, kelas 5 SD di Makassar.** Nadia membaca lancar dan cepat bosan dengan cerita yang terlalu mudah. Ia suka memilih jalan cerita, mengoleksi kartu, dan membuat karya sendiri.

**Bu Sri, guru kelas 3 di SD negeri di Jawa Tengah.** Bu Sri mengajar 32 siswa. Sekolahnya punya 10 tablet dan satu proyektor, dengan internet yang sering putus. Ia butuh cara cepat memberi tugas baca dan melihat siswa mana yang tertinggal.

**Pak Andi, ayah dua anak.** Pak Andi bekerja kantoran dan memakai HP Android kelas menengah. Ia butuh jaminan aplikasi aman, batas waktu layar, dan laporan singkat tiap minggu.

### 4.2 Jenis akun

**Belum diputuskan.** Tabel di bawah adalah usulan untuk MVP. Prototipe tidak memakai akun.

| Akun | Siapa yang membuat | Isi |
|---|---|---|
| Akun rumah | Orang tua | 1 akun orang tua, beberapa profil anak |
| Akun sekolah | Guru | Sekolah, kelas, daftar siswa |
| Akun internal | Tim Jelajah Kisah | Kurator konten, admin |

---

## 5. Ruang Lingkup per Fase

### 5.1 Prototipe (tahap saat ini)

**Tujuan:** membuktikan bahwa alur inti terasa menarik untuk anak dan berjalan lancar di HP murah dan tablet. Alur intinya: memilih cerita di peta, membaca dengan narasi, berinteraksi, menjawab kuis, lalu mendapat kartu tokoh. Prototipe juga menjadi bahan uji coba dengan anak, guru, dan orang tua.

**Masuk prototipe**

| Area | Isi |
|---|---|
| Konten | 8 cerita draf dari 7 provinsi: 2 jenjang A, 3 jenjang B, 3 jenjang C. 3 cerita bercabang dan 3 cerita punya mini-game. Daftarnya di `docs/konten/README.md`. (Awalnya 3 cerita, ditambah atas permintaan pemilik proyek, D-013.) |
| Profil | Profil lokal di perangkat: nama panggilan, avatar, dan kelas. Maksimal 6 profil. Jenjang awal dari kelas: TK → A, kelas 1–3 → B, kelas 4–6 → C. Tanpa login dan tanpa OTP. (PRO-01, PRO-02) |
| Beranda | Peta Nusantara dengan 3 provinsi aktif, Rak Buku (Lanjutkan membaca, Sudah selesai), Koleksi kartu tokoh. Navigasi bawah 3 tab, tanpa Karyaku. (BRD-01, BRD-03, BRD-05) |
| Membaca | BCA-01, BCA-02, BCA-03, BCA-04, BCA-05, BCA-07, BCA-08 |
| Mini-game | 1 template (urutkan kejadian) dari BCA-06 |
| Setelah membaca | KUI-01, KUI-02, KUI-03, KOL-01 |
| Data | Cerita dibundel di dalam aplikasi. Progres dan koleksi tersimpan di perangkat. Tanpa server. |
| Platform | Android, HP dan tablet |

Kode `PRO-xx` khusus prototipe. Daftar pelacakan semua kode ada di `PROGRESS.md`.

**Tidak masuk prototipe:** akun dan login (akun rumah maupun sekolah), dashboard guru, Area Orang Tua, unduh cerita dan sinkronisasi, CMS (cerita disusun manual dalam file JSON), dan semua fitur Fase 2.

**Prototipe dianggap selesai jika:**
- Anak bisa menjalankan alur dari peta sampai mendapat kartu tokoh tanpa bantuan dan tanpa crash, di satu HP RAM 2 GB dan satu tablet.
- Selisih sorotan kata dengan suara narator ≤ 150 ms.
- Prototipe sudah diuji dengan 5–10 anak, dan catatan hasil ujinya tersedia.

**Ditunda sampai prototipe selesai:** jenis akun dan cara login, lokasi server dan penyedia backend, serta model bisnis. Daftar lengkapnya ada di bagian 12.

### 5.2 MVP dan fase berikutnya

| Area | MVP | Fase 2 | Fase 3 |
|---|---|---|---|
| Konten | 30 cerita rakyat, 6 provinsi, 3 jenjang | Tambah provinsi, versi bahasa daerah (2–3 bahasa), Kacamata Tokoh | 38 provinsi, novel anak berseri, portal penerbit |
| Membaca | Narasi + sorotan kata, kamus sentuh, ilustrasi interaktif, cerita bercabang | Baca nyaring dengan pengenalan suara | |
| Setelah membaca | Kuis bertingkat, kartu tokoh, jurnal sederhana | Jurnal rekam suara | |
| Kreasi | | Buat ending, jadi narator, perpustakaan kelas, rekam dongeng keluarga | |
| Guru | Kelas, tugas, pantau progres dan kuis | Mode kelas, lembar kerja cetak, moderasi karya | Integrasi dinas pendidikan |
| Orang tua | Gerbang orang tua, progres, batas waktu, privasi | | |
| Platform | Android, dashboard guru web responsif, CMS internal | | iOS |

---

## 6. Kebutuhan Fungsional

**Kode prioritas**
- **P0**: wajib ada di MVP.
- **P1**: target MVP. Boleh mundur ke rilis 1.1 jika waktu tidak cukup.
- **F2 / F3**: masuk Fase 2 atau Fase 3.

### 6.1 Akun dan Onboarding (AKN)

Seluruh bagian ini masih usulan dan menunggu keputusan jenis akun setelah prototipe.

| ID | Kebutuhan | Prioritas |
|---|---|---|
| AKN-01 | Orang tua mendaftar dengan nomor HP dan OTP. | P0 |
| AKN-02 | Orang tua menyetujui pemrosesan data anak sebelum profil anak dibuat. Sistem mencatat waktu persetujuan dan versi kebijakan privasi. | P0 |
| AKN-03 | Profil anak hanya berisi nama panggilan, kelas, avatar, dan jenjang. Aplikasi tidak meminta foto, tanggal lahir lengkap, atau lokasi. | P0 |
| AKN-04 | Guru mendaftar, memverifikasi sekolah dengan NPSN, membuat kelas, dan menambah siswa lewat impor Excel/CSV atau input manual. Sistem membuat kode kelas, QR, dan kartu masuk yang bisa dicetak. | P0 |
| AKN-05 | Siswa masuk dengan kode kelas dan kata sandi gambar (3 gambar berurutan dari 9 pilihan). Satu perangkat bisa menyimpan banyak profil. Sesi keluar otomatis setelah 10 menit tanpa aktivitas. | P0 |
| AKN-06 | Guru mengirim tautan persetujuan ke orang tua lewat WhatsApp atau SMS. Sebelum orang tua setuju, akun siswa berjalan dalam mode terbatas: membaca dan kuis tersedia, rekam suara dan unggah karya tertutup. | P0 |
| AKN-07 | Tes jenjang awal: anak membaca 3 teks pendek dan menjawab 3 soal, lalu sistem menetapkan jenjang awal. | P1 |
| AKN-08 | Setelah 3 kali salah memasukkan kata sandi gambar, profil terkunci sampai guru meresetnya dari dashboard. | P0 |

**Kriteria penerimaan (contoh)**
- Profil anak tidak bisa dibuat jika kotak persetujuan belum dicentang.
- Siswa kelas 1 bisa masuk tanpa membaca teks apa pun. Semua langkah login punya ikon dan petunjuk suara.
- Akun siswa dalam mode terbatas tidak menampilkan tombol mikrofon di layar mana pun.

### 6.2 Beranda: Peta dan Rak Buku (BRD)

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BRD-01 | Peta Nusantara menampilkan provinsi yang punya cerita. Provinsi berubah warna setelah anak menyelesaikan cerita pertamanya di provinsi itu. | P0 |
| BRD-02 | Daftar cerita per provinsi diurutkan dari jenjang anak, dengan filter tema dan durasi. | P0 |
| BRD-03 | Tidak ada cerita yang dikunci. Cerita di atas jenjang anak mendapat label "Tantangan". | P0 |
| BRD-04 | Rak Buku berisi tiga bagian: Tugas dari guru (selalu paling atas), Lanjutkan membaca, dan Cerita diunduh. | P0 |
| BRD-05 | Navigasi bawah berisi empat tombol (Peta, Rak Buku, Koleksi, Karyaku), masing-masing dengan ikon dan label suara. | P0 |

### 6.3 Pembaca Cerita (BCA)

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BCA-01 | Narasi audio dengan sorotan kata yang mengikuti suara narator. | P0 |
| BCA-02 | Dua mode baca: Dibacakan (narasi otomatis) dan Baca sendiri (narasi mati, anak bisa mengetuk kata untuk mendengar). | P0 |
| BCA-03 | Kamus sentuh untuk kata yang ditandai kurator: arti sederhana, gambar, dan pengucapan. | P0 |
| BCA-04 | Ilustrasi interaktif: titik sentuh (hotspot) yang memutar animasi atau suara pendek. Minimal 3 hotspot per cerita. | P0 |
| BCA-05 | Cerita bercabang: kurator menentukan titik cabang dan akhir alternatif, maksimal 3 akhir per cerita. Minimal 6 cerita MVP bercabang. | P0 |
| BCA-06 | Mini-game dari 3 template: hitung, urutkan kejadian, cari benda. | P1 |
| BCA-07 | Pengaturan ukuran huruf (3 tingkat) dan kecepatan narasi (0,75x, 1x, 1,25x). | P0 |
| BCA-08 | Aplikasi menyimpan posisi halaman. Cerita yang dibuka lagi lanjut dari halaman terakhir. | P0 |
| BCA-09 | Pilihan huruf ramah disleksia. | P1 |
| BCA-10 | Kacamata Tokoh: versi cerita yang dituturkan dari sudut pandang tokoh lain. | F2 |
| BCA-11 | Tombol ganti bahasa: Indonesia atau bahasa daerah, per cerita yang punya versi bahasa daerah. | F2 |

**Kriteria penerimaan (contoh)**
- Selisih waktu antara kata yang menyala dan suara narator ≤ 150 ms di perangkat acuan.
- Jika file audio rusak atau hilang, teks tetap tampil dan mode berpindah ke Baca sendiri tanpa crash.
- Anak yang memilih cabang berbeda pada bacaan kedua sampai ke akhir yang berbeda.

### 6.4 Kuis dan Refleksi (KUI)

| ID | Kebutuhan | Prioritas |
|---|---|---|
| KUI-01 | Kuis 3–5 soal di akhir cerita, mencampur tiga jenis: literal, inferensial, dan reflektif. Soal reflektif tidak punya jawaban benar. | P0 |
| KUI-02 | Soal dan pilihan jawaban dibacakan untuk jenjang A dan B. | P0 |
| KUI-03 | Jawaban salah tidak diberi tanda silang merah. Aplikasi menampilkan penjelasan, menunjuk halaman tempat jawabannya, dan memberi satu kesempatan mencoba lagi. | P0 |
| KUI-04 | Hasil kuis per jenis soal terkirim ke dashboard guru dan Area Orang Tua. | P0 |
| KUI-05 | Jurnal baca: anak memilih emoji perasaan dan membuat gambar sederhana. | P1 |
| KUI-06 | Jurnal baca dengan rekaman suara. | F2 |

### 6.5 Koleksi dan Penghargaan (KOL)

| ID | Kebutuhan | Prioritas |
|---|---|---|
| KOL-01 | Anak mendapat satu kartu tokoh per cerita yang selesai sampai kuis. Mengulang cerita tidak memberi kartu baru. | P0 |
| KOL-02 | Lencana daerah saat anak menyelesaikan semua cerita di satu provinsi. | P1 |
| KOL-03 | Mode Anak tidak punya streak yang bisa hangus, papan peringkat, atau pembelian dalam aplikasi. | P0 |

### 6.6 Kreasi (KRE), Fase 2

| ID | Kebutuhan | Prioritas |
|---|---|---|
| KRE-01 | Editor ending: teks, rekaman suara, dan stiker tokoh serta latar dari cerita asal. | F2 |
| KRE-02 | Siswa mengirim karya ke guru. Guru menyetujui atau meminta perbaikan dengan catatan. | F2 |
| KRE-03 | Jadi narator: anak merekam suara per halaman dan menyimpannya sebagai versi narasi sendiri. | F2 |
| KRE-04 | Perpustakaan kelas hanya terlihat oleh siswa dan guru di kelas yang sama. Teman memberi reaksi dari daftar stiker yang disediakan. Kolom komentar teks tidak ada. | F2 |

### 6.7 Baca Nyaring (NYR), Fase 2

| ID | Kebutuhan | Prioritas |
|---|---|---|
| NYR-01 | Pengenalan suara mencocokkan bacaan anak dengan teks cerita berbahasa Indonesia. | F2 |
| NYR-02 | Kata yang terbaca menyala hijau dengan ikon centang kecil. Kata yang terlewat digaris bawahi dan bisa diketuk untuk mendengar contoh. | F2 |
| NYR-03 | Sistem menghitung kata benar per menit (KBPM) dan mencatat daftar kata sulit per siswa. | F2 |
| NYR-04 | Anak hanya melihat bintang semangat. Angka KBPM hanya tampil di dashboard guru dan Area Orang Tua. | F2 |
| NYR-05 | Fitur hanya aktif jika ada persetujuan orang tua dan izin mikrofon. | F2 |

**Syarat sebelum NYR dikembangkan:** uji akurasi pengenalan suara dengan rekaman anak usia 6–10 tahun dari minimal 3 daerah berbeda. Tim menetapkan ambang akurasi minimum dari hasil uji ini.

### 6.8 Dashboard Guru (GUR)

Dashboard guru dibangun sebagai web responsif. Guru bisa membukanya dari browser HP, laptop, atau dari dalam aplikasi Android lewat WebView.

| ID | Kebutuhan | Prioritas |
|---|---|---|
| GUR-01 | Kelola kelas dan siswa: tambah, pindah kelas, hapus, reset kata sandi gambar. | P0 |
| GUR-02 | Buat tugas: pilih cerita lewat filter (jenjang, mata pelajaran, provinsi, tema), pilih penerima (kelas, kelompok, atau individu), atur tenggat dan kuis wajib. | P0 |
| GUR-03 | Paket tugas siap pakai per tema dan mata pelajaran. | P1 |
| GUR-04 | Pantau progres per tugas dan per siswa: belum mulai, sedang membaca, selesai, selesai offline. | P0 |
| GUR-05 | Hasil kuis per jenis soal, per siswa dan rata-rata kelas. | P0 |
| GUR-06 | Saran naik atau turun jenjang berdasarkan hasil kuis (dan KBPM di Fase 2). Jenjang hanya berubah jika guru menyetujui. | P1 |
| GUR-07 | Unduh laporan (PDF atau Excel) dan kirim ringkasan ke orang tua. | P1 |
| GUR-08 | Lembar kerja cetak yang dibuat otomatis dari kuis dan kosakata cerita. | F2 |
| GUR-09 | Guru hanya melihat data siswa di kelas yang ia ajar. Admin sekolah melihat semua kelas di sekolahnya. | P0 |
| GUR-10 | Mode kelas: cerita tampil di proyektor, siswa memilih cabang lewat kode sesi atau guru memasukkan hasil angkat tangan, lalu aplikasi menampilkan pertanyaan diskusi. | F2 |
| GUR-11 | Moderasi karya siswa (lihat KRE-02). | F2 |

**Kriteria penerimaan (contoh)**
- Guru bisa membuat dan menerbitkan satu tugas untuk satu kelas dalam ≤ 2 menit.
- Tugas yang selesai offline sebelum tenggat tercatat tepat waktu, dengan label "selesai offline".

### 6.9 Area Orang Tua (ORT)

| ID | Kebutuhan | Prioritas |
|---|---|---|
| ORT-01 | Gerbang orang tua: tahan tombol 3 detik lalu jawab soal hitung. | P0 |
| ORT-02 | Halaman progres anak: cerita selesai, waktu baca, hasil kuis. | P0 |
| ORT-03 | Batas waktu layar harian. Maskot memberi peringatan 5 menit sebelum habis. Saat habis, anak boleh menyelesaikan halaman yang sedang dibaca, lalu layar istirahat muncul. Hanya orang tua yang bisa menambah waktu. | P0 |
| ORT-04 | Laporan mingguan lewat notifikasi, dan halaman jurnal anak. | P1 |
| ORT-05 | Rekam dongeng keluarga: anggota keluarga merekam narasi, lalu anak bisa memilih narasi itu saat membaca. | F2 |
| ORT-06 | Privasi: unduh data anak, hapus rekaman, tarik persetujuan, hapus akun. | P0 |

### 6.10 Offline dan Sinkronisasi (OFF)

| ID | Kebutuhan | Prioritas |
|---|---|---|
| OFF-01 | Anak bisa mengunduh cerita. Pengaturan bawaan: unduh lewat Wi-Fi saja. | P0 |
| OFF-02 | Membaca, kuis, koleksi, dan jurnal berjalan tanpa internet. | P0 |
| OFF-03 | Progres, jawaban kuis, dan jurnal masuk antrean lokal dan terkirim saat internet tersambung. Aturan bentrok: progres memakai halaman terjauh, semua percobaan kuis disimpan dengan waktunya. | P0 |
| OFF-04 | Saat penyimpanan hampir penuh, aplikasi menawarkan hapus cerita yang sudah selesai. | P1 |

### 6.11 CMS Konten Internal (CMS)

| ID | Kebutuhan | Prioritas |
|---|---|---|
| CMS-01 | Kurator mengunggah cerita per halaman: teks, ilustrasi, audio. Sistem membuat penanda waktu per kata secara otomatis, dan kurator bisa mengoreksinya. | P0 |
| CMS-02 | Metadata cerita: provinsi, jenjang, tema, mata pelajaran terkait, durasi, peringatan konten. | P0 |
| CMS-03 | Editor titik cabang, hotspot, dan kata kamus. | P0 |
| CMS-04 | Editor kuis dengan penanda jenis soal. | P0 |
| CMS-05 | Alur tinjauan: draf, tinjauan pedagogi, tinjauan budaya, QA, terbit. Peninjau meninggalkan catatan di setiap tahap. | P0 |
| CMS-06 | Versi bahasa daerah per cerita (teks dan audio terpisah). | F2 |
| CMS-07 | Portal kontributor untuk penerbit dan penulis. | F3 |

---

## 7. Kebutuhan Non-Fungsional

| Kategori | Kebutuhan |
|---|---|
| Platform | Android 8.0 (API 26) ke atas. Perangkat acuan: RAM 2 GB, layar 5 inci. Tampilan juga harus bekerja di tablet 10 inci. |
| Ukuran | Unduhan aplikasi ≤ 40 MB. Paket cerita rata-rata ≤ 10 MB (gambar WebP, audio mono terkompresi). |
| Performa | Aplikasi terbuka ≤ 3 detik di perangkat acuan. Pindah halaman ≤ 300 ms. |
| Ketersediaan | API tersedia 99,5% per bulan. Fitur baca tetap jalan saat server mati. |
| Aksesibilitas | Area sentuh ≥ 48 dp. Kontras teks memenuhi WCAG 2.1 AA. Semua instruksi punya versi audio. Informasi tidak disampaikan lewat warna saja. |
| Keamanan | TLS 1.2 ke atas. Data terenkripsi di server. Akses berbasis peran (siswa, orang tua, guru, admin sekolah, kurator). Log audit untuk akses data siswa dan tindakan moderasi. Pembatasan jumlah permintaan OTP. |
| Privasi | Tanpa SDK iklan atau pelacak pihak ketiga. Analitik first-party tanpa ID iklan. |
| Retensi data | Rekaman baca nyaring mentah dihapus ≤ 24 jam setelah diproses; yang disimpan hanya hasilnya. Rekaman karya disimpan sampai orang tua menghapusnya. Persetujuan ditarik: rekaman dihapus ≤ 7 hari. Akun dihapus: semua data dihapus ≤ 30 hari. |
| Bahasa | Antarmuka berbahasa Indonesia. Struktur data teks dan audio mendukung banyak bahasa per cerita sejak MVP, supaya versi bahasa daerah di Fase 2 tidak memerlukan rombak ulang. |

### 7.1 Regulasi

- **UU 27/2022 tentang Pelindungan Data Pribadi.** Pemrosesan data anak memerlukan persetujuan orang tua atau wali.
- **PP 17/2025 (PP Tunas)** tentang tata kelola sistem elektronik dalam pelindungan anak. PP ini disahkan 27 Maret 2025 dan mulai berlaku 28 Maret 2026 ([Lexology](https://www.lexology.com/library/detail.aspx?g=fb87f649-82ef-47db-87af-b64608ad8baa); [Kompas](https://go.kompas.com/read/2026/10/15/205703574/pp-tunas-governments-effort-to-safeguard-children-amid-algorithmic-influence)). Penyelenggara sistem elektronik wajib menyerahkan penilaian mandiri profil risiko ke Komdigi, dengan tenggat yang sudah diperpanjang sampai 31 Desember 2026 ([AHP Client Update](https://www.ahp.id/clientalert/AHPClientUpdate-1October2026.pdf)). Aturan pelaksananya antara lain Permen Komdigi No. 9 Tahun 2026 ([JDIH Komdigi](https://jdih.komdigi.go.id/storage/files/1796372710-_Clean_Unofficial_Terjemahan_PM_No_9_Tahun_2026.pdf)).
- **UU 28/2014 tentang Hak Cipta, Pasal 38.** Hak cipta atas ekspresi budaya tradisional dipegang negara. Penggunaannya perlu memperhatikan nilai yang hidup di masyarakat asal cerita.

Konsultan hukum perlu mengonfirmasi klasifikasi risiko aplikasi dan kewajiban rincinya sebelum pilot.

**Untuk prototipe:** prototipe hanya menyimpan data di perangkat dan tidak mengirimnya ke server. Tinjauan hukum perlu selesai sebelum aplikasi mulai mengirim data pengguna ke server. Untuk sesi uji coba prototipe dengan anak, minta izin orang tua lebih dulu.

---

## 8. Konten

### 8.1 Komposisi MVP

- **30 cerita rakyat** dari 6 provinsi, satu provinsi dari setiap wilayah: Sumatra, Jawa, Kalimantan, Sulawesi, Bali dan Nusa Tenggara, Maluku dan Papua.
- Per provinsi: 1 cerita jenjang A, 2 cerita jenjang B, 2 cerita jenjang C.
- Minimal 1 cerita bercabang per provinsi.

### 8.2 Jenjang

Jelajah Kisah memakai perjenjangan buku dari Pusat Perbukuan Kemendikbud. MVP mencakup tiga jenjang pertama:

| Jenjang | Nama | Perkiraan pembaca | Acuan awal panjang cerita |
|---|---|---|---|
| A | Pembaca Dini | TK, awal kelas 1 | 8–12 halaman, ≤ 15 kata per halaman, 3–5 menit |
| B (B1–B3) | Pembaca Awal | Kelas 1–3 | 12–16 halaman, 20–50 kata per halaman, 5–10 menit |
| C | Pembaca Semenjana | Kelas 4–6 | 16–24 halaman, 60–150 kata per halaman, 10–15 menit |

Kolom perkiraan pembaca dan panjang cerita adalah acuan internal. Pakar literasi di tim perlu mencocokkannya dengan pedoman perjenjangan Pusat Perbukuan yang berlaku.

### 8.3 Kaitan dengan mata pelajaran

Setiap cerita diberi tag mata pelajaran di CMS, supaya guru bisa mencarinya dari dashboard.

| Mata pelajaran | Contoh pemakaian |
|---|---|
| Bahasa Indonesia | Unsur cerita, membaca nyaring, menulis ending |
| Pendidikan Pancasila | Diskusi nilai dan pilihan tokoh |
| IPAS | Cerita tentang alam, hewan, asal-usul tempat |
| Seni Budaya | Menggambar adegan, rumah adat, pakaian daerah |
| Muatan lokal | Versi bahasa daerah (Fase 2) |
| Matematika | Mini-game hitung |

### 8.4 Produksi dan standar

- Tim menulis ulang setiap cerita sebagai naskah baru. Tim tidak menyalin teks dari versi penerbit lain. Ilustrasi dan audio dibuat sendiri atau dilisensikan.
- Konten berlisensi terbuka boleh dipakai setelah lisensi per judul dicek.
- Setiap cerita melewati dua tinjauan: pedagogi (kesesuaian jenjang) dan budaya (oleh peninjau dari daerah asal cerita).
- Cerita rakyat sering memuat kekerasan, kutukan, atau stereotip. Aturannya: inti cerita tetap dipertahankan, deskripsi kekerasan dikurangi untuk jenjang A dan B, cerita diberi label peringatan konten jika perlu, dan guru mendapat panduan diskusi.

---

## 9. Metrik

**North star:** jumlah cerita yang selesai sampai kuis, per anak aktif, per minggu.

| Metrik | Definisi | Target pilot (asumsi awal) |
|---|---|---|
| Aktivasi anak | % profil anak baru yang menyelesaikan 1 cerita dalam 24 jam | ≥ 60% |
| Frekuensi baca | Cerita selesai per anak aktif per minggu | ≥ 2 |
| Retensi minggu ke-4 | % siswa pilot yang masih membaca di minggu ke-4 | ≥ 50% |
| Guru aktif | % guru yang menerbitkan ≥ 1 tugas per minggu | ≥ 70% |
| Tugas tepat waktu | % tugas selesai sebelum tenggat | ≥ 75% |
| Pemahaman | Perubahan skor soal inferensial antara minggu 1 dan minggu 8 | Naik dari baseline pilot |
| Stabilitas | Sesi tanpa crash | ≥ 99,5% |
| Sinkronisasi | % antrean offline yang terkirim ≤ 24 jam setelah perangkat online | ≥ 98% |
| Kepuasan guru | Survei skala 1–5 di akhir pilot | ≥ 4 |

**Metrik pengaman** (tidak boleh memburuk demi metrik lain):
- Waktu yang dihabiskan di mini-game ≤ 20% dari total waktu membaca cerita.
- Tidak ada sesi anak yang melewati batas waktu layar dari orang tua.

Semua target di atas adalah asumsi awal. Tim merevisinya setelah data minggu pertama pilot masuk.

---

## 10. Risiko

| Risiko | Dampak | Mitigasi |
|---|---|---|
| Pengenalan suara kurang akurat untuk suara anak dan logat daerah | Skor KBPM salah, guru tidak percaya data | Fitur ditunda ke Fase 2 dengan uji akurasi lebih dulu. Hasil hanya tampil ke guru sebagai petunjuk. |
| Perangkat sekolah terbatas | Siswa tidak bisa membaca bersamaan | Mode perangkat bersama, mode kelas di proyektor (Fase 2), dukungan offline |
| Biaya produksi ilustrasi dan audio tinggi | Jumlah cerita sedikit, anak cepat bosan | Template halaman di CMS, kerja sama penerbit dan komunitas, konten berlisensi terbuka |
| Penggambaran budaya keliru | Protes dari masyarakat daerah, kepercayaan sekolah turun | Peninjau budaya dari daerah asal untuk setiap cerita |
| Hadiah membuat anak mengejar kartu, bukan membaca | Membaca asal cepat, pemahaman tidak naik | Kartu hanya diberikan setelah kuis, satu kartu per cerita, tanpa papan peringkat |
| Guru jarang memakai dashboard | Aplikasi tidak jadi alat kelas | Paket tugas siap pakai, pelatihan singkat saat pilot, target buat tugas ≤ 2 menit |
| Kewajiban regulasi data anak terlewat | Sanksi, aplikasi diblokir | Tinjauan hukum sebelum pilot, penilaian mandiri PP Tunas, data minim sejak desain |

---

## 11. Rencana Rilis (Estimasi)

Rencana ini berlaku untuk MVP. Rencana dimulai setelah prototipe selesai diuji dan keputusan di bagian 12 sudah diambil.

Asumsi tim: 1 product manager, 1 desainer UX/UI, 2 developer Android, 1 developer backend, 1 developer web, 1 QA. Tim konten berjalan paralel: penulis, ilustrator, pengisi suara, pakar literasi, dan peninjau budaya.

| Tahap | Durasi | Hasil |
|---|---|---|
| Discovery | 4 minggu | Wawancara 10 guru dan 10 orang tua, uji prototipe dengan 15 anak, validasi hipotesis di bagian 2.3 |
| Desain dan konten awal | 6 minggu | Desain UI final, 6 cerita contoh selesai, CMS versi awal |
| Pengembangan MVP | 14 minggu | Aplikasi Android, dashboard guru, CMS, 30 cerita |
| Pilot | 8 minggu | 3 sekolah, sekitar 6 kelas, ditambah keluarga pengguna akun rumah |
| Evaluasi dan rilis publik | 4 minggu | Perbaikan dari hasil pilot, rilis di Play Store |

Total sekitar 36 minggu. Durasi ini bergantung pada ukuran tim dan kecepatan produksi konten.

### Model bisnis (hipotesis)

- Gratis untuk anak, dengan koleksi dasar.
- Lisensi berbayar untuk sekolah atau dinas pendidikan: dashboard lengkap dan koleksi penuh.
- Konten premium hasil kerja sama penerbit.
- Program CSR atau donasi untuk sekolah di daerah 3T.

---

## 12. Pertanyaan Terbuka

Semua pertanyaan di bawah **ditunda sampai prototipe selesai**. Prototipe bisa dibangun tanpa menjawabnya.

1. Jenis akun apa yang dipakai: akun rumah, akun sekolah, atau keduanya?
2. Jika ada akun sekolah, apakah login guru dan siswa perlu mendukung akun belajar.id?
3. Bagaimana menggabungkan akun rumah dan akun sekolah milik anak yang sama?
4. Di mana server berada, dan apakah memakai backend sendiri atau layanan seperti Supabase?
5. Masuk kategori risiko apa aplikasi ini menurut PP Tunas?
6. Berapa harga lisensi sekolah, dan apakah dinas pendidikan yang membeli atau sekolah langsung?
7. Apakah pengenalan suara diproses di perangkat (lebih aman untuk privasi, akurasi bisa lebih rendah) atau di server?
8. Bahasa daerah mana yang masuk Fase 2 lebih dulu?
9. Apakah tabel jenjang di bagian 8.2 sudah sesuai pedoman Pusat Perbukuan terbaru?

**Sudah diputuskan:** prototipe dibangun dengan Flutter. Detailnya ada di [03-tech-stack.md](03-tech-stack.md).

---

## Lampiran: Glosarium

| Istilah | Arti |
|---|---|
| Jenjang | Tingkat kemampuan membaca menurut perjenjangan buku Pusat Perbukuan (A, B1–B3, C, dan seterusnya) |
| KBPM | Kata benar per menit, ukuran kelancaran membaca nyaring |
| NPSN | Nomor Pokok Sekolah Nasional |
| Mode terbatas | Status akun siswa sebelum orang tua menyetujui: membaca dan kuis tersedia, rekam suara dan unggah karya tertutup |
| Gerbang orang tua | Langkah verifikasi sederhana supaya anak tidak masuk ke Area Orang Tua |
| Titik cabang | Halaman tempat anak memilih tindakan tokoh dan cerita bercabang |
| Hotspot | Bagian ilustrasi yang bisa disentuh untuk memutar animasi atau suara |
