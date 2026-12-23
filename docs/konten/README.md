# Konten Prototipe

Folder ini berisi naskah, brief ilustrasi, dan daftar aset untuk cerita prototipe. Data yang dibaca aplikasi ada di `assets/stories/`.

## Cerita

| Cerita | Provinsi | Jenjang | Halaman | Fitur yang diuji | Naskah |
|---|---|---|---|---|---|
| Gerong dan Ora | Nusa Tenggara Timur | A | 12 | Teks pendek untuk TK, kuis dibacakan otomatis | [gerong-dan-ora.md](gerong-dan-ora.md) |
| Danau Toba | Sumatera Utara | A | 12 | Cerita jenjang A kedua, pesan menepati janji | [danau-toba.md](danau-toba.md) |
| Timun Mas | Jawa Tengah | B | 13 | Mini-game urutkan kejadian, hotspot animasi Rive | [timun-mas.md](timun-mas.md) |
| Ande-Ande Lumut | Jawa Timur | B | 14 | Banyak tokoh dan dialog, pesan kejujuran dan keberanian | [ande-ande-lumut.md](ande-ande-lumut.md) |
| Roro Jonggrang | Jawa Tengah | B | 14 | Cabang sudut pandang yang bertemu lagi, mini-game, dua cerita di satu provinsi | [roro-jonggrang.md](roro-jonggrang.md) |
| Malin Kundang | Sumatera Barat | C | 18 | Cerita bercabang dengan dua akhir, teks panjang | [malin-kundang.md](malin-kundang.md) |
| Tangkuban Perahu | Jawa Barat | C | 16 | Teks panjang jenjang C tanpa cabang, bisa dibandingkan dengan Roro Jonggrang dan Malin Kundang | [tangkuban-perahu.md](tangkuban-perahu.md) |
| Rama dan Sinta | Bali | C | 18 | Cabang sudut pandang yang bertemu lagi, mini-game, hotspot animasi Rive | [rama-dan-sinta.md](rama-dan-sinta.md) |

Total 8 cerita dari 7 provinsi: 2 jenjang A, 3 jenjang B, 3 jenjang C. Jawa Tengah punya dua cerita (Timun Mas dan Roro Jonggrang), jadi layar provinsi juga teruji dengan lebih dari satu cerita.

Semua naskah ditulis ulang, bukan disalin dari buku atau situs. Status semuanya **draf**: belum ada tinjauan pedagogi dan tinjauan budaya.

## Kaitan Antarcerita untuk Guru

- **Siasat pagi palsu:** Roro Jonggrang dan Tangkuban Perahu sama-sama memakai suara lesung dan ayam berkokok untuk menggagalkan pekerjaan semalam.
- **Dikenali dari bekas luka:** Malin Kundang dan Tangkuban Perahu.
- **Asal-usul tempat:** Danau Toba, Tangkuban Perahu, Gerong dan Ora (komodo), Roro Jonggrang (Candi Prambanan), Malin Kundang (Batu Malin Kundang).
- **Janji:** Danau Toba (janji dilanggar), Malin Kundang (janji pulang dilupakan), Timun Mas (janji kepada Buto Ijo).

## Keputusan Konten yang Perlu Disetujui

Tiga cerita pertama:

1. **Pilihan cerita jenjang A.** Kancil dan Buaya sempat dipertimbangkan, tetapi dongeng Kancil tersebar di Jawa dan dunia Melayu, sehingga sulit dipasang ke satu provinsi di peta. Legenda komodo dipilih karena asalnya jelas (Pulau Komodo, NTT).
2. **Akhir khayalan di Malin Kundang.** Anak yang memilih "Mengakui dan memeluk ibunya" mendapat akhir bahagia, lalu halaman terakhir menjelaskan bahwa di cerita asli Malin tidak mengakui ibunya dan mengajak anak membaca ulang. Akhir asli tetap utuh di jalur lain.
3. **Pelunakan untuk jenjang A dan B.** Ancaman Buto Ijo memakan anak tidak disebut langsung, dan komodo "menarik" rusa (tidak "memakan").
4. **Nama dan versi.** Timun Mas memakai Mbok Srini dan umur 17 tahun. Malin Kundang memakai Mande Rubayah dan bekas luka di lengan kanan.

Lima cerita tambahan:

5. **Rama dan Sinta bukan cerita rakyat asli Nusantara.** Ramayana berasal dari India, lalu menjadi bagian budaya Jawa dan Bali. Naskah menjelaskannya di halaman terakhir. Cerita ini dipasang di Bali; pilihan lain adalah Jawa Tengah atau DI Yogyakarta.
6. **Roro Jonggrang dipasang di Jawa Tengah.** Kompleks utama Candi Prambanan ada di Sleman, DI Yogyakarta, tepat di perbatasan. Jawa Tengah dipilih supaya pin DI Yogyakarta tidak menimpa pin Jawa Tengah.
7. **Cabang sudut pandang.** Roro Jonggrang dan Rama dan Sinta bercabang tanpa mengarang akhir baru: anak memilih tokoh yang diikuti, lalu kedua jalur bertemu lagi. Ini berbeda dengan Malin Kundang yang punya akhir khayalan.
8. **Bagian yang dihilangkan.** Tumang sebagai ayah Sangkuriang, kutukan untuk gadis desa di Roro Jonggrang, dan Sinta Obong di Ramayana. Rinciannya di catatan peninjau setiap cerita.
9. **Bagian berat yang dipertahankan untuk jenjang C.** Sangkuriang memanah Tumang dan ingin menikahi ibunya tanpa tahu, serta Jatayu yang gugur. Ilustrasinya tidak menampilkan kematian atau darah.

## Alur Tinjauan

1. Pemilik proyek menyetujui keputusan di atas.
2. **Tinjauan pedagogi** oleh guru atau pakar literasi: kesesuaian bahasa dengan jenjang, panjang teks, dan kuis.
3. **Tinjauan budaya** oleh peninjau dari daerah asal cerita: versi cerita, nama, latar, pakaian, dan rumah di brief ilustrasi.
4. Perbaikan naskah dilakukan di `assets/stories/<id>/story.json` dan `quiz.json`, lalu file naskah di folder ini ikut diperbarui.
5. Status tinjauan dicatat di tabel Konten di `docs/PROGRESS.md`.

## Aset Bersama

Aset ini dipakai seluruh aplikasi, bukan satu cerita.

| File | Isi | Spesifikasi |
|---|---|---|
| `assets/map/peta-indonesia.webp` | Peta Indonesia bergaya ilustrasi anak. Batas provinsi tidak perlu digambar. | 2550×1020 px (rasio 2,5, sama dengan `kMapAspect` di `map_screen.dart`). Wilayah gambar mencakup 95°–141° BT dan 6° LU–11° LS, supaya pin di `index.json` jatuh di tempat yang benar. ≤ 500 KB. |
| `assets/images/avatars/avatar-01.webp` … `avatar-12.webp` | 12 avatar anak dan hewan Nusantara untuk profil | 256×256 px, ≤ 40 KB |
| `assets/images/ui/maskot.webp` | Maskot aplikasi untuk layar sambutan dan pesan | 512×512 px, latar transparan |
| `assets/images/ui/ilustrasi-pengganti.webp` | Gambar netral saat ilustrasi halaman belum ada | 1600×1200 px |
| `assets/sfx/tombol.m4a`, `kartu-baru.m4a` | Suara tombol dan kartu tokoh terbuka | AAC mono, ≤ 50 KB |

Font Andika sudah ada di `assets/fonts/`.

Posisi pin provinsi di `assets/stories/index.json` dihitung dari koordinat geografis dengan wilayah peta di atas: Sumatera Utara (0,09; 0,22), Sumatera Barat (0,12; 0,4), Jawa Barat (0,26; 0,76), Jawa Tengah (0,32; 0,78), Jawa Timur (0,38; 0,8), Bali (0,44; 0,85), Nusa Tenggara Timur (0,54; 0,86). Pin Jawa Tengah digeser dari 0,33 ke 0,32 (masih di dalam provinsi) supaya tidak terlalu dekat dengan Jawa Timur. Jika gambar peta memakai wilayah lain, perbarui `mapX` dan `mapY`.

## Spesifikasi File

| Jenis | Letak | Spesifikasi |
|---|---|---|
| Sampul cerita | `img/cover.webp` | 1200×900 px (4:3), ≤ 200 KB |
| Kartu tokoh | `img/card.webp` | 600×800 px (3:4), ≤ 150 KB |
| Ilustrasi halaman | `img/pXX.webp` | 1600×1200 px (4:3), ≤ 300 KB |
| Gambar kamus | `img/dict/*.webp` | 512×512 px, ≤ 60 KB |
| Benda mini-game | `img/mg/*.webp` | 512×512 px, latar transparan, ≤ 60 KB |
| Efek suara hotspot | `audio/sfx-*.m4a` | AAC mono, 1–2 detik, ≤ 50 KB |
| Animasi hotspot | `anim/*.riv` | Rive, state machine `main`, trigger `tap`, ≤ 200 KB |

- Semua gambar dalam format WebP. Kualitas 80 biasanya cukup.
- Ilustrasi tidak boleh menampilkan darah, luka terbuka, atau wajah kesakitan.
- Efek suara harus berlisensi CC0 atau dibuat sendiri. Catat sumbernya di kolom Status.
- Efek suara dengan nama sama (misalnya `sfx-ombak.m4a`) boleh memakai file yang sama, tetapi tetap disalin ke folder setiap cerita.
- Anggaran ukuran per cerita: ≤ 10 MB (PRD bagian 7).

## Jumlah Aset

| Cerita | Sampul cerita | Kartu tokoh | Ilustrasi halaman | Gambar kamus | Benda mini-game | Efek suara hotspot | Animasi hotspot | Total |
|---|---|---|---|---|---|---|---|---|
| Gerong dan Ora | 1 | 1 | 12 | 4 | 0 | 3 | 0 | 21 |
| Danau Toba | 1 | 1 | 12 | 4 | 0 | 4 | 0 | 22 |
| Timun Mas | 1 | 1 | 13 | 6 | 4 | 4 | 1 | 30 |
| Ande-Ande Lumut | 1 | 1 | 14 | 5 | 0 | 3 | 1 | 25 |
| Roro Jonggrang | 1 | 1 | 14 | 6 | 4 | 3 | 0 | 29 |
| Malin Kundang | 1 | 1 | 18 | 6 | 0 | 4 | 0 | 30 |
| Tangkuban Perahu | 1 | 1 | 16 | 6 | 0 | 5 | 0 | 29 |
| Rama dan Sinta | 1 | 1 | 18 | 5 | 4 | 4 | 1 | 34 |
| **Total** | 8 | 8 | 117 | 42 | 12 | 30 | 3 | **220** |

## Pendaftaran Aset di `pubspec.yaml`

Semua folder cerita sudah terdaftar di `pubspec.yaml` dan sudah ada di repo (berisi `.gitkeep`). Saat menambah cerita baru, daftarkan setiap subfoldernya, lalu jalankan `dart run tool/validate_stories.dart --draft`.

Folder aset bersama (`assets/map/`, `assets/images/avatars/`, `assets/images/ui/`, `assets/sfx/`) belum terdaftar. Daftarkan foldernya saat file pertamanya ditambahkan.
