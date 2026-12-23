# Roro Jonggrang

Naskah ini adalah draf. Isinya belum lolos tinjauan pedagogi dan tinjauan budaya.

Sumber data aplikasi: `assets/stories/roro-jonggrang/story.json` dan `quiz.json`. Jika naskah di sini berbeda dengan file JSON, file JSON yang berlaku.

| | |
|---|---|
| ID | `roro-jonggrang` |
| Provinsi | Jawa Tengah |
| Jenjang | B (Pembaca Awal, kelas 1–3) |
| Halaman | 14 total. Setiap jalur 12 halaman, dan semua jalur bertemu lagi sebelum akhir yang sama. |
| Perkiraan durasi | 9 menit |
| Kartu tokoh | Roro Jonggrang (`roro-jonggrang`) |
| Narasi | TTS bahasa Indonesia (belum ada rekaman) |
| Versi cerita | Legenda Candi Prambanan dari Jawa Tengah. Kompleks Candi Prambanan berada di perbatasan Jawa Tengah dan DI Yogyakarta. |

## Catatan untuk Peninjau

1. Cabang di p06 adalah cabang sudut pandang: anak memilih mengikuti Bandung Bondowoso atau Roro Jonggrang. Kedua jalur sesuai legenda dan bertemu lagi di p09, jadi cerita hanya punya satu akhir.
2. Provinsi: cerita ini dipasang di Jawa Tengah. Kompleks utama Candi Prambanan secara administratif ada di Sleman, DI Yogyakarta. Jawa Tengah dipilih karena legenda ini umum disebut dari Jawa Tengah dan supaya pin di peta tidak bertumpuk.
3. Versi yang dipakai: Prabu Boko menyerang Pengging lebih dulu, lalu gugur dalam pertempuran. Sebagian versi menyebut Bandung Bondowoso sendiri yang membunuh Prabu Boko. Naskah tidak menyebut siapa yang membunuhnya.
4. Syarat tambahan di sebagian versi (membuat dua sumur) dan kutukan untuk para gadis desa tidak dimasukkan.
5. Fakta di p12: arca di Candi Siwa yang disebut arca Roro Jonggrang adalah arca Dewi Durga. Cek ulang kalimatnya dengan peninjau.
6. Ilustrasi pakaian Jawa kuno, istana, dan bentuk candi perlu dicek peninjau dari Jawa Tengah atau Yogyakarta.

## Naskah per Halaman

Kata **tebal** bisa diketuk anak untuk membuka kamus. Zona hotspot memakai pecahan 0–1 dari lebar (x) dan tinggi (y) gambar, dihitung dari kiri atas. Ilustrator perlu meletakkan objek hotspot di dalam zona itu.

### p01

Dahulu kala, di tanah Jawa, ada dua kerajaan yang bermusuhan. Kerajaan Pengging dipimpin Prabu Damar Moyo. Kerajaan Boko dipimpin Prabu Boko, raja raksasa yang ditakuti. Prabu Boko punya putri yang sangat cantik bernama Roro Jonggrang.

- **Ilustrasi `img/p01.webp`:** Peta bergambar dua kerajaan: istana Pengging di kiri, istana Boko di kanan dengan Prabu Boko yang besar. Roro Jonggrang kecil di depan istana Boko.

### p02

Prabu Damar Moyo punya putra yang **sakti** bernama Bandung Bondowoso. Ia bisa memanggil dan memerintah para jin. Suatu hari, Prabu Boko menyerang Kerajaan Pengging. Bandung Bondowoso pun memimpin pasukan Pengging untuk melawan.

- **Ilustrasi `img/p02.webp`:** Bandung Bondowoso, ksatria muda berpakaian Jawa kuno, berdiri gagah di depan pasukan Pengging.

### p03

Pertempuran berlangsung sengit. Akhirnya, pasukan Pengging menang, dan Prabu Boko **gugur.** Bandung Bondowoso masuk ke istana Boko. Di sana, ia melihat Roro Jonggrang dan langsung terpikat. "Aku ingin menikahimu," katanya.

- **Ilustrasi `img/p03.webp`:** Bandung Bondowoso di aula istana Boko menatap Roro Jonggrang yang berwajah sedih. Tidak menampilkan korban perang.

### p04

Roro Jonggrang sedih karena ayahnya baru saja gugur. Ia tidak mau menikah dengan Bandung Bondowoso. Namun, ia takut menolak secara langsung. Roro Jonggrang pun berpikir keras mencari cara.

- **Ilustrasi `img/p04.webp`:** Roro Jonggrang duduk sendirian di taman istana, berpikir, wajahnya sedih.

### p05

Akhirnya, Roro Jonggrang berkata, "Aku mau menikah denganmu, asal kau membangun seribu **candi** dalam satu malam. Semuanya harus selesai sebelum ayam berkokok." Ia yakin tidak ada orang yang sanggup melakukannya.

- **Ilustrasi `img/p05.webp`:** Roro Jonggrang berbicara tegas kepada Bandung Bondowoso. Di latar, bayangan banyak candi seperti angan-angan.

### p06

Bandung Bondowoso tersenyum. "Baiklah, aku sanggup," jawabnya. Malam itu, ia memanggil ribuan jin. Mereka mulai mengangkat batu dan menyusunnya dengan cepat. Satu demi satu, candi mulai berdiri.

- **Ilustrasi `img/p06.webp`:** Malam berbulan. Para jin bertubuh bayangan biru mengangkat batu besar. Candi-candi pertama mulai berdiri di kanan.
- **Hotspot:** jin mengangkat batu di kanan (x 0.50–0.95, y 0.20–0.80), memutar `audio/sfx-batu.m4a`.
- **Pilihan cabang:** "Malam itu, siapa yang ingin kamu ikuti?"
  - Bandung Bondowoso dan para jin → `p07a`
  - Roro Jonggrang di istana → `p07b`

### p07a (jalur Bandung Bondowoso)

Bandung Bondowoso mengawasi para jin bekerja. Batu-batu besar beterbangan, lalu tersusun menjadi candi yang indah. Tengah malam, sudah ada ratusan candi. Menjelang pagi, jumlahnya sudah sembilan ratus sembilan puluh sembilan!

- **Ilustrasi `img/p07a.webp`:** Ratusan candi berjajar di bawah bulan. Bandung Bondowoso berdiri di tengah, puas.

### p08a (jalur Bandung Bondowoso)

"Tinggal satu candi lagi!" seru Bandung Bondowoso gembira. Namun, tiba-tiba terdengar suara **lesung** dipukul bertalu-talu. Langit di sebelah timur tampak kemerahan. Lalu, ayam-ayam mulai berkokok.

- **Ilustrasi `img/p08a.webp`:** Bandung Bondowoso menoleh terkejut. Langit timur di kiri berwarna kemerahan. Seekor ayam jantan berkokok di kanan bawah.
- **Hotspot:** ayam jantan di kanan bawah (x 0.60–0.95, y 0.55–0.95), memutar `audio/sfx-ayam.m4a`.
- **Jalur ini bergabung lagi** di `p09`.

### p07b (jalur Roro Jonggrang)

Di istana, Roro Jonggrang tidak bisa tidur. Seorang **dayang** datang membawa kabar. "Tuan Putri, candinya hampir selesai!" Roro Jonggrang terkejut dan cemas. Ia harus segera mencari akal.

- **Ilustrasi `img/p07b.webp`:** Kamar istana pada malam hari. Dayang berlutut membawa kabar. Roro Jonggrang berdiri cemas di dekat jendela.

### p08b (jalur Roro Jonggrang)

Roro Jonggrang membangunkan para gadis desa. Mereka menumbuk padi di lesung sehingga terdengar suara bertalu-talu. Roro Jonggrang juga menyuruh orang membakar jerami di sebelah timur. Ayam-ayam terbangun dan berkokok.

- **Ilustrasi `img/p08b.webp`:** Para gadis desa menumbuk padi di lesung panjang di tengah bawah. Api jerami menyala di kejauhan, langit kemerahan.
- **Hotspot:** lesung dan gadis desa di tengah bawah (x 0.15–0.85, y 0.50–0.90), memutar `audio/sfx-lesung.m4a`.
- **Jalur ini bergabung lagi** di `p09`.

### p09

Para jin mengira pagi sudah tiba. Mereka ketakutan dan lari meninggalkan pekerjaan. Candi yang keseribu tidak selesai. Bandung Bondowoso segera tahu bahwa semua ini adalah akal Roro Jonggrang.

- **Ilustrasi `img/p09.webp`:** Para jin berhamburan pergi. Satu candi di tengah belum selesai, batu-batunya berserakan.

### p10

Bandung Bondowoso sangat marah. "Kau curang, Roro Jonggrang! Pagi belum datang, tetapi kau membuat ayam berkokok," katanya. "Candiku kurang satu. Kaulah yang akan melengkapinya!"

- **Ilustrasi `img/p10.webp`:** Bandung Bondowoso menunjuk dengan marah. Roro Jonggrang berdiri diam di depan candi yang belum selesai.

### p11

Seketika, tubuh Roro Jonggrang berubah menjadi **arca** batu. Arca itu melengkapi candi yang keseribu. Para jin sudah pergi, dan suasana menjadi sunyi. Matahari pun terbit perlahan.

- **Ilustrasi `img/p11.webp`:** Arca batu perempuan yang anggun di dalam candi. Cahaya matahari pagi masuk. Tidak menampilkan wajah kesakitan.
- **Mini-game setelah halaman ini:** "Urutkan kejadian dalam cerita Roro Jonggrang!" Urutan benar: Roro Jonggrang meminta seribu candi, Para jin membangun candi, Ayam berkokok sebelum pagi, Roro Jonggrang menjadi arca.

### p12

Sampai sekarang, kisah ini masih diceritakan di Candi Prambanan. Di salah satu ruangannya ada arca Dewi Durga yang disebut warga arca Roro Jonggrang. Di dekatnya ada Candi Sewu. Dalam bahasa Jawa, sewu berarti seribu. Tamat.

- **Ilustrasi `img/p12.webp`:** Candi Prambanan masa kini pada siang hari, anak-anak sekolah berkunjung bersama guru.
- **Akhir cerita.** Setelah halaman ini, kuis dimulai.

## Kamus

| Kata | Arti | Gambar | Isi gambar |
|---|---|---|---|
| sakti | Punya kekuatan yang luar biasa atau ajaib. | `img/dict/sakti.webp` | Pemuda dengan cahaya di sekeliling tangannya |
| gugur | Meninggal dunia dalam perang. | `img/dict/gugur.webp` | Mahkota raja tergeletak di atas kain |
| candi | Bangunan batu kuno. Dulu candi dipakai sebagai tempat beribadah. | `img/dict/candi.webp` | Candi batu bertingkat dengan puncak runcing |
| dayang | Pelayan perempuan di istana. | `img/dict/dayang.webp` | Perempuan berkebaya membawa nampan di istana |
| lesung | Wadah kayu panjang untuk menumbuk padi. | `img/dict/lesung.webp` | Lesung kayu panjang dengan alu |
| arca | Patung yang dipahat dari batu. | `img/dict/arca.webp` | Arca batu perempuan berdiri |

## Kuis

| No | Jenis | Pertanyaan | Pilihan (jawaban benar ditandai ✓) | Petunjuk halaman |
|---|---|---|---|---|
| q1 | Literal | Apa syarat Roro Jonggrang? | Membangun seribu candi dalam satu malam ✓ / Membawa seribu ekor ayam / Membuat danau dalam satu hari | p05 |
| q2 | Literal | Siapa yang membantu Bandung Bondowoso membangun candi? | Para jin ✓ / Para petani / Para prajurit | p06 |
| q3 | Inferensial | Mengapa Bandung Bondowoso marah kepada Roro Jonggrang? | Roro Jonggrang membuat ayam berkokok sebelum pagi ✓ / Candinya terlalu banyak / Para jin tertidur | p10 |
| q4 | Inferensial | Mengapa Roro Jonggrang memberi syarat yang sangat berat? | Ia tidak mau menikah dengan Bandung Bondowoso ✓ / Ia suka sekali candi / Ia ingin bermain | p04 |
| q5 | Reflektif | Menurutmu, apakah cara Roro Jonggrang menolak sudah benar? | Sudah benar / Kurang benar / Aku belum yakin (semua diterima) | - |

## Daftar Aset

Semua path relatif terhadap `assets/stories/roro-jonggrang/`. Spesifikasi teknis ada di [README.md](README.md#spesifikasi-file).

| File | Jenis | Status |
|---|---|---|
| `audio/sfx-ayam.m4a` | Efek suara hotspot | belum |
| `audio/sfx-batu.m4a` | Efek suara hotspot | belum |
| `audio/sfx-lesung.m4a` | Efek suara hotspot | belum |
| `img/card.webp` | Kartu tokoh | belum |
| `img/cover.webp` | Sampul cerita | belum |
| `img/dict/arca.webp` | Gambar kamus | belum |
| `img/dict/candi.webp` | Gambar kamus | belum |
| `img/dict/dayang.webp` | Gambar kamus | belum |
| `img/dict/gugur.webp` | Gambar kamus | belum |
| `img/dict/lesung.webp` | Gambar kamus | belum |
| `img/dict/sakti.webp` | Gambar kamus | belum |
| `img/mg/arca.webp` | Benda mini-game | belum |
| `img/mg/ayam.webp` | Benda mini-game | belum |
| `img/mg/jin.webp` | Benda mini-game | belum |
| `img/mg/syarat.webp` | Benda mini-game | belum |
| `img/p01.webp` | Ilustrasi halaman | belum |
| `img/p02.webp` | Ilustrasi halaman | belum |
| `img/p03.webp` | Ilustrasi halaman | belum |
| `img/p04.webp` | Ilustrasi halaman | belum |
| `img/p05.webp` | Ilustrasi halaman | belum |
| `img/p06.webp` | Ilustrasi halaman | belum |
| `img/p07a.webp` | Ilustrasi halaman | belum |
| `img/p07b.webp` | Ilustrasi halaman | belum |
| `img/p08a.webp` | Ilustrasi halaman | belum |
| `img/p08b.webp` | Ilustrasi halaman | belum |
| `img/p09.webp` | Ilustrasi halaman | belum |
| `img/p10.webp` | Ilustrasi halaman | belum |
| `img/p11.webp` | Ilustrasi halaman | belum |
| `img/p12.webp` | Ilustrasi halaman | belum |

Total 29 file: 3 efek suara hotspot, 1 kartu tokoh, 1 sampul cerita, 6 gambar kamus, 4 benda mini-game, 14 ilustrasi halaman.
