abstract class Berkunci {
  String get kunci;
}

abstract class BisaMengisiDaya {
  bool get menginginkanIsiDaya;
}

bool butuhIsiDaya(Object kendaraan) {
  if (kendaraan is BisaMengisiDaya) {
    return kendaraan.menginginkanIsiDaya;
  }
  return false;
}

abstract class MenyediakanCharger {
  int get dayakw;
}

mixin PencatatRiwayat {
  final List<String> _riwayat = [];
  List<String> get riwayat => List<String>.unmodifiable(_riwayat);

  void catat(String kejadian) {
    if (kejadian.trim().isEmpty) {
      throw ArgumentError('kejadian tidak boleh kosong.');
    }
    riwayat.add(kejadian);
  }
}
