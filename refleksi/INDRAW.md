# Refleksi Individu — [Indrawan dwiki saputra], [362556301013]

> Maksimal 1 halaman. **Tulis sendiri tanpa bantuan AI** (Bagian 5.5 soal).
> Hapus berkas ini jika kelompok Anda hanya 2 orang, dan ganti nama berkas
> menjadi `refleksi_<nama-anggota>.md`.

1. **Keputusan desain yang paling sulit**
   Keputusan apa, pilihan apa saja yang sempat dipertimbangkan, dan mengapa pilihan akhir yang diambil.
   Sebutkan kelas atau method yang terkait.

   [Keputusan desain yang paling menantang di bagian saya adalah menentukan apakah kemampuan pengisian daya listrik (`menginginkanIsiDaya`) sebaiknya diletakkan di kelas induk `Kendaraan` atau dipisah menjadi *interface* tersendiri (`BisaMengisiDaya`). Awalnya saya sempat berpikir menaruhnya di `Kendaraan` supaya semua objek bisa langsung dicek propertinya tanpa *type checking*. Namun setelah meninjau ulang prinsip pewarisan di Modul 5 dan *interface* di Modul 6, cara itu keliru karena `Motor` dan `Mobil` konvensional tidak memiliki fitur pengisian daya dan terpaksa mewarisi properti yang tidak relevan. Akhirnya saya memisahkan `BisaMengisiDaya` di `lib/antarmuka.dart` agar hanya diimplementasikan oleh `KendaraanListrik`, sementara kelas abstrak `Kendaraan` fokus menyimpan kontrak bersama seperti `nomorPolisi`, `tarifDenganBatas`, dan mixin `PencatatRiwayat`.]

2. **Bagian kode anggota lain yang paling sulit saya pahami**
   Bagian apa, apa yang membuatnya sulit, dan bagaimana akhirnya saya memahaminya.

   [Bagian yang awalnya paling sulit saya pahami adalah kelas generik `Repositori<T extends BerKunci>` di `lib/repositori.dart` serta alur pembacaan sensor paralel menggunakan `Future.wait` dan `Stream` (`async*` / `yield`) pada `SensorSlot` dan `SistemParkir` yang dikerjakan Ulum. Saya sempat bingung bagaimana satu kelas `Repositori` bisa dipakai bersamaan untuk menyimpan `SlotParkir` maupun `Kendaraan` tanpa kehilangan tipe datanya. Setelah menelusuri kontrak `BerKunci` yang saya buat di `antarmuka.dart` dan melihat cara `SistemParkir` memanggil `_slot.cari(kodeSlot)`, saya memahami bahwa batas `T extends BerKunci` menjamin setiap objek yang masuk pasti memiliki getter `kunci`, sehingga pencarian dengan `Map<String, T>` tetap aman secara tipe (*type-safe*).]

3. **Kejadian AI keliru yang paling berkesan bagi saya**
   Jika saya tidak mengalaminya sendiri, ceritakan kejadian dari anggota lain yang paling saya pahami.

   [Kejadian yang paling berkesan adalah saat hasil kode awal dari AI tampak rapi secara sintaks, tetapi ketika saya menjalankan `dart analyze` di terminal VS Code justru muncul 201 temuan (*error*, *warning*, dan *info*), ditambah masalah *type promotion* Dart pada `kendaraan is BisaMengisiDaya`. Dari situ saya sadar bahwa AI tidak mengeksekusi kode di Dart SDK sungguhan sehingga ketidaksinkronan kecil antarfile—seperti perbedaan huruf kapital pada `dayaKw`, konstruktor `KartuLangganan.mahasiswa`, atau komentar dokumentasi `///` untuk aturan lint Modul 11—hanya bisa ditemukan lewat pengujian lokal dan pembacaan pesan galat baris demi baris.]

4. **Jika project ini diulang, apa yang akan saya rancang berbeda, dan mengapa?**

   [Jika proyek ini diulang dari awal, saya akan menyepakati kontrak tanda tangan seluruh kelas dan *method* (nama kelas, nama parameter bernama, tipe kembalian, dan aturan lint `analysis_options.yaml`) bersama Asti dan Ulum sebelum masing-masing mulai menulis kode di GitHub. Pada pengerjaan kali ini, kami sempat beberapa kali saling menunggu giliran *push* dan harus memperbaiki ketidaksesuaian nama *getter* lintas berkas di akhir waktu. Dengan menyepakati kerangka kontrak sejak hari pertama dan rutin menjalankan `dart analyze` sebelum setiap *commit*, integrasi kode bertiga akan jauh lebih cepat dan minim galat.]

5. **Pernyataan**
   Saya menyatakan bahwa refleksi ini saya tulis sendiri tanpa bantuan AI, dan saya sanggup
   menjelaskan seluruh kode kelompok saya.
