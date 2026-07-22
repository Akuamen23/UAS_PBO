import '../models/item.dart';

class PerpustakaanManager {
  final List<Item> _koleksi = [];

  void tambah(Item item) {
    _koleksi.add(item);
  }

  void tampilkanSemua() {
    for (var item in _koleksi) {
      item.tampilkanInfo();
    }
  }

  void cari(String keyword) {
    var hasil = _koleksi.where((item) => item.judul.contains(keyword));

    for (var item in hasil) {
      item.tampilkanInfo();
    }
  }

  double hitungTotal() {
    return _koleksi.fold(0, (total, item) => total + item.harga);
  }

  Future<void> simpanData() async {
    print("Menyimpan data perpustakaan...");

    await Future.delayed(Duration(seconds: 2));

    print("Data berhasil disimpan");
  }
}
