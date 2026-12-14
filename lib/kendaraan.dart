import 'antarmuka.dart';
import 'aturan_parkir.dart';

/// Kartu langganan parkir yang memberikan potongan tarif bagi pemiliknya.
class KartuLangganan {
  /// Nomor identitas kartu langganan.
  final String nomorKartu;

  /// Batas tanggal dan waktu berlakunya kartu langganan.
  final DateTime berlakuHingga;

  /// Persentase potongan tarif (misalnya `0.25` untuk 25%).
  final double persenPotongan;

  /// Membuat kartu langganan mahasiswa dengan potongan standar mahasiswa.
  KartuLangganan.mahasiswa({
    required this.nomorKartu,
    required this.berlakuHingga,
  }) : persenPotongan = AturanParkir.potonganMahasiswa;

  /// Membuat kartu langganan dosen dengan potongan standar dosen.
  KartuLangganan.dosen({
    required this.nomorKartu,
    required this.berlakuHingga,
  }) : persenPotongan = AturanParkir.potonganDosen;

  /// Memeriksa apakah kartu masih berlaku pada waktu [pada].
  bool masihBerlaku(DateTime pada) {
    return !pada.isAfter(berlakuHingga);
  }

  /// Menghitung tarif akhir setelah potongan jika kartu masih berlaku pada [pada].
  int terapkanPotongan(int tarif, DateTime pada) {
    if (!masihBerlaku(pada)) {
      return tarif;
    }
    final potongan = (tarif * persenPotongan).round();
    return tarif - potongan;
  }
}

/// Membersihkan spasi, mengubah ke huruf kapital, dan memvalidasi format
/// [mentah] sebagai nomor polisi kendaraan yang sah.
String normalisasiNomorPolisi(String mentah) {
  final bersih = mentah.replaceAll(RegExp(r'\s+'), '').toUpperCase();
  final pola = RegExp(r'^[A-Z]{1,2}[0-9]{1,4}[A-Z]{0,3}$');
  if (!pola.hasMatch(bersih)) {
    throw ArgumentError('Format nomor polisi tidak valid: $mentah');
  }
  return bersih;
}

/// Mengembalikan kunci pencarian terstandar dari [nomorPolisi].
String kunciNomorPolisi(String nomorPolisi) {
  return normalisasiNomorPolisi(nomorPolisi);
}

/// Kerangka dasar seluruh jenis kendaraan yang masuk ke area parkir kampus.
abstract class Kendaraan with PencatatRiwayat implements BerKunci {
  late String _nomorPolisi;

  /// Kartu langganan opsional yang dimiliki pengendara.
  final KartuLangganan? kartu;

  /// Membuat objek kendaraan dengan [nomorPolisi] tervalidasi dan [kartu] opsional.
  Kendaraan(String nomorPolisi, {this.kartu}) {
    this.nomorPolisi = nomorPolisi;
  }

  /// Nomor polisi kendaraan yang sudah dinormalisasi.
  String get nomorPolisi => _nomorPolisi;

  /// Mengubah nomor polisi setelah divalidasi melalui [normalisasiNomorPolisi].
  set nomorPolisi(String nilai) {
    _nomorPolisi = normalisasiNomorPolisi(nilai);
  }

  @override
  String get kunci => _nomorPolisi;

  /// Kategori jenis kendaraan.
  JenisKendaraan get jenis;

  /// Batas tarif maksimum per siklus 24 jam dalam rupiah.
  int get tarifMaksimumHarian;

  /// Menghitung tarif kotor sebelum pembatasan harian untuk durasi [jamTagih].
  int hitungTarif(int jamTagih);

  /// Menghitung tarif kendaraan untuk [jamTagih] dengan menerapkan batas
  /// tarif maksimum per 24 jam (aturan karangan K2).
  int tarifDenganBatas(int jamTagih) {
    final jumlahHari =
        (jamTagih + AturanParkir.jamPerHari - 1) ~/ AturanParkir.jamPerHari;
    final batas = tarifMaksimumHarian * jumlahHari;
    final tarif = hitungTarif(jamTagih);
    return tarif > batas ? batas : tarif;
  }

  /// Mengembalikan ringkasan identitas singkat kendaraan.
  String deskripsi() => '${jenis.name.toUpperCase()} - $_nomorPolisi';
}

/// Kendaraan bermotor roda dua dengan tarif tetap per jam.
class Motor extends Kendaraan {
  /// Membuat objek kendaraan motor dengan [nomorPolisi] dan [kartu] opsional.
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

/// Kendaraan roda empat konvensional dengan tarif progresif setelah jam pertama.
class Mobil extends Kendaraan {
  /// Membuat objek kendaraan mobil dengan [nomorPolisi] dan [kartu] opsional.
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

/// Kendaraan bertenaga listrik yang memiliki kapabilitas pengisian daya.
class KendaraanListrik extends Kendaraan implements BisaMengisiDaya {
  @override
  final bool menginginkanIsiDaya;

  /// Membuat objek kendaraan listrik dengan opsi [menginginkanIsiDaya].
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

/// Menghitung total estimasi tarif seluruh kendaraan dalam [daftarKendaraan]
/// untuk durasi [jamTagih] jam secara polimorfis.
int estimasiTotalTarif(List<Kendaraan> daftarKendaraan, int jamTagih) {
  var total = 0;
  for (final kendaraan in daftarKendaraan) {
    total += kendaraan.tarifDenganBatas(jamTagih);
  }
  return total;
}
