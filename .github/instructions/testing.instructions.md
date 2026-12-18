---
name: 'Testing'
description: 'Penamaan test dengan kode PRD, fixture, fake, dan test yang wajib. Pakai saat membuat atau mengubah test.'
applyTo: 'test/**,integration_test/**'
---
# Testing

## Penamaan
- Test yang membuktikan kebutuhan PRD diawali kodenya: `test('BCA-08: posisi halaman tersimpan saat pindah halaman', ...)`.
- Satu kebutuhan boleh punya beberapa test. Setiap kebutuhan berstatus `selesai` di `docs/PROGRESS.md` wajib punya minimal satu test dengan kodenya.
- Struktur folder `test/features/` mencerminkan `lib/features/`.

## Bahan test
- Pakai cerita `test/fixtures/stories/cerita-uji/`, jangan cerita asli. Cerita uji punya minimal 1 cabang, 1 kata kamus, 1 hotspot, dan 1 mini-game.
- Pakai `FakeNarrationService` dari `test/fakes/`, jangan TTS atau audio sungguhan.
- Database memakai Drift in-memory (`NativeDatabase.memory()`).
- Ganti implementasi lewat `ProviderScope(overrides: [...])`.

## Wajib ada
| Jenis | Cakupan |
|---|---|
| Unit | `story_parser` (fixture valid dan tidak valid), setiap aturan validasi di `docs/04-format-cerita.md` bagian 5, `wordIndexAt`, pemetaan offset TTS ke indeks kata, navigasi `ReaderController` (lanjut, cabang, kembali, akhir), `quiz_rules`, pemetaan kelas ke jenjang |
| Widget | `HighlightedText` menyorot kata aktif, `ChoicePanel` menampilkan semua pilihan, jawaban kuis keliru memunculkan penjelasan tanpa warna merah, layar hadiah tidak memberi kartu dua kali |
| Integration | `core_flow_test.dart`: buat profil → peta → cerita uji → baca sampai akhir lewat satu cabang → kuis → kartu muncul di Koleksi |

## Aturan
- Jangan menghapus atau melemahkan test supaya lulus. Jika test lama memang salah, jelaskan alasannya ke pemilik proyek.
- Test tidak boleh bergantung pada jaringan, waktu nyata, atau urutan test lain.
