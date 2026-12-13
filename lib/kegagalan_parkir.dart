abstract class KegagalanParkir implements Exception {
  const KegagalanParkir(this.pesan);

  final String pesan;

  String get kode;

  @override
  String toString() => '$kode: $pesan';
}

class KendaraanSudahParkir extends KegagalanParkir {
  KendaraanSudahParkir({required this.nomorPolisi, required this.kodeSlot})
      : super('Kendaraan $nomorPolisi sudah parkir di slot $kodeSlot.');

  final String nomorPolisi;

  final String kodeSlot;

  @override
  String get kode => 'KENDARAAN_SUDAH_PARKIR';
}

class KendaraanTidakDitemukan extends KegagalanParkir {
  KendaraanTidakDitemukan({required this.nomorPolisi})
      : super('Kendaraan $nomorPolisi tidak ditemukan.');

  final String nomorPolisi;

  @override
  String get kode => 'KENDARAAN_TIDAK_DITEMUKAN';
}

class SlotTidakSesuai extends KegagalanParkir {
  SlotTidakSesuai({required this.kodeSlot, required this.alasan})
      : super('Slot $kodeSlot tidak bisa dipakai: $alasan.');

  final String kodeSlot;

  final String alasan;

  @override
  String get kode => 'SLOT_TIDAK_SESUAI';
}

class SlotPenuh extends KegagalanParkir {
  SlotPenuh({required this.nomorPolisi})
      : super('Tidak ada slot kosong yang cocok untuk $nomorPolisi.');

  final String nomorPolisi;

  @override
  String get kode => 'SLOT_PENUH';
}


class SensorGagal extends KegagalanParkir {
  SensorGagal({required this.kodeSlot, required this.penyebab})
      : super('Sensor slot $kodeSlot gagal: $penyebab.');

  final String kodeSlot;

  final String penyebab;

  @override
  String get kode => 'SENSOR_GAGAL';
}
