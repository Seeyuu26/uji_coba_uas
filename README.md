# Proyek UTS Mobile Programming - KumanYuk

Proyek ini adalah implementasi desain GUI aplikasi pemesanan makanan khas Kalimantan bernama "KumanYuk" sebagai bagian dari Ujian Tengah Semester (UTS) Mata Kuliah Mobile Programming.

## Tema dan Tujuan Aplikasi
* [cite_start]**Tema:** Aplikasi Pemesanan Makanan (Kuliner Khas Kalimantan)[cite: 90].
* [cite_start]**Tujuan:** Menerapkan konsep layout, widget, dan navigasi Flutter untuk membangun antarmuka pengguna yang bersih dan fungsional berdasarkan desain Figma yang telah dibuat[cite: 9, 29].

## Daftar Halaman dan Fungsi
[cite_start]Aplikasi ini terdiri dari beberapa halaman utama sesuai ketentuan[cite: 17]:

1.  **Halaman Splash (`/`)**:
    * Fungsi: Tampilan awal saat aplikasi dibuka.
    * [cite_start]Menampilkan logo, tagline [cite: 111][cite_start], dan tombol "Get Started" untuk navigasi ke halaman utama[cite: 113].

2.  **Halaman Utama (Beranda) (`/main` - Tab Beranda)**:
    * Fungsi: Menampilkan informasi utama aplikasi.
    * [cite_start]Terdiri dari: Kustom App Bar (Selamat Datang) [cite: 132][cite_start], Search Bar [cite: 134][cite_start], Banner Promo [cite: 135][cite_start], Daftar Kategori (horizontal) [cite: 139][cite_start], dan Daftar Rekomendasi (horizontal)[cite: 142].
    * [cite_start]Mengimplementasikan `BottomNavigationBar` untuk navigasi antar-fitur utama (Beranda, Riwayat, Suka, Akun)[cite: 23, 152, 153, 154, 155].

3.  **Halaman Sub Kategori (`/category`)**:
    * [cite_start]Fungsi: Menampilkan daftar menu dari kategori yang dipilih (contoh: "Menu Utama")[cite: 183].
    * [cite_start]Menggunakan `GridView` untuk menampilkan produk dalam 2 kolom.
    * [cite_start]Memiliki navigasi `AppBar` (tombol kembali) untuk kembali ke Halaman Utama.

4.  **Halaman Riwayat, Suka, Akun (`/main` - Tab 2, 3, 4)**:
    * Fungsi: Halaman *placeholder* untuk menunjukkan fungsionalitas `BottomNavigationBar`.

## Langkah-langkah Menjalankan Aplikasi
1.  Pastikan Anda telah menginstal Flutter SDK.
2.  Clone repositori ini.
3.  Buka terminal di root folder proyek.
4.  Jalankan `flutter pub get` untuk menginstal dependencies.
5.  Pastikan `assets/images/` sudah terisi gambar dan terdaftar di `pubspec.yaml`.
6.  Jalankan aplikasi dengan `flutter run`.