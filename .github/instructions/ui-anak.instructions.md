---
name: 'UI untuk anak'
description: 'Aturan UX anak, aksesibilitas, tata letak HP dan tablet. Pakai saat membuat atau mengubah layar, widget, atau tema.'
applyTo: 'lib/**/presentation/**,lib/core/widgets/**,lib/app/**'
---
# UI untuk Anak

Pengguna berusia 5–12 tahun. Sebagian belum lancar membaca.

## Interaksi
- Area sentuh minimal 48 dp. Tombol utama (Lanjut, Putar, pilihan cabang, jawaban kuis) minimal 64 dp.
- Setiap instruksi punya ikon dan bisa dibacakan lewat tombol speaker.
- Navigasi bawah: 3 tab (Peta, Rak Buku, Koleksi), masing-masing dengan ikon besar dan label suara (BRD-05).
- Tidak ada cerita yang dikunci. Cerita di atas jenjang anak diberi label "Tantangan" (BRD-03, D-005).
- Provinsi di peta berubah warna setelah anak menyelesaikan cerita pertamanya di provinsi itu (BRD-01).
- Jangan menampilkan streak, papan peringkat, timer hitung mundur, atau tombol beli (D-007).
- Pesan error memakai bahasa sederhana dan nada menenangkan. Jangan menampilkan detail teknis ke anak.
- Semua widget interaktif punya label `Semantics`.

## Tata letak
`lib/core/layout/window_size.dart` menentukan kelas layar dari lebar:

| Kelas | Lebar | Contoh |
|---|---|---|
| `compact` | < 600 dp | HP |
| `medium` | 600–839 dp | Tablet kecil |
| `expanded` | ≥ 840 dp | Tablet 10 inci lanskap |

- Jangan mengunci orientasi layar.
- Peta: di HP bisa dicubit untuk zoom (`InteractiveViewer`). Di tablet, seluruh peta muat dalam satu layar. Pin provinsi diletakkan memakai `mapX` dan `mapY` (pecahan 0–1).
- Uji setiap layar di ukuran 360×640 dp (HP) dan 1280×800 dp (tablet lanskap).

## Tema
- Font Andika untuk semua teks.
- Ukuran huruf teks cerita: jenjang A 28 sp, B 24 sp, C 20 sp, dikali `fontScale` profil (1,0 / 1,2 / 1,4). Tinggi baris 1,5.
- Teks memenuhi kontras WCAG 2.1 AA. Jangan menyampaikan informasi lewat warna saja.
- Jangan memakai warna merah untuk menandai kesalahan.
