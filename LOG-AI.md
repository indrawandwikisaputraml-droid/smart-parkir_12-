# Log Penggunaan AI — [KELOMPOK 1 DOMAIN A]

> **PERINGATAN:** berkas ini harus **jujur** dan diisi **sepanjang pengerjaan**.
> Bagian yang bertanda `[ISI]` sengaja dikosongkan: hanya Anda yang tahu apa
> yang sungguh terjadi. Log kosong/tidak jujur mengurangi nilai I4.

## A. Catatan Penggunaan

| No | Tanggal | Anggota | Alat AI | Tujuan | Ringkasan prompt | Hasil dipakai di | Keputusan | Alasan dan yang dipelajari |
| 1 | 28 Nov 2026 | Indra | Claude | Memetakan 13 kebutuhan UAS Domain A ke materi modul praktikum PBO | "Berikan langkah pengerjaan Domain A sesuai modul praktikum dan instruksi UAS" | Kerangka awal proyek `parkir_pintar`, `README.md`, `dokumen/CHECKPOINT-1-desain-awal.md` | Diubah | Kerangka awal menghasilkan 28 berkas terpisah di `lib/`; kami sederhanakan menjadi 12 berkas agar lebih mudah dibagi ke 3 anggota dan tidak membingungkan saat *pull/push* Git. |
| 2 | 12 Des 2026 | Indra | Claude | Menyelaraskan pembagian tugas 3 anggota dengan halaman modul PDF | "Buatkan panduan pembagian tugas Indra, Asti, dan Ulum berdasarkan modul 2, 3, 4, 5, 6, 9, 11" | Tabel pembagian kerja dan urutan pengerjaan `lib/` | Diubah | Mempelajari cara memetakan hierarki kelas (`Kendaraan`, `SlotParkir`), *interface* (`BisaMengisiDaya`, `MenyediakanCharger`), dan aturan *lint* Modul 11 ke dalam satu proyek utuh. |
| 3 | 13–14 Des 2026 | Asti | AI Asisten | Memahami struktur pewarisan kelas slot dan penanganan pengecualian | "Bantu jelaskan implementasi KegagalanParkir, SlotParkir, dan TransaksiParkir sesuai modul" | `lib/kegagalan_parkir.dart`, `lib/slot_parkir.dart`, `lib/transaksi_parkir.dart`, `lib/sistem_parkir.dart` | Diubah | Menyesuaikan penamaan *getter* dan *method* agar cocok dengan kelas `Kendaraan` dan `Antarmuka` yang sudah di-*push* oleh Indra. |
| 4 | 14–15 Des 2026 | Ulum | AI Asisten | Memahami *generic* repositori, pembacaan sensor asinkron, dan pengujian | "Jelaskan cara kerja Repositori<T extends BerKunci>, Future/Stream sensor, dan laporan" | `lib/repositori.dart`, `lib/sensor_slot.dart`, `lib/laporan_parkir.dart`, `lib/main.dart` | Diubah | Menyesuaikan parameter konstruktor `SensorSimulasi` dan `HasilBacaSensor` setelah diuji menggunakan `dart analyze`. |
| 5 | 14–15 Des 2026 | Indra | Gemini | Memetakan baris demi baris `aturan_parkir.dart` dan `kendaraan.dart` ke halaman modul | "Tuntun pengerjaan kendaraan.dart dari awal sampai akhir dan sebutkan modul serta halaman rujukannya" | `lib/aturan_parkir.dart`, `lib/antarmuka.dart`, `lib/kendaraan.dart` | Diubah | Kode ditulis ulang sendiri mengacu Modul 2, 3, 4, 5, 6, dan 11; bantuan AI dipakai untuk mengecek kesesuaian *named constructor* dan aturan *lint*. |
| 6 | 15 Des 2026 | Indra | Gemini | Melacak sumber 201 temuan pada `dart analyze` dan alur *commit* di GitHub Desktop | "Cek hasil dart analyze (201 issues) dan jelaskan tampilan Changes di GitHub Desktop" | Perbaikan *typo* lintas berkas dan pengelolaan *commit* di GitHub Desktop | Diubah | Mempelajari bahwa satu *typo* nama kelas/getter (`ArturanParkir`, `Kendaraam`, `jenisKendaraan`, `dayakw`) memicu puluhan *error* turunan di berkas lain, serta cara memilih berkas *commit* per anggota di GitHub Desktop. |


## B. Kejadian Saran AI Keliru atau Kurang Tepat (minimal 2)

> Isi hanya dengan kejadian **nyata** yang Anda temukan saat mengerjakan
> (mis. lewat `dart analyze`, hasil uji, membandingkan dengan materi modul,
> atau diskusi kelompok). Jangan mengarang.

### Kejadian 1
- **Mengapa keliru atau kurang tepat**: [ISI]
- **Bagaimana kami menyadarinya** (mis. dari `dart analyze`, uji, materi modul, diskusi): [ISI]
- **Apa yang kami lakukan**: [ISI]
- **Apa yang disarankan AI**: Pada rancangan awal `sistem_parkir.dart`, AI menyarankan pengecekan pengisian daya langsung dengan ekspresi `slot is MenyediakanCharger && kendaraan is BisaMengisiDaya && kendaraan.menginginkanIsiDaya` pada parameter `Kendaraan kendaraan`.
- **Mengapa keliru atau kurang tepat**: Dalam bahasa Dart, pemeriksaan `kendaraan is BisaMengisiDaya` tidak otomatis mempromosikan tipe variabel lokal/parameter `Kendaraan` menjadi `BisaMengisiDaya` karena `BisaMengisiDaya` merupakan *interface* terpisah di luar hierarki langsung `Kendaraan`. Akibatnya, properti `menginginkanIsiDaya` dianggap tidak terdefinisi.
- **Bagaimana kami menyadarinya**: Saat menjalankan perintah `dart analyze`, muncul pesan galat `The getter 'menginginkanIsiDaya' isn't defined for the type 'Kendaraan'`.
- **Apa yang kami lakukan**: Menolak pola pengecekan langsung tersebut dan menggantinya dengan fungsi pembantu `bool butuhIsiDaya(Object kendaraan)` di dalam `lib/antarmuka.dart` agar *type promotion* Dart berjalan aman.

### Kejadian 2
- **Apa yang disarankan AI**: [ISI]
- **Mengapa keliru atau kurang tepat**: [ISI]
- **Bagaimana kami menyadarinya**: [ISI]
- **Apa yang kami lakukan**: [ISI]
- **Apa yang disarankan AI**: AI menyarankan pemisahan 1 kelas menjadi 1 berkas (total 28 berkas di `lib/`) serta menghasilkan kode awal tanpa menjalankan `dart analyze` karena lingkungan AI tidak memiliki Dart SDK.
- **Mengapa keliru atau kurang tepat**: Struktur 28 berkas membuat anggota kelompok kesulitan melacak urutan *import* dan rawan bentrok saat kolaborasi di GitHub. Selain itu, kode awal belum memenuhi aturan lint `public_member_api_docs` (Modul 11) dan terdapat ketidaksinkronan nama pengenal antarberkas (seperti `dayakw` vs `dayaKw` dan `kunciNomorPolisi`).
- **Bagaimana kami menyadarinya**: Dari diskusi pembagian kerja kelompok di WhatsApp serta hasil eksekusi `dart analyze` lokal di terminal VS Code yang menampilkan 201 temuan (*error*, *warning*, dan *info*).
- **Apa yang kami lakukan**: Merampingkan proyek menjadi 12 berkas di `lib/`, memperbaiki seluruh *typo* penamaan antarkelas, menjalankan `dart format .`, serta melengkapi komentar dokumentasi `///` pada seluruh anggota publik.

## C. Bagian yang Dikerjakan Tanpa AI

> Tandai bagian yang **benar-benar** Anda tulis sendiri tanpa AI. Bagian ini
> menjadi bahan tanya jawab.

| Bagian (berkas → kelas/method) | Anggota |
|---|---|
| [ISI] | [ISI] |
| `lib/aturan_parkir.dart` → `class AturanParkir` (12 konstanta tarif, batas harian K2, potongan langganan, siklus 24 jam), `enum JenisKendaraan`, dan fungsi `formatRupiah` | Ditulis mandiri mengacu **Modul Praktikum 2 (Hal. 1–4)** untuk pola anggota `static const`, *private constructor* `AturanParkir._()`, dan fungsi pembantu pemformat Rupiah. | Indra |
| `lib/kendaraan.dart` → `class KartuLangganan` (`KartuLangganan.mahasiswa`, `KartuLangganan.dosen`, `masihBerlaku`, `terapkanPotongan`) | Ditulis mandiri mengacu **Modul Praktikum 3 (Hal. 2–3)** untuk pola *named constructor* dengan parameter `required` dan *initializer list* (`: persenPotongan = ...`). | Indra |
| `lib/kendaraan.dart` → `normalisasiNomorPolisi`, `kunciNomorPolisi`, dan enkapsulasi `_nomorPolisi` (*getter/setter*) pada `Kendaraan` | Ditulis mandiri mengacu **Modul Praktikum 4 (Hal. 2–4)** mengenai validasi input dan pelemparan `ArgumentError` bila format plat nomor tidak sah. | Indra |
| `lib/kendaraan.dart` → `class Motor`, `class Mobil`, `class KendaraanListrik`, dan `estimasiTotalTarif` | Ditulis mandiri mengacu **Modul Praktikum 5 (Hal. 1–3)** (`extends`, `super`, `@override`) dan **Modul Praktikum 7** (perhitungan tarif polimorfis tanpa `if (x is ...)`). | Indra |
| `lib/antarmuka.dart` → `BerKunci`, `BisaMengisiDaya`, `MenyediakanCharger`, dan mixin `PencatatRiwayat` | Ditulis mandiri mengacu **Modul Praktikum 6 (Hal. 1–3)** tentang pemisahan *interface* kecil dan penggunaan `mixin` untuk pencatatan riwayat. | Indra |
| `pubspec.yaml`, `analysis_options.yaml`, dan perbaikan manual temuan `dart analyze` (`ArturanParkir`, `Kendaraam`, `jenisKendaraan`, `dayaKw`, serta komentar `///`) | Disusun mengacu **Modul Praktikum 11 (Hal. 1 & 6)** untuk 8 aturan *lint* dan penulisan dokumentasi `///` sesuai Effective Dart. | Indra |
| `lib/kegagalan_parkir.dart` & `lib/slot_parkir.dart` → hierarki `KegagalanParkir` dan `SlotParkir` (`SlotMotor`, `SlotMobil`, `SlotBerCharger`) | Disusun mengacu **Modul Praktikum 5, 6, dan 10** mengenai pewarisan *exception* dan implementasi `Comparable<SlotParkir>`. | Asti |
| `lib/repositori.dart` & `lib/laporan_parkir.dart` → `Repositori<T extends BerKunci>` dan rekap statistik laporan | Disusun mengacu **Modul Praktikum 9** mengenai *generic class* berbatas tipe (*bounded type parameter*) dan pengolahan koleksi `List`/`Map`/`Set`. | Ulum |
