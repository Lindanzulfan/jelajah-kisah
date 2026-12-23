# Jelajah Kisah: Format Data Cerita

Versi skema: **1**. Dokumen ini adalah satu-satunya spesifikasi format cerita. Parser (`story_parser.dart`), validator (`story_validator.dart`), dan fixture test harus selalu sesuai dengan dokumen ini.

Jika format berubah, perbarui dokumen ini, parser, validator, dan fixture di `test/fixtures/` dalam satu perubahan, lalu catat di `docs/DECISIONS.md`.

---

## 1. Letak File

```
assets/stories/
├── index.json              # katalog provinsi dan cerita
└── <id-cerita>/            # nama folder = id cerita, huruf kecil dan tanda hubung
    ├── story.json
    ├── quiz.json
    ├── img/                # cover.webp, card.webp, p01.webp, dict/*.webp, mg/*.webp
    ├── audio/              # p01.m4a (opsional)
    └── anim/               # *.riv (opsional)
```

- Semua path di dalam `story.json` dan `quiz.json` relatif terhadap folder cerita.
- Gambar: WebP. Audio: AAC mono (`.m4a`). Animasi: Rive (`.riv`).
- Setiap subfolder harus didaftarkan di bagian `flutter: assets:` di `pubspec.yaml`, karena Flutter tidak membaca subfolder aset secara rekursif.

---

## 2. `index.json`

```json
{
  "schemaVersion": 1,
  "provinces": [
    { "id": "jawa-tengah", "name": "Jawa Tengah", "mapX": 0.45, "mapY": 0.78 }
  ],
  "stories": [
    {
      "id": "timun-mas",
      "path": "stories/timun-mas",
      "title": "Timun Mas",
      "province": "jawa-tengah",
      "level": "B",
      "durationMin": 8,
      "cover": "img/cover.webp"
    }
  ]
}
```

- `mapX`, `mapY`: posisi pin provinsi di gambar peta, berupa pecahan 0–1 dari lebar dan tinggi gambar.
- `cover`: relatif terhadap `path`.
- `level`: `A`, `B`, atau `C`.

---

## 3. `story.json`

```json
{
  "schemaVersion": 1,
  "id": "timun-mas",
  "title": "Timun Mas",
  "lang": "id",
  "level": "B",
  "startPage": "p01",
  "characterCard": { "id": "timun-mas", "name": "Timun Mas", "image": "img/card.webp" },
  "dictionary": {
    "kala": { "meaning": "Waktu atau masa.", "image": "img/dict/kala.webp" }
  },
  "pages": {
    "p01": {
      "image": "img/p01.webp",
      "audio": "audio/p01.m4a",
      "words": [
        { "t": "Dahulu", "s": 0, "e": 420 },
        { "t": "kala,", "s": 430, "e": 760, "dict": "kala" }
      ],
      "hotspots": [
        { "x": 0.62, "y": 0.40, "w": 0.15, "h": 0.20,
          "rive": "anim/raksasa.riv", "stateMachine": "main", "trigger": "tap" }
      ],
      "next": "p02"
    },
    "p07": {
      "image": "img/p07.webp",
      "words": [
        { "t": "Raksasa" }, { "t": "datang!" }
      ],
      "choice": {
        "prompt": "Apa yang harus Timun Mas lakukan?",
        "options": [
          { "label": "Lari ke hutan", "next": "p08a" },
          { "label": "Bersembunyi di gubuk", "next": "p08b" }
        ]
      }
    },
    "p15a": {
      "image": "img/p15a.webp",
      "words": [ { "t": "Tamat." } ],
      "end": true
    }
  },
  "minigames": [
    {
      "afterPage": "p10",
      "template": "sequence",
      "params": {
        "prompt": "Urutkan benda yang dilempar Timun Mas!",
        "items": [
          { "id": "timun", "label": "Biji timun", "image": "img/mg/timun.webp" },
          { "id": "jarum", "label": "Jarum", "image": "img/mg/jarum.webp" },
          { "id": "garam", "label": "Garam", "image": "img/mg/garam.webp" },
          { "id": "terasi", "label": "Terasi", "image": "img/mg/terasi.webp" }
        ],
        "correctOrder": ["timun", "jarum", "garam", "terasi"]
      }
    }
  ]
}
```

Contoh di atas dipotong. Halaman `p02`, `p08a`, `p08b`, dan `p10` tidak ditampilkan, tetapi di file asli halaman itu wajib ada.

### Field halaman

| Field | Wajib | Arti |
|---|---|---|
| `image` | Ya | Ilustrasi halaman |
| `words` | Ya | Teks halaman, satu objek per kata. Tanda baca menempel ke kata (`"kala,"`). Teks tampil dengan menggabungkan semua `t` memakai spasi. |
| `words[].s`, `words[].e` | Jika ada `audio` | Waktu mulai dan selesai kata dalam milidetik |
| `words[].dict` | Tidak | Kunci ke `dictionary`. Kata ini diberi garis bawah putus-putus dan bisa diketuk. |
| `audio` | Tidak | Narasi rekaman. Tanpa field ini, aplikasi memakai TTS bahasa Indonesia. |
| `hotspots` | Tidak | Area ilustrasi yang bisa disentuh. `x`, `y`, `w`, `h` berupa pecahan 0–1. Isi `rive` + `stateMachine` + `trigger` untuk animasi, atau `sound` untuk suara saja. |
| `next` / `choice` / `end` | Tepat satu | Halaman berikutnya, pilihan cabang, atau akhir cerita |

Jalur cabang boleh bergabung lagi ke halaman yang sama. Contohnya `roro-jonggrang` dan `rama-dan-sinta`: anak memilih tokoh yang diikuti, lalu kedua jalur bertemu lagi sebelum akhir yang sama. Aturan 6 tetap berlaku: tidak boleh ada putaran.

### Mini-game

Template yang tersedia di prototipe: `sequence` (urutkan kejadian). Mini-game tampil setelah narasi halaman `afterPage`, lalu cerita lanjut ke `next` halaman itu.

---

## 4. `quiz.json`

```json
{
  "schemaVersion": 1,
  "storyId": "timun-mas",
  "questions": [
    {
      "id": "q1",
      "type": "literal",
      "prompt": "Siapa yang memberi Mbok Srini biji timun?",
      "options": ["Raksasa", "Petani", "Burung"],
      "answer": 0,
      "explanation": "Raksasa memberi biji timun dengan satu syarat.",
      "hintPage": "p02"
    },
    {
      "id": "q3",
      "type": "reflective",
      "prompt": "Bagaimana perasaanmu kalau jadi Timun Mas?",
      "options": ["Takut", "Berani", "Sedih"]
    }
  ]
}
```

`type`: `literal` (jawaban ada di teks), `inferential` (perlu menyimpulkan), atau `reflective` (pendapat anak, semua jawaban diterima).

---

## 5. Aturan Validasi

`story_validator.dart` mengecek aturan berikut. `tool/validate_stories.dart` gagal jika ada aturan yang dilanggar.

1. `schemaVersion` dikenal oleh aplikasi.
2. `id`, `title`, dan `level` di `story.json` sama dengan entri di `index.json`.
3. `startPage` ada di `pages`.
4. Setiap halaman punya tepat satu dari: `next`, `choice`, atau `end: true`.
5. Setiap `next` dan `choice.options[].next` menunjuk ke halaman yang ada. `choice` berisi 2–3 pilihan.
6. Setiap halaman bisa dicapai dari `startPage`, dan setiap jalur berakhir di halaman `end`. Tidak ada putaran tanpa akhir.
7. Jika halaman punya `audio`, setiap kata punya `s` dan `e`, dengan `s < e`, urut naik, dan tidak tumpang tindih.
8. Koordinat hotspot berada di rentang 0–1, dengan `x + w ≤ 1` dan `y + h ≤ 1`.
9. Setiap `dict` ada di `dictionary`.
10. `minigames[].afterPage` menunjuk ke halaman yang ada, dan halaman itu bukan `choice` atau `end`. `correctOrder` berisi semua `id` di `items`.
11. Setiap file yang dirujuk (gambar, audio, Rive) ada.
12. Setiap subfolder cerita terdaftar di `pubspec.yaml`.
13. `quiz.json` berisi 3–5 soal. Soal `literal` dan `inferential` wajib punya `answer`, `explanation`, dan `hintPage` yang valid. Soal `reflective` tidak boleh punya `answer`.
14. Cerita punya paling banyak 3 halaman `end` (PRD BCA-05). Cerita tanpa cabang biasanya punya 1.
15. Cerita punya minimal 3 hotspot, dihitung dari semua halaman (PRD BCA-04).

Aturan 11 dan 12 butuh akses file, jadi hanya dijalankan oleh `tool/validate_stories.dart`. Aturan lainnya juga dipakai aplikasi saat memuat cerita.

**Mode draf:** `dart run tool/validate_stories.dart --draft` mengubah pelanggaran aturan 11 (file belum ada) menjadi peringatan. Mode ini untuk cerita yang ilustrasi atau audionya belum jadi. Saat gambar tidak ditemukan, aplikasi menampilkan ilustrasi pengganti dan tidak crash.

---

## 6. Acuan Panjang Cerita per Jenjang

Acuan awal dari PRD bagian 8.2. Pakar literasi masih perlu mencocokkannya dengan pedoman Pusat Perbukuan.

| Jenjang | Pembaca | Jumlah halaman | Kata per halaman | Durasi |
|---|---|---|---|---|
| A | TK, awal kelas 1 | 8–12 | ≤ 15 | 3–5 menit |
| B | Kelas 1–3 | 12–16 | 20–50 | 5–10 menit |
| C | Kelas 4–6 | 16–24 | 60–150 | 10–15 menit |

---

## 7. Aturan Isi Cerita

Dari PRD bagian 8.4:
- Tulis ulang cerita sebagai naskah baru. Jangan menyalin teks dari buku atau situs lain.
- Pertahankan inti cerita. Kurangi deskripsi kekerasan untuk jenjang A dan B.
- Setiap cerita baru berstatus draf sampai lolos tinjauan pedagogi dan tinjauan budaya. Status ini dicatat di tabel konten di `docs/PROGRESS.md`.
