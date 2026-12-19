---
name: 'Dependensi dan aset'
description: 'Daftar package yang diizinkan dan pendaftaran aset di pubspec.yaml. Pakai saat mengubah pubspec.yaml.'
applyTo: 'pubspec.yaml'
---
# Dependensi dan Aset

## Package yang diizinkan
- `dependencies`: `flutter_riverpod`, `go_router`, `drift`, `drift_flutter`, `just_audio`, `audio_session`, `flutter_tts`, `rive`, `flame`, `uuid`, `material_ui` (D-011)
- `dev_dependencies`: `flutter_test`, `integration_test`, `flutter_lints`, `drift_dev`, `build_runner`

Tambahkan dengan `flutter pub add <nama>` atau `flutter pub add dev:<nama>`. Jangan menulis nomor versi secara manual.

`flutter_test` sudah ada dari template. `integration_test` berasal dari SDK Flutter, jadi tambahkan di `dev_dependencies` dengan `sdk: flutter`.

Package di luar daftar ini butuh persetujuan pemilik proyek. Jelaskan kegunaannya dan kenapa package yang sudah ada tidak cukup. Package untuk jaringan, analitik, iklan, atau Firebase tidak boleh ditambahkan (D-002, D-007).

## Aset
- Flutter tidak membaca subfolder aset secara rekursif. Daftarkan setiap subfolder, misalnya:
  ```yaml
  flutter:
    assets:
      - assets/stories/
      - assets/stories/timun-mas/
      - assets/stories/timun-mas/img/
      - assets/stories/timun-mas/img/dict/
      - assets/stories/timun-mas/audio/
  ```
- Daftarkan font Andika di bagian `fonts:`.
- Setelah menambah cerita, jalankan `dart run tool/validate_stories.dart` untuk memastikan semua folder sudah terdaftar.
