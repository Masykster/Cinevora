# Cinevora

Aplikasi pemesanan tiket bioskop dan makanan kafe. Pelanggan memilih film, jadwal, dan kursi, membayar lewat Xendit atau saldo, lalu menerima e-ticket dengan QR code. Admin mengelola semuanya dari panel Filament.

Ini projek demo. Pembayaran memakai mode uji Xendit, dan top up saldo tidak menagih uang sungguhan.

## Fitur

**Pelanggan**

- Mencari film, menonton trailer, dan melihat jadwal per tanggal
- Memilih sampai 8 kursi, yang ditahan 10 menit selama checkout
- Menambah makanan ke pesanan tiket, atau memesan dari kafe saja dan mengambilnya di bioskop pilihan
- Memakai voucher untuk tiket, makanan, atau keduanya
- Menyimpan e-ticket sebagai gambar

**Admin kafe**

- Memproses antrean pesanan yang sudah dibayar di `/cafe`
- Mengelola kategori dan produk di `/admin`

**Admin bioskop**

- Mengelola film, bioskop, studio, jadwal, promo, voucher, user, dan menu kafe di `/admin`
- Mengisi data film otomatis dari TMDB
- Melihat penjualan tiket dan pendapatan

## Teknologi

| Bagian | Yang dipakai |
|---|---|
| Backend | PHP 8.4, Laravel 13, MySQL 8 |
| Panel admin | Filament 5 |
| Frontend | Blade, Tailwind CSS 4, Vite 8 |
| Pembayaran | Xendit Invoice |
| Data film | TMDB |
| Penyimpanan gambar | Supabase Storage |
| Hosting | Vercel |

## Menjalankan di komputer sendiri

Siapkan PHP 8.4.1 atau lebih baru dengan ekstensi `intl`, `gd`, `zip`, `pdo_mysql`, dan `pdo_sqlite`, lalu Composer 2, Node.js 22.12 atau lebih baru, dan MySQL 8.

1. Ambil kodenya dan pasang dependensi.

   ```bash
   git clone https://github.com/Masykster/Cinevora.git
   cd Cinevora
   composer install
   npm install
   ```

2. Siapkan konfigurasi. Bawaannya mengarah ke MySQL lokal dengan user `root` tanpa password; ubah `DB_*` di `.env` kalau punyamu berbeda.

   ```bash
   cp .env.example .env
   php artisan key:generate
   ```

3. Buat database dan isi dengan data contoh: 5 bioskop, 10 film, dan jadwal untuk 7 hari ke depan.

   ```bash
   mysql -u root -e "CREATE DATABASE cinevora"
   php artisan migrate --seed
   ```

4. Bangun asetnya dan jalankan.

   ```bash
   npm run build
   php artisan serve
   ```

Buka <http://localhost:8000>. Akun admin dan pelanggan contoh ada di [UserSeeder.php](database/seeders/UserSeeder.php).

Alur lengkapnya bisa dicoba tanpa kunci API apa pun: masuk sebagai pelanggan, top up saldo di halaman Profil, pesan kursi, lalu bayar dengan saldo.

### Layanan luar

Semuanya opsional di lokal. Isi di `.env` kalau fiturnya dibutuhkan.

| Variabel | Untuk | Kalau kosong |
|---|---|---|
| `XENDIT_SECRET_KEY` | Membuat invoice pembayaran | Pesanan hanya bisa dibayar dengan saldo |
| `XENDIT_WEBHOOK_TOKEN` | Memastikan notifikasi pembayaran benar dari Xendit | Semua notifikasi ditolak |
| `SUPABASE_STORAGE_URL`, `SUPABASE_STORAGE_KEY`, `SUPABASE_STORAGE_BUCKET` | Upload gambar dari panel admin | Upload gagal, tapi film tetap bisa memakai URL gambar |
| `TMDB_API_KEY` | Mencari dan mengimpor film | Data film diisi manual |

Bucket Supabase harus publik. Gambarnya ditampilkan lewat [Image Transformations](https://supabase.com/docs/guides/storage/serving/image-transformations), yang hanya tersedia di paket Pro ke atas.

## Perintah yang sering dipakai

| Perintah | Kegunaan |
|---|---|
| `composer run dev` | Menjalankan server, queue, dan Vite sekaligus |
| `php artisan test` | Menjalankan test. Memakai SQLite di memori, jadi database-mu tidak tersentuh |
| `php artisan cinevora:sync-tmdb` | Mengimpor film yang sedang dan akan tayang. Film dengan judul yang sama akan ditimpa |
| `php artisan reservations:clean` | Membatalkan pesanan yang melewati 10 menit. Opsional, karena ini juga berjalan setiap ada pesanan baru |

## Peta kode

| Lokasi | Isi |
|---|---|
| [app/Services/TransactionService.php](app/Services/TransactionService.php) | Satu-satunya tempat yang mengubah isi dan status transaksi |
| [app/Http/Controllers](app/Http/Controllers) | Halaman publik, checkout, webhook Xendit, dan antrean kafe |
| [app/Filament](app/Filament) | Panel admin |
| [app/Policies](app/Policies) | Siapa boleh mengelola apa di panel. Resource baru wajib punya policy |
| [resources/css/pages](resources/css/pages), [resources/js/pages](resources/js/pages) | Satu file per halaman, dimuat dengan `@vite` |
| [resources/svg](resources/svg) | Ikon, dipakai dengan `@svg('bx-map', 'bx')` |
| [tests/Feature](tests/Feature) | Test booking, pembayaran, hak akses, dan halaman publik |

Beberapa aturan yang tidak langsung terlihat:

- Stok produk yang dikosongkan berarti tidak terbatas. Nilai `0` berarti habis.
- Makanan dan voucher tidak bisa diubah lagi setelah invoice Xendit dibuat, karena nominalnya sudah terkunci.
- Harga tiket akhir pekan berlaku untuk jadwal hari Sabtu dan Minggu.

## Deploy ke Vercel

Pengaturan build sudah ada di [vercel.json](vercel.json).

1. **Siapkan database MySQL**, sebaiknya di region yang dekat dengan pengunjung. Arahkan `DB_*` di `.env` ke sana, hapus baris `MYSQL_ATTR_SSL_CA`, lalu jalankan `php artisan migrate --seed`. Sebagai pengganti `--seed`, kamu bisa mengimpor `cinevora.sql` sebelum migrasi; isinya data contoh per Juni 2026, jadi jadwalnya sudah lewat.
2. **Cek `ca.pem`.** File ini sertifikat CA untuk koneksi SSL ke database. Ganti isinya kalau database-nya ada di projek Aiven atau penyedia lain.
3. **Impor repo di Vercel** dan isi environment variable: `APP_KEY` (dari `php artisan key:generate --show`), `APP_URL`, `DB_CONNECTION=mysql`, semua `DB_*`, dan variabel layanan luar di atas. Build berhenti kalau `APP_KEY` tidak ada.
4. **Samakan region** function dengan database, misalnya `"regions": ["sin1"]` di `vercel.json` untuk Singapura. Tanpa itu function berjalan di Washington, dan setiap query menempuh jarak itu.
5. **Arahkan webhook invoice Xendit** ke `https://<domain>/xendit/webhook`, lalu salin token verifikasinya ke `XENDIT_WEBHOOK_TOKEN`.
6. **Ganti password akun contoh** sebelum situs dibuka untuk umum, karena password bawaannya terbaca di repo ini.

Vercel tidak menjalankan migrasi. Kalau sebuah rilis membawa migrasi baru, jalankan `php artisan migrate` ke database produksi bersamaan dengan deploy-nya.

Setelah `composer update`, commit juga perubahan di `public/css`, `public/js`, dan `public/fonts`. Panel admin mengambil asetnya dari sana.

## Kredit

- Data dan gambar film dari [TMDB](https://www.themoviedb.org). Projek ini memakai API TMDB tetapi tidak didukung atau disertifikasi oleh TMDB.
- Ikon dari [Boxicons](https://boxicons.com).
- Font [Oswald](https://fonts.google.com/specimen/Oswald) dan [Plus Jakarta Sans](https://fonts.google.com/specimen/Plus+Jakarta+Sans).
