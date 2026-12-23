# Jelajah Kisah

Aplikasi Android untuk membaca cerita rakyat Nusantara, ditujukan untuk anak usia 5–12 tahun. Anak memilih cerita di peta Indonesia, membaca dengan narasi dan sorotan kata, menyentuh ilustrasi, memilih jalan cerita, menjawab kuis, lalu mendapat kartu tokoh.

**Status: prototipe.** Repo ini berisi dokumen perencanaan, dokumen untuk AI coding agent, aplikasi Flutter prototipe, dan 8 cerita draf di `assets/stories/`. Ilustrasi dan suaranya belum ada.

## Dokumen

| File | Isi |
|---|---|
| [docs/00-cara-vibecode.md](docs/00-cara-vibecode.md) | Cara memasang proyek dan alur kerja vibecoding di VS Code. Mulai dari sini. |
| [docs/02-PRD.md](docs/02-PRD.md) | Kebutuhan produk. Ruang lingkup prototipe ada di bagian 5.1. |
| [docs/01-user-flow.md](docs/01-user-flow.md) | Alur layar |
| [docs/03-tech-stack.md](docs/03-tech-stack.md) | Pilihan teknologi |
| [docs/04-format-cerita.md](docs/04-format-cerita.md) | Format data cerita |
| [docs/konten/](docs/konten/README.md) | Naskah cerita prototipe, brief ilustrasi, dan daftar aset |
| [docs/DECISIONS.md](docs/DECISIONS.md) | Keputusan yang berlaku dan yang ditunda |
| [docs/PROGRESS.md](docs/PROGRESS.md) | Status milestone dan pelacakan kebutuhan |
| [AGENTS.md](AGENTS.md) | Aturan utama untuk AI coding agent |

## Mulai

```bash
git clone https://github.com/Lindanzulfan/jelajah-kisah.git jelajah_kisah
cd jelajah_kisah
flutter create --org id.jelajahkisah --platforms android --project-name jelajah_kisah .
```

Langkah selanjutnya ada di [docs/00-cara-vibecode.md](docs/00-cara-vibecode.md).
