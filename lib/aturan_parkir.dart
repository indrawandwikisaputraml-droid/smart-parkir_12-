class AturanParkir {
  AturanParkir._();

  static const int tarifMotorPerJam = 2000;

  static const int batasHarianMotor = 10000;

  static const int tarifMobilJamPertama = 5000;

  static const int tarifMobilJamBerikutnya = 3000;

  static const int batasHarianMobil = 30000;

  static const int tarifListrikPerJam = 4000;

  static const int biayaIsiDayaPerJam = 2500;

  static const int batasHarianlistrik = 40000;

  static const double potonganMahasiswa = 0.25;

  static const double potonganDosen = 0.40;

  static const int jamMinimum = 1;
}

enum jenisKendaraan {
  motor,
  mobil,
  listrik,
}

String formatRupiah(int nilai) {
  final angka = nilai.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < angka.length; i++) {
  if (i > 0 && (angka.length - i) % 3 ==0) {
    buffer.write('.');
  }
  buffer.write(angka[i]);
}

final tanda = nilai < 0 ? '-' : '';
return '${tanda}Rp$buffer';

}

