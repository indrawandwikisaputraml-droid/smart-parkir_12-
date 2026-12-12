import 'antarmuka.dart';
import 'aturan_parkir.dart';

/// Kartu langganan parkir: memberi potongan tarif selama masih berlaku.
class KartuLangganan {
  /// Kartu mahasiswa (potongan diatur di `AturanParkir.potonganMahasiswa`).
  KartuLangganan.mahasiswa({
    required this.nomorKartu,
    required this.berlakuHingga,
  }) : persenPotongan = AturanParkir.potonganMahasiswa;

  /// Kartu dosen (potongan diatur di `AturanParkir.potonganDosen`).
  KartuLangganan.dosen({required this.nomorKartu, required this.berlakuHingga})
      : persenPotongan = AturanParkir.potonganDosen;

  /// Nomor kartu.
  final String nomorKartu;

  /// Tanggal terakhir kartu berlaku.
  final DateTime berlakuHingga;

  /// Besar potongan, mis. 0.25 berarti 25%.
  final double persenPotongan;

  /// Apakah kartu masih berlaku pada waktu [pada].
  bool masihBerlaku(DateTime pada) {
    return !pada.isAfter(berlakuHingga);
  }

  /// Mengembalikan [tarif] setelah dipotong.
  ///
  /// Jika kartu sudah kedaluwarsa, tarif tidak dipotong (aturan karangan K3).
  int terapkanPotongan(int tarif, DateTime pada) {
    if (!masihBerlaku(pada)) {
      return tarif;
    }
    return (tarif * (1 - persenPotongan)).round();
  }
}

/// Membersihkan nomor polisi untuk pencarian: tanpa spasi, huruf besar.
String kunciNomorPolisi(String teks) {
  return teks.replaceAll(' ', '').toUpperCase();
}

/// Memeriksa format nomor polisi lalu mengembalikannya dalam bentuk rapi.
///
/// Contoh: `b 1234 xyz` menjadi `B1234XYZ`. Format yang salah menghasilkan
/// [ArgumentError] (kesalahan pemakaian, bukan kegagalan bisnis).
String normalisasiNomorPolisi(String teks) {
  final rapi = kunciNomorPolisi(teks);
  final pola = RegExp(r'^[A-Z]{1,2}[0-9]{1,4}[A-Z]{0,3}$');
  if (!pola.hasMatch(rapi)) {
    throw ArgumentError('Format nomor polisi tidak valid: "$teks".');
  }
  return rapi;
}

/// Induk (superclass abstract) semua kendaraan.
///
/// Kelas ini tidak bisa dibuat objeknya langsung. Anaknya (`Motor`, `Mobil`,
/// `KendaraanListrik`) wajib mengisi: [jenis], [tarifMaksimumHarian], dan
/// [hitungTarif].
abstract class Kendaraan with PencatatRiwayat implements BerKunci {
  /// Membuat kendaraan; [nomorPolisi] diperiksa formatnya.
  Kendaraan(String nomorPolisi, {this.kartu})
      : _nomorPolisi = normalisasiNomorPolisi(nomorPolisi);

  // Field privat (diawali _): hanya bisa diubah lewat setter yang memvalidasi.
  String _nomorPolisi;

  /// Kartu langganan pemilik; `null` jika tidak berlangganan.
  final KartuLangganan? kartu;

  /// Nomor polisi (huruf besar, tanpa spasi).
  String get nomorPolisi => _nomorPolisi;

  /// Mengganti nomor polisi; nilai baru diperiksa dulu formatnya.
  set nomorPolisi(String nilai) {
    _nomorPolisi = normalisasiNomorPolisi(nilai);
    catat('Nomor polisi diganti menjadi $_nomorPolisi');
  }

  @override
  String get kunci => _nomorPolisi;

  /// Jenis kendaraan ini.
  JenisKendaraan get jenis;

  /// Batas tarif untuk setiap 24 jam (aturan karangan K2).
  int get tarifMaksimumHarian;

  /// Tarif untuk [jamTagih] jam (minimal 1), sebelum batas dan potongan.
  int hitungTarif(int jamTagih);

  /// Tarif untuk [jamTagih] jam setelah dibatasi [tarifMaksimumHarian].
  int tarifDenganBatas(int jamTagih) {
    if (jamTagih < 1) {
      throw ArgumentError('jamTagih minimal 1, bukan $jamTagih.');
    }
    // Batas berlaku per 24 jam: 25 jam dihitung sebagai 2 hari.
    final jumlahHari = (jamTagih + AturanParkir.jamPerHari - 1) ~/
        AturanParkir.jamPerHari;
    final batas = tarifMaksimumHarian * jumlahHari;
    final tarif = hitungTarif(jamTagih);
    if (tarif > batas) {
      return batas;
    }
    return tarif;
  }

  /// Deskripsi singkat untuk dicetak.
  String deskripsi() {
    return '${jenis.name} $nomorPolisi';
  }
}

/// Sepeda motor: tarif sama setiap jam.
class Motor extends Kendaraan {
  /// Membuat motor dengan [nomorPolisi] dan [kartu] (boleh kosong).
  Motor(String nomorPolisi, {KartuLangganan? kartu})
      : super(nomorPolisi, kartu: kartu);

  @override
  JenisKendaraan get jenis => JenisKendaraan.motor;

  @override
  int get tarifMaksimumHarian => AturanParkir.batasHarianMotor;

  @override
  int hitungTarif(int jamTagih) {
    return AturanParkir.tarifMotorPerJam * jamTagih;
  }
}

/// Mobil bermesin: jam pertama lebih mahal, jam berikutnya lebih murah.
class Mobil extends Kendaraan {
  /// Membuat mobil dengan [nomorPolisi] dan [kartu] (boleh kosong).
  Mobil(String nomorPolisi, {KartuLangganan? kartu})
      : super(nomorPolisi, kartu: kartu);

  @override
  JenisKendaraan get jenis => JenisKendaraan.mobil;

  @override
  int get tarifMaksimumHarian => AturanParkir.batasHarianMobil;

  @override
  int hitungTarif(int jamTagih) {
    final jamBerikutnya = jamTagih - 1;
    return AturanParkir.tarifMobilJamPertama +
        AturanParkir.tarifMobilJamBerikutnya * jamBerikutnya;
  }
}

/// Kendaraan listrik: tarif dasar, ditambah biaya jika mengisi daya.
class KendaraanListrik extends Kendaraan implements BisaMengisiDaya {
  /// Membuat kendaraan listrik.
  ///
  /// Isi [menginginkanIsiDaya] dengan `true` jika ingin mengisi daya; kendaraan
  /// itu lalu wajib memakai slot ber-charger.
  KendaraanListrik(
    String nomorPolisi, {
    KartuLangganan? kartu,
    this.menginginkanIsiDaya = false,
  }) : super(nomorPolisi, kartu: kartu);

  @override
  final bool menginginkanIsiDaya;

  @override
  JenisKendaraan get jenis => JenisKendaraan.listrik;

  @override
  int get tarifMaksimumHarian => AturanParkir.batasHarianListrik;

  @override
  int hitungTarif(int jamTagih) {
    var tarifPerJam = AturanParkir.tarifListrikPerJam;
    if (menginginkanIsiDaya) {
      tarifPerJam = tarifPerJam + AturanParkir.biayaIsiDayaPerJam;
    }
    return tarifPerJam * jamTagih;
  }

  @override
  String deskripsi() {
    final keteranganIsiDaya = menginginkanIsiDaya ? 'ya' : 'tidak';
    return '${super.deskripsi()} (isi daya: $keteranganIsiDaya)';
  }
}

/// Menjumlahkan tarif semua kendaraan di [daftar] untuk [jamTagih] jam.
///
/// Fungsi ini hanya tahu tipe `Kendaraan`. Cara hitung tiap jenis ditentukan
/// oleh masing-masing anak kelas (polimorfisme), jadi tidak perlu
/// `if (k is Motor) ... else if (k is Mobil) ...`.
int estimasiTotalTarif(List<Kendaraan> daftar, int jamTagih) {
  var total = 0;
  for (final kendaraan in daftar) {
    total = total + kendaraan.tarifDenganBatas(jamTagih);
  }
  return total;
}
