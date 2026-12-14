/// Kumpulan konstanta aturan tarif, batas harian, dan potongan parkir kampus.
class AturanParkir {
  AturanParkir._();

  /// Tarif parkir motor per jam dalam rupiah.
  static const int tarifMotorPerJam = 2000;

  /// Batas tarif maksimum motor untuk setiap 24 jam dalam rupiah (aturan K2).
  static const int batasHarianMotor = 10000;

  /// Tarif parkir mobil untuk jam pertama dalam rupiah.
  static const int tarifMobilJamPertama = 5000;

  /// Tarif parkir mobil untuk jam kedua dan seterusnya dalam rupiah.
  static const int tarifMobilJamBerikutnya = 3000;

  /// Batas tarif maksimum mobil untuk setiap 24 jam dalam rupiah (aturan K2).
  static const int batasHarianMobil = 30000;

  /// Tarif dasar parkir kendaraan listrik per jam dalam rupiah.
  static const int tarifListrikPerJam = 4000;

  /// Biaya tambahan pengisian daya kendaraan listrik per jam dalam rupiah.
  static const int biayaIsiDayaPerJam = 2500;

  /// Batas tarif maksimum kendaraan listrik untuk setiap 24 jam (aturan K2).
  static const int batasHarianListrik = 40000;

  /// Persentase potongan tarif untuk kartu langganan mahasiswa (25%).
  static const double potonganMahasiswa = 0.25;

  /// Persentase potongan tarif untuk kartu langganan dosen (40%).
  static const double potonganDosen = 0.40;

  /// Durasi minimum parkir yang ditagihkan dalam jam (aturan K1).
  static const int jamMinimum = 1;

  /// Jumlah jam dalam satu siklus batas tarif harian.
  static const int jamPerHari = 24;
}

/// Jenis kendaraan yang dilayani oleh sistem parkir kampus.
enum JenisKendaraan {
  /// Kendaraan roda dua bermesin konvensional.
  motor,

  /// Kendaraan roda empat bermesin konvensional.
  mobil,

  /// Kendaraan bertenaga listrik yang dapat mengisi daya.
  listrik,
}

/// Memformat angka [nominal] menjadi teks mata uang Rupiah bertitik.
String formatRupiah(int nominal) {
  final negatif = nominal < 0;
  final digit = nominal.abs().toString();
  final hasil = StringBuffer();

  for (var i = 0; i < digit.length; i++) {
    if (i > 0 && (digit.length - i) % 3 == 0) {
      hasil.write('.');
    }
    hasil.write(digit[i]);
  }

  return '${negatif ? '-' : ''}Rp$hasil';
}
