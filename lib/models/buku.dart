import 'item.dart';

class Buku extends Item {
  String penulis;

  Buku(String judul, double harga, this.penulis) : super(judul, harga);

  @override
  void tampilkanInfo() {
    print("Judul_Buku : $judul | Harga : Rp$harga | Penulis : $penulis");
  }
}
