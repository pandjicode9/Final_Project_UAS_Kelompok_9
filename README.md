# Final_Project_UAS_Kelompok_9
TB. BangunJaya - Website E-Commerce Toko Bangunan Online (Project Akhir PBP Kelompok 9

Deskripsi Singkat Proyek :
TB. BangunJaya adalah aplikasi website jual beli online (e-commerce) dinamis yang dirancang khusus untuk memfasilitasi transaksi alat perkakas dan material bangunan secara terintegrasi. Aplikasi ini menghubungkan dua peran pengguna utama, yaitu Penjual (pemilik toko bangunan) dan Pembeli. Penjual dapat mempublikasikan produk, memperbarui harga dan stok, memantau peringatan stok menipis, serta mengelola status pesanan masuk melalui dasbor toko. Sementara itu, Pembeli dapat menelusuri katalog berdasarkan kategori material, mencari barang secara instan, melihat rekomendasi produk dengan rating tertinggi, menyimpan barang ke keranjang, hingga menyelesaikan pembayaran digital melalui payment gateway Midtrans dalam satu alur yang terstruktur.

Fitur-Fitur Utama :
1.Autentikasi & Manajemen Akun 	
2.Katalog, Pencarian & Rekomendasi Produk 
3.Keranjang, Checkout & Pembayaran Digital
4.Dasbor Toko & Manajemen Inventaris Penjual

Cara Menjalankan Website :
1. Prasyarat
   Web server lokal XAMPP (Apache 2.4+, PHP 8.2+ dengan ekstensi `mysqli` dan `curl` aktif, serta MariaDB/MySQL).
   Kredensial API Midtrans Sandbox (Client Key & Server Key) dan Google Cloud OAuth 2.0.
2. Clone / Unduh Repository
   ```bash
   git clone [https://github.com/pandjicode9/Final_Project_UAS_Kelompok_9.git](https://github.com/pandjicode9/Final_Project_UAS_Kelompok_9.git)
3. Import Database
   Jalankan Apache dan MySQL melalui XAMPP Control Panel.
   Buka http://localhost/phpmyadmin, buat database baru bernama db_toko_bangunan, lalu impor file db_toko_bangunan.sql yang
   tersedia di repository ini.
4. Pindahkan seluruh isi folder proyek ke direktori htdocs XAMPP, misalnya:
   C:\xampp\htdocs\toko-bangunan
5. Setup & Migrasi Database
   Jalankan layanan Apache dan MySQL melalui XAMPP Control Panel.
   Buka http://localhost/phpmyadmin di browser, lalu buat database baru dengan
   nama db_toko_bangunan.
   Pilih database tersebut, buka tab Import, lalu unggah dan jalankan file
   db_toko_bangunan.sql terlebih dahulu, kemudian lanjutkan dengan
   database/migrasi_fitur_baru.sql.
6. Konfigurasi URL & Kunci API (config/app.php)
   Buka file config/app.php, lalu sesuaikan APP_URL dan isi kunci API Google
   OAuth 2.0 serta Midtrans Sandbox Anda. Pastikan URL http://localhost/toko-
   bangunan/auth/google_callback.php sudah didaftarkan pada bagian Authorized
   redirect URIs di Google Cloud Console agar fitur login Google dapat berjalan
   di lokal.
7. Buka browser dan akses alamat berikut:
    http://localhost/toko-bangunan
Screenshot Tampilan Website :
Halaman Login :
<img width="959" height="475" alt="image" src="https://github.com/user-attachments/assets/a8882e6c-c945-41de-9031-9d2da6b06f85" />

Halaman Register :
<img width="959" height="469" alt="image" src="https://github.com/user-attachments/assets/b447bda5-5a02-4ef7-9e54-a3328dfa450c" />

Halaman Katalog
<img width="940" height="476" alt="image" src="https://github.com/user-attachments/assets/d80aa03f-8526-4f7c-bbc3-e1ab0fead5bb" />
Halaman detail produk :
<img width="959" height="473" alt="image" src="https://github.com/user-attachments/assets/964d9cba-c1a0-41b9-888c-1be3b20c3bda" />
Halaman Keranjang :
<img width="959" height="471" alt="image" src="https://github.com/user-attachments/assets/036d8ac9-9126-4f98-849d-1fe5a177cef2" />
Halaman Pesanan :
<img width="959" height="472" alt="image" src="https://github.com/user-attachments/assets/71d5ac93-6add-4d6b-ab64-9ec4b0cfbad8" />
Halaman Konfirmasi pesanan :
<img width="959" height="482" alt="image" src="https://github.com/user-attachments/assets/e5e7827a-4a8a-4f20-bce4-0a1557185e7d" />
Halaman Pembayaran :
<img width="959" height="476" alt="image" src="https://github.com/user-attachments/assets/f16255e3-d4aa-49ef-a9df-a8f2d92cf32e" />
Dashboard Toko :
<img width="959" height="475" alt="image" src="https://github.com/user-attachments/assets/738386da-807b-4099-83ba-83da83501495" />
Halaman Tambah Produk :
<img width="959" height="475" alt="image" src="https://github.com/user-attachments/assets/9a7fb62f-0c72-4358-a8f4-e5d03dfa0ba7" />
Halaman Edit Barang :
<img width="959" height="470" alt="image" src="https://github.com/user-attachments/assets/764d9e24-3e05-4a89-9242-01c156ede1ab" />





