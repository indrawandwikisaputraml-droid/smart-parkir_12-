# Catatan Percakapan dengan Claude - UAS PBO Domain A (Parkir Pintar)

Berkas ini merangkum seluruh percakapan, urut waktu, untuk arsip kelompok
(Indra, Asti, Ulum). Ini ringkasan, bukan salinan kata demi kata. Kelompok
dianjurkan menyalin bagian yang relevan ke `LOG-AI.md`, dengan jujur dan memakai
kata-kata sendiri.

## 1. Permintaan awal
- Pengguna melampirkan instruksi UAS (Project Akhir PBO) dan memilih Domain A (Parkir Pintar Kampus).
- Diminta: langkah pengerjaan detail, 100% sesuai instruksi UAS, dengan keterangan diambil dari modul berapa, dikerjakan sampai selesai.
- Hasil: proyek Dart `parkir_pintar` (aplikasi konsol), panduan pengerjaan, README, LOG-AI, Checkpoint 1, dan kerangka refleksi.

## 2. Kendala `dart analyze`
- Pengguna mengirim tangkapan layar: "Found no pubspec.yaml" dan error di `sistem_parkir.dart:187:51`
  (`menginginkanIsiDaya` tidak terdefinisi untuk tipe `Kendaraan`).
- Penyebab 1: perintah dijalankan dari folder yang salah (zip menghasilkan folder `parkir_pintar/parkir_pintar`). Solusi: `cd parkir_pintar`.
- Penyebab 2: Dart tidak mempromosikan tipe pada pola `x is T && x.anggota` bila `T` bukan subtipe dari tipe deklarasi `x`.
  Solusi: fungsi `butuhIsiDaya(Object kendaraan)` di bagian antarmuka.

## 3. Penyederhanaan untuk pemula
- Pengguna meminta kode lebih mudah dipahami dan diubah, tanpa menghilangkan class, object, constructor, encapsulation, dan lainnya.
- Hasil: angka tarif dikumpulkan di `AturanParkir`, `super(...)` klasik, loop biasa, `abstract class` biasa; bug di atas diperbaiki.

## 4. Pelampiran modul dan permintaan panduan tim
- Pengguna melampirkan Modul Praktikum 02, 03, 04, 05, 06, 09, 11 dan dua salinan instruksi UAS.
- Diminta: penjelasan UAS, alur pengerjaan, kebutuhan tiga anggota, pembagian tugas Indra/Asti/Ulum, struktur pengerjaan,
  langkah dari nol, dan rujukan modul per berkas.
- Hasil:
  - Dokumen Claude Docs "Panduan UAS PBO - Domain A Parkir Pintar" (gambaran UAS, peta 13 kebutuhan, penjelasan modul,
    persiapan alat, pembagian tugas, timeline, Tahap 0-13, tanya jawab demo, checklist) dan tabel tugas per berkas
    dengan nomor halaman modul PDF.
  - `analysis_options.yaml` disamakan dengan 8 aturan lint Modul 11; `periksa(kondisi, nama)` disamakan dengan Modul 11;
    paket `lints` dihapus dari `pubspec.yaml`.

## 5. Pertanyaan: apakah 28 berkas di `lib/` wajib?
- Jawaban: tidak. UAS hanya meminta minimal 8 kelas. Banyaknya berkas berasal dari aturan satu kelas satu berkas (Modul 5) dan berkas kecil tambahan.
- Pengguna meminta versi yang lebih ramping.

## 6. Versi ramping (zip terbaru)
`lib/` dari 28 berkas menjadi 12 berkas. Tidak ada kelas yang dihapus dan perilaku tidak diubah; yang dilakukan hanya menggabungkan
berkas yang berkaitan:

| Berkas baru | Isi (berkas lama yang digabung) |
| --- | --- |
| `aturan_parkir.dart` | `AturanParkir`, enum `JenisKendaraan`, `formatRupiah` |
| `antarmuka.dart` | `BerKunci`, `BisaMengisiDaya` + `butuhIsiDaya`, `MenyediakanCharger`, mixin `PencatatRiwayat` |
| `kegagalan_parkir.dart` | `KegagalanParkir` dan 5 turunannya |
| `kendaraan.dart` | `KartuLangganan`, `Kendaraan`, `Motor`, `Mobil`, `KendaraanListrik`, `estimasiTotalTarif` |
| `slot_parkir.dart` | `SlotParkir`, `SlotMotor`, `SlotMobil`, `SlotBerCharger` |
| `transaksi_parkir.dart` | `TransaksiParkir` |
| `repositori.dart` | `Repositori<T extends BerKunci>` |
| `sensor_slot.dart` | `SensorSlot`, `SensorSimulasi`, `SensorPalsu`, `HasilBacaSensor` |
| `sistem_parkir.dart` | `SistemParkir` |
| `laporan_parkir.dart` | `LaporanParkir` |
| `parkir_pintar.dart` | barrel `export` |
| `main.dart` | demo |

Jumlah kelas tetap 17 (non-exception), jauh di atas minimal 8. Ke-13 kebutuhan teknis UAS tetap terpenuhi.

## 7. Catatan jujur yang berlaku di seluruh percakapan
- Dart SDK tidak bisa dipasang di lingkungan Claude, jadi `dart pub get`, `dart format`, `dart analyze`, `dart run`, dan uji
  **belum pernah dijalankan** oleh Claude. Hanya sintaks yang diperiksa (tree-sitter-dart). Kelompok wajib menjalankannya sendiri.
- Modul 1, 7, 8, 10, 13 tidak dilampirkan; penjelasan bagian itu berasal dari instruksi UAS dan pengetahuan umum Dart.
- `LOG-AI.md` dan refleksi di proyek hanya kerangka. Kejadian AI keliru, bagian tanpa AI, dan isi refleksi tidak dikarang.
  Isi dengan pengalaman nyata masing-masing; refleksi dan modifikasi langsung saat demo harus tanpa AI.

## 8. Yang harus dikerjakan kelompok berikutnya
1. Ekstrak zip, `cd parkir_pintar`, jalankan: `dart pub get`, `dart format .`, `dart analyze`, `dart run lib/main.dart`, `dart run uji/uji_project.dart`.
2. Perbaiki temuan jika ada, lalu catat di `LOG-AI.md`.
3. Bagi tugas sesuai dokumen panduan (nama berkas di tabel dokumen mengikuti struktur 28 berkas; padanannya ada di tabel bagian 6 di atas).
4. Pastikan tiap anggota punya minimal 6 commit bermakna dan menulis refleksi sendiri.

## 9. Permintaan terakhir: versi minimal 8 kelas dan catatan percakapan
- Pengguna meminta zip terbaru dengan minimal 8 kelas, lebih sederhana, tetap sesuai modul UAS, dan seluruh percakapan dicatat di berkas `.md` (berkas ini).
- Keadaan zip terbaru: 12 berkas di `lib/`, 17 kelas non-exception (syarat UAS minimal 8 terpenuhi), 13 kebutuhan teknis tetap ada.
- Kelas sengaja tidak dikurangi lagi: tiap kelas menjadi bukti satu kebutuhan UAS (tiga subclass kendaraan, hierarki slot, hierarki exception,
  `Repositori` generic, dua implementasi sensor untuk DIP). Mengurangi lagi berarti mengubah perilaku tanpa bisa dijalankan di Dart oleh Claude.
- Berkas ini diperbarui: tabel pembagian tugas pada dokumen panduan memakai nama berkas lama; gunakan tabel padanan di bagian 6.
