# Catatan Percakapan dengan Claude - UAS PBO Domain A (Parkir Pintar)

Berkas ini merangkum seluruh percakapan, urut waktu, untuk arsip kelompok
(Indra, Asti, Ulum). Ini ringkasan, bukan salinan kata demi kata. Kelompok
dianjurkan menyalin bagian yang relevan ke `LOG-AI.md`, dengan jujur dan memakai
kata-kata sendiri.

## Proses kerja kelompok (dari grup WhatsApp)

| Tanggal | Kejadian | Keputusan atau hasil |
|---|---|---|
| 23 Nov | Belum ada progres; kelompok bertanya soal tema | Tema A (Parkir Pintar Kampus) dipilih |
| 1 Des | Kerja kelompok di workshop; instruksi UAS dibagikan | Mulai dibaca bersama |
| 2 Des | Jadwal kerja kelompok belum cocok | Ditunda |
| 6 Des | Zip referensi dibagikan; Ulum tidak bisa membuka zip dan minta dikirim ulang | Kode referensi ditulis ulang per bagian; pembagian "seperti kemarin"; fokus memakai repositori GitHub |
| 7 Des | Anggota bingung membaca modul pengerjaan; Indra mencari tahu fungsi repositori lewat video | Repositori dipakai agar tidak mengirim zip bolak-balik |
| 8 Des | Indra menyusun draf jawaban teori (pewarisan, abstract-interface-mixin, polimorfisme, SOLID) | Draf disepakati ("Bebas", "okeee") |
| 9 Des | Repositori GitHub pertama dibuat dan dibagikan | Dipakai sebagai wadah kode |
| 11 Des | Anggota membuat akun GitHub, memasang GitHub Desktop; Asti kesulitan login | Setelah dicoba ulang Asti akhirnya bisa masuk; kolaborator diundang |
| 12 Des | Kerja kelompok lewat Discord; Asti mengumpulkan modul praktikum dari Edlink; Modul 10 dan 13 dicari; panduan pembagian tugas dibagikan | Modul 10 dan 13 diteruskan ke grup; pembagian tugas disepakati; seluruh kode lama di repositori dihapus agar ditulis ulang per bagian |
| 12 Des | Indra bertanya apakah berkas `lib/` terlalu banyak | Kode disederhanakan menjadi 12 berkas; repositori baru `smart-parkir_12-` dibuat; Asti dan Ulum clone ulang |
| 13 Des | Indra mengerjakan `pubspec.yaml`, `aturan_parkir.dart`, `antarmuka.dart`; Asti mengerjakan `kegagalan_parkir.dart` dan `slot_parkir.dart`; ada kebingungan siapa yang boleh push | Aturan kerja: `git pull` dulu sebelum ngoding, dan **berkabar sebelum push** supaya tidak tabrakan |
| 14 Des | Asti menyelesaikan `transaksi_parkir.dart`; Ulum menyelesaikan `repositori.dart` dan `sensor_slot.dart`; `sistem_parkir.dart` diisi Asti dengan bantuan AI dan perlu diperiksa | Indra menyiapkan pengecekan; kelompok membahas format presentasi (jelaskan bergantian, lalu live coding) |
| 15 Des | Indra selesai `analysis_options.yaml` dan `kendaraan.dart`; Ulum selesai `laporan_parkir.dart` dan `parkir_pintar.dart`; `main.dart` dikerjakan; hasil `dart run lib/main.dart` dicek | Keluaran demo diperiksa dan angkanya cocok dengan aturan tarif |

## 1. Permintaan awal
- Pengguna melampirkan instruksi UAS (Project Akhir PBO) dan memilih Domain A (Parkir Pintar Kampus).
- Diminta: langkah pengerjaan detail, 100% sesuai instruksi UAS, dengan keterangan diambil dari modul berapa, dikerjakan sampai selesai.
- Hasil: proyek Dart `parkir_pintar` (aplikasi konsol), panduan pengerjaan, README, LOG-AI, Checkpoint 1, dan kerangka refleksi.
- **Diskusi Kelompok:** Kelompok menyepakati pemilihan **Domain A — Sistem Parkir Pintar Kampus** sesuai dokumen *Project Akhir PBO* dengan tiga aturan bisnis karangan sendiri:
  1. **K1:** Parkir berapa menit pun ditagih minimum 1 jam.
  2. **K2:** Tarif maksimum per siklus 24 jam (Motor Rp10.000, Mobil Rp30.000, Listrik Rp40.000).
  3. **K3:** Kartu langganan yang sudah kedaluwarsa tidak memberikan potongan tarif.
- **Konsultasi Desain Awal dengan AI:** Meminta pemetaan 13 kebutuhan teknis UAS ke dalam kerangka proyek Dart beserta draf dokumen `README.md`, `LOG-AI.md`, dan `CHECKPOINT-1-desain-awal.md`.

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
