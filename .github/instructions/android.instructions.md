---
name: 'Konfigurasi Android'
description: 'minSdk, izin, dan konfigurasi TTS di Android. Pakai saat mengubah folder android/.'
applyTo: 'android/**'
---
# Konfigurasi Android

- `minSdk = 26` (Android 8.0) di `android/app/build.gradle.kts` (D-008).
- Jangan menambah izin `INTERNET` di `android/app/src/main/AndroidManifest.xml`. Template Flutter hanya memasangnya di manifest debug dan profile untuk hot reload (D-002).
- Jangan menambah izin mikrofon, lokasi, kamera, atau kontak. Prototipe tidak memakainya.
- `flutter_tts` di Android 11 ke atas butuh blok `<queries>` untuk `android.intent.action.TTS_SERVICE` di `AndroidManifest.xml`. Ikuti README `flutter_tts`.
- Jangan menambah Google Services, Firebase, atau SDK iklan (D-007).
