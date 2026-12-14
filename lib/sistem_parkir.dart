import 'dart:async';
import 'package:parkir_pintar/antarmuka.dart';

import 'kegagalan_parkir.dart';
import 'kendaraan.dart';
import 'laporan_parkir.dart';
import 'repositori.dart';
import 'sensor_slot.dart';
import 'slot_parkir.dart';
import 'transaksi_parkir.dart';

class SistemParkir {
  SistemParkir({
    required SensorSlot sensor,
    this.batasWaktuSensor = const Duration(seconds: 1),
  }) : _sensor = sensor;

  final SensorSlot _sensor;
  final Duration batasWaktuSensor;
  final Repositori<SlotParkir> _slot = Repositori<SlotParkir>();
  final Map<String, TransaksiParkir> _aktif = {};
  final List<TransaksiParkir> _selesai = [];

  List<SlotParkir> get daftarSlot => _slot.semua;
  List<TransaksiParkir> get transaksiSelesai =>
      List<TransaksiParkir>.from(_selesai);

  void tambahSlot(SlotParkir slot) {
    _slot.tambah(slot);
  }

  TransaksiParkir masuk(
    Kendaraan kendaraan, {
    String? kodeSlot,
    DateTime? pada,
  }) {
    final waktu = pada ?? DateTime.now();

    final sedangParkir = _aktif[kendaraan.kunci];
    if (sedangParkir != null) {
      throw KendaraanSudahParkir(
        nomorPolisi: kendaraan.nomorPolisi,
        kodeSlot: sedangParkir.slot.kode,
      );
    }

    final SlotParkir slot;
    if (kodeSlot == null) {
      slot = _pilihSlotOtomatis(kendaraan);
    } else {
      slot = _ambilSlot(kodeSlot);
    }

    slot.tempati(kendaraan);
    final transaksi = TransaksiParkir(
      kendaraan: kendaraan,
      slot: slot,
      waktuMasuk: waktu,
    );
    _aktif[kendaraan.kunci] = transaksi;
    kendaraan.catat('Masuk ke slot ${slot.kode}');
    return transaksi;
  }

  TransaksiParkir keluar(String nomorPolisi, {DateTime? pada}) {
    final waktu = pada ?? DateTime.now();

    final kunci = kunciNomorPolisi(nomorPolisi);
    final transaksi = _aktif[kunci];

    if (transaksi == null) {
      throw KendaraanTidakDitemukan(nomorPolisi: nomorPolisi);
    }

    if (waktu.isBefore(transaksi.waktuMasuk)) {
      throw ArgumentError(
        'Waktu keluar tidak boleh sebelum waktu masuk.',
      );
    }

    final kendaraan = transaksi.kendaraan;
    final durasi = waktu.difference(transaksi.waktuMasuk);
    final jam = TransaksiParkir.jamTagih(durasi);

    var tarif = kendaraan.tarifDenganBatas(jam);

    final kartu = kendaraan.kartu;
    if (kartu != null) {
      tarif = kartu.terapkanPotongan(tarif, waktu);
    }

    transaksi.selesaikan(
      waktuKeluar: waktu,
      tarif: tarif,
    );

    transaksi.slot.kosongkan();
    _aktif.remove(kunci);
    _selesai.add(transaksi);

    kendaraan.catat(
      'Keluar dari slot ${transaksi.slot.kode}, tarif $tarif',
    );

    return transaksi;
  }

  TransaksiParkir? cariKendaraan(String nomorPolisi) {
    return _aktif[kunciNomorPolisi(nomorPolisi)];
  }

  LaporanParkir buatLaporan() {
    return LaporanParkir(
      _slot.semua,
      List<TransaksiParkir>.from(_selesai),
    );
  }

  Future<List<HasilBacaSensor>> bacaSemuaSensor() {
    final urut = _slot.semua;
    urut.sort();

    final semuaPembacaan = <Future<HasilBacaSensor>>[];

    for (final slot in urut) {
      semuaPembacaan.add(_bacaSatuSensor(slot));
    }

    return Future.wait(semuaPembacaan);
  }

  Stream<HasilBacaSensor> pantauKeterisi({
    int putaran = 1,
    Duration jeda = const Duration(milliseconds: 100),
  }) async* {
    final urut = _slot.semua;
    urut.sort();

    for (var i = 0; i < putaran; i++) {
      for (final slot in urut) {
        yield await _bacaSatuSensor(slot);
      }

      if (i < putaran - 1) {
        await Future<void>.delayed(jeda);
      }
    }
  }

  Future<HasilBacaSensor> _bacaSatuSensor(
    SlotParkir slot,
  ) async {
    try {
      final terisi = await _sensor.bacaTerisi(slot).timeout(batasWaktuSensor);

      return HasilBacaSensor(
        kodeSlot: slot.kode,
        terisi: terisi,
      );
    } on TimeoutException {
      final ms = batasWaktuSensor.inMilliseconds;

      return HasilBacaSensor(
        kodeSlot: slot.kode,
        kegagalan: SensorGagal(
          kodeSlot: slot.kode,
          penyebab: 'tidak menjawab dalam $ms ms',
        ),
      );
    } on KegagalanParkir catch (kegagalan) {
      return HasilBacaSensor(
        kodeSlot: slot.kode,
        kegagalan: kegagalan,
      );
    }
  }

  SlotParkir _ambilSlot(String kodeSlot) {
    final slot = _slot.cari(kodeSlot);

    if (slot == null) {
      throw SlotTidakSesuai(
        kodeSlot: kodeSlot,
        alasan: 'kode tidak terdaftar',
      );
    }

    return slot;
  }

  SlotParkir _pilihSlotOtomatis(Kendaraan kendaraan) {
    final urut = _slot.semua;
    urut.sort();

    for (final slot in urut) {
      if (slot.terisi) {
        continue;
      }

      if (!slot.bisaMenampung(kendaraan)) {
        continue;
      }

      final slotCharger = slot is MenyediakanCharger;

      if (slotCharger && !butuhIsiDaya(kendaraan)) {
        continue;
      }

      return slot;
    }

    throw SlotPenuh(
      nomorPolisi: kendaraan.nomorPolisi,
    );
  }
}
