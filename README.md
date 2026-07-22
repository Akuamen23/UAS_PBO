## Tugas Ujian Akhir Semester (UAS) - Pemograman Berorientasi Objek (Dart)

## Nama
Anugrah Wildan Bahtiar

## NIM
251240001648

## Mata Kuliah
Pemrograman Berorientasi Objek (Dart)

## Semester
2

## Tema Aplikasi
Sistem Perpustakaan

---

## Deskripsi Program

Sistem Perpustakaan merupakan aplikasi berbasis Command Line Interface (CLI) yang dibuat menggunakan bahasa pemrograman Dart. Program ini digunakan untuk mengelola data koleksi perpustakaan, seperti buku dan majalah. Pengguna dapat menambahkan data, melihat seluruh data, mencari data berdasarkan judul, menghitung total harga koleksi, serta melakukan simulasi penyimpanan data.

---

## Fitur Program

Program memiliki beberapa fitur sebagai berikut:

- Menambahkan data buku atau majalah.
- Menampilkan seluruh data koleksi perpustakaan.
- Mencari data berdasarkan judul.
- Menghitung total harga seluruh koleksi.
- Menyimpan data menggunakan Async/Await.
- Keluar dari program.

---

## Konsep OOP yang Digunakan

1. Class dan Object
Class merupakan cetak biru (blueprint) untuk membuat objek. Pada program ini terdapat class `Item`, `Buku`, `Majalah`, dan `PerpustakaanManager`. Object dibuat ketika data buku atau majalah ditambahkan ke dalam sistem.

2. Encapsulation
Encapsulation digunakan untuk menyembunyikan data menggunakan field private, seperti `_judul` dan `_harga`. Data diakses melalui getter dan setter sehingga dapat diberikan validasi, misalnya judul tidak boleh kosong dan harga tidak boleh bernilai negatif.

3. Inheritance
Inheritance digunakan agar class turunan dapat mewarisi atribut dan method dari class induk. Pada program ini:
- `Item` sebagai class induk.
- `Buku` sebagai class turunan.
- `Majalah` sebagai class turunan.

4. Polymorphism
Polymorphism diterapkan melalui method `tampilkanInfo()` yang dioverride oleh class `Buku` dan `Majalah`, sehingga setiap objek dapat menampilkan informasi sesuai jenisnya.

5. Collection (List)
Program menggunakan `List<Item>` untuk menyimpan seluruh data koleksi perpustakaan sehingga data dapat ditampilkan, dicari, dan dihitung total harganya.

6. Higher Order Function (HOF)
Program menggunakan:
- `where()` untuk mencari data berdasarkan judul.
- `fold()` untuk menghitung total harga seluruh koleksi.

7. Custom Exception
Program menggunakan `DataTidakValidException` untuk menangani kesalahan ketika data yang dimasukkan tidak valid, seperti harga negatif atau judul kosong.

8. Async/Await
Program menggunakan `async` dan `await` pada proses `simpanData()` untuk mensimulasikan proses penyimpanan data dengan jeda beberapa detik.

---

## Struktur Folder

```text
project_perpustakaan/
│
├── bin/
│   └── main.dart
│
├── lib/
│   ├── models/
│   │   ├── item.dart
│   │   └── buku.dart
│   │   
│   │
│   ├── controllers/
│   │   └── perpustakaan_manager.dart
│   │
│   └── exceptions/
│       └── data_tidak_valid_exception.dart
│
└── README.md
```

---

## Cara Menjalankan Program

1. Pastikan Dart SDK sudah terinstal pada komputer.
2. Buka folder project menggunakan Visual Studio Code.
3. Buka Terminal.
4. Jalankan perintah berikut:

```bash
dart run bin/main.dart
```

5. Program akan menampilkan menu utama.

---

## Menu Program

```text
===== SISTEM PERPUSTAKAAN =====

1. Tambah Data
2. Lihat Semua Data
3. Cari Data
4. Hitung Total
5. Simpan Data
6. Keluar
```

---

## Tujuan Program

Program ini dibuat sebagai proyek individu Ujian Akhir Semester (UAS) Mata Kuliah Pemrograman Berorientasi Objek menggunakan bahasa pemrograman Dart. Aplikasi ini menerapkan konsep-konsep Object-Oriented Programming (OOP) seperti Class, Object, Encapsulation, Inheritance, Polymorphism, Collection, Higher Order Function, Exception Handling, dan Async/Await dalam bentuk aplikasi manajemen perpustakaan berbasis terminal.