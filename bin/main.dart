import 'dart:io';

import '../lib/models/buku.dart';
import '../lib/controllers/perpustakaan_manager.dart';

void main() async {
  final manager = PerpustakaanManager();

  while (true) {
    print(" ");
    print("================================");
    print("      SISTEM PERPUSTAKAAN       ");
    print("================================");
    print("1. Tambah Data");
    print("2. Lihat Semua Data");
    print("3. Cari Data");
    print("4. Hitung Total");
    print("5. Simpan Data");
    print("6. Keluar");
    print("===============================");

    stdout.write("Pilih menu   : ");

    int pilihan = int.parse(stdin.readLineSync()!);

    switch (pilihan) {
      case 1:
        stdout.write("Judul Buku   : ");
        String judul = stdin.readLineSync()!;

        stdout.write("Harga Buku   : ");
        double harga = double.parse(stdin.readLineSync()!);

        stdout.write("Penulis      : ");
        String penulis = stdin.readLineSync()!;

        manager.tambah(Buku(judul, harga, penulis));

        print("\nData buku berhasil ditambahkan");

        break;

      case 2:
        print("================================");
        print("       DATA PERPUSTAKAAN        ");
        print("================================");

        manager.tampilkanSemua();

        break;

      case 3:
        stdout.write("Masukkan judul yang dicari : ");

        String keyword = stdin.readLineSync()!;

        manager.cari(keyword);

        break;

      case 4:
        double total = manager.hitungTotal();
        print("");
        print("Total harga koleksi : Rp$total");

        break;

      case 5:
        await manager.simpanData();

        break;

      case 6:
        print("");
        print("Program selesai...");

        exit(0);

      default:
        print(" ");
        print("Menu tidak tersedia!");
    }
  }
}
