# REFLEKSI NAVIGASI FLUTTER

---

## 1
Dari proses membuat navigasi multi halaman pada Weather App, bagaimana kamu memastikan alur berpindah halaman tetap efisien dan mudah dipahami pengguna?

Jawab :

Untuk memastikan alur navigasi tetap efisien dan mudah dipahami pengguna, saya menerapkan beberapa prinsip:
- Multiple entry points untuk fleksibilitas akses halaman.
- Feedback visual seperti ripple effect dan icon yang familiar.
- Konsistensi navigasi, termasuk tombol kembali dan pola transisi standar.
- Struktur hierarkis: Home → Detail tanpa level rumit.
- Konteks jelas, seperti judul AppBar yang menampilkan nama kota dan warna yang sesuai cuaca.


## 2
Bagaimana kamu mengelola data saat berpindah antar halaman agar tetap akurat dan tidak menyebabkan redundant code? Jelaskan pendekatan atau solusi yang kamu gunakan.

Jawab :

Saya menggunakan beberapa pendekatan untuk mengelola data secara efisien:
- Model terstruktur (WeatherData) sebagai single source of truth.
- Passing data via constructor yang aman dan type-safe.
- Reusable methods untuk icon, warna, dan logic lain agar tidak duplikatif.
- Data dummy terpusat, mudah di-update.
- Computed data di halaman detail agar tidak menyimpan data berulang.


## 3
Setelah menyelesaikan tugas ini, apa insight atau pelajaran paling penting yang kamu dapatkan tentang pentingnya struktur navigasi dan modularisasi dalam pengembangan aplikasi Flutter?

Jawab :

Beberapa insight penting yang saya dapatkan:
- Separation of concerns membuat kode mudah dirawat.
- Reusable components menghemat banyak waktu saat aplikasi berkembang.
- Type safety mencegah bug dan mempermudah refactor.
- Navigasi memengaruhi user experience, sehingga harus intuitif dan konsisten.
- Struktur modular sejak awal memudahkan scaling fitur baru.
- Dokumentasi membantu memahami kembali alasan desain.