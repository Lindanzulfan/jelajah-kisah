---
name: 'Data cerita'
description: 'Format index.json, story.json, quiz.json, parser, dan validator. Pakai saat menyentuh aset cerita, parser, validator, atau fixture.'
applyTo: 'assets/stories/**,lib/features/story/**,tool/**,test/fixtures/**'
---
# Data Cerita

**Baca `docs/04-format-cerita.md` sebelum mengubah apa pun di area ini.** Dokumen itu satu-satunya spesifikasi format cerita.

## Ringkasan aturan
- Versi skema: 1. Semua path di `story.json` dan `quiz.json` relatif terhadap folder cerita.
- Setiap halaman punya `image`, `words`, dan tepat satu dari `next`, `choice`, atau `end: true`.
- Halaman dengan `audio` wajib punya `s` dan `e` di setiap kata, urut naik dan tidak tumpang tindih.
- Koordinat hotspot dan pin peta berupa pecahan 0–1.
- `quiz.json` berisi 3–5 soal. Soal `reflective` tidak punya `answer`.
- Cerita punya paling banyak 3 halaman `end` (BCA-05) dan minimal 3 hotspot (BCA-04).
- Setiap subfolder cerita didaftarkan di `pubspec.yaml`.

## Kode
- `story_parser.dart` dan `story_validator.dart` ditulis dalam Dart murni, tanpa import `package:flutter`, supaya bisa dipakai `tool/validate_stories.dart`.
- Parsing ditulis manual. Pesan error menyebut nama file dan path field, misalnya `timun-mas/story.json: pages.p07.choice.options[1].next menunjuk ke "p09" yang tidak ada`.
- Validator mengembalikan daftar masalah, bukan berhenti di masalah pertama.
- `tool/validate_stories.dart` menerima flag `--draft` yang mengubah masalah "file tidak ada" menjadi peringatan.

## Mengubah format
Jika format berubah, perbarui dalam satu perubahan:
1. `docs/04-format-cerita.md`
2. `story_parser.dart` dan `story_validator.dart`
3. Fixture di `test/fixtures/stories/`
4. Semua cerita di `assets/stories/`

Perubahan format butuh persetujuan pemilik proyek dan dicatat di `docs/DECISIONS.md`.

## Isi cerita
- Daftar cerita prototipe ada di `assets/stories/index.json` dan `docs/konten/README.md` (8 cerita, D-013). Naskah yang mudah dibaca peninjau ada di `docs/konten/<id>.md`.
- Jika teks, kuis, kamus, atau hotspot di `story.json`/`quiz.json` berubah, perbarui `docs/konten/<id>.md` dalam perubahan yang sama.
- Jangan mengubah isi cerita yang sudah ada tanpa diminta. Perbaikan bug parser tidak boleh mengubah naskah.
- Jangan mengarang fakta budaya. Jika sumber cerita tidak diberikan, tanyakan ke pemilik proyek.
- Jangan menyalin teks dari buku atau situs. Tulis ulang.
- Cerita baru berstatus draf di tabel Konten di `docs/PROGRESS.md` sampai lolos tinjauan pedagogi dan budaya.
