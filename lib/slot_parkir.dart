import 'antarmuka.dart';
import 'aturan_parkir.dart';
import 'kegagalan_parkir.dart';
import 'kendaraan.dart';

abstract class SlotParkir
    with PencatatRiwayat
    implements BerKunci, Comparable<SlotParkir> {
  SlotParkir(this.kode);

  final String kode;
  Kendaraan? _kendaraan;
  String get namaJenis;
  List<JenisKendaraan> get jenisDiterima;
  bool get terisi => _kendaraan != null;
  Kendaraan? get kendaraan => _kendaraan;

  @override
  String get kunci => kode;
  String? alasanTidakCocok(Kendaraan calon) {
    if (!jenisDiterima.contains(calon.jenis)) {
      return 'slot $namaJenis tidak menerima ${calon.jenis.name}';
    }
    final slotIniCharger = this is MenyediakanCharger;
    if (butuhIsiDaya(calon) && !slotIniCharger) {
      return 'kendaraan yang ingin mengisi daya wajib di slot ber-charger';
    }
    return null;
  }

  bool bisaMenampung(Kendaraan calon) {
    return alasanTidakCocok(calon) == null;
  }

  void tempati(Kendaraan calon) {
    final penghuni = _kendaraan;
    if (penghuni != null) {
      throw SlotTidakSesuai(
        kodeSlot: kode,
        alasan: 'sedang ditempati ${penghuni.nomorPolisi}',
      );
    }
    final alasan = alasanTidakCocok(calon);
    if (alasan != null) {
      throw SlotTidakSesuai(kodeSlot: kode, alasan: alasan);
    }
    _kendaraan = calon;
    catat('Ditempati ${calon.nomorPolisi}');
  }

  Kendaraan kosongkan() {
    final penghuni = _kendaraan;
    if (penghuni == null) {
      throw StateError('Slot $kode sudah kosong.');
    }
    _kendaraan = null;
    catat('Dikosongkan dari ${penghuni.nomorPolisi}');
    return penghuni;
  }

  @override
  int compareTo(SlotParkir other) {
    return kode.compareTo(other.kode);
  }
}

class SlotMotor extends SlotParkir {
  /// Membuat slot motor dengan [kode].
  SlotMotor(String kode) : super(kode);

  @override
  String get namaJenis => 'motor';

  @override
  List<JenisKendaraan> get jenisDiterima => [JenisKendaraan.motor];
}

class SlotMobil extends SlotParkir {
  /// Membuat slot mobil dengan [kode].
  SlotMobil(String kode) : super(kode);

  @override
  String get namaJenis => 'mobil';

  @override
  List<JenisKendaraan> get jenisDiterima =>
      [JenisKendaraan.mobil, JenisKendaraan.listrik];
}

class SlotBerCharger extends SlotParkir implements MenyediakanCharger {
  SlotBerCharger(String kode, {this.dayaKw = 7}) : super(kode);

  @override
  final int dayaKw;

  @override
  String get namaJenis => 'ber-charger';

  @override
  List<JenisKendaraan> get jenisDiterima => [JenisKendaraan.listrik];
}
