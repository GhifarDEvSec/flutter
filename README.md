Tugas Pemrograman Mobile - Flutter

Repositori ini berisi proyek tugas Pertemuan 12 mengenai pembelajaran dasar pengembangan aplikasi mobile menggunakan framework Flutter dengan studi kasus halaman detail tempat wisata Farm House Lembang (wisatabandung).

Deskripsi Proyek dan Materi

1. Pengenalan Flutter dan Dart

Flutter SDK: Framework open-source buatan Google untuk membangun aplikasi multi-platform (Android, iOS, Web, Desktop) dari satu basis kode (single codebase) yang dikompilasi secara native menggunakan mesin grafis Skia-2D.

Bahasa Pemrograman Dart: Bahasa pemrograman berorientasi objek dengan tipe data statis yang digunakan untuk menulis kode aplikasi Flutter.

Konsep Dasar Widget: Seluruh antarmuka di Flutter dibangun menggunakan widget, yang terbagi menjadi StatelessWidget (tampilan statis dengan nilai state tetap) dan StatefulWidget (tampilan dinamis yang state-nya dapat berubah melalui fungsi setState).

2. Implementasi Layout dan Widget (Farm House Lembang)

Pada aplikasi ini diimplementasikan pembuatan tampilan halaman detail tempat wisata menggunakan komponen layout dan pengelolaan aset berikut:

Struktur Halaman: Menggunakan Scaffold sebagai kerangka dasar Material Design, SafeArea agar tampilan aman dari area status bar perangkat, serta SingleChildScrollView agar halaman dapat digulir secara vertikal dan mencegah error overflow.

Tata Letak (Layouting): Menggunakan Column untuk menyusun elemen secara vertikal (gambar utama, judul, baris informasi, deskripsi, dan galeri), Row dengan MainAxisAlignment.spaceEvenly untuk mensejajarkan informasi hari buka, jam operasional, dan harga tiket secara horizontal, serta Container dan SizedBox untuk mengatur margin, padding, dan jarak antar elemen.

Pengelolaan Aset dan Galeri: Menampilkan gambar utama dari penyimpanan lokal menggunakan Image.asset setelah mendaftarkan direktori images/ di dalam pubspec.yaml, serta membuat galeri foto horizontal menggunakan ListView(scrollDirection: Axis.horizontal) yang dibungkus widget ClipRRect untuk menghasilkan sudut melengkung (rounded corners).

Pemisahan Kode: Memisahkan kelas tampilan DetailScreen dari main.dart ke dalam file tersendiri (detail_screen.dart) agar struktur proyek lebih rapi dan terorganisir.

Struktur Proyek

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


Cara Menjalankan Proyek

Pastikan Flutter SDK sudah terinstal dan terdaftar pada Environment Variables (PATH).

Clone repositori ini:

git clone https://github.com/GhifarDEvSec/flutter.git


Masuk ke direktori proyek dan unduh dependensi:

flutter pub get


Jalankan aplikasi pada emulator atau perangkat fisik:

flutter run
