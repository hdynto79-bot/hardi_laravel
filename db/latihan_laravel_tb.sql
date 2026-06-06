-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 06, 2026 at 08:53 AM
-- Server version: 8.4.3
-- PHP Version: 8.5.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `latihan_laravel_tb`
--

-- --------------------------------------------------------

--
-- Table structure for table `jenis_kendaraan`
--

CREATE TABLE `jenis_kendaraan` (
  `id_jenis_kendaraan` int NOT NULL,
  `nama_jenis_kendaraan` varchar(255) NOT NULL,
  `tarif_parkir` int NOT NULL,
  `keterangan` text,
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `deleted_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jenis_kendaraan`
--

INSERT INTO `jenis_kendaraan` (`id_jenis_kendaraan`, `nama_jenis_kendaraan`, `tarif_parkir`, `keterangan`, `created_by`, `updated_by`, `deleted_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(2, 'MPV', 3000, 'Kijang', 10, 10, NULL, '2026-06-06 03:56:15', '2026-06-05 20:56:15', NULL),
(3, 'Sedan', 7000, 'CIVIC', 10, 10, NULL, '2026-06-06 03:56:34', '2026-06-05 20:56:34', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2026_06_05_004010_create_users_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `parkir`
--

CREATE TABLE `parkir` (
  `id_parkir` int NOT NULL,
  `id_jenis_kendaraan` int NOT NULL,
  `id_pintu_masuk` int NOT NULL,
  `id_pintu_keluar` int DEFAULT NULL,
  `nomor_parkir` varchar(12) NOT NULL,
  `nomor_polisi` varchar(12) NOT NULL,
  `tanggal_masuk` datetime NOT NULL,
  `tanggal_keluar` datetime NOT NULL,
  `total_jam` int DEFAULT NULL,
  `total_menit` int DEFAULT NULL,
  `total_durasi` decimal(12,2) DEFAULT NULL,
  `harga` int DEFAULT NULL,
  `total_harga` bigint DEFAULT NULL,
  `status_bayar` varchar(20) NOT NULL,
  `created_by` int NOT NULL,
  `updated_by` int NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `parkir`
--

INSERT INTO `parkir` (`id_parkir`, `id_jenis_kendaraan`, `id_pintu_masuk`, `id_pintu_keluar`, `nomor_parkir`, `nomor_polisi`, `tanggal_masuk`, `tanggal_keluar`, `total_jam`, `total_menit`, `total_durasi`, `harga`, `total_harga`, `status_bayar`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 2, 1, NULL, 'SFPXPRP9CIYU', 'B1233CAD', '2026-06-06 07:38:25', '2026-06-06 07:38:25', NULL, NULL, NULL, 3000, NULL, 'Menunggu', 10, 10, '2026-06-06 07:38:25', '2026-06-06 00:38:25'),
(2, 3, 1, NULL, 'CACI2Y9HPTMG', 'B5377GHJ', '2026-06-06 07:46:13', '2026-06-06 08:22:20', 0, 36, 0.60, 7000, 4000, 'Sudah', 10, 10, '2026-06-06 07:46:13', '2026-06-06 01:22:20'),
(3, 3, 1, NULL, 'TPBQF7ZIGBPO', 'B9993NM', '2026-06-06 08:47:29', '2026-06-06 08:47:29', NULL, NULL, NULL, 7000, NULL, 'Menunggu', 10, 10, '2026-06-06 08:47:29', '2026-06-06 01:47:29');

-- --------------------------------------------------------

--
-- Table structure for table `pintu_parkir`
--

CREATE TABLE `pintu_parkir` (
  `id_pintu_parkir` int NOT NULL,
  `nama_pintu_parkir` varchar(255) NOT NULL,
  `jenis_pintu_parkir` varchar(20) NOT NULL,
  `keterangan` text,
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `deleted_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pintu_parkir`
--

INSERT INTO `pintu_parkir` (`id_pintu_parkir`, `nama_pintu_parkir`, `jenis_pintu_parkir`, `keterangan`, `created_by`, `updated_by`, `deleted_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Pintu 2', 'Masuk', 'Masuk Pintu 2', 10, 10, NULL, '2026-06-06 02:09:05', '2026-06-06 01:46:42', NULL),
(2, 'Pintu 1', 'Masuk', 'Keluar lewat pintu belakang', 10, 10, NULL, '2026-06-06 02:24:03', '2026-06-06 01:46:33', NULL),
(3, 'Pintu 3', 'Keluar', 'Keluar jauh', 10, 10, NULL, '2026-06-06 08:47:08', '2026-06-06 01:47:08', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `akses_level` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `deleted_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `nama`, `email`, `username`, `password`, `akses_level`, `created_by`, `updated_by`, `deleted_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(7, 'Aisha', 'aisha@gmail.com', 'aisha', '7c4a8d09ca3762af61e59520943dc26494f8941b', 'Admin', 1, 1, NULL, '2026-06-04 20:39:47', '2026-06-04 20:39:47', NULL),
(9, 'Fazinda', 'fazinda@gmail.com', 'fazinda', '7c4a8d09ca3762af61e59520943dc26494f8941b', 'User', 1, 1, NULL, '2026-06-04 20:51:19', '2026-06-04 20:51:19', NULL),
(10, 'Muhammad Hardiyanto', 'hardi@gmail.com', 'hardi', '601f1889667efaebb33b8c12572835da3f027f78', 'Admin', 1, 10, NULL, '2026-06-04 23:28:22', '2026-06-05 01:50:01', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jenis_kendaraan`
--
ALTER TABLE `jenis_kendaraan`
  ADD PRIMARY KEY (`id_jenis_kendaraan`),
  ADD UNIQUE KEY `nama_jenis_kendaraan` (`nama_jenis_kendaraan`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `parkir`
--
ALTER TABLE `parkir`
  ADD PRIMARY KEY (`id_parkir`),
  ADD UNIQUE KEY `nomor_parkir` (`nomor_parkir`);

--
-- Indexes for table `pintu_parkir`
--
ALTER TABLE `pintu_parkir`
  ADD PRIMARY KEY (`id_pintu_parkir`),
  ADD UNIQUE KEY `nama_pintu_parkir` (`nama_pintu_parkir`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_username_unique` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jenis_kendaraan`
--
ALTER TABLE `jenis_kendaraan`
  MODIFY `id_jenis_kendaraan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `parkir`
--
ALTER TABLE `parkir`
  MODIFY `id_parkir` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pintu_parkir`
--
ALTER TABLE `pintu_parkir`
  MODIFY `id_pintu_parkir` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
