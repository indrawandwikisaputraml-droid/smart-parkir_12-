import 'antarmuka.dart';

/// Wadah generic untuk objek yang punya kunci unik.
///
/// [T] harus mengimplementasikan [BerKunci].
class Repositori<T extends BerKunci> {
  final Map<String, T> _data = {};

  /// Jumlah item yang tersimpan.
  int get jumlah => _data.length;

  /// Seluruh item, sesuai urutan penambahan.
  List<T> get semua => _data.values.toList();

  /// Menambahkan [item]; melempar [ArgumentError] jika kuncinya sudah ada.
  void tambah(T item) {
    if (_data.containsKey(item.kunci)) {
      throw ArgumentError('Kunci ${item.kunci} sudah terdaftar.');
    }
    _data[item.kunci] = item;
  }

  /// Mencari item berdasarkan [kunci]; mengembalikan null jika tidak ada.
  T? cari(String kunci) => _data[kunci];
}
