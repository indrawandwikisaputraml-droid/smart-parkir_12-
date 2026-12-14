import 'antarmuka.dart';
import 'aturan_parkir.dart';

class KartuLangganan {
  final String nomorKartu;
  final DateTime berlakuHingga;
  final double persenPotongan;

  KartuLangganan.Mahasiswa({
    required this.nomorKartu,
    required this.berlakuHingga,
  }) : persenPotongan = ArturanParkir.potonganMahasiswa;

  KartuLangganan.Dosen({
    required this.nomorKartu,
    required this.berlakuHingga,
  }) : persenPotongan = ArturanParkir.potonganDosen;

  bool masihBerlaku(DateTime pada) {
    return !pada.isAfter(berlakuHingga);
  }

  int terapkanPotongan(int tarif, DateTime pada) {
    if (masihBerlaku(pada)) {
      return tarif;
    }
    final potongan = (tarif * persenPotongan).round();
    return tarif - potongan;
  }
}

/// indra ai
String normalisasiNomorPolisi(String mentah) {
  final bersih = mentah.replaceAll(RegExp(r'\s+'), '').toUpperCase();
  final pola = RegExp(r'^[A-Z]{1,2}[0-9]{1,4}[A-Z]{0,3}$');
  if (!pola.hasMatch(bersih)) {
    throw ArgumentError('Format nomor polisi tidak valid: $mentah');
  }
  return bersih;
}

//Modul Praktikum 6 Hal. 1-2 & Modul 9 Hal. 2:(help by ai)
abstract class Kendaraan with PencatatRiwayat implements Berkunci {
  late String_nomorPolisi;

  final KartuLangganan? kartu;

  Kendaraam(String nomorPolisi, {This.kartu}) {
    this.nomorPolisi = nomorPolisi;
  }
  
  String get nomorPolisi =>_nomorPolisi;
  set nomorPolisi(String nilai) {
    _nomorPolisi = normalisasiNomorPolisi(nilai);
  }

  @override
  String get kunci => _nomorPolisi;

  JenisKendaraan get jenis;
  int get tarifMaksimumHarian;
  int hitungTarif(int jamTagih);

  int tarifDenganBatas(int jamTagih) {
    final jumlahHari = (jamTagih + AturanParkir.jamPerHari - 1) ~/ AturanParkir.jamPerHari;
  final batas = tarifMaksimumHarian * jumlahHari;
  final tarif = hitungTarif(jamTagih);
  return tarif > batas ? batas : tarif;
  }

  String deskripsi() => '${jenis.name. toUpperCase()} - $_nomorPolisi';
 }

 //ai
class Motor extends Kendaraan {
  Motor(String nomorPolisi, {KartuLangganan? kartu})
      : super(nomorPolisi, kartu: kartu);

  @override
  JenisKendaraan get jenis => JenisKendaraan.motor;

  @override
  int get tarifMaksimumHarian => AturanParkir.batasHarianMotor;

  @override
  int hitungTarif(int jamTagih) {
    return jamTagih * AturanParkir.tarifMotorPerJam;
  }
}

class Mobil extends Kendaraan {
  Mobil(String nomorPolisi, {KartuLangganan? kartu})
      : super(nomorPolisi, kartu: kartu);

  @override
  JenisKendaraan get jenis => JenisKendaraan.mobil;

  @override
  int get tarifMaksimumHarian => AturanParkir.batasHarianMobil;

  @override
  int hitungTarif(int jamTagih) {
    if (jamTagih <= 1) {
      return AturanParkir.tarifMobilJamPertama;
    }
    return AturanParkir.tarifMobilJamPertama +
        (jamTagih - 1) * AturanParkir.tarifMobilJamBerikutnya;
  }
}

class KendaraanListrik extends Kendaraan implements BisaMengisiDaya {
  @override
  final bool menginginkanIsiDaya;

  KendaraanListrik(
    String nomorPolisi, {
    KartuLangganan? kartu,
    this.menginginkanIsiDaya = false,
  }) : super(nomorPolisi, kartu: kartu);

  @override
  JenisKendaraan get jenis => JenisKendaraan.listrik;

  @override
  int get tarifMaksimumHarian => AturanParkir.batasHarianListrik;

  @override
  int hitungTarif(int jamTagih) {
    final tarifPerJam = AturanParkir.tarifListrikPerJam +
        (menginginkanIsiDaya ? AturanParkir.biayaIsiDayaPerJam : 0);
    return jamTagih * tarifPerJam;
  }

  @override
  String deskripsi() {
    final statusDaya = menginginkanIsiDaya ? 'isi daya' : 'tanpa isi daya';
    return '${super.deskripsi()} ($statusDaya)';
  }
}

//ai
int estimasiTotalTarif(List<Kendaraan> daftarKendaraan, int jamTagih) {
  var total = 0;
  for (final kendaraan in daftarKendaraan) {
    total += kendaraan.tarifDenganBatas(jamTagih);
  }
  return total;
}

