# PRODUCT REQUIREMENTS DOCUMENT (PRD)
**Nama Produk:** **LestariAI — Edisi Neglasari Bersih**  
**Tagline:** *Asisten Cerdas Pemilah & Pengolah Sampah Rumah Tangga Berbasis Gemini API*  
**Platform:** Mobile Application (Flutter)  
**Mata Kuliah:** Praktikum Pemrograman Mobile II — S1 Informatika, Universitas Teknokrat Indonesia  

---

## 1. Latar Belakang & Rumusan Masalah
### 1.1 Kondisi Nyata di Lapangan (Studi Kasus: Kawasan Neglasari)
Kawasan permukiman dan area kos-kosan di sekitar **Neglasari** menghadapi permasalahan penumpukan sampah rumah tangga yang semakin mendesak. Berdasarkan pengamatan di lingkungan sekitar:
1. **Pencampuran Sampah dari Sumber:** Warga dan penghuni kos cenderung mencampur sampah basah (sisa makanan, kulit buah), sampah anorganik (kemasan plastik, botol, kardus), hingga sampah berbahaya/B3 (baterai bekas, pecahan kaca, kaleng aerosol) ke dalam satu kantong plastik.
2. **Dampak Lingkungan & Kesehatan:** Sampah organik yang tercampur dan terlambat diangkut memicu bau menyengat, mengundang lalat/tikus, serta menyumbat saluran drainase lingkungan saat hujan turun.
3. **Kurangnya Edukasi Praktis:** Banyak warga ingin memilah sampah atau mengolah sampah dapur, namun terkendala keterbatasan lahan dan minimnya panduan langkah demi langkah yang mudah dipraktikkan di rumah maupun kamar kos.

### 1.2 Target Pengguna
* **Warga & Ibu Rumah Tangga di Neglasari:** Membutuhkan panduan cepat untuk memilah limbah dapur dan memanfaatkan barang bekas rumah tangga.
* **Mahasiswa / Anak Kos:** Membutuhkan solusi pengelolaan sampah pada lahan terbatas (seperti kompos wadah tertutup tanpa bau).

---

## 2. Tujuan Produk & Kriteria Keberhasilan
* **Solusi Tepat Guna:** Membantu mengurangi volume timbunan sampah rumah tangga di lingkungan Neglasari langsung dari sumbernya (rumah/kos).
* **Kepatuhan Teknis Tugas:** Mengimplementasikan minimal 2 fitur Gemini API yang berbeda menggunakan paket `http` (REST API) dengan struktur folder bersih (`models`, `services`, `pages`, `widgets`, `config`) serta berjalan di *free tier* tanpa *billing*.
* **Keamanan API Key:** Memastikan *API Key* tidak bocor ke dalam kode sumber yang dikumpulkan (`--dart-define` atau placeholder `GANTI-DENGAN-API-KEY`).
* **Pencapaian Nilai Bonus (+10 Poin):** Mengintegrasikan penyimpanan riwayat lokal (`+3`), tampilan jawaban format Markdown (`+3`), percobaan ulang otomatis untuk error `429` & `503` (`+2`), serta fitur berbagi edukasi & kalkulator kreasi barang bekas (`+2`).

---

## 3. Desain UI/UX (Modern Eco-Tech & Bento UI)
Aplikasi dirancang agar memiliki tampilan yang bersih, modern, segar, dan mudah dibaca (*high readability*) dengan konsep **Modern Organic Bento UI**:

### 3.1 Palet Warna (*Color Palette*)
| Peran Warna | Nama Warna | Kode Hex | Penggunaan |
| :--- | :--- | :--- | :--- |
| **Primary** | *Deep Forest Emerald* | `#1B4332` | AppBar, header kartu utama, teks judul penting |
| **Secondary / Accent** | *Vibrant Leaf Green* | `#40916C` | Tombol aksi utama (*CTA*), ikon aktif navigasi, indikator proses |
| **Highlight / Chip** | *Soft Sage* | `#D8F3DC` | Latar belakang *quick-prompt chips* dan badge kategori |
| **Background** | *Mint Mist* | `#F4F9F6` | Latar belakang halaman utama agar nyaman di mata |
| **Surface / Card** | *Pure White* | `#FFFFFF` | Kartu input dan kartu hasil analisis (`borderRadius: 20px`) |
| **Error / Warning** | *Coral Red* & *Warm Amber* | `#D90429` / `#F77F00` | Banner pesan error API/koneksi dan peringatan validasi input |

### 3.2 Tipografi & Komponen Visual
* **Font Family (`google_fonts`):** **Plus Jakarta Sans** (Bold/SemiBold) untuk judul dan **Inter** (Regular/Medium) untuk teks isi hasil analisis Gemini.
* **Navigasi:** *Floating Bottom Navigation Bar* dengan 3 tab utama:
  1. **Pilah Sampah** (Fitur 1 & 3)
  2. **Tanya Kompos** (Fitur 2)
  3. **Riwayat** (Fitur 4)
* **Quick-Prompt Chips:** Tombol pilihan cepat di bawah kolom input (contoh: *"Wadah sterofoam bekas"*, *"Sisa sayur & kulit buah"*, *"Baterai & lampu bekas"*) untuk memudahkan pengguna menguji aplikasi dalam satu ketukan.

---

## 4. Spesifikasi Fitur Fungsional

### 4.1 Fitur 1: PilahCepat — Pemilah & Penanganan Sampah Harian (*Single-Turn Prompt*)
* **Tujuan:** Membantu warga menentukan kategori sampah rumah tangga dan cara pra-buang yang aman dan higienis.
* **Alur Kerja:**
  1. Pengguna mengetik jenis sampah rumah tangga pada kolom input atau memilih *Quick-Prompt Chip*.
  2. **Validasi Input:** Jika input kosong atau hanya berisi spasi, aplikasi menolak pengiriman dan menampilkan *SnackBar* peringatan tanpa memanggil API.
  3. Aplikasi mengirim permintaan ke Gemini API (`temperature: 0.4` untuk konsistensi klasifikasi) sambil menampilkan indikator memuat (*loading spinner* + teks *"Menganalisis jenis sampah..."*).
  4. **Output Markdown Terstruktur:**
     * **Kategori Sampah:** (Organik / Anorganik Daur Ulang / Residu / B3).
     * **Cara Penanganan Sebelum Dibuang:** Langkah membersihkan, mengeringkan, atau mengemas agar tidak berbau dan aman bagi petugas kebersihan Neglasari.
     * **Nilai Ekonomis / Pengolahan:** Saran penyetoran ke Bank Sampah atau pengolahan mandiri.
  5. **Aksi Tambahan:** Otomatis tersimpan ke Riwayat Lokal + tombol **Bagikan ke WhatsApp/Sosmed** (`share_plus`) untuk edukasi warga sekitar.

### 4.2 Fitur 2: Konsultan Kompos & Daur Ulang Rumahan (*Multi-Turn Chat*)
* **Tujuan:** Memberikan konsultasi interaktif berkelanjutan bagi warga atau anak kos yang ingin mengolah sampah dapur (organik) di lahan sempit tanpa menimbulkan bau.
* **Alur Kerja:**
  1. Menggunakan antarmuka gelembung percakapan (*Chat UI*) yang membedakan pesan pengguna (kanan, warna *Emerald*) dan balasan AI (kiri, warna putih dengan aksen hijau).
  2. Aplikasi menyimpan konteks percakapan (`List<Content>`) selama sesi berlangsung sehingga pengguna dapat mengajukan pertanyaan lanjutan (misal: *"Gimana cara bikin kompos di kos lahan sempit?"* $\rightarrow$ dilanjutkan dengan *"Kalau muncul belatung di embernya harus diapain?"*).
  3. Menggunakan `temperature: 0.7` agar respon terasa ramah, solutif, dan adaptif terhadap kondisi rumah pengguna.
  4. Tersedia tombol **Reset Sesi Chat** di pojok kanan atas untuk memulai topik konsultasi baru.

### 4.3 Fitur 3: Kalkulator Ide Kreasi Barang Bekas (*Bonus Fitur Kreatif +2 Poin*)
* **Tujuan:** Mengubah tumpukan barang bekas di teras rumah (galon sekali pakai, kardus paket, botol plastik) menjadi barang fungsional.
* **Cara Kerja:** Tersedia sebagai mode/tab pilihan cepat di halaman utama di mana pengguna memasukkan daftar barang bekas yang menumpuk (misal: *"4 galon sekali pakai dan 3 kardus bekas"*), lalu Gemini merancang **1 ide proyek DIY fungsional** lengkap dengan daftar alat, langkah pembuatan singkat, dan estimasi pengurangan sampah.

### 4.4 Fitur 4: Riwayat Panduan Offline (*Bonus Penyimpanan Lokal +3 Poin*)
* **Tujuan:** Menyimpan seluruh hasil analisis pemilahan sampah secara lokal menggunakan `shared_preferences` sehingga warga dapat membukanya kembali kapan saja tanpa koneksi internet dan tanpa menghabiskan kuota API.
* **Fitur Tambahan:** Pencarian riwayat sederhana dan tombol hapus riwayat.

---

## 5. Spesifikasi Teknis & Integrasi Gemini API

### 5.1 Arsitektur & Struktur Folder (`lib/`)
```text
lib/
├── config/
│   └── api_config.dart          # Konfigurasi nama model & pembacaan API Key aman
├── models/
│   ├── chat_message.dart        # Model data pesan multi-turn chat
│   └── sampah_history.dart      # Model data JSON untuk penyimpanan riwayat lokal
├── services/
│   ├── gemini_service.dart      # Kelas tunggal REST API (paket http) + Auto-Retry 429/503
│   └── local_storage_service.dart # Layanan CRUD riwayat lokal (shared_preferences)
├── widgets/
│   ├── markdown_result_card.dart # Kartu hasil berformat Markdown + tombol Share
│   └── error_alert_box.dart     # Komponen UI penanganan error yang informatif
├── pages/
│   ├── main_screen.dart         # Navigasi utama (BottomNavigationBar 3 Tab)
│   ├── pilah_page.dart          # Halaman Fitur 1 (Single-Turn & Mode DIY)
│   ├── chat_kompos_page.dart    # Halaman Fitur 2 (Multi-Turn Chat)
│   └── history_page.dart        # Halaman Fitur 4 (Riwayat Lokal)
└── main.dart                    # Konfigurasi ThemeData & entry point aplikasi
```

### 5.2 Parameter REST API Gemini
* **Library Jaringan:** `http` (tanpa SDK khusus sesuai ketentuan praktikum).
* **Model yang Digunakan:** `gemini-2.5-flash` (didefinisikan pada `lib/config/api_config.dart`, mendukung *free tier* dan respons cepat).
* **System Instruction (`systemInstruction`):**
  > *"Kamu adalah LestariAI, asisten cerdas pengelolaan sampah rumah tangga untuk warga dan mahasiswa di lingkungan permukiman Neglasari. Tugas utamamu adalah membantu mengurangi timbunan sampah dari sumbernya melalui edukasi pemilahan sampah yang benar, panduan pengomposan skala rumah/kos tanpa bau, dan kreasi daur ulang barang bekas. Berikan jawaban dalam bahasa Indonesia yang ramah, praktis, hemat biaya, dan terstruktur menggunakan format Markdown (judul tebal dan poin-poin). Jika pengguna bertanya di luar topik sampah, kebersihan lingkungan, atau daur ulang, tolak dengan sopan dan arahkan kembali ke topik pengelolaan sampah."*

### 5.3 Penanganan Error & Auto-Retry (*Bonus +2 Poin*)
Seluruh pemanggilan jaringan dibungkus dalam blok `try-catch` pada `gemini_service.dart` agar aplikasi **tidak pernah crash**:
1. **Validasi Input Kosong:** Ditolak langsung di lapisan UI sebelum menyentuh layanan jaringan.
2. **Tanpa Koneksi Internet (`SocketException` / `ClientException`):** Menampilkan pesan jelas *"Tidak ada koneksi internet. Periksa Wi-Fi atau data seluler Anda."*
3. **API Key Salah / Tidak Valid (`HTTP 400` / `403`):** Menampilkan pesan *"API Key tidak valid atau belum diatur. Periksa konfigurasi pada api_config.dart."*
4. **Kuota Habis / Server Sibuk (`HTTP 429` & `503`):**
   * Sistem menjalankan **Auto-Retry** otomatis hingga 2 kali percobaan ulang dengan jeda tunggu bertingkat (*exponential backoff*: 2 detik, lalu 4 detik) disertai indikator UI *"Server sibuk, mencoba ulang otomatis..."*.
   * Jika tetap menerima status `429`, aplikasi menampilkan pesan *"Batas kuota penggunaan API sementara tercapai. Silakan tunggu 1 menit lalu coba lagi."*

### 5.4 Keamanan API Key
* Pada berkas `lib/config/api_config.dart` yang dikumpulkan dalam arsip ZIP, nilai API Key wajib diganti menjadi `"GANTI-DENGAN-API-KEY"` atau dibaca melalui environment variable `--dart-define=GEMINI_API_KEY=...`.
* Panduan lengkap pemasangan API Key dan cara menjalankan aplikasi dicantumkan secara jelas pada berkas `README.md`.

---

## 6. Skenario Pengujian (Dokumentasi Laporan Bagian 7)
| No | Skenario Pengujian | Input / Kondisi Uji | Hasil yang Diharapkan | Status |
| :--- | :--- | :--- | :--- | :--- |
| **1** | Input Valid (Pilah Sampah) | `"Wadah sterofoam bekas makanan berminyak"` | Indikator memuat tampil, lalu muncul kartu hasil berformat Markdown berisi kategori residu/anorganik dan cara penanganan. | Wajib Lulus |
| **2** | Input Valid (Multi-Turn Chat) | Chat 1: `"Cara kompos di kos lahan sempit"` $\rightarrow$ Chat 2: `"Kalau bau gimana solusinya?"` | AI menjawab pertanyaan kedua dengan tetap mengingat konteks kompos di kamar kos pada pesan pertama. | Wajib Lulus |
| **3** | Simpan & Buka Riwayat Lokal | Mematikan internet lalu membuka tab **Riwayat** | Data hasil pemilahan sebelumnya tetap tampil lengkap dari penyimpanan lokal. | Wajib Lulus |
| **4** | Validasi Input Kosong | Menekan tombol **Analisis** saat kolom teks kosong | Muncul pesan peringatan bahwa input tidak boleh kosong tanpa memanggil API. | Wajib Lulus |
| **5** | Error API Key Salah | Mengisi teks acak pada `apiKey` di `api_config.dart` | Muncul kotak pesan error bahwa API Key tidak valid dan aplikasi tidak *crash*. | Wajib Lulus |
| **6** | Error Tanpa Internet | Mengaktifkan *Airplane Mode* saat mengirim prompt | Muncul pesan bahwa perangkat tidak terhubung ke internet dan aplikasi tidak *crash*. | Wajib Lulus |
| **7** | Error Kuota / Rate Limit (`429`) | Mengirim permintaan beruntun melebihi limit menit *free tier* | Aplikasi melakukan percobaan ulang otomatis lalu menampilkan pesan batas kuota tercapai. | Wajib Lulus |

---

## 7. Daftar Dependensi (`pubspec.yaml`)
```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.2.2                # Komunikasi REST API Gemini (Wajib)
  flutter_markdown: ^0.7.4    # Rendering jawaban AI berformat Markdown (Bonus +3)
  shared_preferences: ^2.3.2  # Penyimpanan riwayat lokal offline (Bonus +3)
  google_fonts: ^6.2.1        # Tipografi modern Plus Jakarta Sans & Inter (UI/UX)
  share_plus: ^10.0.2         # Fitur berbagi panduan pemilahan sampah (Bonus +2)
```