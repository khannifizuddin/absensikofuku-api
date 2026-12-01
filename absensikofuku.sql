-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 01, 2026 at 05:09 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `absensikofuku`
--

-- --------------------------------------------------------

--
-- Table structure for table `absensi`
--

CREATE TABLE `absensi` (
  `absensi_id` bigint UNSIGNED NOT NULL,
  `jadwal_id` bigint UNSIGNED DEFAULT NULL,
  `pengguna_id` bigint UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `jam_masuk` time DEFAULT NULL,
  `jam_keluar` time DEFAULT NULL,
  `lat_masuk` decimal(10,7) DEFAULT NULL,
  `lat_keluar` decimal(10,7) DEFAULT NULL,
  `long_masuk` decimal(10,7) DEFAULT NULL,
  `long_keluar` decimal(10,7) DEFAULT NULL,
  `foto_masuk` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_keluar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_kehadiran` enum('hadir','terlambat','cuti','sakit','dinas_luar','alpha') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'hadir',
  `is_suspicious` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `absensi`
--

INSERT INTO `absensi` (`absensi_id`, `jadwal_id`, `pengguna_id`, `tanggal`, `jam_masuk`, `jam_keluar`, `lat_masuk`, `lat_keluar`, `long_masuk`, `long_keluar`, `foto_masuk`, `foto_keluar`, `status_kehadiran`, `is_suspicious`, `created_at`, `updated_at`) VALUES
(1, 1, 2, '2026-11-12', '17:18:33', NULL, -6.2088000, NULL, 106.8456000, NULL, 'absensi/masuk/VKQQgwe3joyLFrFrzz5V7FAeont6GRKqwDefZGFY.jpg', NULL, 'terlambat', 0, '2026-11-12 10:18:34', '2026-11-12 10:18:34'),
(2, 2, 2, '2026-11-13', '00:24:18', NULL, -6.2088000, NULL, 106.8456000, NULL, 'absensi/masuk/QgT8qKWuOii47t7RKqbFtVXeUvHHknpeAatg4bdz.jpg', NULL, 'hadir', 0, '2026-11-12 17:24:18', '2026-11-12 17:24:18'),
(3, 4, 2, '2026-11-15', '02:04:53', '02:10:08', -6.2088000, -6.2088000, 106.8456000, 106.8456000, 'absensi/masuk/vOCcQ8GKP2exRWTAEYqRj1NMJcxlBsTFVFYlg8L4.jpg', 'absensi/keluar/Qn2Y5yXHktvhBLAyN2mBhc8t9REclOqlN6PyD12L.jpg', 'hadir', 0, '2026-11-14 19:04:55', '2026-11-14 19:10:08'),
(4, 34, 3, '2026-11-15', '13:54:49', NULL, -6.2088000, NULL, 106.8456000, NULL, 'absensi/masuk/YMHXunzrhHcfjoIisCNKyAMoApK7dapRNbiDOt8Y.jpg', NULL, 'terlambat', 0, '2026-11-15 06:54:50', '2026-11-15 06:54:50'),
(5, 18, 2, '2026-11-29', '13:34:49', '13:35:47', -6.3050297, -6.3049946, 107.1075578, 107.1075892, 'absensi/masuk/xOulD90BOL0l2u8DL7eoQtLkjDfvakqrZXoPYVH5.jpg', 'absensi/keluar/h77zTOER6QelECke0DqW7xUPGgemKdb50j2wljCp.jpg', 'terlambat', 0, '2026-11-29 06:34:51', '2026-11-29 06:35:47'),
(6, 48, 3, '2026-11-29', '16:53:00', '16:53:48', -6.3049228, -6.3049337, 107.1075807, 107.1075648, 'absensi/masuk/3GP3X2r4qrqLXnTqelltYBrsmVDL87o856KNkE6f.jpg', 'absensi/keluar/ux7s75DwoBL3wFwq6dRTRuKXr1QP1OV6vpxuTCjW.jpg', 'terlambat', 0, '2026-11-29 09:53:00', '2026-11-29 09:53:48'),
(8, 50, 3, '2026-12-01', '21:21:41', NULL, -6.3321856, NULL, 107.0854282, NULL, 'absensi/masuk/MicTDZoI72RMza6eQH4ZVQOvZebIg6Owzh4IRlrF.jpg', NULL, 'terlambat', 0, '2026-12-01 14:21:42', '2026-12-01 14:21:42'),
(9, 91, 5, '2026-12-01', '22:51:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'terlambat', 0, '2026-12-01 15:51:21', '2026-12-01 15:51:21');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba', 'i:1;', 1796144397),
('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba:timer', 'i:1796144397;', 1796144397);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `izin`
--

CREATE TABLE `izin` (
  `izin_id` bigint UNSIGNED NOT NULL,
  `pengguna_id` bigint UNSIGNED NOT NULL,
  `jenis_izin` enum('cuti','sakit','dinas_luar') COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_mulai` date NOT NULL,
  `tgl_selesai` date NOT NULL,
  `alasan` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_lampiran` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('menunggu','disetujui','ditolak') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'menunggu',
  `disetujui_oleh` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `izin`
--

INSERT INTO `izin` (`izin_id`, `pengguna_id`, `jenis_izin`, `tgl_mulai`, `tgl_selesai`, `alasan`, `file_lampiran`, `status`, `disetujui_oleh`, `created_at`, `updated_at`) VALUES
(1, 3, 'sakit', '2026-11-16', '2026-11-17', 'Demam dan perlu istirahat sesuai surat dokter', 'izin/lampiran/LlcWd2RZfWKJOzVz8RzhSlGBVxEkXLg9MXrY08sx.png', 'disetujui', 1, '2026-11-14 19:38:20', '2026-11-14 19:52:08'),
(2, 2, 'sakit', '2026-11-16', '2026-11-17', 'Demam', NULL, 'menunggu', NULL, '2026-11-14 21:22:17', '2026-11-14 21:22:17'),
(3, 3, 'cuti', '2026-11-30', '2026-12-02', 'asewdw', NULL, 'menunggu', NULL, '2026-11-29 09:54:51', '2026-11-29 09:54:51');

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_shift`
--

CREATE TABLE `jadwal_shift` (
  `jadwal_id` bigint UNSIGNED NOT NULL,
  `shift_id` bigint UNSIGNED NOT NULL,
  `pengguna_id` bigint UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jadwal_shift`
--

INSERT INTO `jadwal_shift` (`jadwal_id`, `shift_id`, `pengguna_id`, `tanggal`, `created_at`, `updated_at`) VALUES
(1, 1, 2, '2026-11-12', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(2, 1, 2, '2026-11-13', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(3, 1, 2, '2026-11-14', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(4, 1, 2, '2026-11-15', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(5, 1, 2, '2026-11-16', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(6, 1, 2, '2026-11-17', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(7, 1, 2, '2026-11-18', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(8, 1, 2, '2026-11-19', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(9, 1, 2, '2026-11-20', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(10, 1, 2, '2026-11-21', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(11, 1, 2, '2026-11-22', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(12, 1, 2, '2026-11-23', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(13, 1, 2, '2026-11-24', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(14, 1, 2, '2026-11-25', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(15, 1, 2, '2026-11-26', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(16, 1, 2, '2026-11-27', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(17, 1, 2, '2026-11-28', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(18, 1, 2, '2026-11-29', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(19, 1, 2, '2026-11-30', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(20, 1, 2, '2026-12-01', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(21, 1, 2, '2026-12-02', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(22, 1, 2, '2026-12-03', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(23, 1, 2, '2026-12-04', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(24, 1, 2, '2026-12-05', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(25, 1, 2, '2026-12-06', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(26, 1, 2, '2026-12-07', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(27, 1, 2, '2026-12-08', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(28, 1, 2, '2026-12-09', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(29, 1, 2, '2026-12-10', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(30, 1, 2, '2026-12-11', '2026-11-12 09:02:45', '2026-11-12 09:02:45'),
(31, 1, 3, '2026-11-12', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(32, 1, 3, '2026-11-13', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(33, 1, 3, '2026-11-14', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(34, 1, 3, '2026-11-15', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(35, 1, 3, '2026-11-16', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(36, 1, 3, '2026-11-17', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(37, 1, 3, '2026-11-18', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(38, 1, 3, '2026-11-19', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(39, 1, 3, '2026-11-20', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(40, 1, 3, '2026-11-21', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(41, 1, 3, '2026-11-22', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(42, 1, 3, '2026-11-23', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(43, 1, 3, '2026-11-24', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(44, 1, 3, '2026-11-25', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(45, 1, 3, '2026-11-26', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(46, 1, 3, '2026-11-27', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(47, 1, 3, '2026-11-28', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(48, 1, 3, '2026-11-29', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(49, 1, 3, '2026-11-30', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(50, 1, 3, '2026-12-01', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(51, 1, 3, '2026-12-02', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(52, 1, 3, '2026-12-03', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(53, 1, 3, '2026-12-04', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(54, 1, 3, '2026-12-05', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(55, 1, 3, '2026-12-06', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(56, 1, 3, '2026-12-07', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(57, 1, 3, '2026-12-08', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(58, 1, 3, '2026-12-09', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(59, 1, 3, '2026-12-10', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(60, 1, 3, '2026-12-11', '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(91, 2, 5, '2026-12-01', '2026-12-01 15:51:21', '2026-12-01 15:51:21');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lokasi_perusahaan`
--

CREATE TABLE `lokasi_perusahaan` (
  `lokasi_id` bigint UNSIGNED NOT NULL,
  `nama_lokasi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lintang` decimal(10,7) NOT NULL,
  `garis_bujur` decimal(10,7) NOT NULL,
  `radius_meter` int UNSIGNED NOT NULL DEFAULT '100',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lokasi_perusahaan`
--

INSERT INTO `lokasi_perusahaan` (`lokasi_id`, `nama_lokasi`, `lintang`, `garis_bujur`, `radius_meter`, `created_at`, `updated_at`) VALUES
(1, 'Kantor Pusat', -6.3321856, 107.0854282, 100, '2026-11-12 09:02:44', '2026-12-01 14:20:38');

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
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_10_131616_create_personal_access_tokens_table', 1),
(5, '2026_11_10_140249_create_absensis_table', 1),
(6, '2026_11_10_140249_create_profil_penggunas_table', 1),
(7, '2026_11_10_140250_create_izins_table', 1),
(8, '2026_11_11_132016_add_shift_and_jadwal_shift', 1),
(9, '2026_11_15_232309_add_last_login_at_to_users_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `pengguna`
--

CREATE TABLE `pengguna` (
  `user_id` bigint UNSIGNED NOT NULL,
  `nama_pengguna` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `peran` enum('member','superuser') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'member',
  `status` enum('aktif','inaktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `kata_sandi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lokasi_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengguna`
--

INSERT INTO `pengguna` (`user_id`, `nama_pengguna`, `peran`, `status`, `kata_sandi`, `lokasi_id`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'superuser', 'aktif', '$2y$12$OP9boO.aUff/Vm38aNeKruFqlDKutBTJLePSo2mdnu2NAXMQT5dhO', 1, '2026-11-12 09:02:45', '2026-11-30 16:12:58'),
(2, 'budi', 'member', 'aktif', '$2y$12$/O6DV/yenRmJZaVC0Id4.u.RJT/ctIeYjSmxrWYkwLS8a0NjrVCt6', 1, '2026-11-12 09:02:45', '2026-11-30 16:24:25'),
(3, 'siti', 'member', 'aktif', '$2y$12$LIPn3QIJ5sUD7ryJd/4DV.wE9zcCAwKBIHBhN.y9Gf8zUefxqKSFO', 1, '2026-11-12 09:02:46', '2026-11-30 16:10:11'),
(5, 'alwi', 'member', 'aktif', '$2y$12$ZTmjMgJj8aIK7EzJ4sOa6ONFrD/Fxta3mJYUyqrYy72uflgU3ARL2', NULL, '2026-11-30 15:50:46', '2026-11-30 15:50:46'),
(6, 'khannif', 'member', 'aktif', '$2y$12$AMSnmSlA9PaVFT.dY3hdZuU.MKo73dXfsVGo0RqA6gd.Fq9erCjlW', NULL, '2026-12-01 13:51:36', '2026-12-01 13:51:50');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'mobile', '0072402a3992e185c6d5d47e5249575531cff77863d1748a7592892079fc6bd5', '[\"*\"]', NULL, NULL, '2026-11-12 09:13:05', '2026-11-12 09:13:05'),
(2, 'App\\Models\\User', 2, 'mobile', '18ccfc1fb74aea0c3ae8a31335618eefdbf55f6103bebabf4cdd2b37b03dd599', '[\"*\"]', '2026-11-12 17:24:18', NULL, '2026-11-12 09:32:47', '2026-11-12 17:24:18'),
(3, 'App\\Models\\User', 2, 'mobile', '05ac719421355f61fcc9bf5a22f3884bead2240c8482d74ff335a93a623f17b9', '[\"*\"]', '2026-11-12 17:27:51', NULL, '2026-11-12 17:24:28', '2026-11-12 17:27:51'),
(4, 'App\\Models\\User', 2, 'mobile', '89a3cacd3cfbe3a866c46569affbe83edc2cf5ae21a47a3f8848d01825088d54', '[\"*\"]', '2026-11-14 19:19:17', NULL, '2026-11-14 19:04:25', '2026-11-14 19:19:17'),
(5, 'App\\Models\\User', 3, 'mobile', '1f3df9bd5bad3fbd6dcede73ec9e342d13c7bd8157ce98308178d5a5cc964aac', '[\"*\"]', '2026-11-14 19:42:00', NULL, '2026-11-14 19:17:56', '2026-11-14 19:42:00'),
(6, 'App\\Models\\User', 1, 'mobile', 'c5334227d4fe499d1ff512489b83b6c0a6bd80ac4441f4625d3778240788488f', '[\"*\"]', '2026-11-14 19:53:46', NULL, '2026-11-14 19:48:53', '2026-11-14 19:53:46'),
(8, 'App\\Models\\User', 2, 'mobile', 'e895dd75ea29c44aa178b0310c98ff6832a8cf74c15d625b61cb9f93418d58c9', '[\"*\"]', NULL, NULL, '2026-11-14 20:32:33', '2026-11-14 20:32:33'),
(9, 'App\\Models\\User', 2, 'mobile', 'f60e3e62b7fec6d61b2dd11cdb3b9a6a184decefbacecfe34a4a1172c87858cc', '[\"*\"]', '2026-11-14 20:37:58', NULL, '2026-11-14 20:37:57', '2026-11-14 20:37:58'),
(12, 'App\\Models\\User', 1, 'mobile', '47370d0c49cf821f4fccbbf144fa40526db6b4bac755fe34d48ac5fa4ba4bfb5', '[\"*\"]', '2026-11-14 20:48:10', NULL, '2026-11-14 20:48:09', '2026-11-14 20:48:10'),
(14, 'App\\Models\\User', 2, 'mobile', '1a85ee5b217079507af1d4df05144da7f0a1c19c2ea634f0f36269246cc2613b', '[\"*\"]', '2026-11-14 21:19:57', NULL, '2026-11-14 21:16:52', '2026-11-14 21:19:57'),
(18, 'App\\Models\\User', 3, 'mobile', '69243df20b8ed249837a361951ee8870cc46f17dca4c0773ec6e6a3be17802ec', '[\"*\"]', '2026-11-14 21:26:18', NULL, '2026-11-14 21:26:02', '2026-11-14 21:26:18'),
(21, 'App\\Models\\User', 2, 'mobile', '2dce0353fe4df0cb6b80dbd979f5de53cda79b9ef671438cc5f8b571229ab1ed', '[\"*\"]', '2026-11-14 21:30:08', NULL, '2026-11-14 21:29:59', '2026-11-14 21:30:08'),
(23, 'App\\Models\\User', 3, 'mobile', '3bdd1f0206fc415860dfb2ce4d33a4046264a4f84b06848f924cb6d26e1620f9', '[\"*\"]', '2026-11-15 04:00:50', NULL, '2026-11-15 04:00:08', '2026-11-15 04:00:50'),
(24, 'App\\Models\\User', 2, 'mobile', '6bae522a94593ccc7074f1c9f1b53874f2091f3acd2751da27f2735a8befe541', '[\"*\"]', '2026-11-15 05:49:16', NULL, '2026-11-15 05:49:12', '2026-11-15 05:49:16'),
(26, 'App\\Models\\User', 2, 'mobile', '4a8730375849d62a0be593bf4fa80ff1b5494a4bdaa2b0192f2abe08905798fd', '[\"*\"]', '2026-11-15 06:01:01', NULL, '2026-11-15 06:00:48', '2026-11-15 06:01:01'),
(29, 'App\\Models\\User', 2, 'mobile', '2378edf5b8115fa4d45154a57208ad2e32f475fa2201ee3f3e4d2c6eff6b137a', '[\"*\"]', '2026-11-15 06:03:02', NULL, '2026-11-15 06:03:01', '2026-11-15 06:03:02'),
(30, 'App\\Models\\User', 2, 'mobile', 'b9d5f76ec7e5abad1522fc5808a3be0fc5e301ad182bd9cea87b4a2bb13cb911', '[\"*\"]', '2026-11-15 06:37:51', NULL, '2026-11-15 06:37:50', '2026-11-15 06:37:51'),
(31, 'App\\Models\\User', 3, 'mobile', '89a00907f00ee9be240085b1f5e689a45a3e1c9f46adef5682f47898ad2e19ab', '[\"*\"]', '2026-11-15 06:41:54', NULL, '2026-11-15 06:38:38', '2026-11-15 06:41:54'),
(32, 'App\\Models\\User', 3, 'mobile', 'a49a9cb6a575c5cbaa7c3f484755ef4dc6b60b5278b5d7694e7846b80f9adbb3', '[\"*\"]', '2026-11-15 06:56:03', NULL, '2026-11-15 06:51:56', '2026-11-15 06:56:04'),
(33, 'App\\Models\\User', 1, 'mobile', '89692f764d2321480df6b54f5c62bac0d691fb44b4d719ab5dd0da34e8429f03', '[\"*\"]', '2026-11-15 07:49:08', NULL, '2026-11-15 07:48:47', '2026-11-15 07:49:08'),
(34, 'App\\Models\\User', 1, 'mobile', 'b5f01e713c3e92e3fa43e0aaaa3f217cf4428b7b1a5815c9e02a739284c715fa', '[\"*\"]', '2026-11-15 07:49:46', NULL, '2026-11-15 07:49:45', '2026-11-15 07:49:46'),
(37, 'App\\Models\\User', 2, 'mobile', '78a8acd39915a20afb368eda9bef9d4d1dd8d3ba5d06c20eeb39fe7550e88210', '[\"*\"]', '2026-11-15 08:13:32', NULL, '2026-11-15 08:13:24', '2026-11-15 08:13:32'),
(39, 'App\\Models\\User', 1, 'mobile', '50ff0b890480c2c90edf3a33cc6c389bb06ed1825accf83c7aa3079f5204e893', '[\"*\"]', '2026-11-15 08:30:50', NULL, '2026-11-15 08:28:59', '2026-11-15 08:30:50'),
(40, 'App\\Models\\User', 1, 'mobile', '5ddd5dd8e318a7e848d31b91da4f9bcd831cd59d6c31ad03d9e6212585188fc8', '[\"*\"]', '2026-11-15 08:30:31', NULL, '2026-11-15 08:29:49', '2026-11-15 08:30:31'),
(42, 'App\\Models\\User', 1, 'mobile', '21cbec6ab69a653994cb4dd2a75795a37b61b90c8edd8fd5d4ee91195e322c29', '[\"*\"]', '2026-11-15 08:38:58', NULL, '2026-11-15 08:38:56', '2026-11-15 08:38:58'),
(50, 'App\\Models\\User', 1, 'mobile', '70475a1164426429690a00c4c942d17dff86445ac5869e9ca6229ddbc1ef24db', '[\"*\"]', '2026-11-15 09:33:35', NULL, '2026-11-15 09:33:32', '2026-11-15 09:33:35'),
(52, 'App\\Models\\User', 1, 'mobile', '423ce6b98bb43add98227926dd068f85307e40e9e4b8ff7571f64693c55d7eed', '[\"*\"]', '2026-11-15 10:06:05', NULL, '2026-11-15 10:05:53', '2026-11-15 10:06:05'),
(53, 'App\\Models\\User', 1, 'mobile', 'bc4b5de2c023b15a3fd06ed068d8964d4b254c5f5bed6a6918639a4c8a170d47', '[\"*\"]', '2026-11-15 10:24:55', NULL, '2026-11-15 10:24:38', '2026-11-15 10:24:55'),
(55, 'App\\Models\\User', 2, 'mobile', '70a638a04f2b26d806ee3277358ed43d9c95d091ed679bc102b6b92209222423', '[\"*\"]', '2026-11-15 10:44:11', NULL, '2026-11-15 10:44:10', '2026-11-15 10:44:11'),
(56, 'App\\Models\\User', 1, 'mobile', 'b9c3a5781b4a40e55a460658b1d162eb580286012eb8411fcd2859fee7b7be33', '[\"*\"]', '2026-11-15 10:50:54', NULL, '2026-11-15 10:48:05', '2026-11-15 10:50:54'),
(57, 'App\\Models\\User', 1, 'mobile', 'e78ffa4c3ee19a6ca30913216ad83ccb35d097cc0427c8636915c936a470ff72', '[\"*\"]', '2026-11-15 10:49:10', NULL, '2026-11-15 10:49:08', '2026-11-15 10:49:10'),
(58, 'App\\Models\\User', 1, 'mobile', '88be7981ae130a7868d9216e8d72cc74989def2f4e085426d3364f9952f0baf3', '[\"*\"]', '2026-11-15 10:52:27', NULL, '2026-11-15 10:52:25', '2026-11-15 10:52:27'),
(63, 'App\\Models\\User', 1, 'mobile', '53f8fdee879a177e8665cca87dab85669381dff99aa854e951458834624876eb', '[\"*\"]', '2026-11-15 11:26:35', NULL, '2026-11-15 11:21:15', '2026-11-15 11:26:35'),
(64, 'App\\Models\\User', 1, 'mobile', '53cb5925b61fb6e07557094dd2ce626b53086d3fbc12b67bab684c45bef4e103', '[\"*\"]', '2026-11-15 13:01:40', NULL, '2026-11-15 12:17:32', '2026-11-15 13:01:40'),
(65, 'App\\Models\\User', 1, 'mobile', '8c624097cdf445869bdcb811e6ae3f06c9afd72cac57890ce653ebffe74510fc', '[\"*\"]', '2026-11-15 16:42:40', NULL, '2026-11-15 16:42:34', '2026-11-15 16:42:40'),
(74, 'App\\Models\\User', 1, 'mobile', 'd6cfef02c93a53474eb7face7571ff7d12bcae3f288accf749003f898a97ee89', '[\"*\"]', '2026-11-29 06:02:54', NULL, '2026-11-29 06:02:25', '2026-11-29 06:02:54'),
(77, 'App\\Models\\User', 1, 'mobile', 'f2a71f9308494548a756bba810bb66286d2914cc0fae247658ab6e6723607582', '[\"*\"]', '2026-11-29 06:20:06', NULL, '2026-11-29 06:13:56', '2026-11-29 06:20:06'),
(79, 'App\\Models\\User', 2, 'mobile', '36ba39faf52f4f507ce12b7498284985d1ec092c84e697e6616d29899f7baf88', '[\"*\"]', '2026-11-29 06:45:57', NULL, '2026-11-29 06:34:36', '2026-11-29 06:45:57'),
(80, 'App\\Models\\User', 2, 'mobile', '1d67fae0741988a32a6559905be239d297113e320f6db116fd2cd6de7f69ea96', '[\"*\"]', '2026-11-29 07:04:20', NULL, '2026-11-29 07:03:14', '2026-11-29 07:04:20'),
(81, 'App\\Models\\User', 2, 'mobile', '4b003f0c6968e7bda7903745b0bcdb3e2acdd23493d06b38f4413d24b83a597e', '[\"*\"]', '2026-11-29 07:31:19', NULL, '2026-11-29 07:28:30', '2026-11-29 07:31:19'),
(82, 'App\\Models\\User', 2, 'mobile', '07beefc74c8ac2a82afbe4b2b8ff1243664ddfb11b1fbc5ce804054d34106c3b', '[\"*\"]', '2026-11-29 07:45:16', NULL, '2026-11-29 07:45:12', '2026-11-29 07:45:16'),
(84, 'App\\Models\\User', 2, 'mobile', '24ca0a137db8e4f096a1f276026ae64a326e175526d84223705cdadb0a0646d4', '[\"*\"]', '2026-11-29 07:54:54', NULL, '2026-11-29 07:54:52', '2026-11-29 07:54:54'),
(86, 'App\\Models\\User', 2, 'mobile', 'bd47e9eb4b4fecd79a092a4c1fd2e35f09f8998c064eaf1ab299f4ca0715af8b', '[\"*\"]', '2026-11-29 08:05:27', NULL, '2026-11-29 08:05:25', '2026-11-29 08:05:27'),
(88, 'App\\Models\\User', 2, 'mobile', '45788363f3a91237bc2815c486abf0960de01c9edfd343be86b4795a09262cb1', '[\"*\"]', '2026-11-29 08:15:46', NULL, '2026-11-29 08:15:44', '2026-11-29 08:15:46'),
(90, 'App\\Models\\User', 2, 'mobile', '00139a5b915558a3237776aecf9e74ccb3e4d7fb9a14279968a7c92411b47a4a', '[\"*\"]', '2026-11-29 08:21:11', NULL, '2026-11-29 08:21:09', '2026-11-29 08:21:11'),
(92, 'App\\Models\\User', 2, 'mobile', '34bc40a41ad4298c1f15a9a3560cc8b26a303d16b44267184a8607d228ee57fd', '[\"*\"]', '2026-11-29 08:27:16', NULL, '2026-11-29 08:26:58', '2026-11-29 08:27:16'),
(99, 'App\\Models\\User', 2, 'mobile', '73c2d2f712530201cef7d14bb8259301e6c9d8a22fbfcfb7b8f7b7b5b137061e', '[\"*\"]', '2026-11-29 08:53:21', NULL, '2026-11-29 08:53:12', '2026-11-29 08:53:21'),
(100, 'App\\Models\\User', 2, 'mobile', 'ca0a7bee86c01115038f963f13205bde702f9a886f13b754f0b9b26883dbd6fc', '[\"*\"]', '2026-11-29 09:15:13', NULL, '2026-11-29 09:14:36', '2026-11-29 09:15:13'),
(101, 'App\\Models\\User', 2, 'mobile', 'afe309ce978004dd76213ab4664c69f6432e9d32d86f62fc92cd0a6b901b3bad', '[\"*\"]', '2026-11-29 09:19:27', NULL, '2026-11-29 09:19:13', '2026-11-29 09:19:27'),
(102, 'App\\Models\\User', 2, 'mobile', '11d200e10455d5e31e5c9629ff4fd2f1eececd8508b813263186b2965718d313', '[\"*\"]', '2026-11-29 09:28:27', NULL, '2026-11-29 09:28:25', '2026-11-29 09:28:27'),
(103, 'App\\Models\\User', 2, 'mobile', '498050852be71a33a0c3e060e18c4f7ba3b7f8ab7cf34e060bcde3fd90d4d10e', '[\"*\"]', '2026-11-29 09:33:56', NULL, '2026-11-29 09:33:54', '2026-11-29 09:33:56'),
(104, 'App\\Models\\User', 2, 'mobile', 'fb695169e7e36ed58709d33fba82fa8d6ba18bf5af4b83534261d7f7e3e286b5', '[\"*\"]', '2026-11-29 09:36:49', NULL, '2026-11-29 09:36:47', '2026-11-29 09:36:49'),
(105, 'App\\Models\\User', 2, 'mobile', '67069ebca7a22537b66bf8c8ae19d7b1d9916b97a1b8d64748a75be6387f4d04', '[\"*\"]', '2026-11-29 09:43:01', NULL, '2026-11-29 09:39:49', '2026-11-29 09:43:01'),
(106, 'App\\Models\\User', 2, 'mobile', '126c1897552302905267490bd6d04542c34ee5fb72abf438be74c9edaf897c61', '[\"*\"]', '2026-11-29 09:45:12', NULL, '2026-11-29 09:45:09', '2026-11-29 09:45:12'),
(111, 'App\\Models\\User', 3, 'mobile', '03d634bb34b0469226327eb1302897c77c38ac5d5f59007d6fe01e0e4361c4ab', '[\"*\"]', '2026-11-29 09:59:59', NULL, '2026-11-29 09:59:36', '2026-11-29 09:59:59'),
(113, 'App\\Models\\User', 3, 'mobile', '36a1f0252b0104a23809f71159619c0cbd0a34dfaa1788de807467776989da61', '[\"*\"]', '2026-11-29 10:07:13', NULL, '2026-11-29 10:06:00', '2026-11-29 10:07:13'),
(114, 'App\\Models\\User', 2, 'mobile', '18ee51c410786b8413f852dc45717fd5e76e9e11100f16cc22574cf74508dfa8', '[\"*\"]', '2026-11-29 10:15:45', NULL, '2026-11-29 10:11:14', '2026-11-29 10:15:45'),
(115, 'App\\Models\\User', 2, 'mobile', '1a596ce548ac98cebea93b4ef9966bf6a663488f4d0bbbeea41736f67fbe52eb', '[\"*\"]', '2026-11-29 10:17:43', NULL, '2026-11-29 10:17:27', '2026-11-29 10:17:43'),
(116, 'App\\Models\\User', 2, 'mobile', 'c61791c9ef21bd97100ac2392e8f7b7aff5cbf3c00b4b5ab39c76c430018795d', '[\"*\"]', '2026-11-29 10:21:23', NULL, '2026-11-29 10:20:25', '2026-11-29 10:21:23'),
(117, 'App\\Models\\User', 2, 'mobile', '1225eb74ab6c851cc66281f047c9271682d6039e241f32c8c417446935872965', '[\"*\"]', '2026-11-29 10:26:47', NULL, '2026-11-29 10:26:30', '2026-11-29 10:26:47'),
(118, 'App\\Models\\User', 2, 'mobile', '37d9c9886c4e3b9a62113cf74d3d47487343bd37319156228da1d1b5528f6ab8', '[\"*\"]', '2026-11-29 10:26:59', NULL, '2026-11-29 10:26:56', '2026-11-29 10:26:59'),
(119, 'App\\Models\\User', 2, 'mobile', '9add95b7f44b6ed2655ed97ffc87ef7dc5cee336dbaa9bfb680a66f9561302e2', '[\"*\"]', '2026-11-29 10:45:36', NULL, '2026-11-29 10:29:57', '2026-11-29 10:45:36'),
(120, 'App\\Models\\User', 2, 'mobile', '80de32b71c643a5959d29db336748048c76384cb4d52985a02088eab25275b27', '[\"*\"]', '2026-11-29 10:49:07', NULL, '2026-11-29 10:49:04', '2026-11-29 10:49:07'),
(121, 'App\\Models\\User', 2, 'mobile', 'ca4b1fa04eb0073c924270f4efee1c8a30f42f39271bf718a2979acfd5ab89fb', '[\"*\"]', '2026-11-29 11:09:22', NULL, '2026-11-29 10:51:55', '2026-11-29 11:09:22'),
(122, 'App\\Models\\User', 2, 'mobile', '85f9d4431308474669b83ad29391befe1adf24383e56565461f4bc13df1e85d9', '[\"*\"]', '2026-11-29 11:12:35', NULL, '2026-11-29 11:12:29', '2026-11-29 11:12:35'),
(123, 'App\\Models\\User', 2, 'mobile', '1eee249f10d37f6d6f9f82a52517900d60a2043eb2878ef172d13bad5439bb4d', '[\"*\"]', '2026-11-29 11:17:31', NULL, '2026-11-29 11:17:24', '2026-11-29 11:17:31'),
(124, 'App\\Models\\User', 2, 'mobile', 'f7d045794be7e0550a5ae9000bd2ccab4d130ba603d7ba037fb1d3d31e170547', '[\"*\"]', '2026-11-29 11:21:26', NULL, '2026-11-29 11:21:21', '2026-11-29 11:21:26'),
(128, 'App\\Models\\User', 2, 'mobile', 'a3a80b9b22ae3c831b5dc64f6dc8454ac9eda10ac783de8a2bdb71b447e4597b', '[\"*\"]', '2026-11-29 11:39:25', NULL, '2026-11-29 11:38:40', '2026-11-29 11:39:25'),
(129, 'App\\Models\\User', 2, 'mobile', '1c077d3118257114b1b2b7296139b676a18b4379d696c24f539e405aee629d9c', '[\"*\"]', '2026-11-29 11:43:41', NULL, '2026-11-29 11:41:59', '2026-11-29 11:43:41'),
(130, 'App\\Models\\User', 2, 'mobile', '603b928bf8b1e536ff9f7fb11360b5166dca2bcfbb81c6084c8eb4195b376a5c', '[\"*\"]', '2026-11-29 11:48:40', NULL, '2026-11-29 11:47:06', '2026-11-29 11:48:40'),
(134, 'App\\Models\\User', 2, 'mobile', 'cf617404761d6af166fc8f730e8f37c78e15715d3c75d425f3d3d4f51481ae1c', '[\"*\"]', '2026-11-29 11:55:52', NULL, '2026-11-29 11:55:48', '2026-11-29 11:55:52'),
(136, 'App\\Models\\User', 2, 'mobile', 'e45124ea288eb0949435d939638f2c7d8635d6c07baac1294ad6617edc0e6a44', '[\"*\"]', '2026-11-29 12:10:44', NULL, '2026-11-29 12:10:21', '2026-11-29 12:10:44'),
(137, 'App\\Models\\User', 2, 'mobile', '4483672e8f7b58fc44fbe657f9279c86d07153da9c9654cc0120185326d5fee3', '[\"*\"]', '2026-11-29 12:13:57', NULL, '2026-11-29 12:13:53', '2026-11-29 12:13:57'),
(138, 'App\\Models\\User', 2, 'mobile', '032cda06e1c9626bb732d0e5adf6e1c83725de15ed022ac6bba43197634c30fa', '[\"*\"]', '2026-11-29 12:19:52', NULL, '2026-11-29 12:19:48', '2026-11-29 12:19:52'),
(139, 'App\\Models\\User', 2, 'mobile', '17aece3eaaec6340f7e0ff371da60236f940484cc4bb679ec1886ba151821321', '[\"*\"]', '2026-11-29 14:45:58', NULL, '2026-11-29 14:45:41', '2026-11-29 14:45:58'),
(140, 'App\\Models\\User', 2, 'mobile', '33ae34cb24a26a3860ec50a3360066242d1b484cb05a9bc11358209a57461847', '[\"*\"]', '2026-11-29 14:52:49', NULL, '2026-11-29 14:51:39', '2026-11-29 14:52:49'),
(141, 'App\\Models\\User', 2, 'mobile', '6bed834aaa49cff6512af09a9132caac0af314c6692465809bc36e73c8db62dd', '[\"*\"]', '2026-11-29 14:55:52', NULL, '2026-11-29 14:54:18', '2026-11-29 14:55:52'),
(142, 'App\\Models\\User', 2, 'mobile', '47d8f3048912077736b5a624650a904ffce0ed9ff8e683fe272c3f9537a0e154', '[\"*\"]', '2026-11-29 15:00:26', NULL, '2026-11-29 14:58:09', '2026-11-29 15:00:26'),
(143, 'App\\Models\\User', 2, 'mobile', 'ffb43c26d066ce802857aaedfe56b8d4eb0dc5a54f3a4c99e8d3bc1b9bdfaa5e', '[\"*\"]', '2026-11-29 15:04:49', NULL, '2026-11-29 15:03:49', '2026-11-29 15:04:49'),
(144, 'App\\Models\\User', 2, 'mobile', 'f23392178dc9855c97d823f1326210a409ce1fa5dab41bf8b00c2b7caae85124', '[\"*\"]', '2026-11-29 15:12:05', NULL, '2026-11-29 15:08:00', '2026-11-29 15:12:05'),
(145, 'App\\Models\\User', 2, 'mobile', 'e65f0f8d315bf5c3513fffcfb7b066371977f9abf98c2257a4bcc299aa53ac6a', '[\"*\"]', '2026-11-29 15:14:53', NULL, '2026-11-29 15:14:28', '2026-11-29 15:14:53'),
(146, 'App\\Models\\User', 2, 'mobile', '5e50492b432c7d5104e6882f8b81fb239bf055a4f06143b2d9372108b3820fa4', '[\"*\"]', '2026-11-29 15:18:12', NULL, '2026-11-29 15:17:03', '2026-11-29 15:18:12'),
(147, 'App\\Models\\User', 2, 'mobile', '6c80b006fcac735218cfe745db789ea11fc7a938373d67620bfe6230077fed34', '[\"*\"]', '2026-11-29 15:36:53', NULL, '2026-11-29 15:36:05', '2026-11-29 15:36:53'),
(148, 'App\\Models\\User', 2, 'mobile', 'af3d86157b6bd9b548c63cb150892dd7d8030248587338b75c5489f893b00651', '[\"*\"]', '2026-11-29 15:44:25', NULL, '2026-11-29 15:40:26', '2026-11-29 15:44:25'),
(149, 'App\\Models\\User', 2, 'mobile', 'ed6d36631b7c37053eb91f9d30b1375dff59bfe9c213ad7977fb0b04a6a81ad6', '[\"*\"]', '2026-11-29 15:46:07', NULL, '2026-11-29 15:45:14', '2026-11-29 15:46:07'),
(150, 'App\\Models\\User', 2, 'mobile', 'eaa26821ac11652734487a35f6484c4aad38505ad892f1f6052f2d9ccfb29aae', '[\"*\"]', '2026-11-29 15:48:54', NULL, '2026-11-29 15:47:29', '2026-11-29 15:48:54'),
(151, 'App\\Models\\User', 2, 'mobile', '35f29a2c449a22a7ee5d25171a66c80f35706be178ba228957dd6c7e92d86229', '[\"*\"]', '2026-11-29 15:56:52', NULL, '2026-11-29 15:51:19', '2026-11-29 15:56:52'),
(152, 'App\\Models\\User', 2, 'mobile', '77b1806644b3ff87f96a6247714e854d83dafe937fbde484534b6ce9ffc050f0', '[\"*\"]', '2026-11-29 15:57:22', NULL, '2026-11-29 15:57:20', '2026-11-29 15:57:22'),
(153, 'App\\Models\\User', 2, 'mobile', 'e68040d868b2be276638a355fe08197d1d1b702880a08cbc67ed7d7cc25f1522', '[\"*\"]', '2026-11-29 15:58:13', NULL, '2026-11-29 15:58:10', '2026-11-29 15:58:13'),
(154, 'App\\Models\\User', 2, 'mobile', 'a41bdabb00d88202f1c64d8f4312b2146fcebde0b5efa3eca9b823db557bcaa2', '[\"*\"]', '2026-11-29 16:01:57', NULL, '2026-11-29 16:01:54', '2026-11-29 16:01:57'),
(155, 'App\\Models\\User', 2, 'mobile', '5b1184d8233609b4eb7547126aa70c5606ecbd62de47407a8e7c9dc206247651', '[\"*\"]', '2026-11-29 16:06:20', NULL, '2026-11-29 16:05:32', '2026-11-29 16:06:20'),
(157, 'App\\Models\\User', 2, 'mobile', '98e209a3d3184ae5f2891c51aa859f75656450f8c0ca3b2884d3b174b5b5d75b', '[\"*\"]', '2026-11-29 16:37:52', NULL, '2026-11-29 16:37:47', '2026-11-29 16:37:52'),
(160, 'App\\Models\\User', 1, 'mobile', '20f51d2ae5515216e5f4b31d8779ce7e6b8720233f2f3575280d782df1b3e36f', '[\"*\"]', '2026-11-29 16:44:05', NULL, '2026-11-29 16:44:03', '2026-11-29 16:44:05'),
(161, 'App\\Models\\User', 1, 'mobile', '9da015cb6c8d197342cde112e93e657054fc401fb244f988f875e2b0c643bce1', '[\"*\"]', '2026-11-29 17:25:54', NULL, '2026-11-29 17:22:06', '2026-11-29 17:25:54'),
(162, 'App\\Models\\User', 1, 'mobile', 'ec6a7690cb6d2f1eee969bb8c69f8a2249ec0fe603ed85ba586c71476611867f', '[\"*\"]', '2026-11-29 17:34:42', NULL, '2026-11-29 17:34:13', '2026-11-29 17:34:42'),
(164, 'App\\Models\\User', 2, 'mobile', 'f88cf4697892b70f4aaaf311634c1d803edc47c4a54b5f6405a69e5ece3ec515', '[\"*\"]', '2026-11-29 17:42:27', NULL, '2026-11-29 17:40:49', '2026-11-29 17:42:27'),
(165, 'App\\Models\\User', 1, 'mobile', '5305625212223c4ad6c34508aa8e7a368d7aa3e0086b312681fa28880558ac87', '[\"*\"]', '2026-11-30 11:55:06', NULL, '2026-11-30 11:55:04', '2026-11-30 11:55:06'),
(170, 'App\\Models\\User', 1, 'mobile', '2b0aff1befcc7325dfe54e20f351f735d4b5d4b09f445b8c5a71cc9c60bc5350', '[\"*\"]', '2026-11-30 14:33:52', NULL, '2026-11-30 14:32:57', '2026-11-30 14:33:52'),
(171, 'App\\Models\\User', 1, 'mobile', '3c2dee8185037a6055cb62b69c3c5d2b5d235573324a2f83751f4f9b08389ba8', '[\"*\"]', '2026-11-30 14:43:37', NULL, '2026-11-30 14:42:56', '2026-11-30 14:43:37'),
(172, 'App\\Models\\User', 1, 'mobile', 'a283a2db5fa9779a30cd672791316f67cc14d5a628da6ed895aab5b77f45debe', '[\"*\"]', '2026-11-30 14:47:30', NULL, '2026-11-30 14:47:28', '2026-11-30 14:47:30'),
(173, 'App\\Models\\User', 1, 'mobile', '6f052c4edd94227cf3090919feee5a60515008526a3f6b6eb65fbc4fab942181', '[\"*\"]', '2026-11-30 15:01:09', NULL, '2026-11-30 15:01:06', '2026-11-30 15:01:09'),
(174, 'App\\Models\\User', 1, 'mobile', 'fe1fcf8f0f997019121cc0572ba45c8eb61ace53d1a6f1f6fd69082f28a66f9b', '[\"*\"]', '2026-11-30 15:04:24', NULL, '2026-11-30 15:04:21', '2026-11-30 15:04:24'),
(175, 'App\\Models\\User', 1, 'mobile', '0ba89c13983be05612f3557d41f739b54f2c909a8c8d1224fd86e6229822223f', '[\"*\"]', '2026-11-30 15:08:50', NULL, '2026-11-30 15:08:02', '2026-11-30 15:08:50'),
(176, 'App\\Models\\User', 1, 'mobile', '871fa23260ee5aa1ae9c3f69491549580ba63b89fa0b2c8119c8adc5efb87a36', '[\"*\"]', '2026-11-30 15:18:39', NULL, '2026-11-30 15:18:33', '2026-11-30 15:18:39'),
(177, 'App\\Models\\User', 1, 'mobile', 'c9240a5b1b75385a1bec6878232f3e0337cff2ca8a180cb55e7b31046588d898', '[\"*\"]', '2026-11-30 15:27:55', NULL, '2026-11-30 15:26:41', '2026-11-30 15:27:55'),
(178, 'App\\Models\\User', 1, 'mobile', 'f136a476bb7a05c6b71f10891507f6ac9d655a6b2f80aef40b157b194ef097a7', '[\"*\"]', '2026-11-30 15:30:38', NULL, '2026-11-30 15:28:20', '2026-11-30 15:30:38'),
(179, 'App\\Models\\User', 1, 'mobile', '0344827b6584074f4fa36aa69eecaa284e7d83c40a41211ec59b0efcb7c8b757', '[\"*\"]', '2026-11-30 15:39:17', NULL, '2026-11-30 15:34:49', '2026-11-30 15:39:17'),
(180, 'App\\Models\\User', 1, 'mobile', '7aa113c2a3defe708d25bb19fa424753d2be29fd602f0314ca932259524299d6', '[\"*\"]', '2026-11-30 15:45:50', NULL, '2026-11-30 15:44:57', '2026-11-30 15:45:50'),
(181, 'App\\Models\\User', 1, 'mobile', '3edd99a407ae0d9a423b9d1b69140a1a28ad9bd02740ff77cb607d6e68d596bd', '[\"*\"]', '2026-11-30 15:51:08', NULL, '2026-11-30 15:50:09', '2026-11-30 15:51:08'),
(182, 'App\\Models\\User', 1, 'mobile', 'd29d377165812132c9b67d3284249aa303580fb6e69ca407c53af37075c42a13', '[\"*\"]', '2026-11-30 15:57:30', NULL, '2026-11-30 15:56:35', '2026-11-30 15:57:30'),
(183, 'App\\Models\\User', 1, 'mobile', '8d50cab330ea38f1984911f8a1d9b3ce23737144cba41acdf89164621e6572dc', '[\"*\"]', '2026-11-30 16:05:00', NULL, '2026-11-30 16:04:40', '2026-11-30 16:05:00'),
(184, 'App\\Models\\User', 1, 'mobile', 'd590a0c71b9cf9d4adb272ea7cd050321bdbbefa6cca04251172bf516e07fafd', '[\"*\"]', '2026-11-30 16:10:11', NULL, '2026-11-30 16:09:54', '2026-11-30 16:10:11'),
(187, 'App\\Models\\User', 1, 'mobile', 'b75c94cc8b2e3799204c03fff364619463d08a889f8cfc3a86ba2e1395d7fb69', '[\"*\"]', '2026-11-30 16:18:38', NULL, '2026-11-30 16:18:27', '2026-11-30 16:18:38'),
(188, 'App\\Models\\User', 1, 'mobile', '9134b067f771c3f4a6fab7593bf9464f72f211006649085edbf7fe46a3137b3e', '[\"*\"]', '2026-12-01 13:45:11', NULL, '2026-11-30 16:23:36', '2026-12-01 13:45:11'),
(189, 'App\\Models\\User', 1, 'mobile', 'de395f91fcda151f1032445040f05bf28f214d7e6227d3a2ecedbbd7c519ab26', '[\"*\"]', '2026-12-01 13:51:56', NULL, '2026-12-01 13:50:16', '2026-12-01 13:51:56'),
(195, 'App\\Models\\User', 1, 'mobile', '980858d815b34731ae0663f35246529aadfd9df6b746ca45d7bdfd7a16a4eb9f', '[\"*\"]', '2026-12-01 14:22:24', NULL, '2026-12-01 14:22:05', '2026-12-01 14:22:24'),
(196, 'App\\Models\\User', 1, 'mobile', '04b5fde2b8afb008a20027b029543e84824391fb96596983e9f56b79208c4229', '[\"*\"]', '2026-12-01 14:42:32', NULL, '2026-12-01 14:41:25', '2026-12-01 14:42:32'),
(197, 'App\\Models\\User', 1, 'mobile', '2b0acc7a4ee5b27e4a0cf3b02e93621ce4d2937f0711f684c17f70236eb39037', '[\"*\"]', '2026-12-01 14:53:19', NULL, '2026-12-01 14:53:13', '2026-12-01 14:53:19'),
(198, 'App\\Models\\User', 1, 'mobile', '3610dc8d5f4d9530ae275e9b1fd495c833e2150d320614b38e110cb50c96ab6d', '[\"*\"]', '2026-12-01 15:02:28', NULL, '2026-12-01 15:01:49', '2026-12-01 15:02:28'),
(199, 'App\\Models\\User', 1, 'mobile', '7594cbff264df6c382e3d42953fa816a283d39788ddb2108942611843e68fb88', '[\"*\"]', '2026-12-01 15:17:51', NULL, '2026-12-01 15:17:46', '2026-12-01 15:17:51'),
(201, 'App\\Models\\User', 1, 'mobile', 'd619e2556c711118850e8a963a90fc5a763b2900228765f3415775d5c66fc4a8', '[\"*\"]', '2026-12-01 15:32:33', NULL, '2026-12-01 15:32:28', '2026-12-01 15:32:33'),
(204, 'App\\Models\\User', 1, 'mobile', 'eeb78b627ca295833e669c986c32e780a2a825477ddb91df4739a0a2f5b2c81a', '[\"*\"]', '2026-12-01 15:53:32', NULL, '2026-12-01 15:51:41', '2026-12-01 15:53:32'),
(205, 'App\\Models\\User', 1, 'mobile', '4f45e8e21f429fe0a31c9bba740a475813a426dfc37bb819ca58019fed10f10b', '[\"*\"]', '2026-12-01 15:59:33', NULL, '2026-12-01 15:58:06', '2026-12-01 15:59:33'),
(206, 'App\\Models\\User', 1, 'mobile', '44ef0b05209dc171d2f8ee69d4992dc667b73e2070a2348cfab2fd051455079f', '[\"*\"]', '2026-12-01 17:00:55', NULL, '2026-12-01 16:58:57', '2026-12-01 17:00:55');

-- --------------------------------------------------------

--
-- Table structure for table `profil_pengguna`
--

CREATE TABLE `profil_pengguna` (
  `user_id` bigint UNSIGNED NOT NULL,
  `nama_lengkap` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `tanggal_efektif_kerja` date DEFAULT NULL,
  `jobdesk` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `departemen` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_profil` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `profil_pengguna`
--

INSERT INTO `profil_pengguna` (`user_id`, `nama_lengkap`, `tanggal_lahir`, `tanggal_efektif_kerja`, `jobdesk`, `departemen`, `foto_profil`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', NULL, '2026-01-01', 'Administrator', 'IT', 'profil/MaHy80rpL4xDnSAWHzAo1chZbOmh7MVeewZXQXXt.png', '2026-11-12 09:02:45', '2026-11-29 11:38:00'),
(2, 'Budi Santoso', NULL, '2026-01-01', 'Staf Operasional', 'LOGISTIC', 'profil/4cJ14A4gLRUPptMilMQgXGTbyYJrWK07QHR0cpJR.png', '2026-11-12 09:02:45', '2026-11-29 11:37:02'),
(3, 'Siti Aminah', NULL, '2026-01-01', 'Staf Keuangan', 'DELIVERY', NULL, '2026-11-12 09:02:46', '2026-11-12 09:02:46'),
(5, 'Asrofil Alwy', NULL, '2026-11-30', 'Operator', 'Logistic', NULL, '2026-11-30 15:50:46', '2026-11-30 15:57:17'),
(6, 'Khannif \'Izuddin', NULL, '2026-12-01', 'Operator', 'Logistic', NULL, '2026-12-01 13:51:36', '2026-12-01 13:51:36');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shift`
--

CREATE TABLE `shift` (
  `shift_id` bigint UNSIGNED NOT NULL,
  `nama_shift` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jam_masuk` time NOT NULL,
  `jam_keluar` time NOT NULL,
  `toleransi_menit` smallint UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shift`
--

INSERT INTO `shift` (`shift_id`, `nama_shift`, `jam_masuk`, `jam_keluar`, `toleransi_menit`, `created_at`, `updated_at`) VALUES
(1, 'Pagi', '07:00:00', '16:06:00', 15, '2026-11-12 09:02:44', '2026-11-12 09:02:44'),
(2, 'Malam', '20:45:00', '06:00:00', 15, '2026-11-12 09:02:44', '2026-11-12 09:02:44');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `absensi`
--
ALTER TABLE `absensi`
  ADD PRIMARY KEY (`absensi_id`),
  ADD UNIQUE KEY `absensi_pengguna_id_tanggal_unique` (`pengguna_id`,`tanggal`),
  ADD KEY `absensi_jadwal_id_foreign` (`jadwal_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `izin`
--
ALTER TABLE `izin`
  ADD PRIMARY KEY (`izin_id`),
  ADD KEY `izin_pengguna_id_foreign` (`pengguna_id`),
  ADD KEY `izin_disetujui_oleh_foreign` (`disetujui_oleh`);

--
-- Indexes for table `jadwal_shift`
--
ALTER TABLE `jadwal_shift`
  ADD PRIMARY KEY (`jadwal_id`),
  ADD UNIQUE KEY `jadwal_shift_pengguna_id_tanggal_unique` (`pengguna_id`,`tanggal`),
  ADD KEY `jadwal_shift_shift_id_foreign` (`shift_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lokasi_perusahaan`
--
ALTER TABLE `lokasi_perusahaan`
  ADD PRIMARY KEY (`lokasi_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `pengguna_nama_pengguna_unique` (`nama_pengguna`),
  ADD KEY `pengguna_lokasi_id_foreign` (`lokasi_id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `profil_pengguna`
--
ALTER TABLE `profil_pengguna`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `shift`
--
ALTER TABLE `shift`
  ADD PRIMARY KEY (`shift_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `absensi`
--
ALTER TABLE `absensi`
  MODIFY `absensi_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `izin`
--
ALTER TABLE `izin`
  MODIFY `izin_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `jadwal_shift`
--
ALTER TABLE `jadwal_shift`
  MODIFY `jadwal_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lokasi_perusahaan`
--
ALTER TABLE `lokasi_perusahaan`
  MODIFY `lokasi_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `user_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=207;

--
-- AUTO_INCREMENT for table `shift`
--
ALTER TABLE `shift`
  MODIFY `shift_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `absensi`
--
ALTER TABLE `absensi`
  ADD CONSTRAINT `absensi_jadwal_id_foreign` FOREIGN KEY (`jadwal_id`) REFERENCES `jadwal_shift` (`jadwal_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `absensi_pengguna_id_foreign` FOREIGN KEY (`pengguna_id`) REFERENCES `pengguna` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `izin`
--
ALTER TABLE `izin`
  ADD CONSTRAINT `izin_disetujui_oleh_foreign` FOREIGN KEY (`disetujui_oleh`) REFERENCES `pengguna` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `izin_pengguna_id_foreign` FOREIGN KEY (`pengguna_id`) REFERENCES `pengguna` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `jadwal_shift`
--
ALTER TABLE `jadwal_shift`
  ADD CONSTRAINT `jadwal_shift_pengguna_id_foreign` FOREIGN KEY (`pengguna_id`) REFERENCES `pengguna` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `jadwal_shift_shift_id_foreign` FOREIGN KEY (`shift_id`) REFERENCES `shift` (`shift_id`) ON DELETE RESTRICT;

--
-- Constraints for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD CONSTRAINT `pengguna_lokasi_id_foreign` FOREIGN KEY (`lokasi_id`) REFERENCES `lokasi_perusahaan` (`lokasi_id`) ON DELETE SET NULL;

--
-- Constraints for table `profil_pengguna`
--
ALTER TABLE `profil_pengguna`
  ADD CONSTRAINT `profil_pengguna_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `pengguna` (`user_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
