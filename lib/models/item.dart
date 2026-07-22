abstract class Item {
  String _judul;
  double _harga;

  Item(this._judul, this._harga);

  String get judul => _judul;

  double get harga => _harga;

  set judul(String value) {
    if (value.isEmpty) {
      throw Exception("Judul tidak boleh kosong");
    }
    _judul = value;
  }

  set harga(double value) {
    if (value < 0) {
      throw Exception("Harga tidak boleh negatif");
    }
    _harga = value;
  }

  void tampilkanInfo();
}
