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
