-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 14 Des 2026 pada 16.27
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_toko_bangunan`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `carts`
--

CREATE TABLE `carts` (
  `id_cart` int(11) NOT NULL,
  `id_buyer` int(11) NOT NULL,
  `id_product` int(11) NOT NULL,
  `qty` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `carts`
--

INSERT INTO `carts` (`id_cart`, `id_buyer`, `id_product`, `qty`, `created_at`) VALUES
(9, 5, 5, 1, '2026-12-07 01:01:05'),
(10, 6, 6, 2, '2026-12-07 01:10:27');

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
--

CREATE TABLE `categories` (
  `id_category` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `categories`
--

INSERT INTO `categories` (`id_category`, `nama_kategori`, `deskripsi`) VALUES
(1, 'Material Dasar', 'Semen, pasir, batu bata, kerikil, dan besi beton'),
(2, 'Cat & Pelapis', 'Cat tembok interior/eksterior, cat kayu, thinner, dan kuas'),
(3, 'Perkakas & Listrik', 'Palu, gergaji, kabel listrik, saklar, dan pipa PVC');

-- --------------------------------------------------------

--
-- Struktur dari tabel `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` int(11) NOT NULL,
  `email` varchar(190) NOT NULL,
  `ip` varchar(45) NOT NULL,
  `attempted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `login_attempts`
--

INSERT INTO `login_attempts` (`id`, `email`, `ip`, `attempted_at`) VALUES
(7, 'gud@gmaiil.com', '::1', '2026-12-14 11:46:18'),
(8, 'gud@gmaiil.com', '::1', '2026-12-14 11:46:26'),
(9, 'gud@gmaiil.com', '::1', '2026-12-14 11:46:38');

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifications`
--

CREATE TABLE `notifications` (
  `id_notif` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `tipe` varchar(30) NOT NULL DEFAULT 'info',
  `judul` varchar(120) NOT NULL,
  `pesan` varchar(500) NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `notifications`
--

INSERT INTO `notifications` (`id_notif`, `id_user`, `tipe`, `judul`, `pesan`, `link`, `is_read`, `created_at`) VALUES
(1, 7, 'info', 'Selamat datang!', 'Akun Anda berhasil dibuat melalui Google.', NULL, 1, '2026-12-14 11:06:51'),
(2, 8, 'pesanan', 'Pesanan baru #6', 'Ada pesanan baru senilai Rp 30.000 (menunggu pembayaran).', 'seller/dashboard.php', 0, '2026-12-14 11:14:44'),
(3, 7, 'pesanan', 'Pesanan #6 dibuat', 'Selesaikan pembayaran agar pesanan dapat diproses.', 'buyer/riwayat.php', 1, '2026-12-14 11:14:44'),
(4, 7, 'pembayaran', 'Pembayaran berhasil', 'Pembayaran untuk pesanan #6 telah kami terima.', 'buyer/riwayat.php', 1, '2026-12-14 11:22:42'),
(5, 8, 'pembayaran', 'Pembayaran diterima', 'Pesanan #6 sudah dibayar (Rp 30.000). Silakan proses pesanan.', 'seller/dashboard.php', 0, '2026-12-14 11:22:42'),
(6, 7, 'pesanan', 'Status pesanan #6 diperbarui', 'Pesanan Anda sedang diproses penjual.', 'buyer/riwayat.php', 0, '2026-12-14 11:23:58'),
(7, 7, 'pesanan', 'Status pesanan #6 diperbarui', 'Pesanan Anda sedang dikirim.', 'buyer/riwayat.php', 0, '2026-12-14 11:24:13'),
(8, 7, 'pesanan', 'Status pesanan #6 diperbarui', 'Pesanan Anda telah selesai. Jangan lupa beri ulasan!.', 'buyer/riwayat.php', 0, '2026-12-14 11:24:26'),
(9, 8, 'ulasan', 'Ulasan baru', 'ZERRAD Gt memberi 5 bintang untuk Gergaji.', 'detail_produk.php?id=7', 0, '2026-12-14 11:24:49'),
(10, 9, 'info', 'Selamat datang!', 'Akun Anda berhasil dibuat melalui Google.', NULL, 0, '2026-12-14 15:23:00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `orders`
--

CREATE TABLE `orders` (
  `id_order` int(11) NOT NULL,
  `id_buyer` int(11) NOT NULL,
  `id_seller` int(11) NOT NULL,
  `tanggal_order` datetime DEFAULT current_timestamp(),
  `total_harga` decimal(12,2) NOT NULL,
  `metode_pembayaran` enum('COD','Transfer Bank','E-Wallet') NOT NULL DEFAULT 'Transfer Bank',
  `status` enum('pending','diproses','dikirim','selesai','dibatalkan') DEFAULT 'pending',
  `alamat_kirim` text NOT NULL,
  `status_pembayaran` varchar(20) NOT NULL DEFAULT 'belum_bayar',
  `kode_pembayaran` varchar(64) DEFAULT NULL,
  `snap_token` varchar(255) DEFAULT NULL,
  `payment_type` varchar(50) DEFAULT NULL,
  `midtrans_transaction_id` varchar(64) DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `stok_dikembalikan` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `orders`
--

INSERT INTO `orders` (`id_order`, `id_buyer`, `id_seller`, `tanggal_order`, `total_harga`, `metode_pembayaran`, `status`, `alamat_kirim`, `status_pembayaran`, `kode_pembayaran`, `snap_token`, `payment_type`, `midtrans_transaction_id`, `paid_at`, `stok_dikembalikan`) VALUES
(1, 5, 4, '2026-11-30 21:26:30', 20000.00, 'Transfer Bank', 'selesai', 'Bogor', 'lunas', NULL, NULL, NULL, NULL, NULL, 0),
(2, 5, 1, '2026-11-30 21:26:57', 197000.00, 'E-Wallet', 'pending', 'Bogor', 'belum_bayar', NULL, NULL, NULL, NULL, NULL, 0),
(3, 5, 4, '2026-12-01 08:08:11', 30000.00, 'Transfer Bank', 'selesai', 'Bogor', 'lunas', NULL, NULL, NULL, NULL, NULL, 0),
(4, 5, 4, '2026-12-01 08:09:19', 150000.00, 'Transfer Bank', 'pending', 'Bogor', 'belum_bayar', NULL, NULL, NULL, NULL, NULL, 0),
(5, 5, 4, '2026-12-01 09:34:22', 505000.00, 'Transfer Bank', 'selesai', 'Bogor', 'lunas', NULL, NULL, NULL, NULL, NULL, 0),
(6, 7, 8, '2026-12-14 18:14:44', 30000.00, 'Transfer Bank', 'selesai', 'Jl. Merkar, Kec.Sari, Kab Surabaya', 'lunas', 'TBJ-7-1797246884-4D7EBA', '5ee59646-1536-4f15-9649-8ba3a3d4bafb', 'bank_transfer', '969ebcc2-78b0-4733-aa64-510c634bf83e', '2026-12-14 18:22:42', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `order_items`
--

CREATE TABLE `order_items` (
  `id_order_item` int(11) NOT NULL,
  `id_order` int(11) NOT NULL,
  `id_product` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `harga_satuan` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `order_items`
--

INSERT INTO `order_items` (`id_order_item`, `id_order`, `id_product`, `qty`, `harga_satuan`, `subtotal`) VALUES
(1, 1, 4, 1, 20000.00, 20000.00),
(2, 2, 1, 1, 62000.00, 62000.00),
(3, 2, 2, 1, 135000.00, 135000.00),
(4, 3, 5, 6, 5000.00, 30000.00),
(5, 4, 6, 1, 150000.00, 150000.00),
(6, 5, 6, 3, 150000.00, 450000.00),
(7, 5, 5, 11, 5000.00, 55000.00),
(8, 6, 7, 1, 30000.00, 30000.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `products`
--

CREATE TABLE `products` (
  `id_product` int(11) NOT NULL,
  `id_seller` int(11) NOT NULL,
  `id_category` int(11) NOT NULL,
  `nama_produk` varchar(150) NOT NULL,
  `satuan` varchar(30) NOT NULL DEFAULT 'pcs',
  `deskripsi` text DEFAULT NULL,
  `harga` decimal(12,2) NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `gambar` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `products`
--

INSERT INTO `products` (`id_product`, `id_seller`, `id_category`, `nama_produk`, `satuan`, `deskripsi`, `harga`, `stok`, `gambar`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Semen Gresik 40 Kg', 'sak', 'Semen Portland komposit kualitas tinggi untuk konstruksi bangunan', 62000.00, 149, 'uploads/c92c3b8f0bf8894f17ae144d.jpg', '2026-11-23 16:27:29', '2026-12-14 13:06:26'),
(2, 1, 2, 'Cat Tembok Nippon Paint 5 Kg (Putih)', 'galon', 'Cat tembok interior anti jamur dan cepat kering', 135000.00, 39, 'uploads/d44dd1e13d314964d1ae2241.jpg', '2026-11-23 16:27:29', '2026-12-14 13:07:16'),
(3, 1, 3, 'Pipa PVC Wavin AW 3/4 Inch (4 Meter)', 'batang', 'Pipa air bertekanan tinggi standar SNI', 32000.00, 80, 'uploads/eb356b30cdb6330f9f728359.jpg', '2026-11-23 16:27:29', '2026-12-14 13:08:42'),
(4, 4, 3, 'Palu', 'pcs', 'Palu ini pernah digunakan hephaestus untuk membuat palu lainnya.', 20000.00, 5, 'uploads/9b38d84e7dd8f41d0af0d0a0.webp', '2026-11-30 14:23:27', '2026-12-14 13:10:43'),
(5, 4, 1, 'Paku', 'pcs', 'Ini adalah sebuah paku', 5000.00, 1983, 'uploads/dec44fe6abd8788854d6c75c.jpg', '2026-12-01 00:58:51', '2026-12-14 13:10:12'),
(6, 4, 3, 'Bor Listrik', 'pcs', 'Percaya atau tidak, ini adalah bor listrik', 150000.00, 6, 'uploads/272786d7cfc12f590accaa1f.png', '2026-12-01 01:04:21', '2026-12-14 13:09:27'),
(7, 8, 3, 'Gergaji', 'pcs', 'Ini sebuah gergaji berbahan besi berkualitas', 30000.00, 47, 'uploads/f396c712d9aee5b2b2881523.jpg', '2026-12-14 11:13:16', '2026-12-14 11:14:44');

-- --------------------------------------------------------

--
-- Struktur dari tabel `reviews`
--

CREATE TABLE `reviews` (
  `id_review` int(11) NOT NULL,
  `id_order` int(11) NOT NULL,
  `id_product` int(11) NOT NULL,
  `id_buyer` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL CHECK (`rating` between 1 and 5),
  `komentar` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `reviews`
--

INSERT INTO `reviews` (`id_review`, `id_order`, `id_product`, `id_buyer`, `rating`, `komentar`, `created_at`) VALUES
(1, 1, 4, 5, 5, 'Hebat, palunya bisa kerja sendiri', '2026-11-30 14:30:54'),
(2, 3, 5, 5, 5, 'gud', '2026-12-01 01:15:14'),
(3, 5, 6, 5, 5, 'Bagus', '2026-12-01 02:45:25'),
(4, 6, 7, 7, 5, 'Kualitasnya bagus', '2026-12-14 11:24:49');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('penjual','pembeli') NOT NULL DEFAULT 'pembeli',
  `no_hp` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `google_id` varchar(64) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id_user`, `nama`, `email`, `password`, `role`, `no_hp`, `alamat`, `created_at`, `google_id`) VALUES
(1, 'TB. Sumber Rejeki', 'admin@gmail.com', '$2y$10$.0HfQL/xJmxi6phRBjHORut1NF4VzTTHfrQ3i4onG87VwrdITFutK', 'penjual', '081234567890', 'Jl. Raya Ketintang No. 45, Surabaya', '2026-11-23 16:27:29', NULL),
(2, 'Andi Pratama', 'andi@mail.com', '$2y$10$.0HfQL/xJmxi6phRBjHORut1NF4VzTTHfrQ3i4onG87VwrdITFutK', 'pembeli', '089876543210', 'Perumahan Citra Indah Blok B2, Surabaya', '2026-11-23 16:27:29', NULL),
(3, 'Asung', 'asung@gmail.com', '$2y$10$/rxSAJKKYfR09hfAZEAv8.Tav1c.ULmB6ALSkTUTBHItcnVC5nm6i', 'penjual', '123456789', 'Surabaya', '2026-11-30 10:19:55', NULL),
(4, 'Toko Gud', 'gud@gmail.com', '$2y$10$.0HfQL/xJmxi6phRBjHORut1NF4VzTTHfrQ3i4onG87VwrdITFutK', 'penjual', '08123456789', 'Surabaya', '2026-11-30 14:18:08', NULL),
(5, 'Ragan', 'ragan@gmail.com', '$2y$10$ocgWz3b3HBbjtmHDVq5kHOnW.q9aOVOX4lPUak.t4.b9EUkP.Fnpi', 'pembeli', '08987654321', 'Bogor', '2026-11-30 14:25:30', NULL),
(6, 'Andi', 'andi@gmail.com', '$2y$10$oqp/JxR9KhcuLfowFFN0T.zOeoda/qJYXAJQ.CkYqWkdiCyv0nk2a', 'pembeli', '08123456789', 'Karah', '2026-12-07 00:55:00', NULL),
(7, 'Pembeli', 'pembeli@gmail.com', NULL, 'pembeli', '08123456789', 'Jl. Merkar, Kec.Sari, Kab Surabaya', '2026-12-14 11:06:51', ''),
(8, 'Hendra', 'hendra@gmail.com', '$2y$10$.0HfQL/xJmxi6phRBjHORut1NF4VzTTHfrQ3i4onG87VwrdITFutK', 'penjual', '08123456789', 'jl, Anggrek, Kec. Asri, Kota Bandung', '2026-12-14 11:09:18', NULL),
(9, 'Pembeli 2', 'pembeli2@gmail.com', NULL, 'pembeli', '08123456789', 'Jl. Mekar, Kec. Sari, Surabaya', '2026-12-14 15:23:00', NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id_cart`),
  ADD KEY `id_buyer` (`id_buyer`),
  ADD KEY `id_product` (`id_product`);

--
-- Indeks untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id_category`);

--
-- Indeks untuk tabel `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_attempt_email` (`email`,`attempted_at`),
  ADD KEY `idx_attempt_ip` (`ip`,`attempted_at`);

--
-- Indeks untuk tabel `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id_notif`),
  ADD KEY `idx_notif_user` (`id_user`,`is_read`,`created_at`);

--
-- Indeks untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id_order`),
  ADD KEY `id_buyer` (`id_buyer`),
  ADD KEY `id_seller` (`id_seller`),
  ADD KEY `idx_orders_kode_pembayaran` (`kode_pembayaran`);

--
-- Indeks untuk tabel `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id_order_item`),
  ADD KEY `id_order` (`id_order`),
  ADD KEY `id_product` (`id_product`);

--
-- Indeks untuk tabel `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id_product`),
  ADD KEY `id_seller` (`id_seller`),
  ADD KEY `id_category` (`id_category`);

--
-- Indeks untuk tabel `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id_review`),
  ADD KEY `id_order` (`id_order`),
  ADD KEY `id_buyer` (`id_buyer`),
  ADD KEY `idx_reviews_product` (`id_product`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `uq_users_google_id` (`google_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `carts`
--
ALTER TABLE `carts`
  MODIFY `id_cart` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `categories`
--
ALTER TABLE `categories`
  MODIFY `id_category` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id_notif` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `orders`
--
ALTER TABLE `orders`
  MODIFY `id_order` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id_order_item` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `products`
--
ALTER TABLE `products`
  MODIFY `id_product` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id_review` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`id_buyer`) REFERENCES `users` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_ibfk_2` FOREIGN KEY (`id_product`) REFERENCES `products` (`id_product`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`id_buyer`) REFERENCES `users` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`id_seller`) REFERENCES `users` (`id_user`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `orders` (`id_order`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`id_product`) REFERENCES `products` (`id_product`);

--
-- Ketidakleluasaan untuk tabel `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`id_seller`) REFERENCES `users` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`id_category`) REFERENCES `categories` (`id_category`);

--
-- Ketidakleluasaan untuk tabel `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `orders` (`id_order`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`id_product`) REFERENCES `products` (`id_product`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`id_buyer`) REFERENCES `users` (`id_user`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
