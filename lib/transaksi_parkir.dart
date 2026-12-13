import 'aturan_parkir.dart';
import 'kendaraan.dart';
import 'slot_parkir.dart';

class TransaksiParkir implements Comparable<TransaksiParkir> {
  TransaksiParkir({
    required this.kendaraan,
    required this.slot,
    required this.waktuMasuk,
  });

  final Kendaraan kendaraan;
  final SlotParkir slot;
  final DateTime waktuMasuk;

  DateTime? _waktuKeluar;
  int? _tarifBayar;
  DateTime? get waktuKeluar => _waktuKeluar;
  int? get tarifBayar => _tarifBayar;

  bool get selesai => _waktuKeluar != null;

  static int jamTagih(Duration durasi) {
    final detik = durasi.inSeconds;
    var jam = detik ~/ 3600;
    if (detik % 3600 != 0) {
      jam = jam + 1;
    }
    if (jam < AturanParkir.jamMinimum) {
      jam = AturanParkir.jamMinimum;
    }
    return jam;
  }

  void selesaikan({required DateTime waktuKeluar, required int tarif}) {
    if (selesai) {
      throw StateError('Transaksi ${kendaraan.nomorPolisi} sudah selesai.');
    }
    if (waktuKeluar.isBefore(waktuMasuk)) {
      throw ArgumentError('Waktu keluar tidak boleh sebelum waktu masuk.');
    }
    if (tarif < 0) {
      throw ArgumentError('Tarif tidak boleh negatif.');
    }
    _waktuKeluar = waktuKeluar;
    _tarifBayar = tarif;
  }

  @override
  int compareTo(TransaksiParkir other) {
    return waktuMasuk.compareTo(other.waktuMasuk);
  }
}
