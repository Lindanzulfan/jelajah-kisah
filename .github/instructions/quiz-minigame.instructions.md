---
name: 'Kuis, kartu tokoh, dan mini-game'
description: 'Aturan kuis tanpa hukuman, pemberian kartu tokoh, dan mini-game urutkan kejadian. Pakai saat mengerjakan kuis, koleksi, atau mini-game.'
applyTo: 'lib/features/quiz/**,lib/features/collection/**,lib/features/minigame/**'
---
# Kuis, Kartu Tokoh, dan Mini-game

Kebutuhan terkait: KUI-01, KUI-02, KUI-03, KOL-01, BCA-06 di `docs/02-PRD.md`.

## Kuis
- 3–5 soal campuran `literal`, `inferential`, dan `reflective` (KUI-01).
- Untuk jenjang A dan B, soal dan pilihan jawaban dibacakan otomatis. Untuk jenjang C, anak menekan tombol speaker (KUI-02).
- Jawaban keliru pertama: tampilkan `explanation`, tombol untuk melihat halaman `hintPage`, dan satu kesempatan lagi (KUI-03).
- Jawaban keliru kedua: tampilkan jawaban yang benar dengan nada menyemangati, lalu lanjut ke soal berikutnya.
- Tidak ada tanda silang, warna merah, atau kata "Salah" (D-006).
- Soal `reflective` menerima semua jawaban dan membalas dengan ucapan terima kasih.
- Simpan setiap percobaan di `quiz_attempts`. Logika penilaian ditulis sebagai fungsi murni di `quiz/domain/quiz_rules.dart`.

## Kartu tokoh
- Kartu diberikan setelah kuis selesai, satu kali per cerita (KOL-01).
- Jika cerita diulang, tampilkan "Kartu ini sudah ada di koleksimu" dari `app_strings.dart`.
- Menyelesaikan cerita menandai `completedAt` dan membuat pin provinsi berubah warna di peta.
- Koleksi menampilkan kartu yang sudah didapat. Kartu yang belum didapat boleh tampil sebagai siluet, tetapi ceritanya tetap bisa dibuka.

## Mini-game urutkan kejadian (`sequence`)
- Dibangun dengan Flame dan ditampilkan lewat `GameWidget`.
- Parameter dari `story.json`: `prompt`, `items`, `correctOrder`. Kode tidak boleh berisi data mini-game untuk cerita tertentu.
- `prompt` dibacakan saat mini-game dibuka.
- Mini-game tidak bisa gagal. Urutan keliru membuat kartu bergoyang pelan. Setelah 3 kali keliru, kartu benar berikutnya menyala sebagai petunjuk.
- Tidak ada timer dan tidak ada skor.
- Setelah urutan benar, kembali ke pembaca dan lanjut ke halaman `next`.
