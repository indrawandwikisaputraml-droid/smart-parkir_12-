/// Kontrak untuk benda yang punya kunci unik (mis. nomor polisi atau kode slot).
///
/// Dipakai sebagai batas tipe pada `Repositori<T extends BerKunci>`.
abstract class BerKunci {
  /// Kunci unik benda ini.
  String get kunci;
}

/// Kontrak (interface) kecil: kemampuan mengisi daya.
///
/// Hanya dipakai oleh kendaraan listrik, bukan oleh semua kendaraan.
abstract class BisaMengisiDaya {
  /// `true` jika pengemudi ingin mengisi daya selama parkir.
  bool get menginginkanIsiDaya;
}

/// Apakah [kendaraan] ingin mengisi daya?
///
/// Kendaraan yang tidak punya kemampuan isi daya (motor, mobil biasa)
/// otomatis dijawab `false`. Parameternya bertipe `Object` supaya Dart
/// mengizinkan pemeriksaan `is` langsung diikuti pemakaian anggotanya.
bool butuhIsiDaya(Object kendaraan) {
  if (kendaraan is BisaMengisiDaya) {
    return kendaraan.menginginkanIsiDaya;
  }
  return false;
}

/// Kontrak (interface) kecil: slot yang menyediakan charger.
///
/// Hanya dipakai oleh slot ber-charger, bukan oleh semua slot.
abstract class MenyediakanCharger {
  /// Daya charger dalam kilowatt.
  int get dayaKw;
}

/// Mixin: kemampuan mencatat riwayat kejadian.
///
/// Dipakai oleh `Kendaraan` dan `SlotParkir`. Dua kelas itu tidak satu
/// keluarga (tidak saling mewarisi), jadi kemampuan ini dibagi lewat mixin.
mixin PencatatRiwayat {
  final List<String> _riwayat = [];

  /// Daftar kejadian yang sudah dicatat (salinan, tidak bisa diubah dari luar).
  List<String> get riwayat => List<String>.unmodifiable(_riwayat);

  /// Menambahkan satu [kejadian] ke riwayat.
  void catat(String kejadian) {
    if (kejadian.trim().isEmpty) {
      throw ArgumentError('Kejadian tidak boleh kosong.');
    }
    _riwayat.add(kejadian);
  }
}
