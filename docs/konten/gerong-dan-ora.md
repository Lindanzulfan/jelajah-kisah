# Gerong dan Ora

Naskah ini adalah draf. Isinya belum lolos tinjauan pedagogi dan tinjauan budaya.

Sumber data aplikasi: `assets/stories/gerong-dan-ora/story.json` dan `quiz.json`. Jika naskah di sini berbeda dengan file JSON, file JSON yang berlaku.

| | |
|---|---|
| ID | `gerong-dan-ora` |
| Provinsi | Nusa Tenggara Timur |
| Jenjang | A (Pembaca Dini, TK sampai awal kelas 1) |
| Halaman | 12 |
| Perkiraan durasi | 4 menit |
| Kartu tokoh | Ora (`ora`) |
| Narasi | TTS bahasa Indonesia (belum ada rekaman) |
| Versi cerita | Legenda asal-usul komodo dari masyarakat Ata Modo, Pulau Komodo, Nusa Tenggara Timur. |

## Catatan untuk Peninjau

1. Nama suami Putri Naga berbeda antarversi (Majo, Moja), jadi naskah tidak menyebut namanya. Cek apakah perlu disebut.
2. p06: naskah menyebut Gerong dan Ora tumbuh terpisah dan tidak saling kenal. Cek kesesuaiannya dengan versi Ata Modo.
3. p08–p09: sebagian versi menyebut komodo memakan rusa buruan Gerong. Naskah memakai kata 'menarik' supaya lebih lembut untuk TK.
4. Ilustrasi kampung (rumah panggung di pesisir) dan pakaian tokoh perlu dicek peninjau dari NTT.

## Naskah per Halaman

Kata **tebal** bisa diketuk anak untuk membuka kamus. Zona hotspot memakai pecahan 0–1 dari lebar (x) dan tinggi (y) gambar, dihitung dari kiri atas. Ilustrator perlu meletakkan objek hotspot di dalam zona itu.

### p01

Dahulu kala, di Pulau Komodo, hiduplah seorang putri bernama Putri Naga.

- **Ilustrasi `img/p01.webp`:** Pulau Komodo dari kejauhan: bukit cokelat-hijau, pantai, laut biru. Putri Naga berdiri di pantai.
- **Hotspot:** laut di sepertiga bawah gambar (x 0.00–1.00, y 0.70–1.00), memutar `audio/sfx-ombak.m4a`.

### p02

Putri Naga menikah dengan seorang pemuda yang baik hati.

- **Ilustrasi `img/p02.webp`:** Putri Naga dan suaminya tersenyum di depan rumah panggung di kampung pesisir.

### p03

Putri Naga melahirkan anak kembar: seorang bayi laki-laki dan sebutir telur.

- **Ilustrasi `img/p03.webp`:** Putri Naga menggendong bayi laki-laki. Di sampingnya ada sebutir telur besar di atas kain. Suasana hangat, tanpa adegan persalinan.

### p04

Bayi laki-laki itu diberi nama Gerong. Ia tidur nyenyak di pelukan ibunya.

- **Ilustrasi `img/p04.webp`:** Bayi Gerong tidur di pelukan Putri Naga.

### p05

Krak! Telur itu **menetas**. Keluarlah seekor komodo kecil. Namanya Ora.

- **Ilustrasi `img/p05.webp`:** Telur retak di tengah gambar, komodo kecil yang lucu mengintip keluar.
- **Hotspot:** telur di tengah gambar (x 0.35–0.65, y 0.40–0.75), memutar `audio/sfx-telur-menetas.m4a`.

### p06

Gerong tumbuh di desa. Ora tumbuh di hutan. Mereka tidak saling kenal.

- **Ilustrasi `img/p06.webp`:** Gambar terbagi dua: kiri Gerong kecil bermain di kampung, kanan Ora berjalan di hutan.

### p07

Bertahun-tahun kemudian, Gerong menjadi **pemburu** yang hebat. Ia berburu **rusa** di hutan.

- **Ilustrasi `img/p07.webp`:** Gerong dewasa memegang tombak, berjalan pelan di padang dan hutan. Seekor rusa di kejauhan.

### p08

Gerong berhasil mendapat seekor rusa. Tiba-tiba, seekor komodo besar datang!

- **Ilustrasi `img/p08.webp`:** Gerong di kiri. Komodo besar muncul dari semak di kanan. Rusa tergeletak di tanah tanpa luka yang terlihat.

### p09

Komodo itu menarik rusa Gerong. Gerong marah. Ia mengangkat **tombaknya.**

- **Ilustrasi `img/p09.webp`:** Komodo di kiri bawah menarik rusa. Gerong di kanan mengangkat tombak dengan wajah marah. Tanpa darah.
- **Hotspot:** komodo di kiri bawah (x 0.05–0.50, y 0.45–0.85), memutar `audio/sfx-komodo-desis.m4a`.

### p10

"Jangan, Gerong!" seru Putri Naga. "Komodo itu Ora, saudara kembarmu."

- **Ilustrasi `img/p10.webp`:** Putri Naga muncul di antara Gerong dan komodo, tangan terentang.

### p11

Gerong menurunkan tombaknya. Ia memandang Ora dengan sayang.

- **Ilustrasi `img/p11.webp`:** Gerong berlutut, tombak di tanah, memandang Ora dengan lembut.

### p12

Sejak itu, warga Pulau Komodo menjaga komodo seperti saudara sendiri. Tamat.

- **Ilustrasi `img/p12.webp`:** Warga kampung, Gerong, dan Ora di pantai saat matahari terbenam. Komodo berjalan tenang di dekat warga.
- **Akhir cerita.** Setelah halaman ini, kuis dimulai.

## Kamus

| Kata | Arti | Gambar | Isi gambar |
|---|---|---|---|
| menetas | Pecah dan keluar dari telur. Anak hewan keluar dari telur saat telur menetas. | `img/dict/menetas.webp` | Telur pecah dengan anak hewan kecil keluar |
| pemburu | Orang yang mencari dan menangkap hewan liar. | `img/dict/pemburu.webp` | Pemuda membawa tombak di hutan |
| rusa | Hewan berkaki empat yang larinya cepat. Rusa jantan punya tanduk bercabang. | `img/dict/rusa.webp` | Rusa Timor berdiri di padang rumput |
| tombak | Senjata berupa tongkat panjang dengan ujung yang runcing. | `img/dict/tombak.webp` | Tombak kayu sederhana |

## Kuis

| No | Jenis | Pertanyaan | Pilihan (jawaban benar ditandai ✓) | Petunjuk halaman |
|---|---|---|---|---|
| q1 | Literal | Ora keluar dari apa? | Telur ✓ / Kelapa / Batu | p05 |
| q2 | Literal | Siapa saudara kembar Gerong? | Ora si komodo ✓ / Seekor rusa / Seekor burung | p03 |
| q3 | Inferensial | Kenapa Gerong tidak jadi melempar tombaknya? | Komodo itu saudaranya ✓ / Tombaknya patah / Gerong mengantuk | p10 |
| q4 | Reflektif | Bagaimana caramu menyayangi hewan? | Memberinya makan / Tidak menyakitinya / Menjaga tempat tinggalnya (semua diterima) | - |

## Daftar Aset

Semua path relatif terhadap `assets/stories/gerong-dan-ora/`. Spesifikasi teknis ada di [README.md](README.md#spesifikasi-file).

| File | Jenis | Status |
|---|---|---|
| `audio/sfx-komodo-desis.m4a` | Efek suara hotspot | belum |
| `audio/sfx-ombak.m4a` | Efek suara hotspot | belum |
| `audio/sfx-telur-menetas.m4a` | Efek suara hotspot | belum |
| `img/card.webp` | Kartu tokoh | belum |
| `img/cover.webp` | Sampul cerita | belum |
| `img/dict/menetas.webp` | Gambar kamus | belum |
| `img/dict/pemburu.webp` | Gambar kamus | belum |
| `img/dict/rusa.webp` | Gambar kamus | belum |
| `img/dict/tombak.webp` | Gambar kamus | belum |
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

Total 21 file: 3 efek suara hotspot, 1 kartu tokoh, 1 sampul cerita, 4 gambar kamus, 12 ilustrasi halaman.
