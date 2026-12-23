# Danau Toba

Naskah ini adalah draf. Isinya belum lolos tinjauan pedagogi dan tinjauan budaya.

Sumber data aplikasi: `assets/stories/danau-toba/story.json` dan `quiz.json`. Jika naskah di sini berbeda dengan file JSON, file JSON yang berlaku.

| | |
|---|---|
| ID | `danau-toba` |
| Provinsi | Sumatera Utara |
| Jenjang | A (Pembaca Dini, TK sampai awal kelas 1) |
| Halaman | 12 |
| Perkiraan durasi | 4 menit |
| Kartu tokoh | Samosir (`samosir`) |
| Narasi | TTS bahasa Indonesia (belum ada rekaman) |
| Versi cerita | Legenda asal-usul Danau Toba dan Pulau Samosir dari masyarakat Batak Toba, Sumatera Utara. |

## Catatan untuk Peninjau

1. Akhir cerita berbeda antarversi: istri Toba kembali menjadi ikan, menghilang, atau Toba sendiri yang menjadi pulau. Naskah memakai versi Samosir naik ke bukit yang menjadi Pulau Samosir, dan ibunya 'kembali ke air'.
2. Nasib Toba setelah banjir tidak diceritakan supaya akhir cerita tidak menakutkan untuk TK.
3. Sebagian versi menggambarkan Samosir sebagai anak yang malas atau nakal. Naskah hanya menyebut Samosir lapar dan suka makan.
4. Kalimat 'Dasar anak ikan!' dipertahankan karena menjadi inti cerita (janji yang dilanggar).
5. Ilustrasi rumah, pakaian (misalnya ulos), dan bentang alam Danau Toba perlu dicek peninjau dari Sumatera Utara.

## Naskah per Halaman

Kata **tebal** bisa diketuk anak untuk membuka kamus. Zona hotspot memakai pecahan 0–1 dari lebar (x) dan tinggi (y) gambar, dihitung dari kiri atas. Ilustrator perlu meletakkan objek hotspot di dalam zona itu.

### p01

Dahulu kala, di Sumatera Utara, hiduplah petani bernama Toba.

- **Ilustrasi `img/p01.webp`:** Toba, petani muda berpakaian sederhana, berdiri di ladang dekat sungai. Latar bukit hijau Tapanuli.

### p02

Suatu hari, Toba memancing dan mendapat ikan emas yang besar sekali.

- **Ilustrasi `img/p02.webp`:** Toba di tepi sungai menarik pancing. Ikan emas besar berkilau di ujung tali, di tengah gambar.
- **Hotspot:** ikan emas di tengah (x 0.35–0.65, y 0.25–0.65), memutar `audio/sfx-ciprat.m4a`.

### p03

Toba menaruh ikan itu di **tempayan** di rumahnya, lalu pergi ke ladang.

- **Ilustrasi `img/p03.webp`:** Di dalam rumah kayu, ikan emas berenang di tempayan tanah liat. Toba berjalan keluar membawa cangkul.

### p04

Sore harinya, Toba pulang. Ikan itu hilang! Ada perempuan cantik di rumahnya.

- **Ilustrasi `img/p04.webp`:** Toba terkejut di ambang pintu. Tempayan kosong. Seorang perempuan cantik berdiri tersenyum.

### p05

"Akulah ikan emas itu," kata perempuan itu. Toba ingin menikahinya.

- **Ilustrasi `img/p05.webp`:** Perempuan itu berbicara kepada Toba. Ada kilau emas samar di sekelilingnya.

### p06

Perempuan itu mau, asal Toba berjanji tidak bilang ia berasal dari ikan.

- **Ilustrasi `img/p06.webp`:** Toba dan perempuan itu mengaitkan jari kelingking sebagai tanda janji.

### p07

Mereka menikah dan punya anak bernama Samosir. Samosir suka sekali makan.

- **Ilustrasi `img/p07.webp`:** Keluarga kecil makan bersama. Samosir kecil makan dengan lahap di tengah gambar.
- **Hotspot:** Samosir makan di tengah (x 0.35–0.65, y 0.35–0.75), memutar `audio/sfx-kunyah.m4a`.

### p08

Suatu siang, Samosir mengantar **bekal** untuk ayahnya. Di jalan, ia lapar sekali.

- **Ilustrasi `img/p08.webp`:** Samosir berjalan di jalan setapak membawa bungkusan bekal. Perutnya berbunyi, wajahnya lapar.

### p09

Samosir memakan hampir semua bekal itu. Toba marah. "Dasar anak ikan!" teriaknya.

- **Ilustrasi `img/p09.webp`:** Toba di ladang memegang bungkusan bekal yang hampir kosong, wajahnya marah. Samosir menunduk. Tanpa pukulan.

### p10

Samosir pulang sambil menangis. Ibunya sedih karena Toba **melanggar** janjinya.

- **Ilustrasi `img/p10.webp`:** Samosir menangis di pelukan ibunya di depan rumah. Langit mulai mendung.

### p11

Ibu menyuruh Samosir naik ke bukit. Hujan deras turun, dan air memenuhi **lembah.**

- **Ilustrasi `img/p11.webp`:** Samosir di puncak bukit kecil. Hujan deras dari langit gelap di bagian atas. Air naik di lembah.
- **Hotspot:** langit hujan di bagian atas (x 0.00–1.00, y 0.00–0.30), memutar `audio/sfx-hujan.m4a`.

### p12

Lembah itu menjadi Danau Toba. Bukitnya menjadi Pulau Samosir. Ibu Samosir kembali ke air. Tamat.

- **Ilustrasi `img/p12.webp`:** Danau Toba yang luas dan tenang dengan Pulau Samosir di tengah. Ikan emas melompat kecil di air.
- **Hotspot:** permukaan danau di bagian bawah (x 0.10–0.90, y 0.55–0.95), memutar `audio/sfx-air.m4a`.
- **Akhir cerita.** Setelah halaman ini, kuis dimulai.

## Kamus

| Kata | Arti | Gambar | Isi gambar |
|---|---|---|---|
| tempayan | Wadah besar dari tanah liat untuk menyimpan air. | `img/dict/tempayan.webp` | Tempayan tanah liat cokelat berisi air |
| bekal | Makanan yang dibawa untuk dimakan nanti. | `img/dict/bekal.webp` | Nasi dan lauk dibungkus daun pisang |
| melanggar | Tidak menepati janji atau aturan. | `img/dict/melanggar.webp` | Jari kelingking yang terlepas dari kaitan janji |
| lembah | Tanah rendah di antara bukit-bukit. | `img/dict/lembah.webp` | Lembah hijau di antara dua bukit |

## Kuis

| No | Jenis | Pertanyaan | Pilihan (jawaban benar ditandai ✓) | Petunjuk halaman |
|---|---|---|---|---|
| q1 | Literal | Ikan apa yang didapat Toba? | Ikan emas ✓ / Ikan kecil / Ikan biru | p02 |
| q2 | Literal | Apa janji Toba? | Tidak bilang istrinya berasal dari ikan ✓ / Tidak memancing lagi / Tidak makan nasi | p06 |
| q3 | Inferensial | Kenapa ibu Samosir sedih? | Toba melanggar janjinya ✓ / Bekalnya habis / Hujan turun | p10 |
| q4 | Reflektif | Apa yang kamu lakukan kalau sedang marah? | Tarik napas pelan-pelan / Bercerita kepada orang tua / Diam sebentar (semua diterima) | - |

## Daftar Aset

Semua path relatif terhadap `assets/stories/danau-toba/`. Spesifikasi teknis ada di [README.md](README.md#spesifikasi-file).

| File | Jenis | Status |
|---|---|---|
| `audio/sfx-air.m4a` | Efek suara hotspot | belum |
| `audio/sfx-ciprat.m4a` | Efek suara hotspot | belum |
| `audio/sfx-hujan.m4a` | Efek suara hotspot | belum |
| `audio/sfx-kunyah.m4a` | Efek suara hotspot | belum |
| `img/card.webp` | Kartu tokoh | belum |
| `img/cover.webp` | Sampul cerita | belum |
| `img/dict/bekal.webp` | Gambar kamus | belum |
| `img/dict/lembah.webp` | Gambar kamus | belum |
| `img/dict/melanggar.webp` | Gambar kamus | belum |
| `img/dict/tempayan.webp` | Gambar kamus | belum |
| `img/p01.webp` | Ilustrasi halaman | belum |
| `img/p02.webp` | Ilustrasi halaman | belum |
| `img/p03.webp` | Ilustrasi halaman | belum |
| `img/p04.webp` | Ilustrasi halaman | belum |
| `img/p05.webp` | Ilustrasi halaman | belum |
| `img/p06.webp` | Ilustrasi halaman | belum |
| `img/p07.webp` | Ilustrasi halaman | belum |
| `img/p08.webp` | Ilustrasi halaman | belum |
| `img/p09.webp` | Ilustrasi halaman | belum |
| `img/p10.webp` | Ilustrasi halaman | belum |
| `img/p11.webp` | Ilustrasi halaman | belum |
| `img/p12.webp` | Ilustrasi halaman | belum |

Total 22 file: 4 efek suara hotspot, 1 kartu tokoh, 1 sampul cerita, 4 gambar kamus, 12 ilustrasi halaman.
