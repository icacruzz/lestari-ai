# LestariAI — Peduli Lingkungan

LestariAI adalah aplikasi Flutter berbahasa Indonesia untuk membantu warga dan penghuni kos mengelola sampah rumah tangga. Aplikasi ini menyediakan panduan pemilahan, ide guna ulang, konsultasi pengomposan berbantuan Gemini, penyimpanan panduan di perangkat, serta peta untuk mencatat masalah lingkungan.

## Fitur

- **Beranda edukasi** — pengenalan kategori sampah organik, anorganik, residu, dan B3, serta artikel pengelolaan sampah.
- **Pilah sampah** — minta klasifikasi dan saran penanganan sampah; hasil dapat dibagikan.
- **Ide kreasi DIY** — masukkan barang bekas yang tersedia untuk memperoleh ide proyek guna ulang.
- **Tanya kompos** — percakapan dengan Gemini untuk bertanya tentang kompos dan pengolahan sisa organik, termasuk pertanyaan lanjutan selama sesi.
- **Riwayat panduan** — hasil pilah dan ide DIY tersimpan secara lokal, bisa dicari, dibuka kembali, dan dihapus. Riwayat panduan tersimpan bisa dibaca tanpa internet.
- **Peta lingkungan** — lihat peta OpenStreetMap, tampilkan lokasi perangkat, dan tambahkan laporan lokal untuk sampah liar, genangan, pohon tumbang, polusi udara, atau pencemaran air. Laporan peta saat ini hanya tersimpan selama aplikasi berjalan dan tidak dikirim ke server.
- **Penanganan gangguan** — validasi input, pesan kesalahan jaringan/API, dan percobaan ulang terbatas untuk respons server 429 atau 503.

## Tangkapan layar

| Beranda | Pilah sampah | Ide kreasi DIY |
|---|---|---|
| ![Beranda](screenshots/01_beranda_utama.png) | ![Pilah sampah](screenshots/03_pilah_cepat.png) | ![Ide kreasi DIY](screenshots/04_kalkulator_kreasi_diy.png) |

| Tanya kompos | Riwayat | Peta lingkungan |
|---|---|---|
| ![Tanya kompos](screenshots/05_tanya_kompos.png) | ![Riwayat panduan](screenshots/12_riwayat_terisi.png) | ![Peta lingkungan](screenshots/08_peta_lingkungan.png) |

## Teknologi

- Flutter / Dart
- Google Gemini API untuk fitur tanya jawab dan generasi panduan
- `shared_preferences` untuk riwayat lokal
- `flutter_map` dan OpenStreetMap untuk peta
- `geolocator` untuk lokasi perangkat
- `flutter_markdown`, `google_fonts`, dan `share_plus`

## Persiapan

Pastikan Flutter SDK terpasang. Ambil dependensi:

```bash
flutter pub get
```

Fitur AI memerlukan Gemini API key. Berikan key saat menjalankan aplikasi, jangan menaruh key di README atau melakukan commit key ke repositori:

```bash
flutter run --dart-define=GEMINI_API_KEY=YOUR_GEMINI_API_KEY
```

Tanpa key, bagian aplikasi yang tidak menggunakan AI masih dapat digunakan.

### Menjalankan

```bash
flutter run
```

### Build Android

```bash
flutter build apk --dart-define=GEMINI_API_KEY=YOUR_GEMINI_API_KEY
```

## Catatan platform

- Peta memuat ubin dari OpenStreetMap dan membutuhkan koneksi internet.
- Tombol lokasi saya memerlukan layanan lokasi aktif serta izin lokasi dari pengguna.
- Laporan peta saat ini hanya berada di memori aplikasi; laporan akan hilang saat aplikasi dimulai ulang.
- Panduan AI baru memerlukan koneksi internet. Panduan yang sebelumnya disimpan di riwayat dapat dibuka secara offline.

## Struktur proyek

```text
lib/
├── config/       # Konfigurasi Gemini
├── models/       # Model pesan dan riwayat
├── pages/        # Beranda, pilah, chat, riwayat, dan peta
├── services/     # Gemini API dan penyimpanan lokal
└── widgets/      # Komponen tampilan bersama
screenshots/     # Tangkapan layar aplikasi
```
