/// Kumpulan angka aturan parkir di satu tempat.
///
/// Mau mengubah tarif, batas harian, atau besar potongan? Cukup ubah angka
/// di berkas ini; kelas lain otomatis ikut berubah.
class AturanParkir {
  // Kelas ini hanya wadah angka, jadi tidak boleh dibuat objeknya.
  AturanParkir._();

  /// Tarif motor per jam (rupiah).
  static const int tarifMotorPerJam = 2000;

  /// Batas tarif motor untuk setiap 24 jam (rupiah).
  static const int batasHarianMotor = 10000;

  /// Tarif mobil untuk jam pertama (rupiah).
  static const int tarifMobilJamPertama = 5000;

  /// Tarif mobil untuk setiap jam berikutnya (rupiah).
  static const int tarifMobilJamBerikutnya = 3000;

  /// Batas tarif mobil untuk setiap 24 jam (rupiah).
  static const int batasHarianMobil = 30000;

  /// Tarif kendaraan listrik per jam (rupiah).
  static const int tarifListrikPerJam = 4000;

  /// Biaya tambahan per jam jika kendaraan listrik mengisi daya (rupiah).
  static const int biayaIsiDayaPerJam = 2500;

  /// Batas tarif kendaraan listrik untuk setiap 24 jam (rupiah).
  static const int batasHarianListrik = 40000;

  /// Potongan kartu langganan mahasiswa (0.25 artinya 25%).
  static const double potonganMahasiswa = 0.25;

  /// Potongan kartu langganan dosen (0.40 artinya 40%).
  static const double potonganDosen = 0.40;

  /// Jam minimum yang ditagih, berapa menit pun kendaraan parkir.
  static const int jamMinimum = 1;

  /// Banyak jam dalam satu hari.
  static const int jamPerHari = 24;
}

/// Jenis kendaraan yang dikenali sistem parkir.
enum JenisKendaraan {
  /// Sepeda motor.
  motor,

  /// Mobil bermesin biasa.
  mobil,

  /// Kendaraan listrik (ukurannya setara mobil).
  listrik,
}

/// Memformat [nilai] menjadi teks rupiah, mis. `15000` menjadi `Rp15.000`.
String formatRupiah(int nilai) {
  final angka = nilai.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < angka.length; i++) {
    if (i > 0 && (angka.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(angka[i]);
  }
  final tanda = nilai < 0 ? '-' : '';
  return '${tanda}Rp$buffer';
}
