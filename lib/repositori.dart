import 'antarmuka.dart';

/// Tempat menyimpan benda-benda yang punya kunci unik (kelas generic).
///
/// `T extends BerKunci` artinya isinya boleh jenis apa saja (slot, kendaraan,
/// ...) asalkan punya `kunci`. Data disimpan di Map supaya mencari lewat
/// kunci langsung ketemu tanpa menelusuri semua isi.

class Repositori<T extends Berkunci> {
  final Map<String, T> _data = {};

  int get jumlah => _data.length;

  /// Semua benda yang tersimpan, sesuai urutan dimasukkan.

  List<T> get semua => _data.values.toList();

  void tambah(T item) {
    if (_data.containsKey(item.kunci)) {
      throw ArgumentError('Kunci ${item.kunci} sudah terdaftar.');
    }
    _data[item.kunci] = item;
  }

  /// Mencari benda berdasarkan [kunci]; `null` jika tidak ada.

  T? cari(String kunci) {
    return _data[kunci];
  }
}