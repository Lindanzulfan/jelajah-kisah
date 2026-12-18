---
name: 'Kode Dart dan Flutter'
description: 'Gaya kode, Riverpod, error handling, dan performa umum. Pakai saat menulis atau mengubah file Dart di lib/.'
applyTo: 'lib/**/*.dart'
---
# Kode Dart dan Flutter

## Gaya
- Nama kelas, fungsi, variabel, dan file dalam bahasa Inggris. Komentar boleh bahasa Indonesia.
- Teks yang dilihat pengguna hanya ditulis di `lib/core/strings/app_strings.dart`, dalam bahasa Indonesia. Jangan menulis string UI langsung di widget.
- Model domain immutable: field `final` dan konstruktor `const`.
- Pakai konstruktor `const` di mana pun bisa.
- Jangan pakai `print`. Pakai `debugPrint`.
- Jangan mengedit file `*.g.dart`. Buat ulang dengan `dart run build_runner build --delete-conflicting-outputs`.
- Satu widget publik per file. Usahakan file ≤ 300 baris.

## Arsitektur
- Arah dependensi: `presentation` → `domain` ← `data`. `core/` tidak boleh meng-import `features/`.
- Widget tidak boleh memanggil `rootBundle`, `File`, atau database secara langsung. Ambil data lewat provider repository.
- File di `domain/` ditulis dalam Dart murni, tanpa import `package:flutter`.
- Jangan import `package:http`, `dio`, `HttpClient`, atau package Firebase. Prototipe tidak boleh melakukan panggilan jaringan (D-002).
- Jangan menulis kode akun, login, atau sinkronisasi (D-001, D-002).

## Riverpod
- Nama provider: `<nama>Provider`, misalnya `storyRepositoryProvider`, `readerControllerProvider`.
- Repository: `Provider`. Data async: `FutureProvider` atau `StreamProvider`. Logika layar: `Notifier` atau `AsyncNotifier`.
- Provider untuk cerita tertentu memakai `.family` dengan `storyId`.
- `setState` hanya untuk state visual lokal, misalnya animasi tombol.
- Di test, ganti implementasi lewat `ProviderScope(overrides: [...])`.

## Error
- Cerita yang gagal dimuat tidak boleh membuat aplikasi crash. Tampilkan `ErrorView` dengan pesan ramah anak dari `app_strings.dart`, lalu catat detailnya dengan `debugPrint`.
- Gambar yang tidak ditemukan diganti ilustrasi pengganti lewat `errorBuilder`.
- Audio yang gagal diputar membuat halaman itu pindah ke mode Baca sendiri.

## Performa
- Decode gambar sesuai ukuran tampil dengan `cacheWidth` atau `ResizeImage`.
- Jalankan parsing JSON dan pekerjaan berat di `Isolate.run`.
- Hindari `Opacity` bertumpuk, blur, dan bayangan besar.
- Target 60 fps (16 ms per frame) di HP Android RAM 2 GB.
