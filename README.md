# Tugas Pemrograman Mobile - Flutter

Repositori ini berisi proyek pembelajaran dasar pengembangan aplikasi mobile menggunakan framework Flutter dengan studi kasus tampilan halaman detail tempat wisata **Farm House Lembang** (`wisatabandung`).

## Ringkasan Materi

### 1. Pengenalan Flutter & Bahasa Dart
* **Flutter SDK:** Framework *open-source* dari Google untuk membangun aplikasi multi-platform (Android, iOS, Web, dan Desktop) menggunakan satu basis kode (*single codebase*) yang dikompilasi secara native.
* **Bahasa Pemrograman Dart:** Bahasa berorientasi objek dengan tipe data statis (*statically typed*) yang digunakan untuk menulis kode aplikasi Flutter.
* **Konsep Widget:** Seluruh komponen antarmuka pengguna pada Flutter tersusun dari widget:
  * `StatelessWidget`: Widget yang nilainya bersifat statis (*immutable*) dan tidak berubah selama aplikasi berjalan.
  * `StatefulWidget`: Widget yang nilainya bersifat dinamis dan dapat diperbarui secara *real-time* melalui fungsi `setState()`.

### 2. Implementasi Layout & Widget (Farm House Lembang)
Pada proyek ini diterapkan penyusunan tata letak dan pengelolaan aset gambar untuk menampilkan informasi detail wisata:
* **Kerangka Halaman:** Menggunakan `Scaffold` sebagai struktur dasar Material Design, `SafeArea` agar konten tidak tertutup *status bar*, dan `SingleChildScrollView` agar halaman dapat digulir secara vertikal tanpa mengalami *overflow*.
* **Tata Letak (Layouting):** Menggunakan `Column` untuk menyusun elemen secara vertikal (gambar utama, judul tempat wisata, baris informasi, deskripsi, dan galeri foto), serta `Row` dengan `MainAxisAlignment.spaceEvenly` untuk mensejajarkan informasi hari buka, jam operasional, dan harga tiket secara horizontal.
* **Styling & Jarak:** Menggunakan `Container` dan `SizedBox` untuk mengatur *margin*, *padding*, serta jarak antar komponen.
* **Pengelolaan Aset & Galeri:** Menampilkan gambar lokal menggunakan `Image.asset` setelah mendaftarkan folder `images/` pada file `pubspec.yaml`, serta membuat galeri foto yang dapat digeser ke samping menggunakan `ListView(scrollDirection: Axis.horizontal)` yang dibungkus `ClipRRect` untuk membuat sudut gambar melengkung.
* **Pemisahan File:** Memisahkan kode tampilan `DetailScreen` dari `main.dart` ke dalam file `detail_screen.dart` agar struktur kode lebih modular dan mudah dibaca.

## Struktur Proyek

```text
wisatabandung/
├── images/
│   ├── farm-house.jpg
│   ├── farmhouse-lembang.jpg
│   ├── liburan-di-farmhouse.jpg
│   └── photo3jpg.jpg
├── lib/
│   ├── detail_screen.dart
│   └── main.dart
├── pubspec.yaml
└── README.md
```

## Cara Menjalankan Proyek

1. Pastikan Flutter SDK sudah terinstal dan terdaftar di Environment Variables (`PATH`).
2. Clone repositori ini ke komputer lokal:
   ```bash
   git clone [https://github.com/GhifarDEvSec/flutter.git](https://github.com/GhifarDEvSec/flutter.git)
   ```
3. Masuk ke direktori proyek dan unduh dependensi:
   ```bash
   flutter pub get
   ```
4. Jalankan aplikasi pada emulator atau perangkat fisik:
   ```bash
   flutter run
   ```
