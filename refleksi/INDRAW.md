# Refleksi Individu — [Indrawan dwiki saputra], [362556301013]

1. **Keputusan desain yang paling sulit**
   Keputusan apa, pilihan apa saja yang sempat dipertimbangkan, dan mengapa pilihan akhir yang diambil.
   Sebutkan kelas atau method yang terkait.

   [awalnya mengambil konsep banyak dengan menggabungkan banyak berkas yaitu 28 berkas di lib tapi karena terlalu membingungkan untuk dikerjakan dan di desiggn jadi di bagi menjadi 12 berkas aja di  lib]

2. **Bagian kode anggota lain yang paling sulit saya pahami**
   Bagian apa, apa yang membuatnya sulit, dan bagaimana akhirnya saya memahaminya.

   [bagian kode kegagalan parkir yang susah sya pahami]

3. **Kejadian AI keliru yang paling berkesan bagi saya**
   Jika saya tidak mengalaminya sendiri, ceritakan kejadian dari anggota lain yang paling saya pahami.

   [Kejadian yang paling berkesan adalah saat hasil kode awal dari AI tampak rapi secara sintaks, tetapi ketika saya menjalankan `dart analyze` di terminal VS Code justru muncul 201 temuan (*error*, *warning*, dan *info*), ditambah masalah *type promotion* Dart pada `kendaraan is BisaMengisiDaya`. Dari situ saya sadar bahwa AI tidak mengeksekusi kode di Dart SDK sungguhan sehingga ketidaksinkronan kecil antarfile—seperti perbedaan huruf kapital pada `dayaKw`, konstruktor `KartuLangganan.mahasiswa`, atau komentar dokumentasi `///` untuk aturan lint Modul 11—hanya bisa ditemukan lewat pengujian lokal dan pembacaan pesan galat baris demi baris.]

4. **Jika project ini diulang, apa yang akan saya rancang berbeda, dan mengapa?**

   [Pada pengerjaan kali ini, kami sempat beberapa kali saling menunggu giliran *push* dan harus memperbaiki ketidaksesuaian nama *getter* lintas berkas di akhir waktu. Dengan menyepakati kerangka kontrak sejak hari pertama dan rutin menjalankan `dart analyze` sebelum setiap *commit*, integrasi kode bertiga akan jauh lebih cepat dan minim galat.]

5. **Pernyataan**
   Saya menyatakan bahwa refleksi ini saya tulis sendiri tanpa bantuan AI, dan saya sanggup
   menjelaskan seluruh kode kelompok saya.
