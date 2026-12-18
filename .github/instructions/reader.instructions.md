---
name: 'Pembaca cerita'
description: 'Narasi, sorotan kata, navigasi halaman, kamus, hotspot, dan cabang. Pakai saat mengerjakan fitur pembaca cerita.'
applyTo: 'lib/features/reader/**'
---
# Pembaca Cerita

Kebutuhan terkait: BCA-01, BCA-02, BCA-03, BCA-04, BCA-05, BCA-07, BCA-08 di `docs/02-PRD.md` bagian 6.3. Alur: Flow 3 di `docs/01-user-flow.md`.

## Narasi
```dart
abstract interface class NarrationService {
  /// Indeks kata yang sedang dibacakan. -1 jika tidak ada.
  ValueListenable<int> get activeWordIndex;
  /// Selesai saat narasi halaman selesai atau dihentikan.
  Future<void> playPage(StoryPage page);
  Future<void> pause();
  Future<void> resume();
  Future<void> stop();
  Future<void> setSpeed(NarrationSpeed speed);
  /// Untuk kata kamus, pilihan cabang, dan soal kuis.
  Future<void> speak(String text);
}
```

- Halaman punya `audio` → `AudioFileNarration` (`just_audio`). Kata aktif dihitung dari posisi audio dan `s`/`e` setiap kata (D-004).
- Halaman tanpa `audio` → `TtsNarration` (`flutter_tts`, bahasa `id-ID`). Kata aktif dihitung dari offset karakter di `setProgressHandler`.
- Cek ketersediaan suara `id-ID` saat aplikasi dibuka. Jika tidak ada, pakai mode Baca sendiri dan tampilkan pesan dari `app_strings.dart`.
- Beberapa perangkat Android berhenti mengirim progres TTS setelah tanda titik, tanda tanya, atau tanda seru. Jika ini terjadi, bacakan teks per kalimat dan geser offset-nya.
- Kecepatan 0,75x / 1x / 1,25x dipetakan ke skala tiap engine di `narration_speed.dart` saja (BCA-07).

## Sorotan kata
- `domain/word_index.dart` berisi fungsi murni `int wordIndexAt(List<Word> words, int positionMs)` dengan binary search.
- `AudioFileNarration` memakai `Ticker` untuk menghitung posisi di antara update `just_audio`, supaya sorotan bergerak mulus.
- Hanya `HighlightedText` yang mendengarkan `activeWordIndex`, lewat `ValueListenableBuilder`, dan dibungkus `RepaintBoundary`.
- Target selisih sorotan dengan suara ≤ 150 ms.

## Perilaku
- Mode Dibacakan memutar narasi saat halaman dibuka. Halaman tidak berpindah otomatis. Anak menekan Lanjut (BCA-02).
- Mode Baca sendiri mematikan narasi otomatis. Mengetuk kata membacakan kata itu saja.
- Mengetuk kata yang punya `dict` menjeda narasi dan membuka `DictionarySheet` berisi gambar, arti, dan tombol dengar (BCA-03).
- Mengetuk hotspot memicu `trigger` di state machine Rive atau memutar `sound` (BCA-04).
- Halaman `choice` mengganti tombol Lanjut dengan 2–3 kartu pilihan yang dibacakan. Pilihan anak menentukan halaman berikutnya (BCA-05).
- Setelah halaman yang menjadi `afterPage` mini-game, buka `/story/:storyId/minigame/:pageId`, lalu lanjut ke `next`.
- Halaman `end` membuka kuis.
- Tombol Kembali mengikuti riwayat halaman yang dilewati, termasuk setelah memilih cabang.
- `ReaderController` menyimpan posisi setiap kali halaman berganti lewat `ProgressRepository.savePage` (BCA-08).

## Tata letak pembaca
| Kelas | Tata letak |
|---|---|
| `compact` potret | Ilustrasi di atas, teks di bawah |
| `compact` lanskap | Ilustrasi kiri sekitar 60%, teks kanan |
| `medium` | Seperti compact, ilustrasi dan huruf lebih besar |
| `expanded` | Seperti buku terbuka: ilustrasi di halaman kiri, teks di halaman kanan |

## Performa
- `precacheImage` hanya untuk halaman berikutnya. Untuk halaman `choice`, precache semua halaman tujuan.
- Maksimal 2 animasi Rive aktif per halaman. Jeda animasi yang tidak terlihat.
- Target pindah halaman ≤ 300 ms.
