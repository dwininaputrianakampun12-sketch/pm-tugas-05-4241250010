# Dapur Rasa Medan

Aplikasi katalog menu UMKM kuliner khas Medan yang dikembangkan menggunakan Flutter dan Material Design 3.

## 1. Identitas Mahasiswa

- **Nama:** Dwi Nina Putri Anakampun
- **NIM:** 4241250010
- **Mata Kuliah:** Pemrograman Mobile
- **Praktikum:** Pertemuan 5
- **Program Studi:** Ilmu Komputer

## 2. Deskripsi Aplikasi

Dapur Rasa Medan merupakan aplikasi sederhana yang menampilkan informasi usaha kuliner, informasi kontak, serta daftar makanan dan minuman khas Medan beserta harga dan kategorinya.

Aplikasi dilengkapi fitur favorit interaktif, notifikasi SnackBar, serta dukungan tampilan Light Mode dan Dark Mode.

## 3. Screenshot Aplikasi

### Light Mode
![Mode Terang](screenshots/mode_terang.png)

### Dark Mode
![Mode Gelap](screenshots/mode_gelap.png)

## 4. Widget Tree

### KartuMenu – StatelessWidget
![Widget Tree KartuMenu](screenshots/widget_tree_kartumenu.png)

### TombolFavorit – StatefulWidget
![Widget Tree TombolFavorit](screenshots/widget_tree_tombolfavorit.png)

## 5. Analisis Widget Tree, Element Tree, dan Render Tree

Widget Tree merupakan susunan hierarki widget yang digunakan untuk membangun tampilan aplikasi Flutter. Pada aplikasi Dapur Rasa Medan, Widget Tree menunjukkan hubungan antara DapurRasaApp, HalamanMenu, KartuMenu, dan TombolFavorit. Setiap widget memiliki fungsi tersendiri dalam menyusun tampilan dan fitur aplikasi.

Element Tree merupakan struktur yang menghubungkan widget dengan objek yang dikelola oleh Flutter selama aplikasi berjalan. Element membantu Flutter mempertahankan identitas dan mengatur pembaruan widget ketika terjadi perubahan tampilan atau data.

Render Tree berperan dalam proses pengaturan tata letak, ukuran, posisi, dan proses menggambar elemen pada layar. Ketiga struktur tersebut bekerja bersama agar tampilan aplikasi dapat ditampilkan dan diperbarui dengan baik.

Widget KartuMenu menggunakan StatelessWidget karena informasi nama, harga, dan kategori menu tidak berubah secara langsung melalui interaksi pengguna. Sementara itu, TombolFavorit menggunakan StatefulWidget karena memiliki kondisi yang dapat berubah ketika pengguna menekan ikon favorit. Perubahan tersebut ditangani menggunakan setState() sehingga ikon dapat berubah dan menampilkan SnackBar sebagai pemberitahuan.Pemisahan ini membuat pengelolaan tampilan dan interaksi pengguna menjadi lebih terstruktur.

## 6. Pengujian

Pengujian aplikasi dilakukan menggunakan perintah:

```bash
flutter analyze
flutter test
```

Hasil pengujian:
- Flutter Analyze: No issues found.
- Flutter Test: All tests passed.

## 7. Penggunaan AI

Dalam pengerjaan praktikum ini, AI digunakan sebagai alat bantu untuk memahami konsep Flutter, membantu proses penulisan dan pemeriksaan kode, serta memberikan arahan ketika menemukan kendala selama pengembangan aplikasi. Seluruh proses implementasi dan pengujian dilakukan kembali oleh saya sendiri.

