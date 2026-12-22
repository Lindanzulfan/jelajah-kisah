# Konten Prototipe

Folder ini berisi naskah, brief ilustrasi, dan daftar aset untuk 3 cerita prototipe. Data yang dibaca aplikasi ada di `assets/stories/`.

## Cerita

| Cerita | Provinsi | Jenjang | Halaman | Fitur yang diuji | Naskah |
|---|---|---|---|---|---|
| Gerong dan Ora | Nusa Tenggara Timur | A | 12 | Teks pendek untuk TK, kuis dibacakan otomatis | [gerong-dan-ora.md](gerong-dan-ora.md) |
| Timun Mas | Jawa Tengah | B | 13 | Mini-game urutkan kejadian, hotspot animasi Rive | [timun-mas.md](timun-mas.md) |
| Malin Kundang | Sumatera Barat | C | 18 | Cerita bercabang dengan dua akhir, teks panjang | [malin-kundang.md](malin-kundang.md) |

Ketiga cerita berasal dari tiga wilayah berbeda (Sumatra, Jawa, Nusa Tenggara), supaya peta di prototipe menampilkan pin yang tersebar.

Semua naskah ditulis ulang, bukan disalin dari buku atau situs. Status ketiganya **draf**: belum ada tinjauan pedagogi dan tinjauan budaya.

## Keputusan Konten yang Perlu Disetujui

1. **Pilihan cerita dan provinsinya.** Kancil dan Buaya sempat dipertimbangkan untuk jenjang A, tetapi dongeng Kancil tersebar di Jawa dan dunia Melayu, sehingga sulit dipasang ke satu provinsi di peta. Legenda komodo dipilih karena asalnya jelas (Pulau Komodo, NTT).
2. **Akhir khayalan di Malin Kundang.** Anak yang memilih "Mengakui dan memeluk ibunya" mendapat akhir bahagia, lalu halaman terakhir menjelaskan bahwa di cerita asli Malin tidak mengakui ibunya dan mengajak anak membaca ulang. Akhir asli tetap utuh di jalur lain.
3. **Pelunakan untuk jenjang A dan B.** Ancaman Buto Ijo memakan anak tidak disebut langsung, dan komodo "menarik" rusa (tidak "memakan").
4. **Nama dan versi.** Timun Mas memakai Mbok Srini dan umur 17 tahun. Malin Kundang memakai Mande Rubayah dan bekas luka di lengan kanan.

Rincian per cerita ada di bagian "Catatan untuk Peninjau" di setiap file naskah.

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
| `assets/map/peta-indonesia.webp` | Peta Indonesia bergaya ilustrasi anak. Batas provinsi tidak perlu digambar. | 2760×1020 px. Wilayah gambar harus tepat 95°–141° BT dan 6° LU–11° LS (proyeksi equirectangular: garis bujur dan lintang lurus), supaya pin di `index.json` jatuh di tempat yang benar. ≤ 500 KB. |
| `assets/images/avatars/avatar-01.webp` … `avatar-12.webp` | 12 avatar anak dan hewan Nusantara untuk profil | 256×256 px, ≤ 40 KB |
| `assets/images/ui/maskot.webp` | Maskot aplikasi untuk layar sambutan dan pesan | 512×512 px, latar transparan |
| `assets/images/ui/ilustrasi-pengganti.webp` | Gambar netral saat ilustrasi halaman belum ada | 1600×1200 px |
| `assets/sfx/tombol.m4a`, `kartu-baru.m4a` | Suara tombol dan kartu tokoh terbuka | AAC mono, ≤ 50 KB |
| `assets/fonts/Andika-Regular.ttf`, `Andika-Bold.ttf` | Font Andika dari SIL (lisensi OFL) | Unduh dari situs resmi SIL |

Posisi pin provinsi di `assets/stories/index.json` dihitung dari koordinat geografis dengan wilayah peta di atas: Sumatera Barat (0,12; 0,40), Jawa Tengah (0,33; 0,78), Nusa Tenggara Timur (0,54; 0,86). Jika gambar peta memakai wilayah lain, perbarui `mapX` dan `mapY`.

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
- Anggaran ukuran per cerita: ≤ 10 MB (PRD bagian 7).

## Jumlah Aset

| Cerita | Sampul cerita | Kartu tokoh | Ilustrasi halaman | Gambar kamus | Benda mini-game | Efek suara hotspot | Animasi hotspot | Total |
|---|---|---|---|---|---|---|---|---|
| Gerong dan Ora | 1 | 1 | 12 | 4 | 0 | 3 | 0 | 21 |
| Timun Mas | 1 | 1 | 13 | 6 | 4 | 4 | 1 | 30 |
| Malin Kundang | 1 | 1 | 18 | 6 | 0 | 4 | 0 | 30 |
| **Total** | 3 | 3 | 43 | 16 | 4 | 11 | 1 | **81** |

## Pendaftaran Aset di `pubspec.yaml`

Flutter tidak membaca subfolder aset secara rekursif. Saat milestone M0, tambahkan folder berikut. Semua folder ini sudah ada di repo (berisi `.gitkeep`), jadi `flutter pub get` tidak akan gagal walaupun gambarnya belum ada.

```yaml
flutter:
  assets:
    - assets/stories/
    - assets/stories/gerong-dan-ora/
    - assets/stories/gerong-dan-ora/audio/
    - assets/stories/gerong-dan-ora/img/
    - assets/stories/gerong-dan-ora/img/dict/
    - assets/stories/timun-mas/
    - assets/stories/timun-mas/anim/
    - assets/stories/timun-mas/audio/
    - assets/stories/timun-mas/img/
    - assets/stories/timun-mas/img/dict/
    - assets/stories/timun-mas/img/mg/
    - assets/stories/malin-kundang/
    - assets/stories/malin-kundang/audio/
    - assets/stories/malin-kundang/img/
    - assets/stories/malin-kundang/img/dict/
    - assets/map/
    - assets/images/avatars/
    - assets/images/ui/
    - assets/sfx/
```

Blok `fonts:` untuk Andika baru ditambahkan setelah file font ada di `assets/fonts/`, karena Flutter gagal build jika file font yang didaftarkan tidak ditemukan.
