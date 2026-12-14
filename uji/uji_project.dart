// Berkas uji Parkir Pintar Kampus, memakai pola fungsi periksa() dari Modul
// Praktikum 11 (periksa(kondisi, nama)). Jalankan dengan:
//   dart run uji/uji_project.dart
import 'dart:io';

import 'package:parkir_pintar/parkir_pintar.dart';

int _lulus = 0;
int _gagal = 0;

/// Mencatat hasil satu pemeriksaan: LULUS jika [kondisi] benar.
///
/// Bentuknya sama dengan periksa() di Modul Praktikum 11: kondisi dulu, nama
/// pemeriksaan kemudian.
void periksa(bool kondisi, String nama) {
  if (kondisi) {
    _lulus = _lulus + 1;
  } else {
    _gagal = _gagal + 1;
  }
  print('${kondisi ? 'LULUS' : 'GAGAL'} — $nama');
}

/// Memeriksa bahwa [aksi] melempar kegagalan bertipe [T].
void periksaGagal<T extends Object>(String nama, void Function() aksi) {
  try {
    aksi();
    periksa(false, '$nama (seharusnya melempar $T)');
  } on T {
    periksa(true, nama);
  } on Object {
    periksa(false, '$nama (melempar tipe lain)');
  }
}

/// Membuat sistem uji: 2 slot motor, 2 slot mobil, 1 slot ber-charger.
SistemParkir buatSistem({
  SensorSlot? sensor,
  Duration batasWaktuSensor = const Duration(milliseconds: 200),
}) {
  final sistem = SistemParkir(
    sensor: sensor ?? SensorPalsu(),
    batasWaktuSensor: batasWaktuSensor,
  );
  sistem.tambahSlot(SlotMotor('M-01'));
  sistem.tambahSlot(SlotMotor('M-02'));
  sistem.tambahSlot(SlotMobil('A-01'));
  sistem.tambahSlot(SlotMobil('A-02'));
  sistem.tambahSlot(SlotBerCharger('C-01'));
  return sistem;
}

Future<void> main() async {
  print('==== UJI PROJECT PARKIR PINTAR ====');
  final awal = DateTime.utc(2026, 11, 28, 8);

  print('\n[Tarif dan pembulatan]');
  final motor = Motor('B1234XYZ');
  periksa(motor.tarifDenganBatas(3) == 6000, 'Tarif motor 3 jam = 6000');
  final mobil = Mobil('D5678AB');
  periksa(mobil.tarifDenganBatas(3) == 11000, 'Tarif mobil 3 jam = 11000');
  final listrikIsi = KendaraanListrik('F9012CD', menginginkanIsiDaya: true);
  periksa(listrikIsi.tarifDenganBatas(2) == 13000,
      'Tarif listrik isi daya 2 jam = 13000');
  periksa(TransaksiParkir.jamTagih(const Duration(minutes: 61)) == 2,
      '61 menit dibulatkan ke atas menjadi 2 jam');
  periksa(TransaksiParkir.jamTagih(const Duration(minutes: 60)) == 1,
      'Tepat 60 menit tetap 1 jam');
  periksa(TransaksiParkir.jamTagih(Duration.zero) == 1,
      '0 menit tetap ditagih minimal 1 jam (aturan K1)');
  periksa(motor.tarifDenganBatas(24) == 10000,
      'Tarif motor 24 jam dibatasi 10000 (aturan K2)');
  periksa(motor.tarifDenganBatas(25) == 20000,
      'Batas harian per 24 jam: motor 25 jam = 20000');

  print('\n[Kartu langganan]');
  final kartuAktif = KartuLangganan.mahasiswa(
    nomorKartu: 'T-1',
    berlakuHingga: DateTime.utc(2026, 12, 31),
  );
  final kartuLama = KartuLangganan.dosen(
    nomorKartu: 'T-2',
    berlakuHingga: DateTime.utc(2026, 1, 31),
  );
  periksa(kartuAktif.terapkanPotongan(4000, awal) == 3000,
      'Kartu mahasiswa aktif memotong 25%: 4000 -> 3000');
  periksa(kartuLama.terapkanPotongan(4000, awal) == 4000,
      'Kartu kedaluwarsa tidak memotong (aturan K3)');

  print('\n[Enkapsulasi dan constructor]');
  final motorUji = Motor(' b 1234 xyz ');
  periksa(motorUji.nomorPolisi == 'B1234XYZ',
      'Nomor polisi dirapikan menjadi B1234XYZ');
  motorUji.nomorPolisi = 'b 99 aa';
  periksa(motorUji.nomorPolisi == 'B99AA',
      'Setter menerima nomor polisi yang benar');

  print('\n[Polimorfisme, generic, koleksi]');
  final campuran = <Kendaraan>[
    Motor('B1111AA'),
    Mobil('D2222BB'),
    KendaraanListrik('F3333CC', menginginkanIsiDaya: true),
  ];
  periksa(estimasiTotalTarif(campuran, 2) == 25000,
      'estimasiTotalTarif memproses List<Kendaraan> (4000+8000+13000)');
  final repo = Repositori<SlotParkir>();
  repo.tambah(SlotMotor('M-01'));
  periksa(repo.cari('M-01') != null, 'Repositori menemukan kunci yang ada');
  periksa(repo.cari('Z-99') == null,
      'Repositori mengembalikan null untuk kunci yang tidak ada');
  final urut = <SlotParkir>[
    SlotMotor('M-02'),
    SlotMobil('A-01'),
    SlotBerCharger('C-01'),
  ];
  urut.sort();
  final kodeUrut = urut.map((slot) => slot.kode).join(',');
  periksa(kodeUrut == 'A-01,C-01,M-02',
      'Urutan alami (Comparable) slot lewat kode');

  print('\n[Alur masuk dan keluar]');
  final sistem = buatSistem();
  final motorBudi = Motor('B1234XYZ', kartu: kartuAktif);
  sistem.masuk(motorBudi, pada: awal);
  periksa(sistem.cariKendaraan('b 1234 xyz')?.slot.kode == 'M-01',
      'Motor otomatis ke slot motor terkecil (M-01)');
  periksa(motorBudi.riwayat.contains('Masuk ke slot M-01'),
      'Riwayat kendaraan tercatat lewat mixin');
  final selesai =
      sistem.keluar('B1234XYZ', pada: awal.add(const Duration(minutes: 150)));
  periksa(selesai.tarifBayar == 4500,
      'Keluar 2,5 jam dengan kartu 25%: 6000 -> 4500');
  periksa(sistem.cariKendaraan('B1234XYZ') == null,
      'Setelah keluar, kendaraan tidak lagi ditemukan');
  final listrikBiasa = KendaraanListrik('L4444DD');
  final slotListrikBiasa = sistem.masuk(listrikBiasa, pada: awal).slot.kode;
  periksa(slotListrikBiasa == 'A-01',
      'Listrik tanpa isi daya tidak memakai slot charger');
  final listrikPengisi = KendaraanListrik('L5555EE', menginginkanIsiDaya: true);
  final slotListrikPengisi = sistem.masuk(listrikPengisi, pada: awal).slot.kode;
  periksa(slotListrikPengisi == 'C-01',
      'Listrik yang ingin isi daya masuk slot C-01');

  print('\n[Laporan dan fitur khas]');
  final lap = buatSistem();
  lap.masuk(Motor('B1111AA'), pada: awal);
  lap.masuk(Mobil('D2222BB'), pada: awal.add(const Duration(minutes: 30)));
  lap.masuk(Motor('B4444CC'), pada: awal.add(const Duration(hours: 1)));
  periksa(lap.buatLaporan().persenKeterisian('motor') == 100,
      'Keterisian slot motor 2 dari 2 = 100%');
  lap.keluar('B1111AA', pada: awal.add(const Duration(minutes: 150)));
  lap.keluar('D2222BB', pada: awal.add(const Duration(hours: 3)));
  periksa(lap.buatLaporan().pendapatanHarian(awal) == 17000,
      'Pendapatan harian = 6000 + 11000 = 17000');
  periksa(lap.buatLaporan().jamTersibuk() == 8,
      'Fitur khas 1: jam masuk tersibuk adalah pukul 8');
  lap.keluar('B4444CC', pada: awal.add(const Duration(hours: 2)));
  lap.masuk(Motor('B4444CC'), pada: awal.add(const Duration(hours: 5)));
  lap.keluar('B4444CC', pada: awal.add(const Duration(hours: 6, minutes: 30)));
  periksa(lap.buatLaporan().riwayatKendaraan('b4444cc').length == 2,
      'Fitur khas 2: B4444CC punya 2 kunjungan');
  periksa(lap.buatLaporan().totalBiayaKendaraan('B4444CC') == 6000,
      'Fitur khas 2: total biaya B4444CC = 2000 + 4000');

  print('\n[Asinkron: Future.wait, timeout, Stream]');
  final sensorBaik = buatSistem(sensor: SensorPalsu(jawaban: {'M-01': true}));
  final hasilBaik = await sensorBaik.bacaSemuaSensor();
  var semuaBerhasil = true;
  for (final hasil in hasilBaik) {
    if (!hasil.berhasil) {
      semuaBerhasil = false;
    }
  }
  periksa(hasilBaik.length == 5 && semuaBerhasil,
      'Kelima sensor terbaca bersamaan');
  var diterima = 0;
  await for (final hasil in sensorBaik.pantauKeterisi(
    putaran: 2,
    jeda: const Duration(milliseconds: 1),
  )) {
    if (hasil.berhasil) {
      diterima = diterima + 1;
    }
  }
  periksa(
      diterima == 10, 'Stream async* mengirim 5 slot x 2 putaran = 10 hasil');

  print('\n[SKENARIO KEGAGALAN]');
  final gagal = buatSistem();
  gagal.masuk(Motor('B1234XYZ'), pada: awal);
  periksaGagal<KendaraanSudahParkir>(
    'Kendaraan yang sama masuk dua kali ditolak (W3)',
    () => gagal.masuk(Motor('B1234XYZ'), pada: awal),
  );
  periksaGagal<SlotTidakSesuai>(
    'Listrik yang ingin isi daya ditolak di slot mobil (W1)',
    () => gagal.masuk(
      KendaraanListrik('F9012CD', menginginkanIsiDaya: true),
      kodeSlot: 'A-01',
      pada: awal,
    ),
  );
  periksaGagal<SlotTidakSesuai>(
    'Kode slot yang tidak terdaftar ditolak',
    () => gagal.masuk(Motor('B7777GG'), kodeSlot: 'X-99', pada: awal),
  );
  periksaGagal<SlotTidakSesuai>(
    'Slot yang sedang terisi ditolak',
    () => gagal.masuk(Motor('B8888HH'), kodeSlot: 'M-01', pada: awal),
  );
  periksaGagal<KendaraanTidakDitemukan>(
    'Keluar dengan nomor polisi tidak dikenal ditolak',
    () => gagal.keluar('Z0001ZZ', pada: awal),
  );
  periksaGagal<ArgumentError>(
    'Nomor polisi salah format ditolak (Error pemrogram)',
    () => Motor('plat ngawur'),
  );
  periksaGagal<ArgumentError>(
    'Setter nomor polisi menolak nilai tidak valid',
    () => motorUji.nomorPolisi = '123',
  );
  periksaGagal<ArgumentError>(
    'Keluar sebelum waktu masuk ditolak',
    () => gagal.keluar(
      'B1234XYZ',
      pada: awal.subtract(const Duration(hours: 1)),
    ),
  );
  gagal.masuk(Motor('B9999II'), pada: awal);
  periksaGagal<SlotPenuh>(
    'Motor ketiga ditolak karena slot motor penuh',
    () => gagal.masuk(Motor('B1010JJ'), pada: awal),
  );
  periksaGagal<ArgumentError>(
    'Repositori menolak kunci ganda',
    () => repo.tambah(SlotMotor('M-01')),
  );

  final sensorRusak = buatSistem(sensor: SensorPalsu(rusak: {'A-01'}));
  final hasilRusak = await sensorRusak.bacaSemuaSensor();
  var jumlahBerhasil = 0;
  HasilBacaSensor? hasilA01;
  for (final hasil in hasilRusak) {
    if (hasil.berhasil) {
      jumlahBerhasil = jumlahBerhasil + 1;
    }
    if (hasil.kodeSlot == 'A-01') {
      hasilA01 = hasil;
    }
  }
  periksa(hasilA01?.kegagalan?.kode == 'SENSOR_GAGAL',
      'Sensor rusak dicatat sebagai kegagalan SENSOR_GAGAL');
  periksa(jumlahBerhasil == 4,
      'Proses tetap berlanjut: 4 sensor lain tetap terbaca');

  final sensorLambat = buatSistem(
    sensor: SensorPalsu(tunda: {'M-01': const Duration(milliseconds: 300)}),
    batasWaktuSensor: const Duration(milliseconds: 50),
  );
  final hasilLambat = await sensorLambat.bacaSemuaSensor();
  var m01Gagal = false;
  for (final hasil in hasilLambat) {
    if (hasil.kodeSlot == 'M-01' && !hasil.berhasil) {
      m01Gagal = true;
    }
  }
  periksa(
      m01Gagal, 'Sensor yang melewati batas waktu dianggap gagal (timeout)');

  final total = _lulus + _gagal;
  print(
      '\n==== HASIL: $_lulus LULUS, $_gagal GAGAL dari $total pemeriksaan ====');
  if (_gagal > 0) {
    exit(1);
  }
}
