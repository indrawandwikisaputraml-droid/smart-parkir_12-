/// Kontrak objek yang memiliki kunci unik untuk disimpan di repositori.
abstract class BerKunci {
  /// Mengembalikan key objeknya
  String get kunci;
}

/// Kontrak kendaraan yang memiliki kapabilitas pengisian daya listrik.
abstract class BisaMengisiDaya {
  /// Mengembalikan `true` jika kendaraan ingin mengisi daya saat parkir.
  bool get menginginkanIsiDaya;
}

/// Kontrak slot parkir yang menyediakan fasilitas pengisian daya.
abstract class MenyediakanCharger {
  /// Mengembalikan daya maksimum pengisian dalam satuan kilowatt (kW).
  int get dayaKw;
}

/// Mixin untuk mencatat riwayat aktivitas pada kendaraan maupun slot parkir.
mixin PencatatRiwayat {
  final List<String> _riwayat = [];

  /// Mengembalikan salinan daftar riwayat yang tidak dapat diubah dari luar.
  List<String> get riwayat => List<String>.unmodifiable(_riwayat);

  /// Menambahkan catatan [kejadian] baru ke dalam riwayat.
  void catat(String kejadian) {
    if (kejadian.trim().isEmpty) {
      throw ArgumentError('Kejadian tidak boleh kosong.');
    }
    _riwayat.add(kejadian);
  }
}

/// Memeriksa kendaraan
/// dan sedang menginginkan pengisian daya.
bool butuhIsiDaya(Object kendaraan) {
  return kendaraan is BisaMengisiDaya && kendaraan.menginginkanIsiDaya;
}
