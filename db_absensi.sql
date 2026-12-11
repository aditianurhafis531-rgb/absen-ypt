-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 07 Des 2026 pada 18.52
-- Versi server: 10.11.16-MariaDB
-- Versi PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `db_absensi`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_groups_users`
--

CREATE TABLE `auth_groups_users` (
  `id` int(11) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `group` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data untuk tabel `auth_groups_users`
--

INSERT INTO `auth_groups_users` (`id`, `user_id`, `group`, `created_at`) VALUES
(1, 1, 'superadmin', '2026-11-12 00:36:07'),
(2, 1, 'admin', '2026-11-12 00:36:07'),
(3, 2, 'scanner', '2026-11-12 05:12:05'),
(4, 3, 'admin', '2026-11-12 07:39:36');

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_identities`
--

CREATE TABLE `auth_identities` (
  `id` int(11) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `secret` varchar(255) NOT NULL,
  `secret2` varchar(255) DEFAULT NULL,
  `expires` datetime DEFAULT NULL,
  `extra` text DEFAULT NULL,
  `force_reset` tinyint(1) NOT NULL DEFAULT 0,
  `last_used_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data untuk tabel `auth_identities`
--

INSERT INTO `auth_identities` (`id`, `user_id`, `type`, `name`, `secret`, `secret2`, `expires`, `extra`, `force_reset`, `last_used_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'email_password', NULL, 'adminsuper@gmail.com', '$2y$12$u8t5pUBd8N5Nx9XI/7PNdOOuEKcgH0DEpOWD6RkV/XlxcAXKVYZB2', NULL, NULL, 0, '2026-12-07 22:38:18', '2026-11-12 00:36:07', '2026-12-07 22:38:18'),
(2, 2, 'email_password', NULL, 'goat@gmail.com', '$2y$12$CKRGV8ASEtysN1ej/PeSROUhLnwhHxtqz45DLblO93zeMf/fMX4qy', NULL, NULL, 0, '2026-11-12 05:12:34', '2026-11-12 05:12:04', '2026-11-12 05:12:34'),
(3, 3, 'email_password', NULL, 'goattt@gmail.com', '$2y$12$BotF9u2njAJh00tnEO.iXugG3EyR/AgYmXZMBGwUwb2qc5ZRM27HC', NULL, NULL, 0, '2026-11-12 09:27:32', '2026-11-12 07:39:35', '2026-11-12 09:27:32');

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_logins`
--

CREATE TABLE `auth_logins` (
  `id` int(11) UNSIGNED NOT NULL,
  `ip_address` varchar(255) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `id_type` varchar(255) NOT NULL,
  `identifier` varchar(255) NOT NULL,
  `user_id` int(11) UNSIGNED DEFAULT NULL,
  `date` datetime NOT NULL,
  `success` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data untuk tabel `auth_logins`
--

INSERT INTO `auth_logins` (`id`, `ip_address`, `user_agent`, `id_type`, `identifier`, `user_id`, `date`, `success`) VALUES
(1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'adminsuper@gmail.com', 1, '2026-11-12 00:38:48', 1),
(2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'adminsuper@gmail.com', 1, '2026-11-12 04:56:07', 1),
(3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'goat@gmail.com', 2, '2026-11-12 05:12:34', 1),
(4, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'adminsuper@gmail.com', 1, '2026-11-12 05:13:59', 1),
(5, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'goattt@gmail.com', 3, '2026-11-12 07:40:12', 1),
(6, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'adminsuper@gmail.com', 1, '2026-11-12 07:52:59', 1),
(7, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'adminsuper@gmail.com', 1, '2026-11-12 08:15:33', 1),
(8, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'adminsuper@gmail.com', 1, '2026-11-12 09:17:00', 1),
(9, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'goattt@gmail.com', 3, '2026-11-12 09:27:32', 1),
(10, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'adminsuper@gmail.com', 1, '2026-11-12 09:40:29', 1),
(11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'adminsuper@gmail.com', 1, '2026-11-12 13:32:00', 1),
(12, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'adminsuper@gmail.com', 1, '2026-11-12 22:03:11', 1),
(13, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'adminsuper@gmail.com', 1, '2026-11-13 10:49:08', 1),
(14, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'email_password', 'adminsuper@gmail.com', 1, '2026-11-13 15:56:01', 1),
(15, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'email_password', 'adminsuper@gmail.com', 1, '2026-12-07 22:38:18', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_permissions_users`
--

CREATE TABLE `auth_permissions_users` (
  `id` int(11) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `permission` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_remember_tokens`
--

CREATE TABLE `auth_remember_tokens` (
  `id` int(11) UNSIGNED NOT NULL,
  `selector` varchar(255) NOT NULL,
  `hashedValidator` varchar(255) NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `expires` datetime NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_token_logins`
--

CREATE TABLE `auth_token_logins` (
  `id` int(11) UNSIGNED NOT NULL,
  `ip_address` varchar(255) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `id_type` varchar(255) NOT NULL,
  `identifier` varchar(255) NOT NULL,
  `user_id` int(11) UNSIGNED DEFAULT NULL,
  `date` datetime NOT NULL,
  `success` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `general_settings`
--

CREATE TABLE `general_settings` (
  `id` int(11) UNSIGNED NOT NULL,
  `logo` varchar(225) DEFAULT NULL,
  `school_name` varchar(225) DEFAULT 'SMK 1 Indonesia',
  `school_year` varchar(225) DEFAULT '2024/2025',
  `jam_masuk_limit` time DEFAULT '07:00:00',
  `jam_pulang_standard` time DEFAULT '14:00:00',
  `hari_kerja` varchar(30) DEFAULT '1,2,3,4,5',
  `copyright` varchar(225) DEFAULT '© 2025 All rights reserved.'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data untuk tabel `general_settings`
--

INSERT INTO `general_settings` (`id`, `logo`, `school_name`, `school_year`, `jam_masuk_limit`, `jam_pulang_standard`, `hari_kerja`, `copyright`) VALUES
(1, 'uploads/logo/logo_6af4aab4c3d4a2-24426266.jpeg', 'SMK YPT PRINGSEWU', '2025/2026', '07:15:00', '17:30:00', '1,2,3,4,5,6', '© 2026 All rights reserved.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int(11) NOT NULL,
  `batch` int(11) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES
(1, '2020-12-28-223112', 'CodeIgniter\\Shield\\Database\\Migrations\\CreateAuthTables', 'default', 'CodeIgniter\\Shield', 1794418506, 1),
(2, '2021-07-04-041948', 'CodeIgniter\\Settings\\Database\\Migrations\\CreateSettingsTable', 'default', 'CodeIgniter\\Settings', 1794418506, 1),
(3, '2021-11-14-143905', 'CodeIgniter\\Settings\\Database\\Migrations\\AddContextColumn', 'default', 'CodeIgniter\\Settings', 1794418506, 1),
(4, '2023-08-18-000001', 'App\\Database\\Migrations\\CreateJurusanTable', 'default', 'App', 1794418506, 1),
(5, '2023-08-18-000002', 'App\\Database\\Migrations\\CreateKelasTable', 'default', 'App', 1794418506, 1),
(6, '2023-08-18-000003', 'App\\Database\\Migrations\\CreateDB', 'default', 'App', 1794418506, 1),
(7, '2023-08-18-000004', 'App\\Database\\Migrations\\AddSuperadmin', 'default', 'App', 1794418506, 1),
(8, '2024-07-24-083011', 'App\\Database\\Migrations\\GeneralSettings', 'default', 'App', 1794418506, 1),
(9, '2025-12-23-000001', 'App\\Database\\Migrations\\AddRfidToSiswaGuru', 'default', 'App', 1794418507, 1),
(10, '2025-12-23-000002', 'App\\Database\\Migrations\\AddWaliKelasToKelas', 'default', 'App', 1794418507, 1),
(11, '2025-12-24-000001', 'App\\Database\\Migrations\\MigrateIsSuperadminToGroups', 'default', 'App', 1794418507, 1),
(12, '2026-03-07-000001', 'App\\Database\\Migrations\\CreatePerizinanTable', 'default', 'App', 1794418507, 1),
(13, '2026-03-07-000002', 'App\\Database\\Migrations\\AddLateSystemFields', 'default', 'App', 1794418508, 1),
(14, '2026-03-07-000003', 'App\\Database\\Migrations\\CreateHariLiburTable', 'default', 'App', 1794418508, 1),
(15, '2026-03-07-000004', 'App\\Database\\Migrations\\AddJamPulangStandard', 'default', 'App', 1794418508, 1),
(16, '2026-03-07-000005', 'App\\Database\\Migrations\\AddGuruToPerizinan', 'default', 'App', 1794418508, 1),
(17, '2026-03-07-000006', 'App\\Database\\Migrations\\CreateAuditLogsTable', 'default', 'App', 1794418508, 1),
(18, '2026-06-17-000001', 'App\\Database\\Migrations\\AddWorkingDays', 'default', 'App', 1794418508, 1),
(19, '2026-07-20-181246', 'CodeIgniter\\Settings\\Database\\Migrations\\ConvertSqlsrvValueColumn', 'default', 'CodeIgniter\\Settings', 1794418508, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `settings`
--

CREATE TABLE `settings` (
  `id` int(9) NOT NULL,
  `class` varchar(255) NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` text DEFAULT NULL,
  `type` varchar(31) NOT NULL DEFAULT 'string',
  `context` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_audit_logs`
--

CREATE TABLE `tb_audit_logs` (
  `id` int(10) UNSIGNED NOT NULL,
  `id_user` int(10) UNSIGNED DEFAULT NULL,
  `aksi` varchar(255) NOT NULL,
  `tabel` varchar(100) NOT NULL,
  `id_record` int(11) DEFAULT NULL,
  `data_lama` text DEFAULT NULL,
  `data_baru` text DEFAULT NULL,
  `ip_address` varchar(45) NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data untuk tabel `tb_audit_logs`
--

INSERT INTO `tb_audit_logs` (`id`, `id_user`, `aksi`, `tabel`, `id_record`, `data_lama`, `data_baru`, `ip_address`, `created_at`) VALUES
(1, 1, 'Ubah Kehadiran Siswa: Sit down', 'tb_presensi_siswa', 7, '{\"id_presensi\":\"7\",\"id_siswa\":\"40\",\"id_kelas\":\"46\",\"tanggal\":\"2026-11-12\",\"jam_masuk\":\"15:29:10\",\"jam_keluar\":\"15:38:16\",\"id_kehadiran\":\"1\",\"menit_keterlambatan\":\"494\",\"keterangan\":\"\"}', '{\"id_kehadiran\":\"4\",\"jam_masuk\":\"15:29:10\",\"jam_keluar\":\"15:38:16\",\"keterangan\":\"\"}', '::1', '2026-11-12 15:41:34');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_guru`
--

CREATE TABLE `tb_guru` (
  `id_guru` int(11) NOT NULL,
  `nuptk` varchar(24) NOT NULL,
  `nama_guru` varchar(255) NOT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') NOT NULL,
  `alamat` text NOT NULL,
  `no_hp` varchar(32) NOT NULL,
  `unique_code` varchar(64) NOT NULL,
  `rfid_code` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data untuk tabel `tb_guru`
--

INSERT INTO `tb_guru` (`id_guru`, `nuptk`, `nama_guru`, `jenis_kelamin`, `alamat`, `no_hp`, `unique_code`, `rfid_code`) VALUES
(1, '1238435627362735', 'diaz', 'Laki-laki', 'pringsewu', '999999', '7f66ebf8d402a08bc6a7b9bdbcadd261f247dd17cf336ecc7dd1ee4772c8e144', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_hari_libur`
--

CREATE TABLE `tb_hari_libur` (
  `id` int(10) UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_jurusan`
--

CREATE TABLE `tb_jurusan` (
  `id` int(11) UNSIGNED NOT NULL,
  `jurusan` varchar(32) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data untuk tabel `tb_jurusan`
--

INSERT INTO `tb_jurusan` (`id`, `jurusan`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'TJKT', NULL, NULL, NULL),
(2, 'DKV', NULL, NULL, NULL),
(3, 'TKR', NULL, NULL, NULL),
(4, 'TSM', NULL, NULL, NULL),
(5, 'TITL', NULL, NULL, NULL),
(6, 'BDP', NULL, NULL, NULL),
(7, 'TP', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_kehadiran`
--

CREATE TABLE `tb_kehadiran` (
  `id_kehadiran` int(11) NOT NULL,
  `kehadiran` enum('Hadir','Sakit','Izin','Tanpa keterangan') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data untuk tabel `tb_kehadiran`
--

INSERT INTO `tb_kehadiran` (`id_kehadiran`, `kehadiran`) VALUES
(1, 'Hadir'),
(2, 'Sakit'),
(3, 'Izin'),
(4, 'Tanpa keterangan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_kelas`
--

CREATE TABLE `tb_kelas` (
  `id_kelas` int(11) UNSIGNED NOT NULL,
  `tingkat` varchar(10) NOT NULL,
  `id_jurusan` int(11) UNSIGNED NOT NULL,
  `index_kelas` varchar(5) NOT NULL,
  `id_wali_kelas` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data untuk tabel `tb_kelas`
--

INSERT INTO `tb_kelas` (`id_kelas`, `tingkat`, `id_jurusan`, `index_kelas`, `id_wali_kelas`, `created_at`, `updated_at`, `deleted_at`) VALUES
(19, 'X', 7, '1', NULL, NULL, NULL, NULL),
(20, 'X', 7, '2', NULL, NULL, NULL, NULL),
(21, 'X', 5, '1', NULL, NULL, NULL, NULL),
(22, 'X', 3, '1', NULL, NULL, NULL, NULL),
(23, 'X', 3, '2', NULL, NULL, NULL, NULL),
(24, 'X', 3, '3', NULL, NULL, NULL, NULL),
(25, 'X', 3, '4', NULL, NULL, NULL, NULL),
(26, 'X', 3, '5', NULL, NULL, NULL, NULL),
(27, 'X', 3, '6', NULL, NULL, NULL, NULL),
(28, 'X', 1, '1', NULL, NULL, NULL, NULL),
(29, 'X', 1, '2', NULL, NULL, NULL, NULL),
(30, 'X', 1, '3', NULL, NULL, NULL, NULL),
(31, 'X', 1, '4', NULL, NULL, NULL, NULL),
(32, 'X', 4, '1', NULL, NULL, NULL, NULL),
(33, 'X', 4, '2', NULL, NULL, NULL, NULL),
(34, 'X', 4, '3', NULL, NULL, NULL, NULL),
(35, 'X', 4, '4', NULL, NULL, NULL, NULL),
(36, 'X', 2, '1', NULL, NULL, NULL, NULL),
(37, 'X', 2, '2', NULL, NULL, NULL, NULL),
(38, 'XI', 7, '1', NULL, NULL, NULL, NULL),
(39, 'XI', 5, '1', NULL, NULL, NULL, NULL),
(40, 'XI', 3, '1', NULL, NULL, NULL, NULL),
(41, 'XI', 3, '2', NULL, NULL, NULL, NULL),
(42, 'XI', 3, '3', NULL, NULL, NULL, NULL),
(43, 'XI', 3, '4', NULL, NULL, NULL, NULL),
(44, 'XI', 1, '1', NULL, NULL, NULL, NULL),
(45, 'XI', 1, '2', NULL, NULL, NULL, NULL),
(46, 'XI', 1, '3', NULL, NULL, NULL, NULL),
(47, 'XI', 1, '4', NULL, NULL, NULL, NULL),
(48, 'XI', 4, '1', NULL, NULL, NULL, NULL),
(49, 'XI', 4, '2', NULL, NULL, NULL, NULL),
(50, 'XI', 4, '3', NULL, NULL, NULL, NULL),
(51, 'XI', 2, '1', NULL, NULL, NULL, NULL),
(52, 'XII', 7, '1', NULL, NULL, NULL, NULL),
(53, 'XII', 5, '1', NULL, NULL, NULL, NULL),
(54, 'XII', 3, '1', NULL, NULL, NULL, NULL),
(55, 'XII', 3, '2', NULL, NULL, NULL, NULL),
(56, 'XII', 3, '3', NULL, NULL, NULL, NULL),
(57, 'XII', 1, '1', NULL, NULL, NULL, NULL),
(58, 'XII', 1, '2', NULL, NULL, NULL, NULL),
(59, 'XII', 1, '3', NULL, NULL, NULL, NULL),
(60, 'XII', 1, '4', NULL, NULL, NULL, NULL),
(61, 'XII', 4, '1', NULL, NULL, NULL, NULL),
(62, 'XII', 4, '2', NULL, NULL, NULL, NULL),
(63, 'XII', 4, '3', NULL, NULL, NULL, NULL),
(64, 'XII', 2, '1', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_perizinan`
--

CREATE TABLE `tb_perizinan` (
  `id_perizinan` int(11) UNSIGNED NOT NULL,
  `id_siswa` int(11) DEFAULT NULL,
  `id_guru` int(11) DEFAULT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  `tipe_izin` enum('Sakit','Izin') NOT NULL DEFAULT 'Sakit',
  `alasan` text DEFAULT NULL,
  `bukti` varchar(255) DEFAULT NULL,
  `status` enum('Pending','Disetujui','Ditolak') NOT NULL DEFAULT 'Pending',
  `id_petugas` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_presensi_guru`
--

CREATE TABLE `tb_presensi_guru` (
  `id_presensi` int(11) NOT NULL,
  `id_guru` int(11) DEFAULT NULL,
  `tanggal` date NOT NULL,
  `jam_masuk` time DEFAULT NULL,
  `jam_keluar` time DEFAULT NULL,
  `id_kehadiran` int(11) NOT NULL,
  `keterangan` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_presensi_siswa`
--

CREATE TABLE `tb_presensi_siswa` (
  `id_presensi` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `id_kelas` int(11) UNSIGNED DEFAULT NULL,
  `tanggal` date NOT NULL,
  `jam_masuk` time DEFAULT NULL,
  `jam_keluar` time DEFAULT NULL,
  `id_kehadiran` int(11) NOT NULL,
  `menit_keterlambatan` int(11) DEFAULT 0,
  `keterangan` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data untuk tabel `tb_presensi_siswa`
--

INSERT INTO `tb_presensi_siswa` (`id_presensi`, `id_siswa`, `id_kelas`, `tanggal`, `jam_masuk`, `jam_keluar`, `id_kehadiran`, `menit_keterlambatan`, `keterangan`) VALUES
(9, 901, 45, '2026-11-13', '13:03:40', '13:04:12', 1, 348, ''),
(11, 934, 46, '2026-11-13', '16:29:03', '16:29:28', 1, 554, ''),
(12, 918, 46, '2026-11-13', '16:41:21', '16:41:39', 1, 566, ''),
(13, 916, 46, '2026-12-07', '23:42:33', '23:45:24', 1, 987, '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_siswa`
--

CREATE TABLE `tb_siswa` (
  `id_siswa` int(11) NOT NULL,
  `nis` varchar(16) NOT NULL,
  `nama_siswa` varchar(255) NOT NULL,
  `id_kelas` int(11) UNSIGNED NOT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') NOT NULL,
  `no_hp` varchar(32) NOT NULL,
  `poin_pelanggaran` int(11) DEFAULT 0,
  `unique_code` varchar(64) NOT NULL,
  `rfid_code` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data untuk tabel `tb_siswa`
--

INSERT INTO `tb_siswa` (`id_siswa`, `nis`, `nama_siswa`, `id_kelas`, `jenis_kelamin`, `no_hp`, `poin_pelanggaran`, `unique_code`, `rfid_code`) VALUES
(42, '22566', 'ALYSSA TUSSADIAH', 36, 'Perempuan', '087667670823', 0, '6af6994e7017d2-17819835-19273490', NULL),
(43, '22567', 'AMENDA ALVIONITA', 36, 'Perempuan', '088604312390', 0, '6af6994eae53f5-56650817-27462839', NULL),
(44, '22568', 'CAVIN LIDINILLAH SANTOSO', 36, 'Laki-laki', '082027315954', 0, '6af6994eee10a6-40158044-62483274', NULL),
(45, '22569', 'DINDA MAHARANI', 36, 'Perempuan', '088893519889', 0, '6af6994f3235b4-80170435-93171750', NULL),
(46, '22570', 'ELVAIRA AISYAH FANNY', 36, 'Perempuan', '082937290522', 0, '6af6994f68cf38-78605167-41386124', NULL),
(47, '22572', 'FEBRIA NARDYANINGSIH', 36, 'Perempuan', '085270791656', 0, '6af6994f9f71f7-96038347-90818644', NULL),
(48, '22573', 'FIKA YULIA CITRA', 36, 'Perempuan', '081783238273', 0, '6af6994fda9240-88539238-40243316', NULL),
(49, '22574', 'GESHA AMANDA PUTRI', 36, 'Perempuan', '081647526414', 0, '6af6995020f277-10061422-41116684', NULL),
(50, '22575', 'KAYLA NABILA OKTAVIA', 36, 'Perempuan', '084123510177', 0, '6af6995067ab88-71881602-53810141', NULL),
(51, '22576', 'KEYZZA FEBIANA PUTRI', 36, 'Perempuan', '089670738744', 0, '6af69950b55173-30601251-50545347', NULL),
(52, '22577', 'MELATI AYU ANJANI', 36, 'Perempuan', '087646726651', 0, '6af699510bfe70-86765403-66109671', NULL),
(53, '22578', 'MUHAMMAD REVAN ANGGI YANSAH', 36, 'Laki-laki', '084151489636', 0, '6af699515922a0-43267726-79119108', NULL),
(54, '22579', 'NASYA EKA FEBIOLA', 36, 'Perempuan', '085151564514', 0, '6af699519552c3-52069432-71120186', NULL),
(55, '22580', 'NASYWA RULYANA JEHAN', 36, 'Perempuan', '085390841789', 0, '6af69951cbe230-53656452-21226453', NULL),
(56, '22582', 'PUTRA ARIF ARKANANTA', 36, 'Laki-laki', '083132122594', 0, '6af69952129f71-21005072-32218555', NULL),
(57, '22583', 'RAKA ADHITYA', 36, 'Laki-laki', '088803865240', 0, '6af69952590f90-46512557-69411285', NULL),
(58, '22584', 'RAYI LESLYTA PUTRI', 36, 'Perempuan', '085213681418', 0, '6af69952904fb3-06056138-99123379', NULL),
(59, '22585', 'SARI ZULITA', 36, 'Perempuan', '081304677089', 0, '6af69952c7e908-54563017-72555146', NULL),
(60, '22586', 'TAUFIK KUROHMAN', 36, 'Laki-laki', '084587150799', 0, '6af699531317d5-43061661-92398324', NULL),
(61, '22587', 'WINDA SALSABILA', 36, 'Perempuan', '087851741572', 0, '6af6995351db07-33568084-69180259', NULL),
(62, '22588', 'ZIVI LIA ANA TASYA', 36, 'Perempuan', '089610432064', 0, '6af69953889ce8-24111466-80236191', NULL),
(63, '22032', 'AFDHAL CANDRA YAGNAVALKYA', 19, 'Laki-laki', '083746317213', 0, '6af6a64fc8cab4-20691435-17324781', NULL),
(64, '22033', 'ALAZAR JIDDAN MAULANA', 19, 'Laki-laki', '089697354961', 0, '6af6a650085de8-62370318-17230680', NULL),
(65, '22034', 'ALIF AFANDI', 19, 'Laki-laki', '082181241943', 0, '6af6a6503701d1-49634985-75524051', NULL),
(66, '22035', 'ANGGER PUTRA RAMADHAN', 19, 'Laki-laki', '081958682846', 0, '6af6a650623780-58355288-15849003', NULL),
(67, '22036', 'AUDRIE MAULIDIANO', 19, 'Laki-laki', '084163119785', 0, '6af6a6508d5cf9-58308977-83939847', NULL),
(68, '22037', 'BERNANDO APRIYANSAH', 19, 'Laki-laki', '089963334018', 0, '6af6a650b9bca4-58407035-48468470', NULL),
(69, '22038', 'BHIMA ARTHA ADHIRA', 19, 'Laki-laki', '082812140441', 0, '6af6a650e58f15-11933445-55340618', NULL),
(70, '22039', 'DANANG AHMAD MAULANA', 19, 'Laki-laki', '081127978094', 0, '6af6a6512d5ce0-03091539-52737161', NULL),
(71, '22040', 'DANU VEDA TAMA', 19, 'Laki-laki', '081939042955', 0, '6af6a6515a89d5-30304982-67611068', NULL),
(72, '22041', 'DIMAS WAHYU RAMADHAN', 19, 'Laki-laki', '089703905715', 0, '6af6a651883cd0-28801102-36399557', NULL),
(73, '22042', 'FARHAN PRASTIO', 19, 'Laki-laki', '087635473142', 0, '6af6a651b88381-51803887-53337215', NULL),
(74, '22043', 'FAUZAN ALI MUBBAROK', 19, 'Laki-laki', '086241752544', 0, '6af6a651e3b332-88620134-58728370', NULL),
(75, '22044', 'KEVIN GUSTI ALFAHRI', 19, 'Laki-laki', '087825844140', 0, '6af6a6522138c4-48816364-52583759', NULL),
(76, '22045', 'MUHAMAD FAZRI', 19, 'Laki-laki', '084460967357', 0, '6af6a652533031-01493457-92535566', NULL),
(77, '22046', 'MUHAMMAD SHIHQUL WAFA', 19, 'Laki-laki', '088293453178', 0, '6af6a6527e42d7-79551488-92731202', NULL),
(78, '22047', 'PRABU ARJUNA DWI PANGGA', 19, 'Laki-laki', '086756332150', 0, '6af6a652af2275-22331061-20110347', NULL),
(79, '22048', 'WISNU PRASETYO', 19, 'Laki-laki', '081667779376', 0, '6af6a652dd4bb5-33656644-83144548', NULL),
(80, '22049', 'YOHANES ADIL TAMA FLORIDA', 19, 'Laki-laki', '082445662585', 0, '6af6a65315d8f2-14619906-57801620', NULL),
(81, '22050', 'AFIF FAHRI PRATAMA', 20, 'Laki-laki', '085693307665', 0, '6af6a65343cae8-93892182-97410360', NULL),
(82, '22051', 'ANDHIKA NAUFAL SANTOSO', 20, 'Laki-laki', '085710360983', 0, '6af6a6536e68d4-28125013-92894912', NULL),
(83, '22052', 'BAYU SUTHA ADIPRANA', 20, 'Laki-laki', '088934927891', 0, '6af6a653985a26-42130916-65647089', NULL),
(84, '22053', 'FAQIH IRWANSYAH', 20, 'Laki-laki', '087887950851', 0, '6af6a653c938f0-52961570-45536177', NULL),
(85, '22054', 'FARID AL FARIZZI', 20, 'Laki-laki', '084466589567', 0, '6af6a653f37913-45168396-68057813', NULL),
(86, '22055', 'FATHIR SUKMA ALGHANI', 20, 'Laki-laki', '088429141456', 0, '6af6a6542d9ad7-57250629-44521721', NULL),
(87, '22056', 'FIANDO ABI PUTRA', 20, 'Laki-laki', '083303082117', 0, '6af6a6545d1069-14902902-97572502', NULL),
(88, '22057', 'HABIB NIZAM FAIQ', 20, 'Laki-laki', '082625792787', 0, '6af6a654877939-08903654-77608744', NULL),
(89, '22058', 'ILHAM MAULANA', 20, 'Laki-laki', '087665963761', 0, '6af6a654b536b4-64492366-35852210', NULL),
(90, '22059', 'INDRI CAHYANI', 20, 'Perempuan', '088995970241', 0, '6af6a654e03020-87369384-65406745', NULL),
(91, '22060', 'IZAM RAFAEL', 20, 'Laki-laki', '083479708607', 0, '6af6a6551ebad8-31063803-38474016', NULL),
(92, '22061', 'JAJANG ADI PERMANA', 20, 'Laki-laki', '084026113008', 0, '6af6a65549b2c1-70681522-20937114', NULL),
(93, '22062', 'KEYLA ALISA QOTRUNADA', 20, 'Perempuan', '089786748825', 0, '6af6a655780386-93151115-74567801', NULL),
(94, '22063', 'KHAIRI DIANTO', 20, 'Laki-laki', '085728765136', 0, '6af6a655a21ff2-73167314-47535732', NULL),
(95, '22064', 'KHALIFATURROHIM', 20, 'Laki-laki', '086488854841', 0, '6af6a655ce6473-02079005-93140399', NULL),
(96, '22065', 'M.ALWI NAJIB', 20, 'Laki-laki', '082566942273', 0, '6af6a6560a4a77-73729370-81531109', NULL),
(97, '22066', 'MUHAMMAD ALFAREZ', 20, 'Laki-laki', '086884882440', 0, '6af6a6563883a7-06705696-20114882', NULL),
(98, '22067', 'MUHAMMAD NASUHA', 20, 'Laki-laki', '083783290795', 0, '6af6a65663a289-51154504-49273816', NULL),
(99, '22068', 'MUHAMAD SAFI ALFARIZI', 20, 'Laki-laki', '084131575764', 0, '6af6a6568fedc6-35143032-84597028', NULL),
(100, '22069', 'RANGGA GENTA PRANATA', 20, 'Laki-laki', '085996775663', 0, '6af6a656bb0954-67528971-89764064', NULL),
(101, '22070', 'RESTU IRVANDI', 20, 'Laki-laki', '086924716023', 0, '6af6a656e521a0-33716132-52322927', NULL),
(102, '22071', 'REZA KURNIYAWAN', 20, 'Laki-laki', '083392080953', 0, '6af6a6571c4a10-10384797-45929641', NULL),
(103, '22072', 'YOHANES DANANG KRISTIANO', 20, 'Laki-laki', '088235363119', 0, '6af6a65746fd51-09865850-14111132', NULL),
(104, '22299', 'MUAMMAR RAHMAN', 20, 'Laki-laki', '084332894265', 0, '6af6a6577775c8-53021607-65269715', NULL),
(105, '22073', 'ADNAN ALFATIH', 21, 'Laki-laki', '086649827836', 0, '6af6a657a82924-27473677-49081582', NULL),
(106, '22074', 'AKBAR INSAN PAMILIH', 21, 'Laki-laki', '082149938334', 0, '6af6a657d89a86-75426086-55852373', NULL),
(107, '22075', 'ALAN JUANSYAH', 21, 'Laki-laki', '082351531223', 0, '6af6a65814c887-24917525-43917068', NULL),
(108, '22076', 'ANDIKA DWI SAPUTRA', 21, 'Laki-laki', '088110054933', 0, '6af6a65843a648-89807575-85032628', NULL),
(109, '22077', 'ARYADI RIZKY PANGESTU', 21, 'Laki-laki', '082970753705', 0, '6af6a6586e5a50-35361967-66585952', NULL),
(110, '22078', 'BINTANG PRATAMA', 21, 'Laki-laki', '082137651678', 0, '6af6a6589976e7-44066184-31311673', NULL),
(111, '22079', 'DEAZ BINTANG DIJAYA', 21, 'Laki-laki', '087805745017', 0, '6af6a658c3dad3-61028768-85051318', NULL),
(112, '22080', 'ERLANGGA PRATAMA', 21, 'Laki-laki', '087010379415', 0, '6af6a658ee9694-15870163-77032803', NULL),
(113, '22081', 'FAJRI RAFA AL FARIZQY', 21, 'Laki-laki', '085284391408', 0, '6af6a6592f2561-87960218-39607988', NULL),
(114, '22082', 'FARIZ HAKIM ALFARIZI', 21, 'Laki-laki', '087483366056', 0, '6af6a6595cf268-96453293-17746525', NULL),
(115, '22083', 'FATHIR DARUL ARQAM', 21, 'Laki-laki', '081470939445', 0, '6af6a65987b816-53922835-82036614', NULL),
(116, '22084', 'FATHIR MUZAKQI', 21, 'Laki-laki', '083694860228', 0, '6af6a659b2fef9-20133780-92205861', NULL),
(117, '22085', 'FIRMAN RAHMADDANNY', 21, 'Laki-laki', '085567816720', 0, '6af6a659df72f1-47047572-48804523', NULL),
(118, '22086', 'IBRAHIM MOUSSA JENAR', 21, 'Laki-laki', '089573276057', 0, '6af6a65a1c9493-58735558-20173312', NULL),
(119, '22087', 'M. DEKI APRIANSYAH', 21, 'Laki-laki', '087567496105', 0, '6af6a65a4753a3-80847943-94809429', NULL),
(120, '22088', 'MIKAIL RAFLI ABRAR NAJIB', 21, 'Laki-laki', '089639245200', 0, '6af6a65aa8a872-20503838-24070866', NULL),
(121, '22089', 'MUHAMMAD AKMAL ASSIDIQ', 21, 'Laki-laki', '084095476665', 0, '6af6a65ad84ec5-97443693-76646027', NULL),
(122, '22090', 'MUHAMMAD ARUNA', 21, 'Laki-laki', '088047877267', 0, '6af6a65b112a35-00589137-65946107', NULL),
(123, '22091', 'NOVA SETIAWAN', 21, 'Laki-laki', '085774080233', 0, '6af6a65b3cde03-93503248-14937409', NULL),
(124, '22092', 'RAFFASYA NAUFAL PRADIPTA', 21, 'Laki-laki', '082867302554', 0, '6af6a65b6b98f4-13089562-88524985', NULL),
(125, '22093', 'RAKA PRASETIYO', 21, 'Laki-laki', '082948728483', 0, '6af6a65b98dd18-68047594-43639955', NULL),
(126, '22581', 'NUR RAHMA AISA', 21, 'Perempuan', '084919706735', 0, '6af6a65bf0ca21-60871312-52284156', NULL),
(127, '22094', 'ADINATA BAGAS SAPUTRA', 22, 'Laki-laki', '085951406973', 0, '6af6a65c3257f6-51337356-24468416', NULL),
(128, '22095', 'ALDO NOSSE', 22, 'Laki-laki', '084274958945', 0, '6af6a65c60f9f3-15500096-20591024', NULL),
(129, '22096', 'ARDHANIS LUTHFI RAMADHAN', 22, 'Laki-laki', '089592390865', 0, '6af6a65c8a1cb6-49932305-24164416', NULL),
(130, '22097', 'ARIF FATUR ROHMAN', 22, 'Laki-laki', '086687206971', 0, '6af6a65cb9f6a7-15249866-92406238', NULL),
(131, '22098', 'ASEP PUJA PRATAMA', 22, 'Laki-laki', '081083651970', 0, '6af6a65ce47cf1-95207142-80251159', NULL),
(132, '22099', 'BIZAKI QUINNATA', 22, 'Laki-laki', '089285415473', 0, '6af6a65d1d61e6-57680492-10984782', NULL),
(133, '22100', 'DAFFA ADLI ABYAN', 22, 'Laki-laki', '082320763135', 0, '6af6a65d47ae52-28284760-98234984', NULL),
(134, '22101', 'DAFFA BAGUS PRAYOGI', 22, 'Laki-laki', '081248786714', 0, '6af6a65d71efe4-41740436-24570209', NULL),
(135, '22102', 'DANIEL GIBRIAN AL FURQON', 22, 'Laki-laki', '085067116918', 0, '6af6a65da3d0e9-42008701-85269135', NULL),
(136, '22103', 'DAVA BAGUS PRATAMA', 22, 'Laki-laki', '089957813353', 0, '6af6a65dcf2b40-95199623-48169216', NULL),
(137, '22104', 'ENRICO OKTAVIANTO', 22, 'Laki-laki', '084289233844', 0, '6af6a65e07a9f2-27597593-42837285', NULL),
(138, '22105', 'FAQIH ABDILLAH', 22, 'Laki-laki', '083361388464', 0, '6af6a65e343905-83874129-67216710', NULL),
(139, '22106', 'FARHAN LUMBU AKHIR', 22, 'Laki-laki', '086633778586', 0, '6af6a65e5ef460-60704432-56982775', NULL),
(140, '22107', 'FINKO APRILIANO', 22, 'Laki-laki', '088086172302', 0, '6af6a65e8ded57-49440545-41213221', NULL),
(141, '22108', 'FITO DWI SAPUTRA', 22, 'Laki-laki', '087517938612', 0, '6af6a65ebe8c92-85582105-81524099', NULL),
(142, '22109', 'HEZEKIELL DEVIN AULIANO WIJAYA', 22, 'Laki-laki', '081519709079', 0, '6af6a65ee94171-84770372-44451944', NULL),
(143, '22110', 'ILKHAMI MAWLANA', 22, 'Laki-laki', '081965067727', 0, '6af6a65f28f4e3-71679683-84076607', NULL),
(144, '22111', 'IQBAL MAULANA', 22, 'Laki-laki', '082452066459', 0, '6af6a65f568295-18371245-19205027', NULL),
(145, '22112', 'IRHAM ADLY HAKIM', 22, 'Laki-laki', '081945826486', 0, '6af6a65f82a944-94197482-38664722', NULL),
(146, '22113', 'JENNUDIN', 22, 'Laki-laki', '089894847574', 0, '6af6a65fb1db21-72365294-88415782', NULL),
(147, '22114', 'MARCHEL DAVA MAULANA', 22, 'Laki-laki', '083710566582', 0, '6af6a65fddc649-24292379-24839378', NULL),
(148, '22115', 'MUHAMAD FIKRI ASNAWI', 22, 'Laki-laki', '081983297492', 0, '6af6a6601d5241-31951230-47701626', NULL),
(149, '22116', 'MUHAMMAD ASSRIL NABAWI', 22, 'Laki-laki', '084888749350', 0, '6af6a66049ac19-08499809-30230900', NULL),
(150, '22117', 'MUHAMMAD FADHLAN AL AZIZ', 22, 'Laki-laki', '088987073217', 0, '6af6a6607bf8c9-25894363-84789566', NULL),
(151, '22118', 'MUHAMMAD FARIZ ALFARIZI', 22, 'Laki-laki', '089894264595', 0, '6af6a660a69a90-57173975-93246597', NULL),
(152, '22119', 'MUHAMMAD TAUFIK SYAHPUTRA', 22, 'Laki-laki', '086317189421', 0, '6af6a660d1a9d2-17238568-20269365', NULL),
(153, '22120', 'MUHAMMAD YAFI ATHALLAH', 22, 'Laki-laki', '088168204967', 0, '6af6a6610e0e19-89218377-79425815', NULL),
(154, '22121', 'NIZAM RAMADHANI PRATAMA', 22, 'Laki-laki', '083030106617', 0, '6af6a6613ada91-41226937-57362163', NULL),
(155, '22122', 'RAFFI SANCES', 22, 'Laki-laki', '088664882079', 0, '6af6a661689aa9-88864617-44019647', NULL),
(156, '22123', 'RIFQI KURNIAWAN', 22, 'Laki-laki', '088763140509', 0, '6af6a66193ed49-32140657-86011877', NULL),
(157, '22124', 'RISKI ANDREANSYAH', 22, 'Laki-laki', '081817804383', 0, '6af6a661c12ca5-57928086-77352360', NULL),
(158, '22125', 'RIZKY RAMADHAN', 22, 'Laki-laki', '087146318035', 0, '6af6a661f15289-49075910-28451649', NULL),
(159, '22126', 'STEVAN YUDISTIRA', 22, 'Laki-laki', '087114223633', 0, '6af6a6622c4fc6-92701260-22863738', NULL),
(160, '22127', 'TAUFIQ RAMADHANI', 22, 'Laki-laki', '084131356954', 0, '6af6a66255fa70-32272700-75368696', NULL),
(161, '22128', 'WIDI SAPUTRA', 22, 'Laki-laki', '081422701550', 0, '6af6a66282f8d4-48077191-17540154', NULL),
(162, '22129', 'YOGA ERLINDO PRADIKA', 22, 'Laki-laki', '084700855390', 0, '6af6a662ae82c6-74625224-46733976', NULL),
(163, '22130', 'ABI AL MUHAZIBI', 23, 'Laki-laki', '082067970820', 0, '6af6a662d99659-68684867-24019513', NULL),
(164, '22131', 'AFIF KUMARA DZAKI KHOIRULLOH', 23, 'Laki-laki', '082926780541', 0, '6af6a66315a904-96045645-70159306', NULL),
(165, '22132', 'AGIL FITRAR RAMADHAN', 23, 'Laki-laki', '082811967841', 0, '6af6a663456b01-34146417-50528703', NULL),
(166, '22133', 'ANDI SAPUTRA', 23, 'Laki-laki', '086491309593', 0, '6af6a6636f8a28-48182684-55408767', NULL),
(167, '22134', 'ARAFI GHAFIRIZ ZAMBI', 23, 'Laki-laki', '084965395580', 0, '6af6a6639a3464-45292094-75229962', NULL),
(168, '22135', 'AZIZ BAHTIAR', 23, 'Laki-laki', '083363629219', 0, '6af6a663c56046-64757608-78931625', NULL),
(169, '22136', 'AZRIL IZAM PUTRA BRAMASTA', 23, 'Laki-laki', '089807209816', 0, '6af6a663f0b0b7-40509651-41612977', NULL),
(170, '22137', 'BAGAS SAPUTRA', 23, 'Laki-laki', '084590711152', 0, '6af6a6642a0695-41782397-30895121', NULL),
(171, '22138', 'BILLY AKHMAD FAUZI', 23, 'Laki-laki', '085161807235', 0, '6af6a66454f8e5-41786563-56088989', NULL),
(172, '22139', 'DAMA WARDANA', 23, 'Laki-laki', '084645120421', 0, '6af6a6647f7fe0-52907946-57890747', NULL),
(173, '22140', 'DAVIN TEGAR PRATAMA', 23, 'Laki-laki', '086009268066', 0, '6af6a664aa7d46-76178802-13234955', NULL),
(174, '22141', 'HAFID RIDWAN', 23, 'Laki-laki', '087380780055', 0, '6af6a664d749a4-24732299-71050884', NULL),
(175, '22142', 'JASTIN JOVIANSYAH', 23, 'Laki-laki', '081251837136', 0, '6af6a665137d98-89985576-80705904', NULL),
(176, '22143', 'LEONARDUS MARULITUA AMBARITA', 23, 'Laki-laki', '082627677155', 0, '6af6a6654540e6-35254282-97704280', NULL),
(177, '22144', 'LUTFI HADIANSYAH', 23, 'Laki-laki', '089526836552', 0, '6af6a66570b1d3-17234237-48340486', NULL),
(178, '22145', 'M.AZWAN FAHRI MAULANA', 23, 'Laki-laki', '087249213370', 0, '6af6a6659b6f43-16931434-81124611', NULL),
(179, '22146', 'M.KEYSA KAKA ARDANA', 23, 'Laki-laki', '088380507338', 0, '6af6a665c80c22-90684556-89199863', NULL),
(180, '22147', 'MUHAMAD AINUN LUTHFI', 23, 'Laki-laki', '081664847319', 0, '6af6a66600d828-24252423-56227148', NULL),
(181, '22148', 'MUHAMMAD ARRASYID', 23, 'Laki-laki', '082274350418', 0, '6af6a66632c506-72544909-71612538', NULL),
(182, '22149', 'MUHAMMAD ARYADILLAH', 23, 'Laki-laki', '085160575046', 0, '6af6a6665e0d11-32462342-48077312', NULL),
(183, '22150', 'MUHAMMAD GILANG ALAMSYAH', 23, 'Laki-laki', '083328710672', 0, '6af6a666894080-09209494-86659199', NULL),
(184, '22151', 'MUHAMMAD HAKIKI ALFAQI', 23, 'Laki-laki', '088507497883', 0, '6af6a666b3d144-76730810-56862275', NULL),
(185, '22152', 'MUHAMMAD PUTRA SATRIA GUTAMA', 23, 'Laki-laki', '081245522987', 0, '6af6a666df9f09-74167635-92637778', NULL),
(186, '22153', 'MUHAMAD ZAKI ALFARIZKI', 23, 'Laki-laki', '087803990970', 0, '6af6a667186b32-29324049-83417000', NULL),
(187, '22154', 'OLIVE AULIA PUTRI', 23, 'Perempuan', '081676168421', 0, '6af6a66743d450-36523096-46326276', NULL),
(188, '22155', 'RADIKA DELVIN AFRIZAL', 23, 'Laki-laki', '081798112150', 0, '6af6a66774e6d8-44256288-93588796', NULL),
(189, '22156', 'REHAN AL GHIFARI', 23, 'Laki-laki', '083555656321', 0, '6af6a6679efd44-39456796-15525951', NULL),
(190, '22157', 'RENDI PERDANA', 23, 'Laki-laki', '086305160342', 0, '6af6a667c928d6-50470600-55392343', NULL),
(191, '22158', 'REZA ARVIANSYAH', 23, 'Laki-laki', '083553440342', 0, '6af6a668023b52-32678729-50067032', NULL),
(192, '22159', 'RIDO PRASETIAWAN', 23, 'Laki-laki', '083660223333', 0, '6af6a668373e92-64750287-12837601', NULL),
(193, '22160', 'RIFKI RAMADHAN', 23, 'Laki-laki', '087540301973', 0, '6af6a668677173-20048163-38741776', NULL),
(194, '22161', 'RIZKIA AMALIA', 23, 'Perempuan', '089309500117', 0, '6af6a668932f74-43257547-55379520', NULL),
(195, '22162', 'SATRIA PETRA RAFFASYA', 23, 'Laki-laki', '088370987661', 0, '6af6a668c8c920-43487070-13021670', NULL),
(196, '22163', 'VALENTINUS MIKO PRABOWO', 23, 'Laki-laki', '086320115677', 0, '6af6a66900cbb8-04004463-31194752', NULL),
(197, '22164', 'VICKY PRABOWO', 23, 'Laki-laki', '082699887270', 0, '6af6a6692eeba9-32634580-14436035', NULL),
(198, '22165', 'WILDAN RADHITAMA', 23, 'Laki-laki', '086583444930', 0, '6af6a66960f672-01168286-59523263', NULL),
(199, '22166', 'ZAHRA ALIYA BELLA', 23, 'Perempuan', '081311570307', 0, '6af6a6698b2b82-21565126-79767858', NULL),
(200, '22167', 'ACHRUL RAMDHAN PRATAMA', 24, 'Laki-laki', '085278201677', 0, '6af6a669b96d12-44143681-61926343', NULL),
(201, '22168', 'ADIL ADRYANO PRAKASA', 24, 'Laki-laki', '089904586976', 0, '6af6a669e50938-70956728-41254536', NULL),
(202, '22169', 'AKHMAD HIKMAL ALIFFIANSYAH', 24, 'Laki-laki', '082139027119', 0, '6af6a66a2370b2-76401682-18439482', NULL),
(203, '22170', 'AQIF QUENZHA', 24, 'Laki-laki', '089303285822', 0, '6af6a66a54d691-64160322-56851070', NULL),
(204, '22171', 'ARGA FADIL PAMUNGKAS', 24, 'Laki-laki', '084783282817', 0, '6af6a66a85af48-88224462-89909573', NULL),
(205, '22172', 'BAYU FERNANDO', 24, 'Laki-laki', '084776436931', 0, '6af6a66ab92248-38675520-13750149', NULL),
(206, '22173', 'BINTANG DITYA ANJANI', 24, 'Laki-laki', '086882074066', 0, '6af6a66ae8f221-25904558-50383212', NULL),
(207, '22174', 'BOBY LUTHFI ALFANDO', 24, 'Laki-laki', '085972484792', 0, '6af6a66b2b2830-35633250-39464076', NULL),
(208, '22175', 'DANANG FABRIZIO', 24, 'Laki-laki', '088316648259', 0, '6af6a66b573989-72241676-64061922', NULL),
(209, '22176', 'DAVA RADITYA RAMADHAN', 24, 'Laki-laki', '089623534576', 0, '6af6a66b842557-53200651-83346083', NULL),
(210, '22177', 'DEVAREL RAVA SAPUTRA', 24, 'Laki-laki', '083849232839', 0, '6af6a66bb1a522-34897128-70884392', NULL),
(211, '22178', 'DIKI PRATAMA', 24, 'Laki-laki', '085871743247', 0, '6af6a66bdde3a6-46056928-42495993', NULL),
(212, '22179', 'DZIKRI AWALLI PRIAMBUDI', 24, 'Laki-laki', '083376077463', 0, '6af6a66c1bc664-34414078-56402558', NULL),
(213, '22180', 'FAHMI RAMADANI', 24, 'Laki-laki', '086464693977', 0, '6af6a66c494297-97484067-32429349', NULL),
(214, '22181', 'FATIH AL- AZKA', 24, 'Laki-laki', '083597724331', 0, '6af6a66c7a4049-78753104-98930100', NULL),
(215, '22182', 'FIQIH ARDIANSYAH', 24, 'Laki-laki', '088377088167', 0, '6af6a66caabb35-51761258-28261269', NULL),
(216, '22183', 'IBNU MAZA', 24, 'Laki-laki', '087393195616', 0, '6af6a66cd65262-02360929-16992873', NULL),
(217, '22184', 'IQBAL DWI MAULANA', 24, 'Laki-laki', '084633987776', 0, '6af6a66d0f3559-21890104-70089514', NULL),
(218, '22185', 'JOKO ZHIDAN ERWANSYAH', 24, 'Laki-laki', '089986353481', 0, '6af6a66d3a7bd7-11513602-84053249', NULL),
(219, '22186', 'M.FADLI SETIA DARMA', 24, 'Laki-laki', '082188332531', 0, '6af6a66d65bba9-81829179-78788775', NULL),
(220, '22187', 'M.HOERUL UMAM', 24, 'Laki-laki', '085310195918', 0, '6af6a66d9516c7-24040645-22582386', NULL),
(221, '22188', 'M.KHADAFI JUANDA', 24, 'Laki-laki', '084311931853', 0, '6af6a66dbfb664-68869292-83817293', NULL),
(222, '22189', 'MUHAMMAD AZMI', 24, 'Laki-laki', '082125089309', 0, '6af6a66df21c82-88081009-95044176', NULL),
(223, '22190', 'MUHAMMAD RAFA', 24, 'Laki-laki', '088478529823', 0, '6af6a66e341ad9-14720441-97727621', NULL),
(224, '22191', 'MUHAMMAD RAFFI TRIANANDA', 24, 'Laki-laki', '081041531046', 0, '6af6a66e5ec755-63967875-56970621', NULL),
(225, '22192', 'MUHAMMAD RAIHAN MAULANA', 24, 'Laki-laki', '084882343658', 0, '6af6a66e8a0d31-50618010-55044211', NULL),
(226, '22193', 'MUHAMMAD RIKI AFFANDI', 24, 'Laki-laki', '083343292475', 0, '6af6a66eb4d566-47344472-27190638', NULL),
(227, '22194', 'MUHAMMAD ROIS', 24, 'Laki-laki', '088879525611', 0, '6af6a66ee5eed4-95556209-24004190', NULL),
(228, '22195', 'NAUFAL FALI ASYAFIQ', 24, 'Laki-laki', '085931025271', 0, '6af6a66f1eb353-64953118-25581428', NULL),
(229, '22196', 'NOVRINAL ADE SAPUTRA', 24, 'Laki-laki', '081547374338', 0, '6af6a66f4a56e7-24166030-32824220', NULL),
(230, '22197', 'RAFA JUAN PRATAMA', 24, 'Laki-laki', '086618926823', 0, '6af6a66f740f37-53588334-91065638', NULL),
(231, '22198', 'RAFI HANDIKA', 24, 'Laki-laki', '084696689457', 0, '6af6a66f9ea121-38314083-63619611', NULL),
(232, '22199', 'RAFI RAMADANI', 24, 'Laki-laki', '089155819200', 0, '6af6a66fc9f980-85479623-28351654', NULL),
(233, '22200', 'RAFLI ANGGA SAPUTRA', 24, 'Laki-laki', '085736462531', 0, '6af6a67001a041-68625226-87106096', NULL),
(234, '22201', 'RIFAI WIHADI', 24, 'Laki-laki', '084993808565', 0, '6af6a670341ff7-46205920-76455507', NULL),
(235, '22202', 'RIZKI SANDI KURNIAWAN', 24, 'Laki-laki', '084713453204', 0, '6af6a6705f7015-29753372-66763277', NULL),
(236, '22203', 'RONAL ARDI SAPUTRA', 24, 'Laki-laki', '084482238042', 0, '6af6a670988178-61362196-11546377', NULL),
(237, '22204', 'ADE IRAWAN', 25, 'Laki-laki', '089080621072', 0, '6af6a670d53942-30606514-62575227', NULL),
(238, '22205', 'AFIF IMTIYAZUL HAQQUE', 25, 'Laki-laki', '081106456634', 0, '6af6a671135538-09476749-76703766', NULL),
(239, '22206', 'AFNAN WAFI', 25, 'Laki-laki', '089292791081', 0, '6af6a671499233-07397498-27833380', NULL),
(240, '22207', 'ALIF ARIA GUNA', 25, 'Laki-laki', '084482141802', 0, '6af6a671747344-64408210-72345015', NULL),
(241, '22208', 'ALIYAN DIRA', 25, 'Laki-laki', '082145921803', 0, '6af6a6719faf45-69739725-82565930', NULL),
(242, '22209', 'ARFIN BAYU PRATAMA', 25, 'Laki-laki', '085759234471', 0, '6af6a671cc5ab3-31186600-37107735', NULL),
(243, '22210', 'ARLAN PUTRA UTAMA', 25, 'Laki-laki', '084745927824', 0, '6af6a67206d088-69864074-22855476', NULL),
(244, '22211', 'AZZRIL DANIL YUKARDO', 25, 'Laki-laki', '088982597239', 0, '6af6a672307637-03870519-76135573', NULL),
(245, '22212', 'BRITO KURNIAWAN', 25, 'Laki-laki', '081955345537', 0, '6af6a672641f21-40988769-89010305', NULL),
(246, '22213', 'CHELVIN SAPUTRA', 25, 'Laki-laki', '087271954644', 0, '6af6a6728e1763-31627438-94962524', NULL),
(247, '22214', 'DIMAS', 25, 'Laki-laki', '081977515194', 0, '6af6a672b855a8-58519928-22635973', NULL),
(248, '22215', 'ELSAF RAFA RAMADHAN', 25, 'Laki-laki', '089691572571', 0, '6af6a672e4d726-54003841-45177104', NULL),
(249, '22216', 'FAHDIL AJI PRATAMA', 25, 'Laki-laki', '086124453431', 0, '6af6a6731f92b8-58511726-59880478', NULL),
(250, '22217', 'FAJRIZKY CHANDRA WIBOWO', 25, 'Laki-laki', '086704841644', 0, '6af6a6734a2100-54699844-15223355', NULL),
(251, '22218', 'FAQIH HAYATUDIN', 25, 'Laki-laki', '084712367625', 0, '6af6a673741863-63497577-96407430', NULL),
(252, '22219', 'FELIXS ARNESTA', 25, 'Laki-laki', '086493800024', 0, '6af6a673a3f453-60093425-85415782', NULL),
(253, '22220', 'HAFIZ YUDHA PRATAMA', 25, 'Laki-laki', '087597996327', 0, '6af6a673ce6650-43311410-59314565', NULL),
(254, '22221', 'IRVAN FATIH HUMAIDI', 25, 'Laki-laki', '085033992825', 0, '6af6a67433b269-92515693-43708786', NULL),
(255, '22222', 'M. MAULANA FAJRUL RAHMAN', 25, 'Laki-laki', '089462806178', 0, '6af6a67460d046-91710434-38817467', NULL),
(256, '22223', 'M.DAWAM SUNANI AHMAD', 25, 'Laki-laki', '082140169349', 0, '6af6a6748e3430-33275263-43497165', NULL),
(257, '22224', 'M.KAFI AL PARIJI', 25, 'Laki-laki', '087161404428', 0, '6af6a674b86a60-67623339-98078359', NULL),
(258, '22225', 'M.NOWFAND FADHILLA', 25, 'Laki-laki', '086642201119', 0, '6af6a674e39ae5-16494322-11836142', NULL),
(259, '22226', 'MUHAMAD AL FAREGI', 25, 'Laki-laki', '083196545325', 0, '6af6a6751f8c11-13642353-69660325', NULL),
(260, '22227', 'MUHAMMAD RAMDHAN', 25, 'Laki-laki', '083476426797', 0, '6af6a67549dcf4-49633775-56728299', NULL),
(261, '22228', 'RADITYA GALVA FADILLAH', 25, 'Laki-laki', '082094024844', 0, '6af6a675750d36-68217773-55419887', NULL),
(262, '22229', 'REFTYAS ANJU MULANDO', 25, 'Laki-laki', '088339176912', 0, '6af6a6759fd7c0-53267119-22042221', NULL),
(263, '22230', 'RAFKA NOVANKA SAPUTRA', 25, 'Laki-laki', '089597198563', 0, '6af6a675ce8bb1-66565764-72925296', NULL),
(264, '22231', 'REFI APRIANSYAH', 25, 'Laki-laki', '083880327491', 0, '6af6a6760b06b4-85395227-25275078', NULL),
(265, '22232', 'RENDI', 25, 'Laki-laki', '086859286614', 0, '6af6a676376929-44525819-53694043', NULL),
(266, '22233', 'REYFAN PRATAMA', 25, 'Laki-laki', '084642197907', 0, '6af6a67662dcd1-43054364-93618768', NULL),
(267, '22234', 'REZA NURDIANSYAH', 25, 'Laki-laki', '087049001493', 0, '6af6a676971a20-33541154-58451062', NULL),
(268, '22235', 'REZA RAHMADANI', 25, 'Laki-laki', '081546696950', 0, '6af6a676c25dd1-38954805-51455514', NULL),
(269, '22236', 'SAHRUL RIDHO ROMADHON', 25, 'Laki-laki', '089333798503', 0, '6af6a676ecdc11-91684293-37377792', NULL),
(270, '22237', 'YUKAFI MAZIDA', 25, 'Laki-laki', '084877520294', 0, '6af6a6772e87b4-32192802-64941968', NULL),
(271, '22238', 'ZAQI RAHMATUL KHAQ', 25, 'Laki-laki', '086587537178', 0, '6af6a6775a5ba5-64427515-46435280', NULL),
(272, '22239', 'ZALFA JAYA SAPUTRA', 25, 'Laki-laki', '085296710795', 0, '6af6a6778af257-22781906-95661700', NULL),
(273, '22240', 'ABYAN AFRA ALKHAIRIL', 26, 'Laki-laki', '083746317213', 0, '6af6a677bb9ee2-60564667-60501016', NULL),
(274, '22241', 'ADITYA SAPUTRA PRATAMA', 26, 'Laki-laki', '089697354961', 0, '6af6a677e5c040-49507311-27217767', NULL),
(275, '22242', 'AFGAN RAMADHAN', 26, 'Laki-laki', '082181241943', 0, '6af6a6781dece7-21742212-18074623', NULL),
(276, '22243', 'ALIF RAHMANUL HAKIM', 26, 'Laki-laki', '081958682846', 0, '6af6a6784abb62-32498620-39275412', NULL),
(277, '22244', 'ANUNG ANGGARA SETIA TUHU', 26, 'Laki-laki', '084163119785', 0, '6af6a6787948a6-13735105-97555166', NULL),
(278, '22245', 'AZHAR MUBAROK ALFARIZHI', 26, 'Laki-laki', '089963334018', 0, '6af6a678a67a63-15252807-51326290', NULL),
(279, '22246', 'BAGUS WIBISONO', 26, 'Laki-laki', '082812140441', 0, '6af6a678d0f955-69964513-54583765', NULL),
(280, '22247', 'DAVIN DANNISWARA', 26, 'Laki-laki', '081127978094', 0, '6af6a6790a0949-76845082-24285451', NULL),
(281, '22248', 'FAIZ KHAIRUL ARKAN', 26, 'Laki-laki', '081939042955', 0, '6af6a6793a8071-99723555-43610102', NULL),
(282, '22249', 'FARHAN AZIS ALFATAWI', 26, 'Laki-laki', '089703905715', 0, '6af6a6796ab3a8-56039622-56941028', NULL),
(283, '22250', 'INDRA ALYANSAH', 26, 'Laki-laki', '087635473142', 0, '6af6a679955a45-16580207-63081125', NULL),
(284, '22251', 'IRSYAD FATIH ARROYAN', 26, 'Laki-laki', '086241752544', 0, '6af6a679c1c848-61685976-98437638', NULL),
(285, '22252', 'KEFIN FIRNANDO', 26, 'Laki-laki', '087825844140', 0, '6af6a679ec2783-97073518-10000498', NULL),
(286, '22253', 'KENZI DINOV ALGHOZALE', 26, 'Laki-laki', '084460967357', 0, '6af6a67a2ade77-63630100-49682541', NULL),
(287, '22254', 'M.RAAIHAN AKBAR', 26, 'Laki-laki', '088293453178', 0, '6af6a67a550837-15500972-23208586', NULL),
(288, '22255', 'MAHESA HAFIZH PRATAMA', 26, 'Laki-laki', '086756332150', 0, '6af6a67a7ff727-74970741-54984653', NULL),
(289, '22256', 'MUHAMAD NAUFAL YUANDHITO', 26, 'Laki-laki', '081667779376', 0, '6af6a67aaac4b2-03769499-25075914', NULL),
(290, '22257', 'MUHAMAD RIZKY SAPUTRA', 26, 'Laki-laki', '082445662585', 0, '6af6a67ad8b3a9-85576447-41772392', NULL),
(291, '22258', 'MUHAMMAD RAFA', 26, 'Laki-laki', '085693307665', 0, '6af6a67b113376-90138119-88822525', NULL),
(292, '22259', 'NOVENDRA AGUNG PANGESTU', 26, 'Laki-laki', '085710360983', 0, '6af6a67b40c004-19497066-81598696', NULL),
(293, '22260', 'NUR ALAM SYAH PAMUKTI', 26, 'Laki-laki', '088934927891', 0, '6af6a67b6df7d2-96845823-65774331', NULL),
(294, '22261', 'NUZUL IBNU RIFANDO', 26, 'Laki-laki', '087887950851', 0, '6af6a67b9821b6-50393682-33677248', NULL),
(295, '22262', 'RAIHAN AL FARID', 26, 'Laki-laki', '084466589567', 0, '6af6a67bc91a91-73221863-10954114', NULL),
(296, '22263', 'RESTU AKBAR KAPINDO', 26, 'Laki-laki', '088429141456', 0, '6af6a67c06f000-69568646-51321218', NULL),
(297, '22264', 'RIAN ANGGA SAPUTRA', 26, 'Laki-laki', '083303082117', 0, '6af6a67c32adf5-94521724-76478666', NULL),
(298, '22265', 'RIDHO DWI SAPUTRA', 26, 'Laki-laki', '082625792787', 0, '6af6a67c5cc841-82439711-44106762', NULL),
(299, '22266', 'RIFKI ILHAM SAPUTRA', 26, 'Laki-laki', '087665963761', 0, '6af6a67c8d6378-06090176-24636617', NULL),
(300, '22267', 'RICKY RAHMAT AFRIANTO', 26, 'Laki-laki', '088995970241', 0, '6af6a67cb7f2d8-03199234-94833152', NULL),
(301, '22268', 'RIKI ARDIANSYAH', 26, 'Laki-laki', '083479708607', 0, '6af6a67ce2e961-39733712-69373798', NULL),
(302, '22269', 'WAHYU RAMADHAN', 26, 'Laki-laki', '084026113008', 0, '6af6a67d1f2eb2-29850049-31243081', NULL),
(303, '22270', 'YOGA PRIYANTO', 26, 'Laki-laki', '089786748825', 0, '6af6a67d4c8631-12020954-75267480', NULL),
(304, '22271', 'ZAIDAAN FADLURROHMAN WENDY', 26, 'Laki-laki', '085728765136', 0, '6af6a67d786770-22711567-12953636', NULL),
(305, '22272', 'ZIDANE ADITIYA', 26, 'Laki-laki', '086488854841', 0, '6af6a67da366f0-45531054-81101060', NULL),
(306, '22620', 'FADIL ABDUL ROHMAN', 26, 'Laki-laki', '082566942273', 0, '6af6a67dcea0a4-16494350-31282340', NULL),
(307, '22273', 'ABEL NARENDRA RADITYA', 27, 'Laki-laki', '086884882440', 0, '6af6a67e07dc26-71187950-56044923', NULL),
(308, '22274', 'ADAM SETIAWAN', 27, 'Laki-laki', '083783290795', 0, '6af6a67e334fd0-23923055-90474448', NULL),
(309, '22275', 'ADILA PUTRA PRATAMA', 27, 'Laki-laki', '084131575764', 0, '6af6a67e5d8998-44494127-77579254', NULL),
(310, '22276', 'AJI BAROKAH WIJAYA', 27, 'Laki-laki', '085996775663', 0, '6af6a67e8f1945-56357694-25592112', NULL),
(311, '22277', 'ALDI PANGESTU', 27, 'Laki-laki', '086924716023', 0, '6af6a67eb9a270-49287238-57886768', NULL),
(312, '22278', 'ALIYA BAGUS SATRIYOJI', 27, 'Laki-laki', '083392080953', 0, '6af6a67eeb9ed3-41526649-61288634', NULL),
(313, '22279', 'AZAM ALFARU', 27, 'Laki-laki', '088235363119', 0, '6af6a67f24afd1-23544394-78046046', NULL),
(314, '22280', 'BAGUS WINARKO', 27, 'Laki-laki', '084332894265', 0, '6af6a67f4f89f5-54303528-57948674', NULL),
(315, '22281', 'BILAL SABIK ALAMSYAH', 27, 'Laki-laki', '086649827836', 0, '6af6a67f7a2723-31356046-54720270', NULL),
(316, '22282', 'DAVIT MAULANA FIDIN', 27, 'Laki-laki', '082149938334', 0, '6af6a67fa456e4-19360534-36785290', NULL),
(317, '22283', 'DIMAS ALFAHRIZI', 27, 'Laki-laki', '082351531223', 0, '6af6a67fd55ae1-80632757-46770337', NULL),
(318, '22284', 'DWIKI PUTRA PERDANA', 27, 'Laki-laki', '088110054933', 0, '6af6a680134c65-02933401-82719730', NULL),
(319, '22285', 'ENGGAR SAUQI ALFADLI', 27, 'Laki-laki', '082970753705', 0, '6af6a68042da14-24052585-36414820', NULL),
(320, '22286', 'ERFAN MAULANA RAFANSYAH', 27, 'Laki-laki', '082137651678', 0, '6af6a6806dd0e4-85212618-64466442', NULL),
(321, '22287', 'FADHILLAH MUZHAFFAR', 27, 'Laki-laki', '087805745017', 0, '6af6a680987176-81245519-16866960', NULL),
(322, '22288', 'FADLY PUTRA ARDHANA', 27, 'Laki-laki', '087010379415', 0, '6af6a680c3f467-04737784-80155849', NULL),
(323, '22289', 'FAIZ FAHRIZAL', 27, 'Laki-laki', '085284391408', 0, '6af6a680eec596-05164830-16313837', NULL),
(324, '22290', 'FAIZ SETIAWAN', 27, 'Laki-laki', '087483366056', 0, '6af6a68126ab85-27212369-77662352', NULL),
(325, '22291', 'FAJRIN INDRA YATNA', 27, 'Laki-laki', '081470939445', 0, '6af6a681531246-76614560-98855915', NULL),
(326, '22292', 'FALEN MENOZA', 27, 'Laki-laki', '083694860228', 0, '6af6a68180f764-58273854-25608686', NULL),
(327, '22293', 'FIRMAN ADITYA', 27, 'Laki-laki', '085567816720', 0, '6af6a681abb163-95879843-81475236', NULL),
(328, '22294', 'ILHAM MALIK SAPUTRA', 27, 'Laki-laki', '089573276057', 0, '6af6a681d5bf03-28215713-49137708', NULL),
(329, '22295', 'M. ZAYYID ZIDDAN', 27, 'Laki-laki', '087567496105', 0, '6af6a68210c3f4-65749572-69986971', NULL),
(330, '22296', 'M.IQBAL NUR ALIF', 27, 'Laki-laki', '089639245200', 0, '6af6a6823c4883-29705160-20453227', NULL),
(331, '22297', 'MARFELL YANU ALFARIZ', 27, 'Laki-laki', '084095476665', 0, '6af6a68267b3e1-75017835-71567903', NULL),
(332, '22298', 'MASHA FABIANO', 27, 'Laki-laki', '088047877267', 0, '6af6a68293d1d7-84020689-53296317', NULL),
(333, '22300', 'MUHAMAD FIKRI', 27, 'Laki-laki', '085774080233', 0, '6af6a682bfebb6-37001602-14794173', NULL),
(334, '22301', 'MUHAMAD IHSAN HABIBI', 27, 'Laki-laki', '082867302554', 0, '6af6a682ea1f48-36662675-40668689', NULL),
(335, '22302', 'MUHAMAD ITSNAN FAIZ', 27, 'Laki-laki', '082948728483', 0, '6af6a68325b275-80667856-58873808', NULL),
(336, '22303', 'MUHAMMAD ASGA SAPUTRA', 27, 'Laki-laki', '084919706735', 0, '6af6a6834fad83-60715346-69672535', NULL),
(337, '22304', 'RAFA BILY  BASTIAN', 27, 'Laki-laki', '083615507143', 0, '6af6a6837aeb82-52288347-44671397', NULL),
(338, '22305', 'RAFA RIDHO PRATAMA', 27, 'Laki-laki', '085951406973', 0, '6af6a683a728d6-76106151-30580762', NULL),
(339, '22306', 'REVAN FAHMI ROSYID', 27, 'Laki-laki', '084274958945', 0, '6af6a683d160b7-15938210-52097060', NULL),
(340, '22307', 'RIDHO RAHMADANI', 27, 'Laki-laki', '089592390865', 0, '6af6a68409bdd6-62183533-51846349', NULL),
(341, '22308', 'RIFKI KHOIRUL AMRI', 27, 'Laki-laki', '086687206971', 0, '6af6a684363d34-83330623-51869768', NULL),
(342, '22309', 'VINCENT RIFAEL AGEVAN', 27, 'Laki-laki', '081083651970', 0, '6af6a684653d13-05954624-29766212', NULL),
(343, '22310', 'AKIS FITRIYANI', 28, 'Perempuan', '089285415473', 0, '6af6a684916a33-04644810-81054824', NULL),
(344, '22311', 'ANJAR MUHAMAT RISKI', 28, 'Laki-laki', '082320763135', 0, '6af6a684bcd0e8-83798294-54971023', NULL),
(345, '22312', 'AURELLYA AGUSTIN', 28, 'Perempuan', '081248786714', 0, '6af6a684e7f012-65237226-22062722', NULL),
(346, '22313', 'BELLA PUSPITASARI', 28, 'Perempuan', '085067116918', 0, '6af6a685213528-40305624-65058996', NULL),
(347, '22314', 'CAHYA PUTRI', 28, 'Perempuan', '089957813353', 0, '6af6a6854d77a5-95908855-25536969', NULL),
(348, '22315', 'CHALCA BILLA AMELIA PUTRI', 28, 'Perempuan', '084289233844', 0, '6af6a685788d67-94465480-55668074', NULL),
(349, '22316', 'DAFA FADHILAH', 28, 'Laki-laki', '083361388464', 0, '6af6a685a80a28-67996989-41156382', NULL),
(350, '22317', 'FARIZ ALDIANSYAH', 28, 'Laki-laki', '086633778586', 0, '6af6a685dbc4e6-91742728-75963274', NULL),
(351, '22318', 'FIKRI PUTRA PRATAMA', 28, 'Laki-laki', '088086172302', 0, '6af6a68618e939-00242458-32207177', NULL),
(352, '22319', 'GISELA NATASYA AZALIYAH', 28, 'Perempuan', '087517938612', 0, '6af6a686486fe4-16284501-12664655', NULL),
(353, '22320', 'IKE AYU AMANDA', 28, 'Perempuan', '081519709079', 0, '6af6a68676f9f0-38940293-51975111', NULL),
(354, '22321', 'INTAN SYAH PUTRI', 28, 'Perempuan', '081965067727', 0, '6af6a686a6f557-36168439-87745087', NULL),
(355, '22322', 'IRFAN YUDISTIA PRATAMA', 28, 'Laki-laki', '082452066459', 0, '6af6a686d1de85-52575153-51655247', NULL),
(356, '22323', 'LILYS NUR HIDAYATI', 28, 'Perempuan', '081945826486', 0, '6af6a6870a2c41-85652370-69128734', NULL),
(357, '22324', 'LULU AZA SAFIRA', 28, 'Perempuan', '089894847574', 0, '6af6a687359086-27836652-61528006', NULL),
(358, '22325', 'M. ARYA ZULFANI', 28, 'Laki-laki', '083710566582', 0, '6af6a68760c742-45308053-64832461', NULL),
(359, '22326', 'M.HAFIDZ ALFIANSYAH', 28, 'Laki-laki', '081983297492', 0, '6af6a6878c1573-13374613-35154429', NULL),
(360, '22327', 'MUHAMMAD HABIB ALBI', 28, 'Laki-laki', '084888749350', 0, '6af6a687b9c1c5-81345244-66511750', NULL),
(361, '22328', 'MUHAMMAD KAPI ALFARIJ', 28, 'Laki-laki', '088987073217', 0, '6af6a687e4ccb9-13531963-55542559', NULL),
(362, '22329', 'MUHAMMAD MUADZINUN NIAM', 28, 'Laki-laki', '089894264595', 0, '6af6a6882238a7-28963102-52968881', NULL),
(363, '22330', 'MUHAMMAD RASHI BINTANG', 28, 'Laki-laki', '086317189421', 0, '6af6a6884dc570-22799222-70452686', NULL),
(364, '22331', 'NADINE FERSAL AISYAH', 28, 'Perempuan', '088168204967', 0, '6af6a688785008-88307206-95612872', NULL),
(365, '22332', 'NAIRA REGINA PUTRI', 28, 'Perempuan', '083030106617', 0, '6af6a688aa4fe3-33262408-21923431', NULL),
(366, '22333', 'NUR ROHMA', 28, 'Perempuan', '088664882079', 0, '6af6a688dd27d5-79654980-20390852', NULL),
(367, '22334', 'RAHMA KHUROTUN NISAI', 28, 'Perempuan', '088763140509', 0, '6af6a689165969-18683417-90977637', NULL),
(368, '22335', 'RESYA SYABRINA', 28, 'Perempuan', '081817804383', 0, '6af6a689486028-07327298-79157424', NULL),
(369, '22336', 'RIO NUROHMAN', 28, 'Laki-laki', '087146318035', 0, '6af6a689728206-12833337-68533520', NULL),
(370, '22337', 'SYALWA DESKIZA AZZAHRA', 28, 'Perempuan', '087114223633', 0, '6af6a6899cc571-10630234-45983808', NULL),
(371, '22338', 'VALENTINA AULIA FEBRIANA', 28, 'Perempuan', '084131356954', 0, '6af6a689c8d027-16544688-20281298', NULL),
(372, '22339', 'WHATFA DZAFIRA TUS SALWA', 28, 'Perempuan', '081422701550', 0, '6af6a68a024d15-21359992-57975649', NULL),
(373, '22340', 'ZAHWA NALA HANA', 28, 'Perempuan', '084700855390', 0, '6af6a68a2eaa14-47507554-66720773', NULL),
(374, '22341', 'AHMAD APRIANTO', 29, 'Laki-laki', '082067970820', 0, '6af6a68a586339-18734013-66320025', NULL),
(375, '22342', 'ARDAN JUWANTARA', 29, 'Laki-laki', '082926780541', 0, '6af6a68a82edb7-99937866-68582485', NULL),
(376, '22343', 'BAYU REZA PRAYOGA', 29, 'Laki-laki', '082811967841', 0, '6af6a68aad9188-72314986-91105565', NULL),
(377, '22344', 'DAFFA AL KHAIR', 29, 'Laki-laki', '086491309593', 0, '6af6a68ad83c53-02304096-28436616', NULL),
(378, '22345', 'DAMAR ADI IRAWAN', 29, 'Laki-laki', '084965395580', 0, '6af6a68b0fe313-31538924-12324489', NULL),
(379, '22346', 'DINDA NILAM SARI', 29, 'Perempuan', '083363629219', 0, '6af6a68b3a7b65-78401138-46183238', NULL),
(380, '22347', 'FAREL ARIFYANDO', 29, 'Laki-laki', '089807209816', 0, '6af6a68b655054-10246636-35151448', NULL),
(381, '22348', 'GABRYELA ASTRI CAHRISA', 29, 'Perempuan', '084590711152', 0, '6af6a68b9125e2-96780258-66859969', NULL),
(382, '22349', 'IKA FAJAR SEPTIANA', 29, 'Perempuan', '085161807235', 0, '6af6a68bbc8978-11675759-69910602', NULL),
(383, '22350', 'ILHAM AKBAR PRATAMA', 29, 'Laki-laki', '084645120421', 0, '6af6a68be6c996-16000801-52122417', NULL),
(384, '22351', 'JINGGA RAYA PUSPITA', 29, 'Perempuan', '086009268066', 0, '6af6a68c2184f2-07431452-54328739', NULL),
(385, '22352', 'JUNI ALDI WIBOWO', 29, 'Laki-laki', '087380780055', 0, '6af6a68c4bfe13-85100104-77718470', NULL),
(386, '22353', 'LILIANA ZALIANTI', 29, 'Perempuan', '081251837136', 0, '6af6a68c762a95-18568287-85289692', NULL),
(387, '22354', 'LUTHFIA SYAHFIQO NABILA', 29, 'Perempuan', '082627677155', 0, '6af6a68cb856a6-81506906-53610142', NULL),
(388, '22355', 'MICHAEL OWEN ZEFANYA', 29, 'Laki-laki', '089526836552', 0, '6af6a68ce2e771-76106223-39158929', NULL),
(389, '22356', 'MITA ANGGRAINI', 29, 'Perempuan', '087249213370', 0, '6af6a68e6bc667-47135794-31074966', NULL),
(390, '22357', 'MUHAMMAD AULIA RAHMAN', 29, 'Laki-laki', '088380507338', 0, '6af6a68e9d0049-27803699-68388718', NULL),
(391, '22358', 'NAUFAL AMRULLAH', 29, 'Laki-laki', '081664847319', 0, '6af6a68fdd9c13-27306793-25309661', NULL),
(392, '22359', 'RASTI TRI YULIANI', 29, 'Perempuan', '082274350418', 0, '6af6a691461c79-74231969-95420065', NULL),
(393, '22360', 'RIFKY REZA WARDANA', 29, 'Laki-laki', '085160575046', 0, '6af6a6919abd32-26534441-58895607', NULL),
(394, '22361', 'ROMDHON ARRAFI', 29, 'Laki-laki', '083328710672', 0, '6af6a691e5f501-14149183-49849934', NULL),
(395, '22362', 'SALSABILA', 29, 'Perempuan', '088507497883', 0, '6af6a693801de9-37343321-29680814', NULL),
(396, '22363', 'SATRIA NOVA YANNA', 29, 'Laki-laki', '081245522987', 0, '6af6a693d367e2-64250203-30346118', NULL),
(397, '22364', 'SELFI OKTA RIANI', 29, 'Laki-laki', '087803990970', 0, '6af6a694105f03-16288065-37079847', NULL),
(398, '22365', 'SERINA AMALIA', 29, 'Perempuan', '081676168421', 0, '6af6a6943b1668-87936038-48930268', NULL),
(399, '22366', 'YUSUF SUBOWO', 29, 'Laki-laki', '081798112150', 0, '6af6a694660275-06237820-25712088', NULL),
(400, '22367', 'ZIE KAISAN AL AZZAM', 29, 'Laki-laki', '083555656321', 0, '6af6a6957cd1b7-18675997-61100296', NULL),
(401, '22616+', 'ALFIAN HADI DARMAWAN', 29, 'Laki-laki', '086305160342', 0, '6af6a695b40da8-55039460-73725593', NULL),
(402, '22617+', 'QEY SYARAH', 29, 'Perempuan', '083553440342', 0, '6af6a695e3c7b8-69437877-65221539', NULL),
(403, '22368', 'ABELITA BUNGA ANGREYANI', 30, 'Perempuan', '083660223333', 0, '6af6a6961bf522-48314286-79601650', NULL),
(404, '22369', 'ADJI FAIZ', 30, 'Laki-laki', '087540301973', 0, '6af6a6964663a7-46041686-90727401', NULL),
(405, '22370', 'AFIFAH INDAH ANANTA', 30, 'Perempuan', '089309500117', 0, '6af6a6967567e5-78558946-73345021', NULL),
(406, '22371', 'AKBAR NAFASA AL MUTABAHIR', 30, 'Laki-laki', '088370987661', 0, '6af6a696a188d9-70684622-97028335', NULL),
(407, '22372', 'AMELYA AZZAHRA', 30, 'Perempuan', '086320115677', 0, '6af6a696cc6cb2-27552771-90296642', NULL),
(408, '22373', 'ANDIKA ALFARIZHI PRATAMA', 30, 'Laki-laki', '082699887270', 0, '6af6a69706ce30-45256601-92468456', NULL),
(409, '22374', 'ASYFIA HAWA RAMADHANI', 30, 'Perempuan', '086583444930', 0, '6af6a697355f65-27556606-48531413', NULL),
(410, '22375', 'ATIKA RAHMA ZAHIRA', 30, 'Perempuan', '081311570307', 0, '6af6a697639ec1-59049068-86689273', NULL),
(411, '22376', 'AZIZZ HANI SAGITA', 30, 'Perempuan', '085278201677', 0, '6af6a697956549-66314027-11882699', NULL),
(412, '22377', 'DAFA ZAINUR RIZKI', 30, 'Laki-laki', '089904586976', 0, '6af6a697c05bd0-36176768-68497865', NULL),
(413, '22378', 'DAVIN SAVVA SAPUTRA', 30, 'Laki-laki', '082139027119', 0, '6af6a697eb5b35-23984769-28793658', NULL),
(414, '22379', 'DENIS NUR ARDIANSYAH', 30, 'Laki-laki', '089303285822', 0, '6af6a698268cb9-05175124-78800169', NULL),
(415, '22380', 'DEVIN ALFIANO', 30, 'Laki-laki', '084783282817', 0, '6af6a6985101e3-65019926-24624010', NULL),
(416, '22381', 'DURROTUN JANAH', 30, 'Perempuan', '084776436931', 0, '6af6a6987caa59-37014669-32007854', NULL),
(417, '22382', 'DYAH AYU JWITA', 30, 'Perempuan', '086882074066', 0, '6af6a698ae2986-03905288-26386490', NULL),
(418, '22383', 'EKO WAHYU NUGROHO', 30, 'Laki-laki', '085972484792', 0, '6af6a698ddb350-17385642-71740216', NULL),
(419, '22384', 'ERLINDA SILVIA PUTRI', 30, 'Perempuan', '088316648259', 0, '6af6a699163324-81753972-97072814', NULL),
(420, '22385', 'FAIZAL ALFARIZKI', 30, 'Laki-laki', '089623534576', 0, '6af6a69941f527-30728585-43949859', NULL),
(421, '22386', 'FATTAHUL MUBAROK', 30, 'Laki-laki', '083849232839', 0, '6af6a6996d5ed1-78411882-18958652', NULL),
(422, '22387', 'HANIZA ALMIRA RENATA', 30, 'Perempuan', '085871743247', 0, '6af6a6999ad414-61703911-86707354', NULL),
(423, '22388', 'KEYLA ELYSIA', 30, 'Perempuan', '083376077463', 0, '6af6a699c71c92-08787538-51211814', NULL),
(424, '22389', 'LILA SEPTIANA', 30, 'Perempuan', '086464693977', 0, '6af6a699f3e881-36793154-88323487', NULL),
(425, '22390', 'MIKHAELA CRISTABEL', 30, 'Perempuan', '083597724331', 0, '6af6a69a410f16-97632924-75129096', NULL),
(426, '22391', 'MUHAMMAD OZHIL', 30, 'Laki-laki', '088377088167', 0, '6af6a69a6c4164-12439952-38076371', NULL),
(427, '22392', 'MUHAMMAD SLAMET IRWANDI YUSUF', 30, 'Laki-laki', '087393195616', 0, '6af6a69a9b9251-52254824-15243189', NULL),
(428, '22393', 'NAFA AULIA PUTRI', 30, 'Perempuan', '084633987776', 0, '6af6a69acb67c0-66779617-22779406', NULL),
(429, '22394', 'NILAM PUSPITA', 30, 'Perempuan', '089986353481', 0, '6af6a69b04ece6-37567686-14514877', NULL),
(430, '22395', 'RAFI FADIL HERLINDO', 30, 'Laki-laki', '082188332531', 0, '6af6a69b33fa21-21210392-62873137', NULL),
(431, '22396', 'RAHMAD NUR ADITYA', 30, 'Laki-laki', '085310195918', 0, '6af6a69b636bd3-72687845-78944142', NULL),
(432, '22397', 'RAUDYA TUZZAHRA RAMADHANI', 30, 'Perempuan', '084311931853', 0, '6af6a69b8f43a1-04174751-88778330', NULL),
(433, '22398', 'REZA GALIH PRATAMA', 30, 'Laki-laki', '082125089309', 0, '6af6a69bbda5a6-73539031-44673581', NULL),
(434, '22399', 'SEPTIA SRI AYU NINGRUM', 30, 'Perempuan', '088478529823', 0, '6af6a69be8a424-19073510-64031394', NULL),
(435, '22400', 'AJI PURBA KUSUMA', 31, 'Laki-laki', '081041531046', 0, '6af6a69c215f92-11336827-76083361', NULL),
(436, '22401', 'ALEXS DEPY YANSYAH', 31, 'Laki-laki', '084882343658', 0, '6af6a69c4b8ff1-00974924-42352190', NULL),
(437, '22402', 'ALFIN  ZIDAN FAQIH', 31, 'Laki-laki', '083343292475', 0, '6af6a69c75e9a9-30307157-38276279', NULL),
(438, '22403', 'ANIS MUTHIA LATHIFAH', 31, 'Perempuan', '088879525611', 0, '6af6a69ca04ed5-47121894-87508749', NULL),
(439, '22404', 'AQMALVIN MUNANDA ALVINO', 31, 'Laki-laki', '085931025271', 0, '6af6a69cca4167-82938509-90953772', NULL),
(440, '22405', 'ATHAYA NAYANG PERTIWI', 31, 'Perempuan', '081547374338', 0, '6af6a69d005090-62192149-37065505', NULL),
(441, '22406', 'BINTANG ADZKIA KHAIRUNNISA', 31, 'Perempuan', '086618926823', 0, '6af6a69d2d7944-38146936-22031251', NULL),
(442, '22407', 'DAVIN VANESA PUTRA', 31, 'Laki-laki', '084696689457', 0, '6af6a69d577425-29374831-14875204', NULL),
(443, '22408', 'FRASITKA ADELIA PUTRI', 31, 'Perempuan', '089155819200', 0, '6af6a69d829712-55966152-71178883', NULL),
(444, '22409', 'KANIA ADELIA PUTRI', 31, 'Perempuan', '085736462531', 0, '6af6a69dadbe91-91981987-88647134', NULL),
(445, '22410', 'KEVIN NANDA SETIAWAN', 31, 'Laki-laki', '084993808565', 0, '6af6a69dddfc62-12522746-34944471', NULL),
(446, '22411', 'LEORA CHALYSTA ALFIANI', 31, 'Perempuan', '084713453204', 0, '6af6a69e1c9753-04994647-82138558', NULL),
(447, '22412', 'LUTFIA GIAN ARIANI', 31, 'Perempuan', '084482238042', 0, '6af6a69e4efa81-40881719-89958610', NULL),
(448, '22413', 'M. NANDA HANISUL FADLY', 31, 'Laki-laki', '089080621072', 0, '6af6a69e7a34d0-40804177-49327285', NULL),
(449, '22414', 'M.ALDI RENATA', 31, 'Laki-laki', '081106456634', 0, '6af6a69ea79222-28730307-18414385', NULL),
(450, '22415', 'M.HAIDAR BASYASYAR HILMI', 31, 'Laki-laki', '089292791081', 0, '6af6a69ed5de52-74523839-22780272', NULL),
(451, '22416', 'M.MUAMMAR KHADAFI', 31, 'Laki-laki', '084482141802', 0, '6af6a69f10c360-48213370-17275224', NULL),
(452, '22417', 'MUHAMMAD IHSAN', 31, 'Laki-laki', '082145921803', 0, '6af6a69f42bab6-78682428-70146535', NULL),
(453, '22418', 'MUHAMMAD RIDHO RIFAI', 31, 'Laki-laki', '085759234471', 0, '6af6a69f726323-10381574-76441432', NULL),
(454, '22419', 'NIKO AFRILIAN', 31, 'Laki-laki', '084745927824', 0, '6af6a69f9d4d12-05927579-92103027', NULL),
(455, '22420', 'NIWA KASIH LIHAWA', 31, 'Perempuan', '088982597239', 0, '6af6a69fc8c141-90687557-66098566', NULL),
(456, '22421', 'RAFI ADNAN FATAN', 31, 'Laki-laki', '081955345537', 0, '6af6a6a0024ac6-83233486-68883020', NULL),
(457, '22422', 'REVAN ALFAREZY', 31, 'Laki-laki', '087271954644', 0, '6af6a6a0343d44-00548234-98680673', NULL),
(458, '22423', 'SALSABILA NUR AZIZA', 31, 'Perempuan', '081977515194', 0, '6af6a6a062c934-76008023-82251320', NULL),
(459, '22424', 'SENANDUNG RINDU', 31, 'Perempuan', '089691572571', 0, '6af6a6a092b3e0-12473008-35712285', NULL),
(460, '22425', 'SYAHFA MESHAAL GHANI', 31, 'Laki-laki', '086124453431', 0, '6af6a6a0bf3844-15687174-78325476', NULL),
(461, '22426', 'VANESA NAURA RIYADI', 31, 'Perempuan', '086704841644', 0, '6af6a6a0ef0e94-98973823-37068171', NULL),
(462, '22427', 'VIKTOR ASYA AKBAR', 31, 'Laki-laki', '084712367625', 0, '6af6a6a12a7055-48068489-76692082', NULL),
(463, '22428', 'ZAHRA ALYA NABILA', 31, 'Perempuan', '086493800024', 0, '6af6a6a15b28a6-80506861-71442769', NULL),
(464, '22429', 'ZAKIE MUHAMMAD ABDILLAH', 31, 'Laki-laki', '087597996327', 0, '6af6a6a185a8a9-97638291-49876678', NULL),
(465, '22430', 'AFRIZAL MIFTAH', 32, 'Laki-laki', '085033992825', 0, '6af6a6a1afbc31-87441757-67032775', NULL),
(466, '22431', 'AHMAD DWI ALBANI', 32, 'Laki-laki', '089462806178', 0, '6af6a6a1ddede3-22024931-24531178', NULL),
(467, '22432', 'ALAZIZ AHMAD HABIBI', 32, 'Laki-laki', '082140169349', 0, '6af6a6a21661b2-38231751-79378063', NULL),
(468, '22433', 'ALFAREA ANGGA REVANO', 32, 'Laki-laki', '087161404428', 0, '6af6a6a247eb46-60923345-20815481', NULL),
(469, '22434', 'ANDIKA GALIH SAPUTRA', 32, 'Laki-laki', '086642201119', 0, '6af6a6a27315e5-20527014-99287162', NULL),
(470, '22435', 'ARFIN ADITYA VALENTINO', 32, 'Laki-laki', '083196545325', 0, '6af6a6a29f0a32-70839819-52735481', NULL),
(471, '22436', 'BACHRUROZI PRATAMA', 32, 'Laki-laki', '083476426797', 0, '6af6a6a2cb31e0-66934683-41979104', NULL),
(472, '22437', 'BIMA RAMADHAN PRATAMA', 32, 'Laki-laki', '082094024844', 0, '6af6a6a3066438-17039717-55049037', NULL),
(473, '22438', 'CELVIN FATHUL HUDA', 32, 'Laki-laki', '088339176912', 0, '6af6a6a3315452-97509653-49023109', NULL),
(474, '22439', 'DAVID VILLA ALROSYID', 32, 'Laki-laki', '089597198563', 0, '6af6a6a361d241-89899141-45335131', NULL),
(475, '22440', 'DICKY FRENZA ERDIANO', 32, 'Laki-laki', '083880327491', 0, '6af6a6a3917625-56469700-40202695', NULL),
(476, '22441', 'ERLANGGA SETIAWAN', 32, 'Laki-laki', '086859286614', 0, '6af6a6a3c1fb66-91342763-86373745', NULL),
(477, '22442', 'FAQIH AL AZHAR', 32, 'Laki-laki', '084642197907', 0, '6af6a6a3ef2fe4-43951652-18555879', NULL),
(478, '22443', 'FATHIR MAULANA AKBAR', 32, 'Laki-laki', '087049001493', 0, '6af6a6a42b68b3-32939099-19771255', NULL),
(479, '22444', 'FEBI FAJAR PRASTIA', 32, 'Laki-laki', '081546696950', 0, '6af6a6a45611e5-00910122-73308046', NULL),
(480, '22445', 'GALANG AFRIAN REVALDO', 32, 'Laki-laki', '089333798503', 0, '6af6a6a482b457-16409584-26707288', NULL);
INSERT INTO `tb_siswa` (`id_siswa`, `nis`, `nama_siswa`, `id_kelas`, `jenis_kelamin`, `no_hp`, `poin_pelanggaran`, `unique_code`, `rfid_code`) VALUES
(481, '22446', 'GALANG PRATAMA', 32, 'Laki-laki', '084877520294', 0, '6af6a6a4b3a895-21386841-11143446', NULL),
(482, '22447', 'IBRAHIM RAYHAN SAPUTRA', 32, 'Laki-laki', '086587537178', 0, '6af6a6a4de48f1-09232832-71862308', NULL),
(483, '22448', 'IMAM SHOKHIBUL ANWAR', 32, 'Laki-laki', '085296710795', 0, '6af6a6a51d5d56-80510407-80694763', NULL),
(484, '22449', 'IRWANSYAH', 32, 'Laki-laki', '082232285036', 0, '6af6a6a5493f63-26380602-46132417', NULL),
(485, '22450', 'M. ZIDAN ARRIZQI', 32, 'Laki-laki', '088106906538', 0, '6af6a6a572fc17-89256036-94819178', NULL),
(486, '22451', 'MHD.DAFIT RAMADON', 32, 'Laki-laki', '087292076361', 0, '6af6a6a5a09c89-01915118-36487806', NULL),
(487, '22452', 'MUHAMAD ALFATIR', 32, 'Laki-laki', '085659161352', 0, '6af6a6a5d309c7-03421096-16170769', NULL),
(488, '22453', 'MUHAMAD ANDREAS', 32, 'Laki-laki', '082439622619', 0, '6af6a6a60ca367-24802232-51953475', NULL),
(489, '22454', 'MUHAMMAD ALFA RIZI', 32, 'Laki-laki', '084226113732', 0, '6af6a6a6383fd1-69186792-21976338', NULL),
(490, '22455', 'MUHAMMAD PRADANU', 32, 'Laki-laki', '088184602688', 0, '6af6a6a663caa5-82362149-61471179', NULL),
(491, '22456', 'MUHAMMAD RIFKI MAULANA', 32, 'Laki-laki', '081855256552', 0, '6af6a6a68f4040-65646277-55346703', NULL),
(492, '22457', 'NUR ALIM WAHID', 32, 'Laki-laki', '081104906255', 0, '6af6a6a6bb5899-27766618-16607550', NULL),
(493, '22458', 'RAFKA DWI SAPUTRA', 32, 'Laki-laki', '085607762160', 0, '6af6a6a6e9d070-00102127-99666299', NULL),
(494, '22459', 'RAIHAN ARYATAMMA RAMADHAN', 32, 'Laki-laki', '088285786023', 0, '6af6a6a7266009-48062583-26729534', NULL),
(495, '22460', 'RIDHO FAQIH ABDILLAH', 32, 'Laki-laki', '087418301077', 0, '6af6a6a7513cd3-92144140-39702698', NULL),
(496, '22461', 'SANDI MUHAMAD YUSUF', 32, 'Laki-laki', '082047905204', 0, '6af6a6a77cba65-33026881-81492383', NULL),
(497, '22462', 'SARIP', 32, 'Laki-laki', '082825989011', 0, '6af6a6a7ab6683-24267257-17415329', NULL),
(498, '22463', 'VIKO NATHAN GIOVANI', 32, 'Laki-laki', '087519578899', 0, '6af6a6a7d7a878-96320004-86554785', NULL),
(499, '22464', 'ZAKI RIZKI RAMADHAN', 32, 'Laki-laki', '089805620900', 0, '6af6a6a81123a9-08291245-99769837', NULL),
(500, '22618', 'LEO DARPRIYANTO', 32, 'Laki-laki', '084643576871', 0, '6af6a6a83fbac4-73025221-30262489', NULL),
(501, '22465', 'AFIF MUANAS', 33, 'Laki-laki', '082960488639', 0, '6af6a6a86f4f50-23795108-89377774', NULL),
(502, '22466', 'ALBIYAN YAZID AUROKHMAN', 33, 'Laki-laki', '088737025391', 0, '6af6a6a899f5d6-22500128-80550822', NULL),
(503, '22467', 'ANDIKA ADITYA', 33, 'Laki-laki', '087852415525', 0, '6af6a6a8c74ef5-03984364-88138912', NULL),
(504, '22468', 'ARBIAN RISFI SYAHPUTRA', 33, 'Laki-laki', '089123612497', 0, '6af6a6a9030c58-70664398-14201170', NULL),
(505, '22469', 'BRIAN AGIL PRAMANA', 33, 'Laki-laki', '087462972995', 0, '6af6a6a9307992-27640545-48715810', NULL),
(506, '22470', 'CHANDRA IQBALUL MUSTOFA', 33, 'Laki-laki', '087648059419', 0, '6af6a6a95c4cb8-18726780-69623649', NULL),
(507, '22471', 'ERIK KURNIAWAN', 33, 'Laki-laki', '084853479481', 0, '6af6a6a98c17c3-08169712-91766119', NULL),
(508, '22472', 'FAUZI ABSOL', 33, 'Laki-laki', '087333678472', 0, '6af6a6a9b83531-47294652-96119093', NULL),
(509, '22473', 'GALANG ABY SAKA', 33, 'Laki-laki', '088033702319', 0, '6af6a6a9e3b205-67675281-41858623', NULL),
(510, '22474', 'INU FERDIANSYAH', 33, 'Laki-laki', '087533932947', 0, '6af6a6aa227b92-57144363-88754636', NULL),
(511, '22475', 'IRFAN KHAKIM', 33, 'Laki-laki', '083691864041', 0, '6af6a6aa50d824-28427839-51349488', NULL),
(512, '22476', 'IRSYAT SHOHIBUL JADID', 33, 'Laki-laki', '086474354351', 0, '6af6a6aa7ca242-91578356-92803107', NULL),
(513, '22477', 'KIKY ANANDA DECSORA', 33, 'Laki-laki', '089922723063', 0, '6af6a6aaa8bb83-19709090-37298637', NULL),
(514, '22478', 'LUKMAN SAFEI', 33, 'Laki-laki', '082227193073', 0, '6af6a6aad4be95-25603402-47403533', NULL),
(515, '22479', 'M. KAFI AMAL FALAH', 33, 'Laki-laki', '086461974809', 0, '6af6a6ab1436b6-84734921-42287383', NULL),
(516, '22480', 'M.DANANG PRASETYO', 33, 'Laki-laki', '083319936135', 0, '6af6a6ab4075e5-36549104-70578992', NULL),
(517, '22481', 'M.RADIT FIRNANDA', 33, 'Laki-laki', '081594312071', 0, '6af6a6ab72f948-83520870-48258305', NULL),
(518, '22482', 'MUHAMMAD ARIFIEN ILHAM', 33, 'Laki-laki', '086288227800', 0, '6af6a6aba1a966-80502351-82353603', NULL),
(519, '22483', 'QIENSHA MUHAMMAD MUBIN', 33, 'Laki-laki', '083980491761', 0, '6af6a6abcf7853-33492046-35942003', NULL),
(520, '22484', 'RAMA RIZKY ROSADI', 33, 'Laki-laki', '084034047118', 0, '6af6a6ac0a4e26-84842578-75622224', NULL),
(521, '22485', 'RENDI ALDIAN', 33, 'Laki-laki', '085570828113', 0, '6af6a6ac381aa5-13932028-61528028', NULL),
(522, '22486', 'RICO AJI JAYA LAKSANA', 33, 'Laki-laki', '087045593274', 0, '6af6a6ac67a074-43646058-15956693', NULL),
(523, '22487', 'RIDHO ARYA KUSUMA', 33, 'Laki-laki', '087625464411', 0, '6af6a6ac932d99-07564123-44167655', NULL),
(524, '22488', 'RIFKI SAPUTRA', 33, 'Laki-laki', '082785736751', 0, '6af6a6acc44c21-49625877-45454980', NULL),
(525, '22489', 'RIZKI EDO SAPUTRA', 33, 'Laki-laki', '087099469983', 0, '6af6a6acf015f7-74518167-23636777', NULL),
(526, '22490', 'SANDI AKHWALLUWLOH', 33, 'Laki-laki', '083987248494', 0, '6af6a6ad31d376-54409005-28764616', NULL),
(527, '22491', 'SATRIA ILHAM PRATAMA', 33, 'Laki-laki', '086928691380', 0, '6af6a6ad5d1167-41730735-98329458', NULL),
(528, '22492', 'SWASTO JOKO WISMONO', 33, 'Laki-laki', '086805759868', 0, '6af6a6ad88bbb1-42036174-88176819', NULL),
(529, '22493', 'TIRTA ALDI PRANATA', 33, 'Laki-laki', '088531118333', 0, '6af6a6adb401b9-70890674-66794983', NULL),
(530, '22494', 'TITIAN DIAZ AL AFIZI', 33, 'Laki-laki', '086242173772', 0, '6af6a6ade52641-98034580-25661768', NULL),
(531, '22495', 'ZORDI ALRAZZAQ NAAFI', 33, 'Laki-laki', '086237376063', 0, '6af6a6ae245244-17349855-86187611', NULL),
(532, '22496', 'ADAM YULIAN FERNANDO', 34, 'Laki-laki', '087166868574', 0, '6af6a6ae5d2378-74271313-25372782', NULL),
(533, '22497', 'ALIEF JHONATHAN RIADI', 34, 'Laki-laki', '085419627962', 0, '6af6a6ae88d5e4-22678097-22651153', NULL),
(534, '22498', 'ALVITO SAPUTRA', 34, 'Laki-laki', '081116402431', 0, '6af6a6aeba1d13-48163821-85825690', NULL),
(535, '22499', 'ARDAN HARI PRATAMA', 34, 'Laki-laki', '088055556030', 0, '6af6a6aee684f7-89976923-68403367', NULL),
(536, '22500', 'BAYU ANGGARA', 34, 'Laki-laki', '082982979741', 0, '6af6a6af2050d1-73148925-71361160', NULL),
(537, '22501', 'CINDY APRILIA', 34, 'Perempuan', '085510938155', 0, '6af6a6af4d4e80-94455859-27075668', NULL),
(538, '22502', 'DARMAWAN SAPUTRA', 34, 'Laki-laki', '086923206003', 0, '6af6a6af79ef50-09672915-90409827', NULL),
(539, '22503', 'DEKA PRAYOGA', 34, 'Laki-laki', '086204041308', 0, '6af6a6afa62454-01117444-97935072', NULL),
(540, '22504', 'FADLAN HAFIZH SHIDIQ NAUFAL TSAQIF', 34, 'Laki-laki', '086698759353', 0, '6af6a6afd6cc71-72119067-23867451', NULL),
(541, '22505', 'FARHAN ANANDA DAIFULOH', 34, 'Laki-laki', '086923301988', 0, '6af6a6b00f8742-46790858-77400784', NULL),
(542, '22506', 'FEBRIAN ARYA KUSUMA', 34, 'Laki-laki', '088868054898', 0, '6af6a6b03e35e4-37753287-33011371', NULL),
(543, '22507', 'FITRA NUR AKBAR', 34, 'Laki-laki', '085646751885', 0, '6af6a6b06a1418-55518814-86461085', NULL),
(544, '22508', 'HANIF KHOIRUL ANAM', 34, 'Laki-laki', '089673185158', 0, '6af6a6b0958866-11971510-86410156', NULL),
(545, '22509', 'IMANUEL LUTFI ROBBI BINUR', 34, 'Laki-laki', '083316787198', 0, '6af6a6b0c823f5-94689065-27318188', NULL),
(546, '22510', 'JOVANKA SETYA ARDANA', 34, 'Laki-laki', '082503068227', 0, '6af6a6b0f31ea8-16270759-52784466', NULL),
(547, '22511', 'M.REYNO BENZEMA', 34, 'Laki-laki', '083792347639', 0, '6af6a6b12eada1-30664948-58121974', NULL),
(548, '22512', 'M.RIZAL PRATAMA', 34, 'Laki-laki', '083799264931', 0, '6af6a6b159dcc9-29106724-39264623', NULL),
(549, '22513', 'MANDALA HARIYANSYAH', 34, 'Laki-laki', '084239406957', 0, '6af6a6b1858220-12382012-10033418', NULL),
(550, '22514', 'MUHAMAD RAFI', 34, 'Laki-laki', '085078551333', 0, '6af6a6b1b2e894-11242461-59018989', NULL),
(551, '22515', 'MUHAMMAD DEITRA ALIF AL ATTHAR', 34, 'Laki-laki', '089677466102', 0, '6af6a6b1e03567-13654320-27991817', NULL),
(552, '22516', 'MUHAMMAD FIQI SETIAWAN', 34, 'Laki-laki', '081654477195', 0, '6af6a6b21b2ea8-54040785-93158163', NULL),
(553, '22517', 'MUHAMMAD RACHELL ALRAMDHANNY', 34, 'Laki-laki', '085837082260', 0, '6af6a6b24c08b4-03418345-50867141', NULL),
(554, '22518', 'MUHAMMAD RADID TIYAR', 34, 'Laki-laki', '083875303857', 0, '6af6a6b277fa52-22717022-83664428', NULL),
(555, '22519', 'MUHAMMAD RASYA BALQIS', 34, 'Laki-laki', '086231117883', 0, '6af6a6b2a384e2-97992283-48883392', NULL),
(556, '22520', 'MUHAMMAD SAQUILLE DZAKWAN', 34, 'Laki-laki', '088299146480', 0, '6af6a6b2cf1ff6-31004020-64939708', NULL),
(557, '22521', 'QIANU SASKIA HAKIM', 34, 'Perempuan', '088588769565', 0, '6af6a6b30b3918-32500725-45406535', NULL),
(558, '22522', 'RAVA HADI KURNIAWAN', 34, 'Laki-laki', '084518871744', 0, '6af6a6b33a2fb6-31239487-31737297', NULL),
(559, '22523', 'RAYHAN AL MUQSID TUROHMAN', 34, 'Laki-laki', '089438411468', 0, '6af6a6b365b137-28245773-46406641', NULL),
(560, '22524', 'REFAN NOURANDA PRATAMA', 34, 'Laki-laki', '089410288290', 0, '6af6a6b3925492-59673512-89679920', NULL),
(561, '22525', 'RENO ARSYA ASSIDQI', 34, 'Laki-laki', '084070964768', 0, '6af6a6b3c39924-69967256-93707983', NULL),
(562, '22526', 'RHEYHAN SYAHPUTRA', 34, 'Laki-laki', '089916336966', 0, '6af6a6b3ee7b78-29724551-96275783', NULL),
(563, '22527', 'RIZKI  ARDAN ALLDIANO', 34, 'Laki-laki', '083693985578', 0, '6af6a6b42ac5f7-22145945-44238064', NULL),
(564, '22528', 'WAHYU RANGGA SAPUTRA', 34, 'Laki-laki', '088612747444', 0, '6af6a6b4560407-27008048-22555348', NULL),
(565, '22529', 'WILDHAN JUAN S. PUTRA', 34, 'Laki-laki', '084361393222', 0, '6af6a6b48111a0-39002608-51133025', NULL),
(566, '22530', 'YUDHA FARIS TRI PUTRA', 34, 'Laki-laki', '082591589823', 0, '6af6a6b4b08bf4-78787752-73125407', NULL),
(567, '22531', 'ZECKLY PUTRA PRATAMA', 34, 'Laki-laki', '082465576748', 0, '6af6a6b4dbac31-90225863-41586166', NULL),
(568, '21666', 'YUSUF RIZKYA LINDRA', 35, 'Laki-laki', '083691864041', 0, '6af6a6b515ca63-79310991-74725978', NULL),
(569, '21832', 'ALIFATHU DZIKRI', 35, 'Laki-laki', '089922723063', 0, '6af6a6b542f005-10487808-37138743', NULL),
(570, '21947', 'ABIMANYU HARDI BIMANTORO', 35, 'Laki-laki', '082232285036', 0, '6af6a6b56e87a3-15970131-92390778', NULL),
(571, '21948', 'AGI SUNANTO', 35, 'Laki-laki', '088106906538', 0, '6af6a6b59f3ae0-18266323-62611708', NULL),
(572, '21949', 'AKBAR RIZKY PRADANA', 35, 'Laki-laki', '087292076361', 0, '6af6a6b5cd1683-22780147-84694533', NULL),
(573, '21950', 'ALFAN', 35, 'Laki-laki', '085659161352', 0, '6af6a6b6054514-05114805-86637929', NULL),
(574, '21951', 'ANDIKA PUTRA WIJAYA', 35, 'Laki-laki', '082439622619', 0, '6af6a6b6335b83-13919443-44442782', NULL),
(575, '21952', 'ANGGA ADELIO', 35, 'Laki-laki', '084226113732', 0, '6af6a6b65eb639-07667918-75785508', NULL),
(576, '21953', 'ARDIANSYAH', 35, 'Laki-laki', '088184602688', 0, '6af6a6b68c48b0-09554458-59013138', NULL),
(577, '21954', 'ARGA ADI PRASETYA', 35, 'Laki-laki', '081855256552', 0, '6af6a6b6b8b906-23370814-69533037', NULL),
(578, '21955', 'ARMAND ARDHY NUGRAHA', 35, 'Laki-laki', '081104906255', 0, '6af6a6b6e43e95-60154662-52412892', NULL),
(579, '21956', 'BAYU PRATAMA', 35, 'Laki-laki', '085607762160', 0, '6af6a6b71ef382-99808992-60496359', NULL),
(580, '21957', 'BILAL PANDU DWITAMA', 35, 'Laki-laki', '088285786023', 0, '6af6a6b74abca1-85772837-19204342', NULL),
(581, '21958', 'DHIKA SETIAWAN', 35, 'Laki-laki', '087418301077', 0, '6af6a6b7751075-97923438-97166666', NULL),
(582, '21959', 'HAFIZ GINANDA RIFAI', 35, 'Laki-laki', '082047905204', 0, '6af6a6b7daccb5-97059681-35746890', NULL),
(583, '21960', 'JEKI YULIANTO', 35, 'Laki-laki', '082825989011', 0, '6af6a6b8194af5-97654642-33516105', NULL),
(584, '21961', 'MADE BINTANG DIVEN ANANTA', 35, 'Laki-laki', '087519578899', 0, '6af6a6b8458fb0-20543374-14712904', NULL),
(585, '21962', 'MARI MUHAMAD', 35, 'Laki-laki', '089805620900', 0, '6af6a6b87159c1-22244157-30635016', NULL),
(586, '21963', 'MARVEL AULIA SAPUTRA', 35, 'Laki-laki', '084643576871', 0, '6af6a6b89cf4c5-76894630-81379291', NULL),
(587, '21964', 'MUHAMMAD RIZKY SETIAWAN', 35, 'Laki-laki', '082960488639', 0, '6af6a6b8cbe257-55181618-19088698', NULL),
(588, '21965', 'MUHAMMAD ZIDAN DERMAWAN', 35, 'Laki-laki', '088737025391', 0, '6af6a6b9030261-92220391-40481798', NULL),
(589, '21966', 'RAHEL ALFIANO RIYADI', 35, 'Laki-laki', '087852415525', 0, '6af6a6b9354ca4-91135429-24385132', NULL),
(590, '21967', 'RAJA PUTRA VIRNANDO PRATAMA', 35, 'Laki-laki', '089123612497', 0, '6af6a6b9604554-84505303-70047359', NULL),
(591, '21968', 'RANGGA ANANDA', 35, 'Laki-laki', '087462972995', 0, '6af6a6b98cdc49-62653362-32979478', NULL),
(592, '21970', 'REVALDO YUZAQI', 35, 'Laki-laki', '087648059419', 0, '6af6a6b9b7f4a9-14864030-88535164', NULL),
(593, '21971', 'REZA JULI PRATAMA', 35, 'Laki-laki', '084853479481', 0, '6af6a6b9e8ff03-52949591-55071452', NULL),
(594, '21972', 'VINO ALVIANSYAH', 35, 'Laki-laki', '087333678472', 0, '6af6a6ba239629-13445098-36419267', NULL),
(595, '21973', 'WAHYU RIZKI PRATHAMA', 35, 'Laki-laki', '088033702319', 0, '6af6a6ba4fbdc9-62627645-62154690', NULL),
(596, '21974', 'WINDI IRAWAN', 35, 'Laki-laki', '087533932947', 0, '6af6a6ba7d37b1-60781360-67708423', NULL),
(597, '22026+', 'RAFA NABIL PRATAMA', 35, 'Laki-laki', '086474354351', 0, '6af6a6baa8c985-43856379-97799752', NULL),
(598, '22532', 'ADIL NASRULLOH', 35, 'Laki-laki', '083746317213', 0, '6af6a6bad27dd0-25308216-17593477', NULL),
(599, '22533', 'ANDIKA GOLDY PRATAMA', 35, 'Laki-laki', '089697354961', 0, '6af6a6bb0ffa62-37996778-66765001', NULL),
(600, '22534', 'ARFY SYAHPUTRA', 35, 'Laki-laki', '082181241943', 0, '6af6a6bb3bafd4-60568923-68677011', NULL),
(601, '22535', 'ARRAUF AZIZ AL MUTAALI', 35, 'Laki-laki', '081958682846', 0, '6af6a6bb67a717-54135649-74591860', NULL),
(602, '22536', 'BANGKIT DANUARTA', 35, 'Laki-laki', '084163119785', 0, '6af6a6bb928c49-84959266-20414254', NULL),
(603, '22537', 'BAYU MUSTOFA', 35, 'Laki-laki', '089963334018', 0, '6af6a6bbbd7ff6-85134665-10212894', NULL),
(604, '22538', 'CANDRA ZIDAN DELFIERO', 35, 'Laki-laki', '082812140441', 0, '6af6a6bbec3809-03482535-82309054', NULL),
(605, '22539', 'DAVA SYAPUTRA', 35, 'Laki-laki', '081127978094', 0, '6af6a6bc2d2494-83737334-39958534', NULL),
(606, '22540', 'DIEGO ARIFKA', 35, 'Laki-laki', '081939042955', 0, '6af6a6bc578fb5-56722643-43941341', NULL),
(607, '22541', 'DZAKY FADHILA', 35, 'Laki-laki', '089703905715', 0, '6af6a6bc8229e5-55254688-53007326', NULL),
(608, '22542', 'FAHRI JANUARTA', 35, 'Laki-laki', '087635473142', 0, '6af6a6bcae9c77-63824552-80166703', NULL),
(609, '22543', 'FARDAN FAUZAR RAHMAN', 35, 'Laki-laki', '086241752544', 0, '6af6a6bcda0e64-20582294-92844562', NULL),
(610, '22544', 'FARELIO RAMADHANO', 35, 'Laki-laki', '087825844140', 0, '6af6a6bd13b152-61299002-52332753', NULL),
(611, '22545', 'FATHAN ULINNUHA', 35, 'Laki-laki', '084460967357', 0, '6af6a6bd408275-05831218-92693879', NULL),
(612, '22546', 'GILANG RAMADHAN', 35, 'Laki-laki', '088293453178', 0, '6af6a6bd6c30c4-30972702-38234106', NULL),
(613, '22547', 'HAIKAL AHMAD HAFAZIN', 35, 'Laki-laki', '086756332150', 0, '6af6a6bd964500-93073331-23084687', NULL),
(614, '22548', 'HAIKAL ALVINZAH', 35, 'Laki-laki', '081667779376', 0, '6af6a6bdc21334-64330349-23595206', NULL),
(615, '22549', 'IN AAM  MUNIFAH', 35, 'Perempuan', '082445662585', 0, '6af6a6bdeda848-76575202-91927102', NULL),
(616, '22550', 'IRZA ANUGRAH ALFADILAH', 35, 'Laki-laki', '085693307665', 0, '6af6a6be283979-91198332-32430524', NULL),
(617, '22551', 'JESIKA ANANTA', 35, 'Perempuan', '085710360983', 0, '6af6a6be53b386-21939255-72288685', NULL),
(618, '22552', 'KIKI KIRANA', 35, 'Laki-laki', '088934927891', 0, '6af6a6be7f3522-05850478-94067904', NULL),
(619, '22553', 'LUTFI AL HAKIM', 35, 'Laki-laki', '087887950851', 0, '6af6a6beac3a79-41489644-30271718', NULL),
(620, '22554', 'M.NUR HAFIZH', 35, 'Laki-laki', '084466589567', 0, '6af6a6bed81af5-54409437-95401760', NULL),
(621, '22555', 'MUHAMMAD FAQIH ADZ DZAKI', 35, 'Laki-laki', '088429141456', 0, '6af6a6bf0f3804-31425661-54552760', NULL),
(622, '22556', 'MUHAMMAD REVAN ALFAJAR', 35, 'Laki-laki', '083303082117', 0, '6af6a6bf41c263-35943361-46864442', NULL),
(623, '22557', 'NATASYA DEWI MAHARANI', 35, 'Perempuan', '082625792787', 0, '6af6a6bf6cf955-60969772-33794784', NULL),
(624, '22558', 'NUFAIL HAWARI', 35, 'Laki-laki', '087665963761', 0, '6af6a6bf986d98-29973616-58036237', NULL),
(625, '22559', 'PRATAMA PUTRA AL GHANI', 35, 'Laki-laki', '088995970241', 0, '6af6a6bfc44bc1-90775640-55529176', NULL),
(626, '22560', 'RENALD EGA SAPUTRA', 35, 'Laki-laki', '083479708607', 0, '6af6a6bff0dfe4-77514412-83220915', NULL),
(627, '22561', 'RHAMADAN SATRIA MANDALA', 35, 'Laki-laki', '084026113008', 0, '6af6a6c02e2a19-35238894-50004273', NULL),
(628, '22562', 'RICKY ADITYA PRATAMA', 35, 'Laki-laki', '089786748825', 0, '6af6a6c05906c4-00797458-70145395', NULL),
(629, '22563', 'SYAFITRI EKA APRIYANI', 35, 'Perempuan', '085728765136', 0, '6af6a6c0893686-48499753-43957718', NULL),
(630, '22564', 'YANSYAH REZA WIRENDRA', 35, 'Laki-laki', '086488854841', 0, '6af6a6c0b3fb26-86644563-45380594', NULL),
(631, '22565', 'YUDA HABBIF FANNY', 35, 'Laki-laki', '082566942273', 0, '6af6a6c0df44f3-84621832-52541815', NULL),
(633, '21976', 'AHMAD BUDI SUPRAJA', 37, 'Laki-laki', '086461974809', 0, '6af6a6c4ca8949-34874382-58369801', NULL),
(634, '21977', 'AHMAD KHAIRUL MUSBIKIN', 37, 'Laki-laki', '083319936135', 0, '6af6a6c50881d3-30303372-36937967', NULL),
(635, '21978', 'BAGUS IBRAHIM NUR', 37, 'Laki-laki', '081594312071', 0, '6af6a6c53a6499-44564485-38097289', NULL),
(636, '21979', 'DANU WIRATAMA', 37, 'Laki-laki', '086288227800', 0, '6af6a6c56992b5-01861716-50780165', NULL),
(637, '21980', 'DELLA PUSPITA SARI', 37, 'Perempuan', '083980491761', 0, '6af6a6c5954d68-78591479-45462667', NULL),
(638, '21981', 'FEBI MAULIA HIDAYATI', 37, 'Perempuan', '084034047118', 0, '6af6a6c5c30381-42641046-80251054', NULL),
(639, '21982', 'KAYLYLA NAJWA ADENIA ABE', 37, 'Perempuan', '085570828113', 0, '6af6a6c5ef34f1-31201506-10482846', NULL),
(640, '21983', 'KEYLA EKA NURDIANA', 37, 'Perempuan', '087045593274', 0, '6af6a6c62aff45-15233431-32077481', NULL),
(641, '21984', 'LATIZZA RAHMA NUR HARSAD', 37, 'Perempuan', '087625464411', 0, '6af6a6c6563ac6-58010205-88340849', NULL),
(642, '21985', 'M.SYAUQIY NAFI MUSYAFFA', 37, 'Laki-laki', '082785736751', 0, '6af6a6c681a9b1-39931397-99040893', NULL),
(643, '21986', 'MUHAMAD ILHAM FADHILLA', 37, 'Laki-laki', '087099469983', 0, '6af6a6c6b15fb3-63084569-70075127', NULL),
(644, '21987', 'MUHAMMAD SHEVA SETIAWAN', 37, 'Laki-laki', '083987248494', 0, '6af6a6c6e0c8f2-71903536-39103988', NULL),
(645, '21988', 'NAZWA SALSABILA PUTRI', 37, 'Perempuan', '086928691380', 0, '6af6a6c7194374-91621930-85607865', NULL),
(646, '21989', 'NUR INDAH PURWANTI', 37, 'Perempuan', '086805759868', 0, '6af6a6c7454fa7-74723733-77790236', NULL),
(647, '21990', 'OKTA FAJAR RENA', 37, 'Perempuan', '088531118333', 0, '6af6a6c775b1e9-59869013-68263520', NULL),
(648, '21991', 'RAHAYU', 37, 'Perempuan', '086242173772', 0, '6af6a6c7a5d5e5-16389094-50773873', NULL),
(649, '21992', 'RAKAN DWI AGUSTIAN', 37, 'Laki-laki', '086237376063', 0, '6af6a6c7d02dc8-00388115-76663713', NULL),
(650, '21993', 'RISTA MUTIARA PUTRI', 37, 'Perempuan', '087166868574', 0, '6af6a6c8085fd7-39091698-11029309', NULL),
(651, '21994', 'RIZKI BIMA PRATAMA', 37, 'Laki-laki', '085419627962', 0, '6af6a6c83c6a00-68973497-89789125', NULL),
(652, '21995', 'ROFI ANANJAR', 37, 'Perempuan', '081116402431', 0, '6af6a6c866b495-78602801-16116237', NULL),
(653, '21996', 'SALSA DWI INDIYANI', 37, 'Perempuan', '088055556030', 0, '6af6a6c89177d3-13933446-45745965', NULL),
(654, '21997', 'SALSA NABILAH PUTRI', 37, 'Perempuan', '082982979741', 0, '6af6a6c8bd53d1-34248643-40746460', NULL),
(655, '21998', 'SISILIA NURROHMA', 37, 'Perempuan', '085510938155', 0, '6af6a6c8ec9a77-30149416-73275401', NULL),
(656, '21999', 'TIARA NUR AZIZA', 37, 'Perempuan', '086923206003', 0, '6af6a6c925d170-39198143-70671617', NULL),
(657, '22000', 'VEGA CINTA WIGUNA', 37, 'Perempuan', '086204041308', 0, '6af6a6c9549697-21953405-85377523', NULL),
(658, '22001', 'VIERSHA AMELIA RIDUAN', 37, 'Perempuan', '086698759353', 0, '6af6a6c97f8788-68992315-65718968', NULL),
(659, '22002', 'YASMIN NURFAIZAH', 37, 'Perempuan', '086923301988', 0, '6af6a6c9b179c3-28936120-50141381', NULL),
(660, '22027+', 'NINDY AVRILIA PUTRI', 37, 'Perempuan', '088868054898', 0, '6af6a6c9ddd397-29275960-74665559', NULL),
(661, '21586', 'ADITIA SATRIA PUTRA', 38, 'Laki-laki', '081798112150', 0, '6af6a6ca169a37-95814051-95915200', NULL),
(662, '21587', 'ADRIYAN DWY PRASETYO', 38, 'Laki-laki', '083555656321', 0, '6af6a6ca42f2b6-73288176-50924506', NULL),
(663, '21588', 'AGUSTINUS LUCKY PERDANA', 38, 'Laki-laki', '086305160342', 0, '6af6a6ca6ee013-14838553-80094013', NULL),
(664, '21589', 'AHMAD BAYUN MUJIANTO', 38, 'Laki-laki', '083553440342', 0, '6af6a6caa047d1-39378580-81664279', NULL),
(665, '21590', 'AHMAD FIZA ALFAYAIZ', 38, 'Laki-laki', '083660223333', 0, '6af6a6cacb5e99-30494014-58002346', NULL),
(666, '21591', 'AL ABKHAN AYUBI', 38, 'Laki-laki', '087540301973', 0, '6af6a6cb026182-20487285-98462667', NULL),
(667, '21592', 'ANNAUVAL KHOIRUL UMAM', 38, 'Laki-laki', '089309500117', 0, '6af6a6cb330759-34885656-75673993', NULL),
(668, '21593', 'ARLE FATHIR SAVERO', 38, 'Laki-laki', '088370987661', 0, '6af6a6cb61e525-59882997-55782717', NULL),
(669, '21594', 'ARYA AGUS PRATAMA', 38, 'Laki-laki', '086320115677', 0, '6af6a6cb915f15-83094989-73424872', NULL),
(670, '21595', 'ATHAULLAH AQIL JAHFAL', 38, 'Laki-laki', '082699887270', 0, '6af6a6cbbe1f14-52886292-53843442', NULL),
(671, '21596', 'CHANDRA ADITYA WICAKSANA', 38, 'Laki-laki', '086583444930', 0, '6af6a6cbea43c4-24320211-74570491', NULL),
(672, '21597', 'DANNOVAN', 38, 'Laki-laki', '081311570307', 0, '6af6a6cc244521-77485142-71853495', NULL),
(673, '21598', 'EVAN INDRA ARDIANSYAH', 38, 'Laki-laki', '089904586976', 0, '6af6a6cc4ff415-61377334-41010118', NULL),
(674, '21599', 'FAJAR KURNIA', 38, 'Laki-laki', '082139027119', 0, '6af6a6cc7c45e0-31517425-49178780', NULL),
(675, '21600', 'FARHAN ALGHI FAHRI', 38, 'Laki-laki', '089303285822', 0, '6af6a6cca98aa9-21482138-83458408', NULL),
(676, '21601', 'HAIDAR ALFARIZI', 38, 'Laki-laki', '084783282817', 0, '6af6a6ccd51008-53753425-61484291', NULL),
(677, '21602', 'HAIKAL ZULFAUZI', 38, 'Laki-laki', '084776436931', 0, '6af6a6cd100500-19858019-15848796', NULL),
(678, '21603', 'M.AZIZUL HAKIM', 38, 'Laki-laki', '086882074066', 0, '6af6a6cd3be3b3-40124618-73193076', NULL),
(679, '21604', 'MUH. FAIZ MUZAKY MUSTOFA', 38, 'Laki-laki', '085972484792', 0, '6af6a6cd677ee8-12720145-37751811', NULL),
(680, '21605', 'RAFAEL OKTA SAPUTRA', 38, 'Laki-laki', '088316648259', 0, '6af6a6cd9394f1-66720844-80175513', NULL),
(681, '21606', 'RIDWAN ALFARIZI', 38, 'Laki-laki', '089623534576', 0, '6af6a6cdbf8448-39077465-65140745', NULL),
(682, '21607', 'SEAN ALFARIZI AHSAN', 38, 'Laki-laki', '083849232839', 0, '6af6a6cdece285-79836689-38165928', NULL),
(683, '21608', 'SURYA ADYA NUGRAHA', 38, 'Laki-laki', '085871743247', 0, '6af6a6ce2b8907-88430664-16896212', NULL),
(684, '21609', 'VINCENSIUS REVALDO', 38, 'Laki-laki', '083376077463', 0, '6af6a6ce568722-78798527-83742822', NULL),
(685, '22003', 'ERVAN REVANDO', 38, 'Laki-laki', '085278201677', 0, '6af6a6ce81bd55-41270835-41765442', NULL),
(686, '22017', 'RAFA FIRMANSYAH', 38, 'Laki-laki', '086464693977', 0, '6af6a6ceb0ec61-27397881-51183933', NULL),
(687, '21610', 'AHMAD MALIKI RAMADANI', 39, 'Laki-laki', '083597724331', 0, '6af6a6cedfd819-06626296-55127541', NULL),
(688, '21611', 'AKHMAD ZAKY ASSHODIQ', 39, 'Laki-laki', '088377088167', 0, '6af6a6cf21b989-22988264-84218531', NULL),
(689, '21612', 'ALDAN EFRYANDI', 39, 'Laki-laki', '087393195616', 0, '6af6a6cf4c8725-74115557-62802740', NULL),
(690, '21613', 'AMELIA RAMADANI', 39, 'Perempuan', '084633987776', 0, '6af6a6cf77ee55-30045340-81348129', NULL),
(691, '21615', 'BAGUS ALDI SETIAWAN', 39, 'Laki-laki', '089986353481', 0, '6af6a6cfa384c4-40910838-91612902', NULL),
(692, '21616', 'BAYU SAPUTRA', 39, 'Laki-laki', '082188332531', 0, '6af6a6cfcf8c02-75465072-78365790', NULL),
(693, '21619', 'FACHREZA JULIYANTO PRATAMA', 39, 'Laki-laki', '085310195918', 0, '6af6a6d0074da1-59635164-38754367', NULL),
(694, '21620', 'FATKHAN AZKA ISKANDAR', 39, 'Laki-laki', '084311931853', 0, '6af6a6d0335a06-57373281-78194050', NULL),
(695, '21621', 'GALIH KUSUMA PRATAMA', 39, 'Laki-laki', '082125089309', 0, '6af6a6d062bc81-98962392-20776455', NULL),
(696, '21622', 'GALIH SETYO WIDODO', 39, 'Laki-laki', '088478529823', 0, '6af6a6d08dfb00-53707757-23625555', NULL),
(697, '21623', 'HANS FABIANO', 39, 'Laki-laki', '081041531046', 0, '6af6a6d0bb9f42-84234489-18491501', NULL),
(698, '21624', 'KIYAN AL QOIS', 39, 'Laki-laki', '084882343658', 0, '6af6a6d0e58f21-96722830-38372333', NULL),
(699, '21625', 'MAULANA DEVANO', 39, 'Laki-laki', '083343292475', 0, '6af6a6d12131b0-51064747-30587355', NULL),
(700, '21626', 'MUHAMAD FAIZ', 39, 'Laki-laki', '088879525611', 0, '6af6a6d14b6982-93888489-32246174', NULL),
(701, '21627', 'MUHAMAD ZIDAN ALPAHRI', 39, 'Laki-laki', '085931025271', 0, '6af6a6d176f791-43473325-52066639', NULL),
(702, '21628', 'RAFA SURYA PRANATA', 39, 'Laki-laki', '081547374338', 0, '6af6a6d1a96627-56286790-40494895', NULL),
(703, '21629', 'STEVANUS AGINTA GINTING', 39, 'Laki-laki', '086618926823', 0, '6af6a6d1d818b4-68246002-72782054', NULL),
(704, '21630', 'TEGUH ADIRA BAHARI MARPAUNG', 39, 'Laki-laki', '084696689457', 0, '6af6a6d21670b5-19256444-60044510', NULL),
(705, '22020+', 'TERESIA AGATA', 39, 'Perempuan', '089155819200', 0, '6af6a6d243eb75-60694908-45318143', NULL),
(706, '22021+', 'ERLANGGA SAPUTRA', 39, 'Laki-laki', '085736462531', 0, '6af6a6d274b262-45322639-21678829', NULL),
(707, '22618+', 'IQBAL HANAFIE HADIL MAJID', 39, 'Laki-laki', '084993808565', 0, '6af6a6d29feb06-59321825-54681875', NULL),
(708, '21296*', 'BERLIAN AFANDI', 40, 'Laki-laki', '084877520294', 0, '6af6a6d2cc1a98-61932613-14339685', NULL),
(709, '21631', 'ADI SANTOSA', 40, 'Laki-laki', '084713453204', 0, '6af6a6d30487a1-95759790-44960123', NULL),
(710, '21633', 'AKBAR ALIFIYAN SAPUTRA', 40, 'Laki-laki', '084482238042', 0, '6af6a6d3393fd0-14793697-95380847', NULL),
(711, '21634', 'AKBAR REZKY', 40, 'Laki-laki', '089080621072', 0, '6af6a6d36d41e1-25702899-85119301', NULL),
(712, '21636', 'BAYU PUTRA IRAWAN', 40, 'Laki-laki', '081106456634', 0, '6af6a6d3a0db35-03426831-88951286', NULL),
(713, '21637', 'BONAVENTURA BANYU VITO', 40, 'Laki-laki', '089292791081', 0, '6af6a6d3cd2930-05064082-98299338', NULL),
(714, '21639', 'DHANAN NOVA RIO', 40, 'Laki-laki', '084482141802', 0, '6af6a6d405b252-12530290-52961307', NULL),
(715, '21640', 'ERVAN RADITIA SAPUTRA', 40, 'Laki-laki', '082145921803', 0, '6af6a6d4354264-95272092-43632482', NULL),
(716, '21641', 'FARIT EFENDI', 40, 'Laki-laki', '085759234471', 0, '6af6a6d46131f0-83206204-45967325', NULL),
(717, '21642', 'FATHIR VIO PRANATA', 40, 'Laki-laki', '084745927824', 0, '6af6a6d48bf119-27739946-25293392', NULL),
(718, '21643', 'FIKRI REZA AFFANDI', 40, 'Laki-laki', '088982597239', 0, '6af6a6d4b96643-61896780-84425910', NULL),
(719, '21644', 'FIRMAN ADI WIJAYA', 40, 'Laki-laki', '081955345537', 0, '6af6a6d4e63c60-14059678-96118353', NULL),
(720, '21645', 'GERRAD VARGAS PRATAMA', 40, 'Laki-laki', '087271954644', 0, '6af6a6d5209a06-49146481-86588168', NULL),
(721, '21646', 'HABIBULLAH', 40, 'Laki-laki', '081977515194', 0, '6af6a6d54b5cb4-37080642-80610600', NULL),
(722, '21647', 'HAFIAN SETIAWAN HAMKA', 40, 'Laki-laki', '089691572571', 0, '6af6a6d5770d72-09385534-62723451', NULL),
(723, '21648', 'HARIS ZULL AZIZ', 40, 'Laki-laki', '086124453431', 0, '6af6a6d5f04110-98798209-62838809', NULL),
(724, '21649', 'HUDZAIFAL SYAFI AJI', 40, 'Laki-laki', '086704841644', 0, '6af6a6d62aa967-59553539-89425607', NULL),
(725, '21650', 'ILHAM CATUR KUSUMA', 40, 'Laki-laki', '084712367625', 0, '6af6a6d6565626-41936482-95310551', NULL),
(726, '21651', 'LUKY ARNAN', 40, 'Laki-laki', '086493800024', 0, '6af6a6d6814996-39784929-12549155', NULL),
(727, '21653', 'M.HAFIZ FAHRUDIN', 40, 'Laki-laki', '087597996327', 0, '6af6a6d6ad4953-09804317-23579665', NULL),
(728, '21654', 'MAULANA RAMA BAGASKARA', 40, 'Laki-laki', '085033992825', 0, '6af6a6d6dd4bb3-55905556-71355673', NULL),
(729, '21655', 'MICHAEL PRATAMA NABABAN', 40, 'Laki-laki', '089462806178', 0, '6af6a6d7207bc9-15840776-53209440', NULL),
(730, '21656', 'MUHAMAD FARHANUDIN', 40, 'Laki-laki', '082140169349', 0, '6af6a6d75343c3-45359549-34427380', NULL),
(731, '21657', 'MUHAMAD TEGAR PRATAMA WIDJAYA', 40, 'Laki-laki', '087161404428', 0, '6af6a6d77e0dd6-85169814-60345078', NULL),
(732, '21658', 'RAFAEL EVANZA', 40, 'Laki-laki', '086642201119', 0, '6af6a6d7aa5ef3-29161497-36595238', NULL),
(733, '21659', 'RAFFI DARMAWAN', 40, 'Laki-laki', '083196545325', 0, '6af6a6d7d61261-99081115-33935414', NULL),
(734, '21660', 'RAYHAN PRATAMA', 40, 'Laki-laki', '083476426797', 0, '6af6a6d80e54d5-54152570-95382330', NULL),
(735, '21661', 'ROBI ADI SAPUTRA', 40, 'Laki-laki', '082094024844', 0, '6af6a6d83b4b06-96526715-75654063', NULL),
(736, '21662', 'TITO DWI ALDIANSYAH', 40, 'Laki-laki', '088339176912', 0, '6af6a6d8685617-49527832-42458110', NULL),
(737, '21663', 'TONI ILHAM WIRANATA', 40, 'Laki-laki', '089597198563', 0, '6af6a6d89512a9-13935827-13432721', NULL),
(738, '21664', 'UKI ASROHIM ANANGSYAH', 40, 'Laki-laki', '083880327491', 0, '6af6a6d8c5e7c3-37758267-88527380', NULL),
(739, '21665', 'WHELY AFRIYANSYAH', 40, 'Laki-laki', '086859286614', 0, '6af6a6d8f32f63-48584532-75930342', NULL),
(740, '21704', 'AKBAR DUTHA PANJAYA', 40, 'Laki-laki', '084642197907', 0, '6af6a6d92d85d5-34710627-39476722', NULL),
(741, '21743', 'ANANDA BIMANTIO', 40, 'Laki-laki', '087049001493', 0, '6af6a6d95f9770-66071838-74471820', NULL),
(742, '22023', 'FANO DIAS PAMUNGKAS', 40, 'Laki-laki', '081546696950', 0, '6af6a6d990a3a5-39458984-77970173', NULL),
(743, '22024', 'IBRAN ANANG KURNIAWAN', 40, 'Laki-laki', '089333798503', 0, '6af6a6d9c58c44-08521855-46470546', NULL),
(744, '21667', 'ABID HAFIZH NASHRULLAH', 41, 'Laki-laki', '086587537178', 0, '6af6a6d9f23ad2-37539075-13183130', NULL),
(745, '21668', 'ADHIRA PRATAMA', 41, 'Laki-laki', '085296710795', 0, '6af6a6da30f540-89482834-43988178', NULL),
(746, '21669', 'ANDRI AKBAR WICAKSONO', 41, 'Laki-laki', '082232285036', 0, '6af6a6da615f01-41805766-96420189', NULL),
(747, '21670', 'ANINDYAKA PUTRI ALIFAH', 41, 'Perempuan', '088106906538', 0, '6af6a6da9520e0-74920076-13425298', NULL),
(748, '21671', 'ARYA DWI SAPUTRA', 41, 'Laki-laki', '087292076361', 0, '6af6a6dac18758-29294034-68069966', NULL),
(749, '21672', 'DAVA PUTRA ERLANGGA', 41, 'Laki-laki', '085659161352', 0, '6af6a6daed4872-27383972-83471557', NULL),
(750, '21673', 'DENIS FARIS RAMADHAN', 41, 'Laki-laki', '082439622619', 0, '6af6a6db2698b9-43298559-27006501', NULL),
(751, '21674', 'DIKI FERDIAN', 41, 'Laki-laki', '084226113732', 0, '6af6a6db571a23-76283199-77818465', NULL),
(752, '21675', 'DION ZULLIAN', 41, 'Laki-laki', '088184602688', 0, '6af6a6db87a221-84636838-34124354', NULL),
(753, '21676', 'ELVA MARDIVA SARI', 41, 'Perempuan', '081855256552', 0, '6af6a6dbb4af42-18803353-20798468', NULL),
(754, '21677', 'ERLANGGA PRATAMA PUTRA', 41, 'Laki-laki', '081104906255', 0, '6af6a6dbe09ea1-45512238-26396062', NULL),
(755, '21678', 'FARID HANIF MARUF', 41, 'Laki-laki', '085607762160', 0, '6af6a6dc193fb4-81805605-20480682', NULL),
(756, '21679', 'FEBIAN AJI PERDANA', 41, 'Laki-laki', '088285786023', 0, '6af6a6dc467420-39247910-50027154', NULL),
(757, '21680', 'GILANG ALFARYZI', 41, 'Laki-laki', '087418301077', 0, '6af6a6dc732ee3-05382414-30307169', NULL),
(758, '21681', 'GOLDY SENNAWIBO', 41, 'Laki-laki', '082047905204', 0, '6af6a6dc9e8b09-84804071-66145114', NULL),
(759, '21682', 'HANIF ABIYYU MUHADIB', 41, 'Laki-laki', '082825989011', 0, '6af6a6dcce1711-60810006-27574335', NULL),
(760, '21683', 'HESEN EZA KHASYAFFANI', 41, 'Laki-laki', '087519578899', 0, '6af6a6dd0664d7-50218507-58185560', NULL),
(761, '21684', 'JORDAN FERDIANSYAH', 41, 'Laki-laki', '089805620900', 0, '6af6a6dd3b2082-57092559-94895343', NULL),
(762, '21685', 'M.RIDWAN MAULANA', 41, 'Laki-laki', '084643576871', 0, '6af6a6dd66bee4-42134666-93507312', NULL),
(763, '21686', 'MALIK UBAIDILLAH FAWZI', 41, 'Laki-laki', '082960488639', 0, '6af6a6dd9216e1-91137010-61252213', NULL),
(764, '21687', 'MUAMMAR ADAM ABIMANYU', 41, 'Laki-laki', '088737025391', 0, '6af6a6ddbe83d8-81407176-17148312', NULL),
(765, '21688', 'MUHAMAD FARHAN AROYAN', 41, 'Laki-laki', '087852415525', 0, '6af6a6ddea15b9-66607502-19482380', NULL),
(766, '21689', 'MUHAMAD IQBAL CHAMDANI', 41, 'Laki-laki', '089123612497', 0, '6af6a6de29d3a4-06359485-78719845', NULL),
(767, '21690', 'MUHAMMAD FAQIH ASH SHIDIK', 41, 'Laki-laki', '087462972995', 0, '6af6a6de56a524-28959220-97596629', NULL),
(768, '21691', 'NADHIF PURNOMO', 41, 'Laki-laki', '087648059419', 0, '6af6a6de81d807-40601859-65206725', NULL),
(769, '21692', 'OKY AFRIANTO', 41, 'Laki-laki', '084853479481', 0, '6af6a6deb0d244-46457340-95543846', NULL),
(770, '21693', 'QAISARJUN', 41, 'Laki-laki', '087333678472', 0, '6af6a6dedc66b8-96523543-52903638', NULL),
(771, '21694', 'RADIT VANESSA PUTRA', 41, 'Laki-laki', '088033702319', 0, '6af6a6df1a9004-19099498-69440135', NULL),
(772, '21695', 'RAFA ARDIAN NIZZA', 41, 'Laki-laki', '087533932947', 0, '6af6a6df46b833-67092337-56456200', NULL),
(773, '21696', 'RAFA OKTAVIANO', 41, 'Laki-laki', '083691864041', 0, '6af6a6df7380a3-41178192-67963376', NULL),
(774, '21697', 'RAIHAN AKBAR', 41, 'Laki-laki', '086474354351', 0, '6af6a6df9f52d0-20936051-90027723', NULL),
(775, '21698', 'RAYA FAQIH SAPUTRA', 41, 'Laki-laki', '089922723063', 0, '6af6a6dfcbea89-12201534-10310771', NULL),
(776, '21699', 'REHAAN FIRDAUS', 41, 'Laki-laki', '082227193073', 0, '6af6a6e002a5b0-25959813-86074114', NULL),
(777, '21700', 'RIZKY AGUNG SATRIO', 41, 'Laki-laki', '086461974809', 0, '6af6a6e033c574-07558950-16491100', NULL),
(778, '21702', 'SYAHRIN KHOIRUL AHMAD', 41, 'Laki-laki', '083319936135', 0, '6af6a6e061f604-74575687-89602606', NULL),
(779, '22010+', 'RIDHAN ALDI WINATA', 41, 'Laki-laki', '081594312071', 0, '6af6a6e08cf9e2-55930603-27320882', NULL),
(780, '21638', 'CAESAR ZELIG RAMADHAN', 42, 'Laki-laki', '081654477195', 0, '6af6a6e0b82011-49648811-63680675', NULL),
(781, '21703', 'AHMAD NAFI ALHIDZQY', 42, 'Laki-laki', '086288227800', 0, '6af6a6e0e3e3f2-20120377-74315374', NULL),
(782, '21705', 'ALVARO DAVIS SEPTIAN', 42, 'Laki-laki', '083980491761', 0, '6af6a6e121fdb5-37760533-30842908', NULL),
(783, '21706', 'ANDRI STIAWAN', 42, 'Laki-laki', '084034047118', 0, '6af6a6e14f1502-58320986-53990976', NULL),
(784, '21707', 'ARAYHODYA ZELDAN ERLANGGA', 42, 'Laki-laki', '085570828113', 0, '6af6a6e17a3b34-49291278-69250928', NULL),
(785, '21708', 'ARJUN ZULFANI', 42, 'Laki-laki', '087045593274', 0, '6af6a6e1a503c4-69711846-59435724', NULL),
(786, '21709', 'BAGUS RAHMADANI', 42, 'Laki-laki', '087625464411', 0, '6af6a6e1cf74c8-76180576-96557372', NULL),
(787, '21710', 'BAYU PRATAMA', 42, 'Laki-laki', '082785736751', 0, '6af6a6e20d20c2-16777190-13522979', NULL),
(788, '21711', 'DAFIS ARYA PRATAMA', 42, 'Laki-laki', '087099469983', 0, '6af6a6e2399cd8-57866313-22620623', NULL),
(789, '21712', 'DAVIN PUTRA FADILLA', 42, 'Laki-laki', '083987248494', 0, '6af6a6e265a397-54766521-84781741', NULL),
(790, '21713', 'DIKI IRAWAN', 42, 'Laki-laki', '086928691380', 0, '6af6a6e290e209-12665044-68352560', NULL),
(791, '21714', 'FAJAR HENGKI SETIAWAN', 42, 'Laki-laki', '086805759868', 0, '6af6a6e2bd51e1-55252032-41017612', NULL),
(792, '21715', 'FERDY PURNOMO', 42, 'Laki-laki', '088531118333', 0, '6af6a6e2e7f861-50526051-73824165', NULL),
(793, '21716', 'FINZA FAJAR RAMADHAN', 42, 'Laki-laki', '086242173772', 0, '6af6a6e323a283-76536427-29569169', NULL),
(794, '21717', 'FRADIKA AKBAR MAULANA', 42, 'Laki-laki', '086237376063', 0, '6af6a6e34edf11-35826791-64003294', NULL),
(795, '21718', 'FURQON MULYADI YANSA', 42, 'Laki-laki', '087166868574', 0, '6af6a6e37dd699-91876504-17232492', NULL),
(796, '21719', 'GANESHA KHALIS SADIDA', 42, 'Laki-laki', '085419627962', 0, '6af6a6e3ae3642-21157823-34534531', NULL),
(797, '21721', 'KEVIN RIDHO KURNIAWAN', 42, 'Laki-laki', '081116402431', 0, '6af6a6e3d99ae0-16111309-18702561', NULL),
(798, '21722', 'MEIGI ALSAFI', 42, 'Laki-laki', '088055556030', 0, '6af6a6e4162f68-00640454-12568944', NULL),
(799, '21724', 'MUHAMAD NUR ALIF', 42, 'Laki-laki', '082982979741', 0, '6af6a6e4420525-65634316-85345239', NULL),
(800, '21725', 'MUHAMAD RIJAL', 42, 'Laki-laki', '085510938155', 0, '6af6a6e46cf5a6-86147149-82988526', NULL),
(801, '21726', 'MUHAMMAD HAIKAL', 42, 'Laki-laki', '086923206003', 0, '6af6a6e497cd68-33366042-48058697', NULL),
(802, '21727', 'MUHAMMAD RISKI FADILLAH', 42, 'Laki-laki', '086204041308', 0, '6af6a6e4c47d46-28563348-23802590', NULL),
(803, '21728', 'PAHRI RIFQI', 42, 'Laki-laki', '086698759353', 0, '6af6a6e4f03351-59906755-13037275', NULL),
(804, '21729', 'PANGESTU FAHRI HARDIYANSYAH', 42, 'Laki-laki', '086923301988', 0, '6af6a6e528c513-49458680-45576500', NULL),
(805, '21730', 'RADITIA DWI ANDIKA', 42, 'Laki-laki', '088868054898', 0, '6af6a6e5588fe6-50465542-62508669', NULL),
(806, '21732', 'RHAMA ZIDAN ALFA RUQI', 42, 'Laki-laki', '085646751885', 0, '6af6a6e583e873-81239838-69016610', NULL),
(807, '21733', 'RISKI BAYU RAMADHAN', 42, 'Laki-laki', '089673185158', 0, '6af6a6e5b59680-96309194-22358296', NULL),
(808, '21734', 'RIZIQ FADHLIAN', 42, 'Laki-laki', '083316787198', 0, '6af6a6e5e0dfd6-51528896-15420258', NULL),
(809, '21735', 'SETYO PUTRA DILYA', 42, 'Laki-laki', '082503068227', 0, '6af6a6e619e222-37559840-34054673', NULL),
(810, '21736', 'WISNU NURAYHAN', 42, 'Laki-laki', '083792347639', 0, '6af6a6e647f3e1-22550199-51879500', NULL),
(811, '21737', 'ZIDANE IQBALKIS MAULANA', 42, 'Laki-laki', '083799264931', 0, '6af6a6e672c581-25405333-20868540', NULL),
(812, '22015+', 'GADING PUTRA PRATAMA', 42, 'Laki-laki', '084239406957', 0, '6af6a6e69ea648-35163691-80096409', NULL),
(813, '22019 +', 'GALIH ADITYA SAPUTRA', 42, 'Laki-laki', '085078551333', 0, '6af6a6e6cb2825-14677272-26185504', NULL),
(814, '22022 +', 'DIKA ARDIANSYAH', 42, 'Laki-laki', '089677466102', 0, '6af6a6e709ba29-26016019-89589695', NULL),
(815, '21738', 'ABDUL AZIZ MAULANA', 43, 'Laki-laki', '085837082260', 0, '6af6a6e7358923-56581630-32727891', NULL),
(816, '21739', 'ABIED RAMADHANIE', 43, 'Laki-laki', '083875303857', 0, '6af6a6e7619529-33246470-99618462', NULL),
(817, '21740', 'ACHMAD ZHYDAN ANDESTA', 43, 'Laki-laki', '086231117883', 0, '6af6a6e78cecb9-85348752-40654020', NULL),
(818, '21741', 'ADE CHIWI ZUHLIYAN NUGROHO', 43, 'Laki-laki', '088299146480', 0, '6af6a6e7b9ef11-26623214-35437251', NULL),
(819, '21742', 'ADITYA ASSIDIK', 43, 'Laki-laki', '088588769565', 0, '6af6a6e7e5e886-36370679-50604849', NULL),
(820, '21744', 'ANGGA PRATAMA', 43, 'Laki-laki', '084518871744', 0, '6af6a6e8247950-60218256-28172062', NULL),
(821, '21745', 'ANGGARA DANA RESTA', 43, 'Laki-laki', '089438411468', 0, '6af6a6e8506fd5-59400182-85281042', NULL),
(822, '21746', 'ARIF KHOIRUL ANWAR', 43, 'Laki-laki', '089410288290', 0, '6af6a6e87bf820-93359781-68549486', NULL),
(823, '21747', 'AZHAR HENDY KURNIAWAN', 43, 'Laki-laki', '084070964768', 0, '6af6a6e8a85c22-62099494-45185701', NULL),
(824, '21748', 'BASTIAN NURDIANSYAH', 43, 'Laki-laki', '089916336966', 0, '6af6a6e8d41530-94254928-13601469', NULL),
(825, '21749', 'DAMAS DARMAWAN', 43, 'Laki-laki', '083693985578', 0, '6af6a6e9109c60-66646835-88691700', NULL),
(826, '21750', 'DANDUNG PAMUNGKAS TRI HUSADA', 43, 'Laki-laki', '088612747444', 0, '6af6a6e9402529-58472360-90052704', NULL),
(827, '21751', 'DANIEL ERICXADEWA', 43, 'Laki-laki', '084361393222', 0, '6af6a6e9708931-55934706-91539850', NULL),
(828, '21752', 'DAVID NUR WAHID SAPUTRA', 43, 'Laki-laki', '082591589823', 0, '6af6a6e99c77b0-65608672-17882265', NULL),
(829, '21753', 'DEKA PERMANA', 43, 'Laki-laki', '082465576748', 0, '6af6a6e9c7ccf7-98202195-69977731', NULL),
(830, '21754', 'DZAKI ALFANI', 43, 'Laki-laki', '088943866829', 0, '6af6a6e9f2af96-63588191-50614422', NULL),
(831, '21755', 'EDRICK FIRZKY EVANDO', 43, 'Laki-laki', '088826851692', 0, '6af6a6ea2cd930-41235077-98903766', NULL),
(832, '21756', 'ELIKA TIFFANY FAIVEL', 43, 'Perempuan', '085748253283', 0, '6af6a6ea576172-86201777-28768560', NULL),
(833, '21757', 'FIKRI HANIP PRAMONO', 43, 'Laki-laki', '089421518487', 0, '6af6a6ea84d3d1-44666067-41843147', NULL),
(834, '21758', 'HAFIZH GHAISAN PUTRA', 43, 'Laki-laki', '088854238082', 0, '6af6a6eab0fb96-41000005-10484729', NULL),
(835, '21759', 'IKHSAN ARIFIANSYAH', 43, 'Laki-laki', '084037867512', 0, '6af6a6eadd40d9-52437882-34821525', NULL),
(836, '21760', 'M. TEGAR ALBRIANSYAH', 43, 'Laki-laki', '082870403050', 0, '6af6a6eb15a302-76101042-61334764', NULL),
(837, '21761', 'MARVEL ADITYA PRATAMA', 43, 'Laki-laki', '087371573279', 0, '6af6a6eb417450-45235167-36911819', NULL),
(838, '21762', 'MOHAMAD RIZKI', 43, 'Laki-laki', '086447717367', 0, '6af6a6eb6da4d6-03034212-28370976', NULL),
(839, '21764', 'MUHAMAD IQBAL', 43, 'Laki-laki', '084658080160', 0, '6af6a6eb98a596-80371862-73734631', NULL),
(840, '21765', 'MUHAMMAD ARWANI', 43, 'Laki-laki', '085667181604', 0, '6af6a6ebc57d95-50146588-68300476', NULL),
(841, '21766', 'NATAN ATHALASYA', 43, 'Laki-laki', '089081544414', 0, '6af6a6ebf0b610-14735244-25406124', NULL),
(842, '21768', 'RAFI DWIKA WICAKSONO', 43, 'Laki-laki', '086922713963', 0, '6af6a6ec2fa4b0-91150962-27434571', NULL),
(843, '21769', 'RIFQOH WIDAAD', 43, 'Laki-laki', '085418232833', 0, '6af6a6ec5b2098-19621280-70506913', NULL),
(844, '21772', 'WILDAN PRADIKA RAKOSAH', 43, 'Laki-laki', '088949781901', 0, '6af6a6ec8944e1-42307979-50894899', NULL),
(845, '21773', 'ZIA ULHAQ', 43, 'Laki-laki', '086075963527', 0, '6af6a6ecb4b463-49316296-48652533', NULL),
(846, '22008+', 'DEFAN SAPUTRA', 43, 'Laki-laki', '086206015111', 0, '6af6a6ece003c2-57209957-36082691', NULL),
(847, '21774', 'ANDINI MARCELIA PUTRI', 44, 'Perempuan', '083746317213', 0, '6af6a6ed1b6a11-50527140-48171711', NULL),
(848, '21775', 'ARSYA ANNISA', 44, 'Perempuan', '089697354961', 0, '6af6a6ed472f31-18462730-91540976', NULL),
(849, '21776', 'ASTRI YULIANTI', 44, 'Perempuan', '082181241943', 0, '6af6a6ed726cf7-86205231-26895228', NULL),
(850, '21777', 'ATHALLAH DIENZA', 44, 'Laki-laki', '081958682846', 0, '6af6a6ed9ea133-98114634-49097750', NULL),
(851, '21778', 'CHIKA AMELIA', 44, 'Perempuan', '084163119785', 0, '6af6a6edca8db9-56292989-54132407', NULL),
(852, '21779', 'FADIL HAIDAR', 44, 'Laki-laki', '089963334018', 0, '6af6a6ee057868-83155420-27137130', NULL),
(853, '21780', 'FARID SULAIMAN', 44, 'Laki-laki', '082812140441', 0, '6af6a6ee325892-04481641-39094904', NULL),
(854, '21781', 'FARKAS  DWI  OKTAVIAN', 44, 'Laki-laki', '081127978094', 0, '6af6a6ee603477-20879172-14190313', NULL),
(855, '21782', 'FAWWAZ OXAFINO', 44, 'Laki-laki', '081939042955', 0, '6af6a6ee8aa661-17631874-26820609', NULL),
(856, '21783', 'GIO ADIL DWI PUTRA', 44, 'Laki-laki', '089703905715', 0, '6af6a6eeb9c521-22222647-45665739', NULL),
(857, '21784', 'ILHAM AKBAR PRATAMA', 44, 'Laki-laki', '087635473142', 0, '6af6a6eee59c64-42250334-21018737', NULL),
(858, '21785', 'KEYSHA AMYLYA PUTRI', 44, 'Perempuan', '086241752544', 0, '6af6a6ef282973-06863541-88400264', NULL),
(859, '21786', 'LOVENIA GALOH KANAYA', 44, 'Perempuan', '087825844140', 0, '6af6a6ef540c21-26194048-75727769', NULL),
(860, '21787', 'M. DHIKA MAULANA', 44, 'Laki-laki', '084460967357', 0, '6af6a6ef7f1240-47223970-41991082', NULL),
(861, '21788', 'MUHAMAD RAYHAN KAMRI', 44, 'Laki-laki', '088293453178', 0, '6af6a6efab55d1-31249091-45738210', NULL),
(862, '21789', 'MUHAMMAD ALI RIDHO MAULANA', 44, 'Laki-laki', '086756332150', 0, '6af6a6efdc1673-54174710-84962861', NULL),
(863, '21790', 'MUHAMMAD PIZTON PRATAMA', 44, 'Laki-laki', '081667779376', 0, '6af6a6f0168ea7-06903440-75992821', NULL),
(864, '21791', 'NAYMAH NUR LATIFAH', 44, 'Perempuan', '082445662585', 0, '6af6a6f0475e35-87550747-59864401', NULL),
(865, '21792', 'PUTRI ALAN SYAFIRA', 44, 'Perempuan', '085693307665', 0, '6af6a6f0741f06-21068710-95729879', NULL),
(866, '21793', 'RAFA RIZQULLOH', 44, 'Laki-laki', '085710360983', 0, '6af6a6f0a58183-90295251-25332600', NULL),
(867, '21794', 'RAFI ANANDA', 44, 'Laki-laki', '088934927891', 0, '6af6a6f0d10c03-90164408-14350006', NULL),
(868, '21795', 'RAMA MAULANA SANJAYA', 44, 'Laki-laki', '087887950851', 0, '6af6a6f109a4e8-96630861-98531007', NULL),
(869, '21796', 'RISKA MARTELIANA', 44, 'Perempuan', '084466589567', 0, '6af6a6f138fa36-02358988-15208613', NULL),
(870, '21797', 'RISTHA AQELIA NAFIZHA', 44, 'Perempuan', '088429141456', 0, '6af6a6f164ee88-30863795-42790877', NULL),
(871, '21798', 'TAZA FIKRI ALWASI', 44, 'Laki-laki', '083303082117', 0, '6af6a6f1911134-28632670-67641905', NULL),
(872, '21799', 'TIARA KARTIKA AYU', 44, 'Perempuan', '082625792787', 0, '6af6a6f1bdb727-75284785-48664527', NULL),
(873, '21800', 'TRIAS ARVIN ARKANANTA', 44, 'Laki-laki', '087665963761', 0, '6af6a6f1e90457-97322703-56467289', NULL),
(874, '21801', 'VELA NUR IRAWATI', 44, 'Perempuan', '088995970241', 0, '6af6a6f22a9639-36574976-21595928', NULL),
(875, '21883', 'NAZUA SALSA BILA', 44, 'Perempuan', '083479708607', 0, '6af6a6f2552332-67376986-29753446', NULL),
(876, '21632', 'M.RAZZAN PUTRA WIDJANARKO', 45, 'Laki-laki', '084095476665', 0, '6af6a6f27ffb92-73159805-42810737', NULL),
(877, '21731', 'RAFAEL ALFIN AFRILLIO', 45, 'Laki-laki', '089639245200', 0, '6af6a6f2ab96f1-59165208-77052107', NULL),
(878, '21803', 'ANDRA KHOERU ROHMAN', 45, 'Laki-laki', '084026113008', 0, '6af6a6f2d73800-00159799-43910410', NULL),
(879, '21804', 'ANDRE KHOERU ROKHIM', 45, 'Laki-laki', '089786748825', 0, '6af6a6f313abd0-99152053-16881454', NULL),
(880, '21805', 'AKBAR ALAMSAH', 45, 'Laki-laki', '085728765136', 0, '6af6a6f340d517-37532309-66572979', NULL),
(881, '21806', 'ALIF ALFARRO', 45, 'Laki-laki', '086488854841', 0, '6af6a6f36c0ab2-69328820-25131291', NULL),
(882, '21807', 'ANISA TIRANI PUTRI', 45, 'Perempuan', '082566942273', 0, '6af6a6f39dd472-15850012-75262105', NULL),
(883, '21808', 'ARIYA SAPUTRA', 45, 'Laki-laki', '086884882440', 0, '6af6a6f3ce6c64-42886044-27510670', NULL),
(884, '21809', 'ARUM FRISKA PRAMESWARI', 45, 'Perempuan', '083783290795', 0, '6af6a6f40c1680-54964068-91023211', NULL),
(885, '21810', 'CAHAYA SALSABILA', 45, 'Perempuan', '084131575764', 0, '6af6a6f4380127-47600904-43769294', NULL),
(886, '21811', 'DE VALDO OKTORI KINO', 45, 'Laki-laki', '085996775663', 0, '6af6a6f46ea853-43088033-23020358', NULL),
(887, '21812', 'ELZA DWI SAFITRI', 45, 'Perempuan', '086924716023', 0, '6af6a6f49d0a10-84678978-37059952', NULL),
(888, '21813', 'FASYA ALIFA NUHA', 45, 'Perempuan', '083392080953', 0, '6af6a6f4ca57f9-66410162-60199827', NULL),
(889, '21814', 'FEBY NURUL AINI', 45, 'Perempuan', '088235363119', 0, '6af6a6f502e020-71643071-28777745', NULL),
(890, '21815', 'GEMA AKA WIJAYA', 45, 'Laki-laki', '084332894265', 0, '6af6a6f533a529-41131924-25921374', NULL),
(891, '21816', 'INDRA SAPUTRA', 45, 'Laki-laki', '086649827836', 0, '6af6a6f55f4558-46611242-26220024', NULL),
(892, '21817', 'KEYSHA AZAHRA', 45, 'Perempuan', '082149938334', 0, '6af6a6f5905058-99866883-27933910', NULL),
(893, '21818', 'KHOLIFATUL JANNAH', 45, 'Perempuan', '082351531223', 0, '6af6a6f5c10246-18538157-97061718', NULL),
(894, '21819', 'RENATA ERVINA', 45, 'Perempuan', '088110054933', 0, '6af6a6f5ebfce9-07468117-63049575', NULL),
(895, '21820', 'RESTY ELISA PUTRI', 45, 'Perempuan', '082970753705', 0, '6af6a6f6272d31-24131440-52245237', NULL),
(896, '21821', 'REZKI PERDANA', 45, 'Laki-laki', '082137651678', 0, '6af6a6f651b2e9-85363870-69086975', NULL),
(897, '21822', 'RIZKY ADITYA', 45, 'Laki-laki', '087805745017', 0, '6af6a6f67c9bb3-73635592-63523892', NULL),
(898, '21823', 'SUPIAH', 45, 'Perempuan', '087010379415', 0, '6af6a6f6a95150-11244183-25821334', NULL),
(899, '21824', 'TOMMY ALVIANO SAPUTRA', 45, 'Laki-laki', '085284391408', 0, '6af6a6f6d5d284-97663928-12239142', NULL),
(900, '21825', 'TRIA NUR VADILLA', 45, 'Perempuan', '087483366056', 0, '6af6a6f70f4095-07614632-28635403', NULL),
(901, '21826', 'USWATUN APRILIA LESTARI', 45, 'Perempuan', '081470939445', 348, '6af6a6f73b28c6-16622123-55603309', NULL),
(902, '21827', 'VENI ASTUTI', 45, 'Perempuan', '083694860228', 0, '6af6a6f76776d2-55079720-33406365', NULL),
(903, '21828', 'VICA SALSABILA HIDAYAT', 45, 'Perempuan', '085567816720', 0, '6af6a6f7981f02-92816319-61252692', NULL),
(904, '21829', 'VIDIA NUR FITA', 45, 'Perempuan', '089573276057', 0, '6af6a6f7c3f6d9-89835396-17047104', NULL),
(905, '21830', 'VIKA PUSPITA SARI', 45, 'Perempuan', '087567496105', 0, '6af6a6f8004920-50895291-55444991', NULL),
(906, '22029+', 'SYIFA RAHDATUL AINI', 45, 'Perempuan', '088047877267', 0, '6af6a6f8303635-13861043-93062692', NULL),
(907, '21770', 'ULLY JASSON AJI WIJAYA', 46, 'Laki-laki', '081945826486', 0, '6af6a6f8602ff1-73977266-80037012', NULL),
(908, '21771', 'VIAN JULIANSAH', 46, 'Laki-laki', '089894847574', 0, '6af6a6f88fcca6-12006799-70924254', NULL),
(909, '21831', 'ADITIA NUR HAFIS', 46, 'Laki-laki', '085774080233', 0, '6af6a6f8bcabe5-63717066-99442719', NULL),
(910, '21833', 'ALVINO AUSHAF', 46, 'Laki-laki', '082867302554', 0, '6af6a6f8e8e2a6-80099177-40452482', NULL),
(911, '21834', 'ANGGITA ARNELITA', 46, 'Perempuan', '082948728483', 0, '6af6a6f92c0a64-18662123-99097560', NULL),
(912, '21835', 'ANNISA AULIA', 46, 'Perempuan', '084919706735', 0, '6af6a6f9579b33-05576208-85181284', NULL),
(913, '21836', 'AULIA ASYIFA', 46, 'Perempuan', '083615507143', 0, '6af6a6f9845d86-91809162-67089596', NULL),
(914, '21837', 'CAESAR FADEL MOHAMMAD', 46, 'Laki-laki', '085951406973', 0, '6af6a6f9b23c85-45141352-16019151', NULL),
(915, '21838', 'DAFFA PIRLO WIBOWO', 46, 'Laki-laki', '084274958945', 0, '6af6a6f9de33b6-58259125-28509763', NULL),
(916, '21839', 'DIAZ SHODIQ RAMADHAN', 46, 'Laki-laki', '085838789671', 987, '6af6a6fa1803c9-77632311-68272669', ''),
(917, '21840', 'DIKA PRATAMA', 46, 'Laki-laki', '086687206971', 0, '6af6a6fa445748-64045984-94354989', NULL),
(918, '21841', 'DIKI APRIANSYAH WANI', 46, 'Laki-laki', '081083651970', 566, '6af6a6fa70ab41-32224802-76840319', NULL),
(919, '21842', 'ERIK HENDRIYANSAH', 46, 'Laki-laki', '089285415473', 0, '6af6a6fa9ccbe8-52598488-10630588', NULL);
INSERT INTO `tb_siswa` (`id_siswa`, `nis`, `nama_siswa`, `id_kelas`, `jenis_kelamin`, `no_hp`, `poin_pelanggaran`, `unique_code`, `rfid_code`) VALUES
(920, '21843', 'HASPARINA ALDIFA YUNITA', 46, 'Perempuan', '082320763135', 0, '6af6a6facad3d0-43525774-90242951', NULL),
(921, '21844', 'KAAFANI ZAM ZAMI', 46, 'Laki-laki', '081248786714', 0, '6af6a6fb07eb95-10679578-28751111', NULL),
(922, '21845', 'KAYLA SHALSABILLA', 46, 'Perempuan', '085067116918', 0, '6af6a6fb368147-41008878-24729030', NULL),
(923, '21846', 'MUHAMMAD AZKYAUL QULUB', 46, 'Laki-laki', '089957813353', 0, '6af6a6fb61eb24-97404487-93648407', NULL),
(924, '21847', 'NADINE ALMAYRA PRINCESSA', 46, 'Perempuan', '084289233844', 0, '6af6a6fb8cf388-07623981-22877491', NULL),
(925, '21848', 'NATASYA MELANI SALSABILA', 46, 'Perempuan', '083361388464', 0, '6af6a6fbb91f44-65543558-62501928', NULL),
(926, '21849', 'NIA RAMADANI', 46, 'Perempuan', '086633778586', 0, '6af6a6fbe3ebc0-30410121-18838746', NULL),
(927, '21850', 'NURUL AZIS', 46, 'Laki-laki', '088086172302', 0, '6af6a6fc1f7dd8-31050659-88680288', NULL),
(928, '21851', 'RESTU SANDICO', 46, 'Laki-laki', '087517938612', 0, '6af6a6fc4ae6a7-31882143-51532723', NULL),
(929, '21852', 'RIFKY FATHAN MUKTY', 46, 'Laki-laki', '081519709079', 0, '6af6a6fc76c036-61361338-94617734', NULL),
(930, '21853', 'RISKA MULYANI', 46, 'Perempuan', '081965067727', 0, '6af6a6fca37149-76573537-83866112', NULL),
(931, '21854', 'ROBI BANGKIT SAPUTRA', 46, 'Laki-laki', '082452066459', 0, '6af6a6fcd1ff85-31008231-26904480', NULL),
(932, '21855', 'SATRIA GELBI WIBOWO', 46, 'Laki-laki', '083710566582', 0, '6af6a6fd0a9299-35616336-72920468', NULL),
(933, '21856', 'SUKMA WAHYUDI', 46, 'Laki-laki', '081983297492', 0, '6af6a6fd36c482-18443723-71412438', NULL),
(934, '21857', 'VIA AMBARWATI', 46, 'Perempuan', '084888749350', 554, '6af6a6fd69c594-28098775-45909307', NULL),
(935, '21858', 'YULIA KENNY LARASTIKA', 46, 'Perempuan', '088987073217', 0, '6af6a6fd95b695-15689921-68974034', NULL),
(936, '21859', 'ZAHRA AULIA', 46, 'Perempuan', '089894264595', 0, '6af6a6fdc22470-91973439-18249489', NULL),
(937, '21860', 'ZALVA ANGGRAINI', 46, 'Perempuan', '086317189421', 0, '6af6a6fded5224-58336180-48344515', NULL),
(938, '22030', 'SIRLIA BINTA AUDILIA', 46, 'Perempuan', '088168204967', 0, '6af6a6fe299411-73226695-60740085', NULL),
(939, '21763', 'MUHAMAD DANAR KEHAN', 47, 'Laki-laki', '085161807235', 0, '6af6a6fe55c461-19012335-59607437', NULL),
(940, '21767', 'PUTRA DWI RADITYA', 47, 'Laki-laki', '089526836552', 0, '6af6a6fe8139f0-34368562-85906992', NULL),
(941, '21861', 'AGUNG TABAH PAMUNGKAS', 47, 'Laki-laki', '083030106617', 0, '6af6a6feb39b99-16903719-42368719', NULL),
(942, '21862', 'AJENG SENJA SAVANA', 47, 'Perempuan', '088664882079', 0, '6af6a6fedeb905-62179484-71493620', NULL),
(943, '21863', 'ALVINO ALFARIZI', 47, 'Laki-laki', '088763140509', 0, '6af6a6ff17ddb3-15878978-81531685', NULL),
(944, '21864', 'ANGGI LESTARI', 47, 'Perempuan', '081817804383', 0, '6af6a6ff44a2a3-47460175-76130358', NULL),
(945, '21865', 'ATHIF AMINUDDIN MUSYAFFA', 47, 'Laki-laki', '087146318035', 0, '6af6a6ff6fd469-86715347-24857654', NULL),
(946, '21866', 'AYU AMELDA', 47, 'Perempuan', '087114223633', 0, '6af6a6ffa1f863-33283355-29044809', NULL),
(947, '21867', 'DESI SOFI MAULITA', 47, 'Perempuan', '084131356954', 0, '6af6a6ffce2306-54447845-47327787', NULL),
(948, '21868', 'DINDA ROHLISTA', 47, 'Perempuan', '081422701550', 0, '6af6a700077a98-98294603-24805502', NULL),
(949, '21869', 'FATIMAH AZZAHRA', 47, 'Perempuan', '084700855390', 0, '6af6a7003638f6-11145166-14559584', NULL),
(950, '21870', 'HENGKI PRATAMA', 47, 'Laki-laki', '082067970820', 0, '6af6a700657dd9-36238689-74919611', NULL),
(951, '21871', 'IMANUELA DESTA CHARLYNDA', 47, 'Perempuan', '082926780541', 0, '6af6a70093fc77-72390753-31897975', NULL),
(952, '21872', 'INTAN ADELIA FEBIANI', 47, 'Perempuan', '082811967841', 0, '6af6a700c62f44-92472069-39906960', NULL),
(953, '21873', 'JIHAN APRILIA PUTRI', 47, 'Perempuan', '084965395580', 0, '6af6a7010183d7-38517470-66607470', NULL),
(954, '21874', 'KEYLA NAZUA', 47, 'Perempuan', '083363629219', 0, '6af6a70136a448-94737846-65098050', NULL),
(955, '21875', 'KURNIA NUR HAFIDZAH', 47, 'Perempuan', '089807209816', 0, '6af6a70161f782-28907988-33768073', NULL),
(956, '21877', 'MIDAUL HASANAH', 47, 'Perempuan', '084590711152', 0, '6af6a7018cd542-03396453-51689749', NULL),
(957, '21878', 'MUHAMMAD ABU ZAKARIA', 47, 'Laki-laki', '084645120421', 0, '6af6a701bb7ef3-19054678-90134761', NULL),
(958, '21879', 'MUHAMMAD IFFAND MAULANA', 47, 'Laki-laki', '086009268066', 0, '6af6a701e77d62-96805868-49799556', NULL),
(959, '21880', 'MUTIARA EVELIN', 47, 'Perempuan', '087380780055', 0, '6af6a7022074f2-02941395-90618529', NULL),
(960, '21881', 'NAFIRA OKTA LAYYINA', 47, 'Perempuan', '081251837136', 0, '6af6a7024b1211-18629619-76408540', NULL),
(961, '21882', 'NANDA PRATAMA', 47, 'Laki-laki', '082627677155', 0, '6af6a702761d56-83120490-39952201', NULL),
(962, '21884', 'RAFI VAN BARQI', 47, 'Laki-laki', '087249213370', 0, '6af6a702a68017-26473488-58815074', NULL),
(963, '21885', 'RIO PERDANA ATMAJA', 47, 'Laki-laki', '088380507338', 0, '6af6a702d1ae56-23743477-92745985', NULL),
(964, '21886', 'RISKI NUR ROHMAN', 47, 'Laki-laki', '081664847319', 0, '6af6a7030c3fe2-08070592-69542757', NULL),
(965, '21888', 'VIDYA AFIKA SARI', 47, 'Perempuan', '082274350418', 0, '6af6a7033ad484-97540072-90438300', NULL),
(966, '22005', 'IRMAN SURYANI', 47, 'Perempuan', '086491309593', 0, '6af6a7036704f1-86830877-83709780', NULL),
(967, '22012+', 'RIHA DATUL SALMA FADILA', 47, 'Perempuan', '085160575046', 0, '6af6a70392d771-70500467-44744765', NULL),
(968, '21889', 'ABIAN REVI ALFATIN', 48, 'Laki-laki', '083328710672', 0, '6af6a703bf1181-07826838-64716532', NULL),
(969, '21890', 'ADNIN DWI OKTAFIA', 48, 'Perempuan', '088507497883', 0, '6af6a703efcc24-23216082-16383239', NULL),
(970, '21891', 'ALBERTUS DEO VALENTINO', 48, 'Laki-laki', '081245522987', 0, '6af6a7042d3239-43909534-84323576', NULL),
(971, '21892', 'ANDREAN KAKA RAMADHAN', 48, 'Laki-laki', '087803990970', 0, '6af6a704585d93-18250100-60626896', NULL),
(972, '21893', 'DAMAR SEPTA RAMADHAN', 48, 'Laki-laki', '081676168421', 0, '6af6a704847f86-93842684-17551324', NULL),
(973, '21894', 'DANI DWI SETIAWAN', 48, 'Laki-laki', '081798112150', 0, '6af6a704afe269-77565864-41995732', NULL),
(974, '21895', 'DAVI ALFIANSYAH', 48, 'Laki-laki', '083555656321', 0, '6af6a704dc8439-74083949-93693116', NULL),
(975, '21896', 'DISKI TRIADI SAPUTRA', 48, 'Laki-laki', '086305160342', 0, '6af6a7051841e1-82839945-48822192', NULL),
(976, '21897', 'DZAKWAN ZEMAR ROHMADONA', 48, 'Laki-laki', '083553440342', 0, '6af6a705459d50-33954316-70536785', NULL),
(977, '21899', 'FARID AGUS HIDAYAT', 48, 'Laki-laki', '083660223333', 0, '6af6a705711867-38947127-38758654', NULL),
(978, '21901', 'GREGORIUS VALENTINO DINATA', 48, 'Laki-laki', '087540301973', 0, '6af6a7059ce8f6-40742278-65799435', NULL),
(979, '21902', 'LUTHFI FADHILAH RAMADHANI', 48, 'Laki-laki', '089309500117', 0, '6af6a705c82678-55981518-74229315', NULL),
(980, '21903', 'M.ZIDAN ARISKI', 48, 'Laki-laki', '088370987661', 0, '6af6a705f34ec1-47724768-65558372', NULL),
(981, '21904', 'MUHAMAD RIZQI ALFARIZQUNA', 48, 'Laki-laki', '086320115677', 0, '6af6a7062df1c5-73522546-56305189', NULL),
(982, '21905', 'MUHAMAD ZAKY KURNIAWAN', 48, 'Laki-laki', '082699887270', 0, '6af6a7065a2021-51801528-71412317', NULL),
(983, '21906', 'MUHAMMAD TAUFIK HIDAYAT', 48, 'Laki-laki', '086583444930', 0, '6af6a706855ce4-12064439-89026210', NULL),
(984, '21907', 'OPNU DIANSYAH', 48, 'Laki-laki', '081311570307', 0, '6af6a706b13bb7-51630392-96313679', NULL),
(985, '21908', 'PANDU TITO WIDANTO', 48, 'Laki-laki', '085278201677', 0, '6af6a706e3d6b2-83040621-10658688', NULL),
(986, '21909', 'RAFA ASKA RAFIF', 48, 'Laki-laki', '089904586976', 0, '6af6a7071fcdc2-07962349-30112940', NULL),
(987, '21910', 'RAFAEL ALVARO', 48, 'Laki-laki', '082139027119', 0, '6af6a7074c0132-70350546-22197539', NULL),
(988, '21911', 'RAHMAD HIDAYAD RIDWAN', 48, 'Laki-laki', '089303285822', 0, '6af6a70778bf83-78667972-49265599', NULL),
(989, '21912', 'REFAN RADIANSYAH PRASTIO', 48, 'Laki-laki', '084783282817', 0, '6af6a707a4fee9-99816997-79538717', NULL),
(990, '21913', 'RIKI ADIYANSYAH', 48, 'Laki-laki', '084776436931', 0, '6af6a707d0c7c1-17761890-27900019', NULL),
(991, '21914', 'RISKI CANDRA DINATA', 48, 'Laki-laki', '086882074066', 0, '6af6a708094634-37317920-78785974', NULL),
(992, '21915', 'RIZAL SAPUTRA', 48, 'Laki-laki', '085972484792', 0, '6af6a708355429-99160792-32141438', NULL),
(993, '21916', 'RIZKY PUTRA RAMADHAN', 48, 'Laki-laki', '088316648259', 0, '6af6a70861b8e2-11887674-29319025', NULL),
(994, '21917', 'YUDDHISTIRA GENTA PANGESTU', 48, 'Laki-laki', '089623534576', 0, '6af6a7088e0364-70284037-91604655', NULL),
(995, '21918', 'ZAHFRAN ALI FATIN', 48, 'Laki-laki', '083849232839', 0, '6af6a708b91ef5-23798781-71966843', NULL),
(996, '21919', 'ZIDANE ALFARIZKI', 48, 'Laki-laki', '085871743247', 0, '6af6a708e7dd39-74811210-42260399', NULL),
(997, '22018', 'ARKHAN ANDRIANSYAH', 48, 'Laki-laki', '083376077463', 0, '6af6a70921e4f2-96399969-51525420', NULL),
(998, '22025+', 'ZACKY AL MAHESA', 48, 'Laki-laki', '086464693977', 0, '6af6a709507c06-76516474-14849245', NULL),
(999, '22028+', 'IVALDO CAHYO IRFANSYAH', 48, 'Laki-laki', '083597724331', 0, '6af6a7097c4065-25507711-32604453', NULL),
(1000, '22031+', 'GHANIYU DERMAWAN', 48, 'Laki-laki', '088377088167', 0, '6af6a709a976c3-22952459-49232735', NULL),
(1001, '22615+', 'JOHAN HAIKAL DENIS', 48, 'Laki-laki', '087393195616', 0, '6af6a709d706b1-17976477-27190926', NULL),
(1002, '21920', 'ADES ARYA DINOVA', 49, 'Laki-laki', '084633987776', 0, '6af6a70a12d0d2-97518011-29020742', NULL),
(1003, '21921', 'ADRIAN FIRMANSYAH', 49, 'Laki-laki', '089986353481', 0, '6af6a70a436338-75481936-24864633', NULL),
(1004, '21922', 'AGUNG ANDREAN SAPUTRA', 49, 'Laki-laki', '082188332531', 0, '6af6a70a6fc936-49744914-19345338', NULL),
(1005, '21923', 'AGUNG PRADANA', 49, 'Laki-laki', '085310195918', 0, '6af6a70a9c4510-32046756-94763261', NULL),
(1006, '21924', 'ANDIKA PRATAMA', 49, 'Laki-laki', '084311931853', 0, '6af6a70ac960b1-60261281-40603764', NULL),
(1007, '21925', 'ANDREAS SATRIA TRI ATMAJA', 49, 'Laki-laki', '082125089309', 0, '6af6a70b012fc7-58673654-86533129', NULL),
(1008, '21926', 'BAYU RAMADANI', 49, 'Laki-laki', '088478529823', 0, '6af6a70b2f4f06-69951301-94053830', NULL),
(1009, '21927', 'CRISTIAN DWI KUNCORO', 49, 'Laki-laki', '081041531046', 0, '6af6a70b5b0698-11415567-96200805', NULL),
(1010, '21928', 'FANDO FRAMUJA', 49, 'Laki-laki', '084882343658', 0, '6af6a70b8732e2-57741447-40184674', NULL),
(1011, '21929', 'FERNANDO ARDIANSYAH', 49, 'Laki-laki', '083343292475', 0, '6af6a70bb4aaa6-04829654-54897079', NULL),
(1012, '21930', 'FICO NUGROHO', 49, 'Laki-laki', '088879525611', 0, '6af6a70be00dc9-77887994-81142899', NULL),
(1013, '21931', 'FITRA RAFAEL AZRAHA', 49, 'Laki-laki', '085931025271', 0, '6af6a70c1b01b1-79121830-19588979', NULL),
(1014, '21932', 'FRANS FERDINA SIAHAAN', 49, 'Laki-laki', '081547374338', 0, '6af6a70c4872f4-49399756-65919201', NULL),
(1015, '21933', 'GAIL ANDREAN', 49, 'Laki-laki', '086618926823', 0, '6af6a70c748948-70048847-69834595', NULL),
(1016, '21934', 'JERIKO ADELIANUS', 49, 'Laki-laki', '084696689457', 0, '6af6a70c9f9624-08248744-96246293', NULL),
(1017, '21935', 'M. JUNIOR VERNANDO', 49, 'Laki-laki', '089155819200', 0, '6af6a70cd17578-84653410-85908891', NULL),
(1018, '21936', 'M.FAQIH ABDILLAH', 49, 'Laki-laki', '085736462531', 0, '6af6a70d0ae2f0-64068801-68809158', NULL),
(1019, '21937', 'MUHAMAD GALANG ALFA RISKI', 49, 'Laki-laki', '084993808565', 0, '6af6a70d3a2571-82892769-14895878', NULL),
(1020, '21938', 'MUHAMAD RAFA FADILAH', 49, 'Laki-laki', '084713453204', 0, '6af6a70d645ed0-44543561-49498177', NULL),
(1021, '21939', 'MUHAMMAD FACHRY RAMADHAN', 49, 'Laki-laki', '084482238042', 0, '6af6a70d914157-54253666-91882946', NULL),
(1022, '21940', 'MUHAMMAD VICTOR ALDIANSYAH', 49, 'Laki-laki', '089080621072', 0, '6af6a70dc3a491-10859575-93677959', NULL),
(1023, '21941', 'NICOLAS JULIYAN FERNANDO', 49, 'Laki-laki', '081106456634', 0, '6af6a70df2f8f2-38233114-16664008', NULL),
(1024, '21942', 'NUR LATIFFA', 49, 'Perempuan', '089292791081', 0, '6af6a70e306a75-38418100-79322716', NULL),
(1025, '21943', 'PANDU BAIHAKI', 49, 'Laki-laki', '084482141802', 0, '6af6a70e5bb887-93255005-83268278', NULL),
(1026, '21944', 'RIZKI ALFARIDHO SENA', 49, 'Laki-laki', '082145921803', 0, '6af6a70e898544-67588892-70782073', NULL),
(1027, '21945', 'RYO AZRIL', 49, 'Laki-laki', '085759234471', 0, '6af6a70ebc0f79-87799254-62557408', NULL),
(1028, '21946', 'SATYA TITAH PANGERAN TAROREH', 49, 'Laki-laki', '084745927824', 0, '6af6a70ee791d3-34794870-65253953', NULL),
(1029, '22006+', 'ALFINO ARIANTO', 49, 'Laki-laki', '088982597239', 0, '6af6a70f22bf90-83668696-31071670', NULL),
(1030, '22007+', 'GADING OKTA BIMANTARA', 49, 'Laki-laki', '081955345537', 0, '6af6a70f4f6fb0-19319666-48602601', NULL),
(1031, '21503', 'A. RADITIYA WINANDO', 50, 'Laki-laki', '089573276057', 0, '6af6a70f79b6c8-26838615-93493343', NULL),
(1032, '21504', 'ABU UBAIDAH', 50, 'Laki-laki', '087567496105', 0, '6af6a70faad627-43002805-25457211', NULL),
(1033, '21505', 'ADIT ARDIANSYAH', 50, 'Laki-laki', '089639245200', 0, '6af6a70fdb1816-49265123-61094503', NULL),
(1034, '21507', 'ALDY FIRMANSYAH', 50, 'Laki-laki', '084095476665', 0, '6af6a710186fa7-53695389-98113825', NULL),
(1035, '21508', 'ALWAN NOVALDY', 50, 'Laki-laki', '088047877267', 0, '6af6a710472f17-67149511-82670996', NULL),
(1036, '21509', 'ANDRA WIDI SAPUTRA', 50, 'Laki-laki', '085774080233', 0, '6af6a710749b15-34684693-12696362', NULL),
(1037, '21510', 'AZRIL NUR HABIBI', 50, 'Laki-laki', '082867302554', 0, '6af6a7109ff916-20253828-47989967', NULL),
(1038, '21511', 'BIMO CAESAR PRADYTA', 50, 'Laki-laki', '082948728483', 0, '6af6a710cc8af5-87446000-10389301', NULL),
(1039, '21513', 'CYARFAL ALZURA', 50, 'Laki-laki', '084919706735', 0, '6af6a71108bf92-84224975-40547164', NULL),
(1040, '21515', 'FADEL ALHAQUE PASCALEMBANG AJI SUSILO', 50, 'Laki-laki', '083615507143', 0, '6af6a711389238-14275297-71886980', NULL),
(1041, '21516', 'FAHMI ARIF TRI GUNAWAN', 50, 'Laki-laki', '085951406973', 0, '6af6a71168b344-25400728-19044926', NULL),
(1042, '21517', 'FAHRID HUSNI RAMADAN', 50, 'Laki-laki', '084274958945', 0, '6af6a711948c52-96132096-12253562', NULL),
(1043, '21518', 'FERI ADRIAN', 50, 'Laki-laki', '089592390865', 0, '6af6a711c26d89-94908907-29813000', NULL),
(1044, '21519', 'FINO ALFA RIZKI', 50, 'Laki-laki', '086687206971', 0, '6af6a711eee5f1-57835696-86155028', NULL),
(1045, '21520', 'GAVIN DARREL AL RASIQ', 50, 'Laki-laki', '081083651970', 0, '6af6a712296116-43544864-36264875', NULL),
(1046, '21521', 'IBNU QOSIM WANSOR', 50, 'Laki-laki', '089285415473', 0, '6af6a7125574c0-91112203-57506937', NULL),
(1047, '21522', 'KEVIN JULIO', 50, 'Laki-laki', '082320763135', 0, '6af6a71281fa51-65337774-86385919', NULL),
(1048, '21523', 'M. RESTU NANDA PRAYOGA', 50, 'Laki-laki', '081248786714', 0, '6af6a712ae0779-49310545-98470224', NULL),
(1049, '21524', 'MATIUS READINES GENTA KRISTIANTO', 50, 'Laki-laki', '085067116918', 0, '6af6a712d8d6d2-75141841-35475799', NULL),
(1050, '21525', 'MIKHAEL APRILIAN ADE ANESA', 50, 'Laki-laki', '089957813353', 0, '6af6a71311bfb1-20684493-52923156', NULL),
(1051, '21526', 'MUHAMAD KEVIN', 50, 'Laki-laki', '084289233844', 0, '6af6a7133fd330-06781051-29694667', NULL),
(1052, '21527', 'MUHAMMAD IMAM HANAFI', 50, 'Laki-laki', '083361388464', 0, '6af6a7136ac849-67776551-72298730', NULL),
(1053, '21528', 'MUHAMMAD WILDAN MUBARAK', 50, 'Laki-laki', '086633778586', 0, '6af6a7139fade2-31678222-16036700', NULL),
(1054, '21529', 'NOVAL FIRDAUS', 50, 'Laki-laki', '088086172302', 0, '6af6a713cbeff3-24883202-35707401', NULL),
(1055, '21530', 'RAIHAN GALIH PRASETIA', 50, 'Laki-laki', '087517938612', 0, '6af6a71409a197-72698003-92535762', NULL),
(1056, '21531', 'RHAZES GABRIEL ZAHIDA RIYADI', 50, 'Laki-laki', '081519709079', 0, '6af6a71435c7f2-73588523-92967655', NULL),
(1057, '21532', 'RIFQI TAUFIQUL HAFISH', 50, 'Laki-laki', '081965067727', 0, '6af6a714616a61-41631651-73348206', NULL),
(1058, '21533', 'SANDI PRASETYO', 50, 'Laki-laki', '082452066459', 0, '6af6a7149157a2-03818642-72836859', NULL),
(1059, '21534', 'SIA STEVENJO', 50, 'Laki-laki', '081945826486', 0, '6af6a714c251a3-07558194-87635046', NULL),
(1060, '21535', 'SION JHOSE RUMOHORBO', 50, 'Laki-laki', '089894847574', 0, '6af6a714ee6a52-41837773-62553585', NULL),
(1061, '21536', 'VICKY DINATA PRATAMA', 50, 'Laki-laki', '083710566582', 0, '6af6a7152bda84-08556181-47533402', NULL),
(1062, '21537', 'VICO ALFURQON MANDALA PUTRA', 50, 'Laki-laki', '081983297492', 0, '6af6a71558ad19-54326933-89047914', NULL),
(1063, '21538', 'ZIDANIL FADLILLAH', 50, 'Laki-laki', '084888749350', 0, '6af6a715853b96-23161332-97230511', NULL),
(1064, '21539', 'ADINDA MEGA WULANDARI', 51, 'Perempuan', '089894264595', 0, '6af6a715b31404-78349196-18879549', NULL),
(1065, '21540', 'ADITYA RIZKI NUGROHO', 51, 'Laki-laki', '086317189421', 0, '6af6a715dd8dd9-71855187-97477091', NULL),
(1066, '21541', 'ARISTA SYAHDARANI', 51, 'Perempuan', '088168204967', 0, '6af6a7161845e6-89935885-75746343', NULL),
(1067, '21542', 'AYA DIVA', 51, 'Perempuan', '083030106617', 0, '6af6a716485ce5-58947305-53321066', NULL),
(1068, '21543', 'AZKA QONITA', 51, 'Perempuan', '088664882079', 0, '6af6a71673acc0-12518540-77625999', NULL),
(1069, '21544', 'BETHA PUTRI ARLISYA', 51, 'Perempuan', '088763140509', 0, '6af6a7169f2866-32437843-45453281', NULL),
(1070, '21545', 'CHARLOISTA SALSA MARSELLA', 51, 'Perempuan', '081817804383', 0, '6af6a716cea059-39917470-73668429', NULL),
(1071, '21546', 'CITRA PERTIWI', 51, 'Perempuan', '087146318035', 0, '6af6a7170733e8-27722146-21036165', NULL),
(1072, '21547', 'DESTA DELLA NUR HIDAYAH', 51, 'Perempuan', '087114223633', 0, '6af6a71732a3b1-76468681-39589675', NULL),
(1073, '21548', 'ELSA EMILLA', 51, 'Perempuan', '084131356954', 0, '6af6a7175d1510-52712963-35315999', NULL),
(1074, '21549', 'FAKHRY IZAMI ARIFIN', 51, 'Laki-laki', '081422701550', 0, '6af6a7178861f0-21468588-20161319', NULL),
(1075, '21550', 'FAQIH ALFAIZUN', 51, 'Laki-laki', '084700855390', 0, '6af6a717b573f7-09682934-99079104', NULL),
(1076, '21551', 'FIONA VERLITA EGASTY', 51, 'Perempuan', '082067970820', 0, '6af6a717e45b08-84619279-61129211', NULL),
(1077, '21552', 'FITRIA KURNIAWATI', 51, 'Perempuan', '082926780541', 0, '6af6a718227e38-36034717-44727601', NULL),
(1078, '21553', 'HILLARI DEVITA', 51, 'Perempuan', '082811967841', 0, '6af6a7184e6c01-08139992-25681725', NULL),
(1079, '21554', 'IBRAHIM KHALIL QATRU NADA', 51, 'Laki-laki', '086491309593', 0, '6af6a7187a5556-50358588-74499502', NULL),
(1080, '21555', 'KANAKA ROBBIN RIZQULLAH', 51, 'Laki-laki', '084965395580', 0, '6af6a718ab5398-14718629-57721374', NULL),
(1081, '21556', 'KHEISYA BUNGA CLEOPATRA', 51, 'Perempuan', '083363629219', 0, '6af6a718d925d0-02869884-41636211', NULL),
(1082, '21557', 'LAKEISHA DIANI', 51, 'Perempuan', '089807209816', 0, '6af6a71913ca67-07622452-80948280', NULL),
(1083, '21558', 'LUTVIATUL ADDAWIYAH', 51, 'Perempuan', '084590711152', 0, '6af6a719455b21-91666554-97376270', NULL),
(1084, '21559', 'MARSHA AULIA', 51, 'Perempuan', '085161807235', 0, '6af6a7197390f5-28356146-92047286', NULL),
(1085, '21560', 'MAYA ANJANI', 51, 'Perempuan', '084645120421', 0, '6af6a7199ec992-41000051-85682074', NULL),
(1086, '21561', 'MUHAMAD ALIF RISKI KURNIAWAN', 51, 'Laki-laki', '086009268066', 0, '6af6a719caa6f9-04542135-81581487', NULL),
(1087, '21562', 'MUHAMAD WISNU', 51, 'Laki-laki', '087380780055', 0, '6af6a71a024737-62938981-11038734', NULL),
(1088, '21563', 'NUKE VADILA', 51, 'Perempuan', '081251837136', 0, '6af6a71a2fa5e2-08154531-90407701', NULL),
(1089, '21564', 'NUR LINDA SARI', 51, 'Perempuan', '082627677155', 0, '6af6a71a5a9389-86850329-16109505', NULL),
(1090, '21565', 'PASA RAMADHAN', 51, 'Laki-laki', '089526836552', 0, '6af6a71a85eb16-52406487-87660367', NULL),
(1091, '21566', 'REFALDO YUHANDA', 51, 'Laki-laki', '087249213370', 0, '6af6a71ab09723-34585140-33551788', NULL),
(1092, '21567', 'RIFCA ANANTASYA ANGGESTI', 51, 'Perempuan', '088380507338', 0, '6af6a71adc8f16-49700304-34247591', NULL),
(1093, '21568', 'SEFTI AGUS TINA', 51, 'Perempuan', '081664847319', 0, '6af6a71b16dbf9-18576040-53531430', NULL),
(1094, '21569', 'TASYA AISAH YUSUF', 51, 'Perempuan', '082274350418', 0, '6af6a71b469d77-29289256-86467894', NULL),
(1095, '21570', 'WULAN LUTHFIANA LATIFANIA', 51, 'Perempuan', '085160575046', 0, '6af6a71b72cbe9-61740500-23992244', NULL),
(1096, '21571', 'YESIKA OKTAVIANA', 51, 'Perempuan', '083328710672', 0, '6af6a71ba31416-72602051-28519492', NULL),
(1097, '21572', 'YURINDA PUTRI PRATIWI', 51, 'Perempuan', '088507497883', 0, '6af6a71bd04593-62056785-45396179', NULL),
(1098, '21573', 'ZAKIA MIRA SARI', 51, 'Perempuan', '081245522987', 0, '6af6a71c0ccf93-87932237-91988910', NULL),
(1099, '21574', 'ZULFAH ALYAA', 51, 'Perempuan', '087803990970', 0, '6af6a71c3bd419-80731999-94145827', NULL),
(1100, '21584 +', 'AKHRIZA ALTA TIENS FUNISA', 51, 'Perempuan', '081676168421', 0, '6af6a71c6c2813-05749951-12341382', NULL),
(1101, '21151', 'AHMAD SULTON MAARIF', 52, 'Laki-laki', '083746317213', 0, '6af6a71c975c44-11816759-77011743', NULL),
(1102, '21152', 'ALFARHAN DENI SYAPUTRA', 52, 'Laki-laki', '089697354961', 0, '6af6a71cc521b1-76217111-74233235', NULL),
(1103, '21154', 'BAGAS PUTRA FRAMANA', 52, 'Laki-laki', '082181241943', 0, '6af6a71cf0eb39-70230057-91287728', NULL),
(1104, '21155', 'CHARITOS ADVENT', 52, 'Laki-laki', '081958682846', 0, '6af6a71d330b93-70460891-34595544', NULL),
(1105, '21156', 'DIMAS FIRMANSYAH', 52, 'Laki-laki', '084163119785', 0, '6af6a71d5e1465-48500010-76069962', NULL),
(1106, '21157', 'DINO ALVAREDO', 52, 'Laki-laki', '089963334018', 0, '6af6a71d8990f0-33386423-24943433', NULL),
(1107, '21158', 'FAISAL DWI SAPUTRA', 52, 'Laki-laki', '082812140441', 0, '6af6a71db580b4-00964241-18323643', NULL),
(1108, '21159', 'FAIZ HISBULLOH', 52, 'Laki-laki', '081127978094', 0, '6af6a71de08fc8-59245912-95851535', NULL),
(1109, '21160', 'FAREL ADITYA M FIKAR', 52, 'Laki-laki', '081939042955', 0, '6af6a71e19c091-59134886-44734334', NULL),
(1110, '21161', 'FARHAN MIFTA ANUGRAH', 52, 'Laki-laki', '089703905715', 0, '6af6a71e4b3232-46778140-50287473', NULL),
(1111, '21162', 'FERDI DWI FIRMANSYAH', 52, 'Laki-laki', '087635473142', 0, '6af6a71e764e08-40261423-19458491', NULL),
(1112, '21163', 'GABRIEL PERMANA PUTRA', 52, 'Laki-laki', '086241752544', 0, '6af6a71ea06bc8-24256543-10330613', NULL),
(1113, '21164', 'KAKA ARDIAN PANGESTU', 52, 'Laki-laki', '087825844140', 0, '6af6a71ecc85a1-74868153-28056438', NULL),
(1114, '21165', 'M.AFGAN JAYA RAMADHAN', 52, 'Laki-laki', '084460967357', 0, '6af6a71f061ce5-95827784-85038616', NULL),
(1115, '21166', 'MUHAMMAD FADIL FERDIANSYAH', 52, 'Laki-laki', '088293453178', 0, '6af6a71f3a39b5-52698402-84178592', NULL),
(1116, '21167', 'MUHAMMAD KHADAVI', 52, 'Laki-laki', '086756332150', 0, '6af6a71f65a277-68700525-58917178', NULL),
(1117, '21168', 'MUHAMMAD RIZKI DUTA PAMUNGKAS', 52, 'Laki-laki', '081667779376', 0, '6af6a71f90df66-30016041-43112435', NULL),
(1118, '21169', 'MUHAMMAD WAHYU', 52, 'Laki-laki', '082445662585', 0, '6af6a71fc0bb29-86197677-67330920', NULL),
(1119, '21170', 'NAUFAL DWI KURNIAWAN', 52, 'Laki-laki', '085693307665', 0, '6af6a71fec4db9-63310173-23778944', NULL),
(1120, '21171', 'NIRVAN KURNIAWAN', 52, 'Laki-laki', '085710360983', 0, '6af6a72025ecd7-33025223-25489219', NULL),
(1121, '21172', 'RADIT PRATAMA', 52, 'Laki-laki', '088934927891', 0, '6af6a72050a7a6-48938328-40150646', NULL),
(1122, '21173', 'RAYANDA AMAR GHOZALI', 52, 'Laki-laki', '087887950851', 0, '6af6a7207d3fa9-88886710-40637455', NULL),
(1123, '21174', 'RAYHAN RAMADHAN', 52, 'Laki-laki', '084466589567', 0, '6af6a720aa9562-81131799-94871888', NULL),
(1124, '21175', 'RENDY IRVANSYAH', 52, 'Laki-laki', '088429141456', 0, '6af6a720e67fe4-12472586-90164161', NULL),
(1125, '21177', 'RIFA NURANI ALFA', 52, 'Laki-laki', '083303082117', 0, '6af6a72126a308-88539422-92330073', NULL),
(1126, '21178', 'RIZKI YUDHA PRATAMA', 52, 'Laki-laki', '082625792787', 0, '6af6a7215b29b5-70694930-24444927', NULL),
(1127, '21179', 'SHIDIG ADELIYON', 52, 'Laki-laki', '087665963761', 0, '6af6a72189bf87-30576653-10012732', NULL),
(1128, '21180', 'VINSENSIUS MARVEL ANDRIANO', 52, 'Laki-laki', '088995970241', 0, '6af6a721b864e4-70954461-33635122', NULL),
(1129, '21181', 'VINZA RIFKI IRAWAN', 52, 'Laki-laki', '083479708607', 0, '6af6a721e38f96-63329422-50814867', NULL),
(1130, '21182', 'WILDAN ARRUHUL JADID', 52, 'Laki-laki', '084026113008', 0, '6af6a7222188f9-65225776-12690956', NULL),
(1131, '21183', 'ZULFA FAJRIL MAULANA', 52, 'Laki-laki', '089786748825', 0, '6af6a7224d4003-46186828-37390455', NULL),
(1132, '21576', 'ALDI PUTRA RAMADANI', 52, 'Laki-laki', '085728765136', 0, '6af6a722791d26-56497186-30960459', NULL),
(1133, '21184', 'AHMAD NIZWAR ZULMI ASSABANI', 53, 'Laki-laki', '086488854841', 0, '6af6a722a66496-94082283-88228870', NULL),
(1134, '21185', 'ANTON SETIAWAN', 53, 'Laki-laki', '082566942273', 0, '6af6a722d26576-19812529-41116359', NULL),
(1135, '21186', 'AQIL SYARIF FIRMANSYAH', 53, 'Laki-laki', '086884882440', 0, '6af6a7230baa86-69048705-24740176', NULL),
(1136, '21187', 'ARSYA MERSYLA', 53, 'Perempuan', '083783290795', 0, '6af6a72337c725-46904030-95665902', NULL),
(1137, '21188', 'AWAN RISMAWAN', 53, 'Laki-laki', '084131575764', 0, '6af6a723685602-77382626-96579425', NULL),
(1138, '21189', 'DAFA CAHYA PERMANA', 53, 'Laki-laki', '085996775663', 0, '6af6a72394e8f1-95760062-29458787', NULL),
(1139, '21190', 'FARDHAN ALFANSYAH', 53, 'Laki-laki', '086924716023', 0, '6af6a723c57188-11329018-78907428', NULL),
(1140, '21191', 'FARHAN NURHIDAYAT', 53, 'Laki-laki', '083392080953', 0, '6af6a724009300-86650955-65002926', NULL),
(1141, '21192', 'HANIBRA FIKRI PRATAMA', 53, 'Laki-laki', '088235363119', 0, '6af6a724331dd3-90770512-71633189', NULL),
(1142, '21193', 'HEDA DWI SANTOSA', 53, 'Laki-laki', '084332894265', 0, '6af6a7245e1612-36673952-35601245', NULL),
(1143, '21194', 'HILMAN HAFID', 53, 'Laki-laki', '086649827836', 0, '6af6a72488e663-27588837-20513406', NULL),
(1144, '21195', 'JONI SETIA PUTRA', 53, 'Laki-laki', '082149938334', 0, '6af6a724b94308-54720993-36289330', NULL),
(1145, '21196', 'MUHAMMAD KIAN ALFIKRI', 53, 'Laki-laki', '082351531223', 0, '6af6a724e5cf73-50684409-15207207', NULL),
(1146, '21197', 'MUHAMMAD SULHAN PRATAMA', 53, 'Laki-laki', '088110054933', 0, '6af6a725228513-11345238-15921744', NULL),
(1147, '21198', 'MUHAMMAD ZIDAN ARRASID', 53, 'Laki-laki', '082970753705', 0, '6af6a7254e8f63-05321361-49157242', NULL),
(1148, '21199', 'RIDHO GILANG RAMADHAN', 53, 'Laki-laki', '082137651678', 0, '6af6a7257aed94-49278987-33325344', NULL),
(1149, '21200', 'RIZKI RAMADAN FAUZI', 53, 'Laki-laki', '087805745017', 0, '6af6a725a83fd6-02140051-14040091', NULL),
(1150, '21201', 'SURYA RAJESYA AZIS PANGESTU', 53, 'Laki-laki', '087010379415', 0, '6af6a725d7af76-37857767-45075553', NULL),
(1151, '21202', 'TEGAR KURNIAWAN', 53, 'Laki-laki', '085284391408', 0, '6af6a72614b8e7-13791114-98174471', NULL),
(1152, '21203', 'YOGA AJI PRASETIA', 53, 'Laki-laki', '087483366056', 0, '6af6a7264770c1-53297046-68147732', NULL),
(1153, '21204', 'ZAKY MAULANA ASMADI', 53, 'Laki-laki', '081470939445', 0, '6af6a7267431d6-50824858-61380149', NULL),
(1154, '21205', 'ZIKRU ABDILLAH FAHRI', 53, 'Laki-laki', '083694860228', 0, '6af6a726a46ea8-82221602-29504216', NULL),
(1155, '22009', 'SHERIS VANZA ABIZHAR', 53, 'Laki-laki', '085567816720', 0, '6af6a726d290f6-94643042-80522587', NULL),
(1156, '21207', 'ABYAN SATRIA WIRAGUNA', 54, 'Laki-laki', '089573276057', 0, '6af6a7270f3eb3-70673771-34424042', NULL),
(1157, '21210', 'ALVAND RIZKY ARDHANI', 54, 'Laki-laki', '087567496105', 0, '6af6a7273c2d67-47382961-12302880', NULL),
(1158, '21211', 'ANANDA SURYA', 54, 'Laki-laki', '089639245200', 0, '6af6a727682791-71901676-21797334', NULL),
(1159, '21212', 'ASYRAKAL', 54, 'Laki-laki', '084095476665', 0, '6af6a727930fa3-70351418-10367900', NULL),
(1160, '21213', 'AULIA SABRINA', 54, 'Perempuan', '088047877267', 0, '6af6a727bf0ee6-36389182-55928335', NULL),
(1161, '21215', 'BAGUS NUR JAYA', 54, 'Laki-laki', '085774080233', 0, '6af6a727e963a0-74216182-69401218', NULL),
(1162, '21216', 'FAHRI KURNIAWAN', 54, 'Laki-laki', '082867302554', 0, '6af6a7282a2be5-71781105-92580907', NULL),
(1163, '21217', 'HENDRI SAPUTRA', 54, 'Laki-laki', '082948728483', 0, '6af6a7285c22e9-75976404-19011336', NULL),
(1164, '21218', 'IHZAN CHANDRA WIJAYA', 54, 'Laki-laki', '084919706735', 0, '6af6a72887fb15-04082467-93466212', NULL),
(1165, '21219', 'JORDAN ESA CAHYA', 54, 'Laki-laki', '083615507143', 0, '6af6a728b56087-71978329-55207289', NULL),
(1166, '21220', 'MUHAMMAD AZIZ KURNIAWAN', 54, 'Laki-laki', '085951406973', 0, '6af6a728e1c5f7-69275162-99152018', NULL),
(1167, '21221', 'MUHAMMAD DZAKWAN ZAIDANA', 54, 'Laki-laki', '084274958945', 0, '6af6a7291a5481-56358209-62721850', NULL),
(1168, '21222', 'MUHAMMAD YANUAR SUTRIYADI', 54, 'Laki-laki', '089592390865', 0, '6af6a729470c64-54731395-44390768', NULL),
(1169, '21223', 'NABIL SUBASTINO', 54, 'Laki-laki', '086687206971', 0, '6af6a72976ad09-89951615-86650386', NULL),
(1170, '21224', 'NAZIL MALI MURTADO', 54, 'Laki-laki', '081083651970', 0, '6af6a729a314d0-21749391-17880942', NULL),
(1171, '21225', 'NAZWA MELA', 54, 'Perempuan', '089285415473', 0, '6af6a729cf75b3-84691511-54316330', NULL),
(1172, '21226', 'RAHSYA FAHRI ALFATORI', 54, 'Laki-laki', '082320763135', 0, '6af6a72a0e4c91-49739384-48741859', NULL),
(1173, '21227', 'RAKA GILANG PAMUNGKAS', 54, 'Laki-laki', '081248786714', 0, '6af6a72a3dd989-68425776-73536124', NULL),
(1174, '21228', 'REHAN PRADIKA', 54, 'Laki-laki', '085067116918', 0, '6af6a72a6d7952-86407422-17043157', NULL),
(1175, '21229', 'REKHAN AJI NUGROHO', 54, 'Laki-laki', '089957813353', 0, '6af6a72a9d44c8-37909871-54532963', NULL),
(1176, '21230', 'RENO KUSRIYANTO', 54, 'Laki-laki', '084289233844', 0, '6af6a72ac8b925-45824514-42785834', NULL),
(1177, '21231', 'RIZKI AGUSTIAWAN', 54, 'Laki-laki', '083361388464', 0, '6af6a72b00b771-91557830-73604358', NULL),
(1178, '21232', 'SAKTI RIZKY NUGRAHA', 54, 'Laki-laki', '086633778586', 0, '6af6a72b3510b0-90205900-86729501', NULL),
(1179, '21233', 'VIBY DIMAS SETIAWAN', 54, 'Laki-laki', '088086172302', 0, '6af6a72b65a766-67286022-39221348', NULL),
(1180, '21288', 'ADITYA FIRMANSYAH', 54, 'Laki-laki', '087517938612', 0, '6af6a72b96d800-26525392-79421052', NULL),
(1181, '21289', 'AGIT PRAYOGI', 54, 'Laki-laki', '081519709079', 0, '6af6a72bc7cc77-71516172-26749222', NULL),
(1182, '21291', 'AHMAD SULHI', 54, 'Laki-laki', '082452066459', 0, '6af6a72bf3ed44-69071348-66715110', NULL),
(1183, '21292', 'ALI ZAKY SAPUTRA', 54, 'Laki-laki', '081945826486', 0, '6af6a72c3056e5-57455874-12328299', NULL),
(1184, '21293', 'ANDIKA PUTRA DARMA', 54, 'Laki-laki', '089894847574', 0, '6af6a72c61df08-60278530-74301313', NULL),
(1185, '21297', 'BINTANG DANU GANESHA', 54, 'Laki-laki', '083710566582', 0, '6af6a72c8e7246-41733154-34432337', NULL),
(1186, '21309', 'M.UMAR AL FARUQ', 54, 'Laki-laki', '081965067727', 0, '6af6a72cbf60f6-14168400-32574952', NULL),
(1187, '21313', 'RIZKI CAHYO FIRMANSYAH', 54, 'Laki-laki', '081983297492', 0, '6af6a72cec6c65-17428214-90057461', NULL),
(1188, '21234', 'ALFA ALAMSYAH', 55, 'Laki-laki', '081245522987', 0, '6af6a72d295e36-13206819-65099300', NULL),
(1189, '21235', 'ANDIKA PRATAMA', 55, 'Laki-laki', '087803990970', 0, '6af6a72d55fad7-19758933-36123101', NULL),
(1190, '21236', 'ARLEN ARDIANSYAH', 55, 'Laki-laki', '081676168421', 0, '6af6a72d81ebf0-11099689-72413208', NULL),
(1191, '21237', 'DIMAS FRIKO SAPUTRA', 55, 'Laki-laki', '081798112150', 0, '6af6a72dae6078-14932565-53164872', NULL),
(1192, '21238', 'FAHRI IRAWAN', 55, 'Laki-laki', '083555656321', 0, '6af6a72dd95699-74904941-40765887', NULL),
(1193, '21239', 'HAMZAH ADZIKRI', 55, 'Laki-laki', '086305160342', 0, '6af6a72e166bd4-04481745-37533643', NULL),
(1194, '21240', 'IMAM FERDIANSYAH', 55, 'Laki-laki', '083553440342', 0, '6af6a72e45f9f3-22235171-68979414', NULL),
(1195, '21241', 'IRGI FAJAR RAMADHANI', 55, 'Laki-laki', '083660223333', 0, '6af6a72e72a213-48117991-59915005', NULL),
(1196, '21242', 'JEVAN RIVANO RAMADHAN', 55, 'Laki-laki', '087540301973', 0, '6af6a72e9e9b13-70745696-83228736', NULL),
(1197, '21243', 'JULFIKAR MANAF', 55, 'Laki-laki', '089309500117', 0, '6af6a72ecb2956-34865474-40422660', NULL),
(1198, '21244', 'JUNIOR ANGGA APRIANSYAH', 55, 'Laki-laki', '088370987661', 0, '6af6a72f029d08-78821329-77701968', NULL),
(1199, '21245', 'M.FAUZAN', 55, 'Laki-laki', '086320115677', 0, '6af6a72f338bf0-63368336-87116801', NULL),
(1200, '21246', 'M.GANI PUTRA WAHYUDI', 55, 'Laki-laki', '082699887270', 0, '6af6a72f6211f7-17127982-74423893', NULL),
(1201, '21247', 'MAULANA ADE RAFI HANDIKA', 55, 'Laki-laki', '086583444930', 0, '6af6a72f8df169-78318909-83407342', NULL),
(1202, '21248', 'MUHAMAD BAYU PRADANA', 55, 'Laki-laki', '081311570307', 0, '6af6a72fbb54b2-73533414-48132117', NULL),
(1203, '21249', 'MUHAMAD PANHAS', 55, 'Laki-laki', '085278201677', 0, '6af6a72fe6a680-41687606-17236842', NULL),
(1204, '21250', 'MUHAMMAD BAYU SETIAWAN', 55, 'Laki-laki', '089904586976', 0, '6af6a7301fc4f5-99780753-34220461', NULL),
(1205, '21251', 'MUHAMMAD BINTANG DAMAREL', 55, 'Laki-laki', '082139027119', 0, '6af6a7304cc7e8-57892893-28990340', NULL),
(1206, '21252', 'MUHAMMAD FAUZI', 55, 'Laki-laki', '089303285822', 0, '6af6a73078dc85-01151726-37376529', NULL),
(1207, '21253', 'MUHAMMAD NAFIS ABYAN', 55, 'Laki-laki', '084783282817', 0, '6af6a730a44913-43629674-99556740', NULL),
(1208, '21254', 'MUHAMMAD RADEFA', 55, 'Laki-laki', '084776436931', 0, '6af6a730d126d0-95503505-24070300', NULL),
(1209, '21255', 'RIFKY HANIF SYAIFULLAH', 55, 'Laki-laki', '086882074066', 0, '6af6a7310d8930-00680684-61244208', NULL),
(1210, '21256', 'RIZAL KURNIAWAN', 55, 'Laki-laki', '085972484792', 0, '6af6a7313c4e44-22763552-77535751', NULL),
(1211, '21257', 'SUPRIANTO', 55, 'Laki-laki', '088316648259', 0, '6af6a73168b3e8-09219059-90462741', NULL),
(1212, '21258', 'SYAHRIL MUBAROK KHOMAIS', 55, 'Laki-laki', '089623534576', 0, '6af6a7319ea611-90337485-96579278', NULL),
(1213, '21298', 'CHAERIEL ALIFFAHBIAN', 55, 'Laki-laki', '083849232839', 0, '6af6a731cc5a03-81706855-78339131', NULL),
(1214, '21299', 'DWI ADI FIRANSYAH', 55, 'Laki-laki', '085871743247', 0, '6af6a73204bef6-02227300-42040901', NULL),
(1215, '21300', 'FAHRI AFANDI', 55, 'Laki-laki', '083376077463', 0, '6af6a73230e8b4-59393645-98282744', NULL),
(1216, '21301', 'FALIH MAULANA AL MUQODAM', 55, 'Laki-laki', '086464693977', 0, '6af6a7325c3938-19411387-19285207', NULL),
(1217, '21302', 'IBNU GANI AZHAR', 55, 'Laki-laki', '083597724331', 0, '6af6a73287a2e2-07363678-71333885', NULL),
(1218, '21303', 'JESICKO DELAVINO', 55, 'Laki-laki', '088377088167', 0, '6af6a732b48a63-94770769-44432994', NULL),
(1219, '21304', 'LAMAS TEKAJAYA', 55, 'Laki-laki', '087393195616', 0, '6af6a732e19997-59833464-82648406', NULL),
(1220, '21307', 'M.GOFILIN', 55, 'Laki-laki', '089986353481', 0, '6af6a733205a56-37292588-99568366', NULL),
(1221, '21308', 'M.KHOIRUL HUDA ALFAIZ', 55, 'Laki-laki', '082188332531', 0, '6af6a7334b7933-46064608-24989303', NULL),
(1222, '21310', 'MUHAMAD DAMAR PERKASA', 55, 'Laki-laki', '085310195918', 0, '6af6a7337846a9-95219522-86748632', NULL),
(1223, '21311', 'MUHAMAD ZIDAN MUBAROK', 55, 'Laki-laki', '084633987776', 0, '6af6a733a4aed0-90502876-85900241', NULL),
(1224, '21260', 'AHMAD MAULANA.D', 56, 'Laki-laki', '084311931853', 0, '6af6a733d1ecb5-83701492-67398457', NULL),
(1225, '21261', 'AHMAD ROFII', 56, 'Laki-laki', '082125089309', 0, '6af6a73410eb57-97365452-40702576', NULL),
(1226, '21262', 'AIN BAKTI SAPUTRA', 56, 'Laki-laki', '088478529823', 0, '6af6a734414ed5-33332589-24007569', NULL),
(1227, '21263', 'ANDIKA FAJAR MAULLANA', 56, 'Laki-laki', '081041531046', 0, '6af6a7346be813-59317961-76554870', NULL),
(1228, '21264', 'ANGGER IQBAL FEBRIANO', 56, 'Laki-laki', '084882343658', 0, '6af6a734989333-66139115-52935310', NULL),
(1229, '21265', 'ARSHAVIN FERNANDO', 56, 'Laki-laki', '083343292475', 0, '6af6a734c74613-34201483-72969437', NULL),
(1230, '21266', 'DINAR FADLURAHMAN', 56, 'Laki-laki', '088879525611', 0, '6af6a734f2db32-74908971-16310205', NULL),
(1231, '21267', 'FAKHRI ALARSYA', 56, 'Laki-laki', '085931025271', 0, '6af6a7352cddb4-07083009-94677851', NULL),
(1232, '21268', 'FAREL ALARAF', 56, 'Laki-laki', '081547374338', 0, '6af6a73557ea18-97294944-84525098', NULL),
(1233, '21269', 'FARREL FIRGANTARA', 56, 'Laki-laki', '086618926823', 0, '6af6a7358358c8-63085512-38200784', NULL),
(1234, '21271', 'HAFIDH RAIHAN', 56, 'Laki-laki', '084696689457', 0, '6af6a735b510f0-74525791-76416481', NULL),
(1235, '21272', 'IMAM HANAFI', 56, 'Laki-laki', '089155819200', 0, '6af6a735e275e5-68033766-13730659', NULL),
(1236, '21273', 'JEPRI KURNIAWAN', 56, 'Laki-laki', '085736462531', 0, '6af6a7361e9693-61551604-81126704', NULL),
(1237, '21274', 'M.DIKA ALFIANSYAH', 56, 'Laki-laki', '084993808565', 0, '6af6a7364cd187-70684358-71524711', NULL),
(1238, '21275', 'MUHAMAD RIZKI ARDIANSYAH', 56, 'Laki-laki', '084713453204', 0, '6af6a736795d54-29355224-96053508', NULL),
(1239, '21276', 'MUHAMAD RIZKI NURYANTO', 56, 'Laki-laki', '084482238042', 0, '6af6a736a59eb6-89724607-15866865', NULL),
(1240, '21277', 'MUHAMMAD IQBAL RASSID', 56, 'Laki-laki', '089080621072', 0, '6af6a736d0f105-37789995-12977017', NULL),
(1241, '21278', 'NABIL ARZAKI', 56, 'Laki-laki', '081106456634', 0, '6af6a7370931e9-33784826-95260999', NULL),
(1242, '21279', 'RASYA ALVIRO WARDANA', 56, 'Laki-laki', '089292791081', 0, '6af6a7373c3f91-11607898-56676142', NULL),
(1243, '21280', 'RISKI ALFANSYAH PUTRA', 56, 'Laki-laki', '084482141802', 0, '6af6a7376b8028-94147848-42301496', NULL),
(1244, '21281', 'VICKY DIAN PRATAMA', 56, 'Laki-laki', '082145921803', 0, '6af6a737982c63-72443172-42018354', NULL),
(1245, '21282', 'VICTOR OKTAVIANO', 56, 'Laki-laki', '085759234471', 0, '6af6a737c4c666-21296388-32159923', NULL),
(1246, '21283', 'WIKI FIRNANDA', 56, 'Laki-laki', '084745927824', 0, '6af6a737f20167-52591448-44067729', NULL),
(1247, '21285', 'ZAKI RAKASIWI', 56, 'Laki-laki', '088982597239', 0, '6af6a7382ba7b7-30446110-71794830', NULL),
(1248, '21305', 'LEONARDUS SETIA ABADI', 56, 'Laki-laki', '081977515194', 0, '6af6a73856cc51-63441539-10363542', NULL),
(1249, '21306', 'M.FAHRI HABIBURROHMAN', 56, 'Laki-laki', '086493800024', 0, '6af6a7388815a2-75863219-54463307', NULL),
(1250, '21314', 'RIZKI RAHMADI', 56, 'Laki-laki', '089691572571', 0, '6af6a738b86389-99978450-48842057', NULL),
(1251, '21315', 'WAFID ATHA RAMADHAN', 56, 'Laki-laki', '086124453431', 0, '6af6a73923c772-48330846-70514988', NULL),
(1252, '21316', 'WILDAN FARAUF', 56, 'Laki-laki', '086704841644', 0, '6af6a7395107f0-59222617-90965236', NULL),
(1253, '21394', 'LENA SAPUTRI', 56, 'Perempuan', '087271954644', 0, '6af6a7397db7d9-82764584-14312560', NULL),
(1254, '21415', 'DESI ANDESTIA', 56, 'Perempuan', '081955345537', 0, '6af6a739b269d9-33730878-51498316', NULL),
(1255, '21579', 'MUHAMMAD MASUM', 56, 'Laki-laki', '084712367625', 0, '6af6a739de0544-38708075-32892259', NULL),
(1256, '21317', 'ARUM SAPUTRI', 57, 'Perempuan', '087597996327', 0, '6af6a73a19ef66-31449189-17965498', NULL),
(1257, '21318', 'ATALLA MAHESA PUTRA', 57, 'Laki-laki', '085033992825', 0, '6af6a73a48a1a7-95899976-68455649', NULL),
(1258, '21319', 'AULIA AUFA', 57, 'Perempuan', '089462806178', 0, '6af6a73a7b4302-24853020-44444728', NULL),
(1259, '21320', 'AURELIA NOVI RIANI', 57, 'Perempuan', '082140169349', 0, '6af6a73aab6010-32969139-43093992', NULL),
(1260, '21321', 'CAHYA SALSABILA', 57, 'Perempuan', '087161404428', 0, '6af6a73adc1582-33509549-74856725', NULL),
(1261, '21322', 'CLARA PUTRI AYU PRATIWI', 57, 'Perempuan', '086642201119', 0, '6af6a73b162110-06364064-77041537', NULL),
(1262, '21323', 'DAFFA BAGUS RAMADHAN', 57, 'Laki-laki', '083196545325', 0, '6af6a73b4206f1-07764710-13739169', NULL),
(1263, '21325', 'GITA PURNAMASARI', 57, 'Perempuan', '083476426797', 0, '6af6a73b708406-78976324-16921336', NULL),
(1264, '21326', 'IBNU ARDIANSYAH', 57, 'Laki-laki', '082094024844', 0, '6af6a73b9b23b1-02832207-69877103', NULL),
(1265, '21327', 'MUHAMMAD ARIQ FEBIYAN', 57, 'Laki-laki', '088339176912', 0, '6af6a73bc71e02-13033114-38471693', NULL),
(1266, '21329', 'NICO RAFIANSYAH', 57, 'Laki-laki', '089597198563', 0, '6af6a73c093dd1-43949804-60320815', NULL),
(1267, '21330', 'PUTRA PANJI DIUTAMA', 57, 'Laki-laki', '083880327491', 0, '6af6a73c355318-20927225-94835427', NULL),
(1268, '21331', 'QEYLILLA RIZKIA PUTRI', 57, 'Perempuan', '086859286614', 0, '6af6a73c61b005-43231445-76766408', NULL),
(1269, '21332', 'REVAN APRILLEO', 57, 'Laki-laki', '084642197907', 0, '6af6a73c8d0932-98837448-40076072', NULL),
(1270, '21333', 'REZA RADIKA FERNANDES', 57, 'Laki-laki', '087049001493', 0, '6af6a73cbcadb9-88818450-83341996', NULL),
(1271, '21334', 'RIHAN AFIF', 57, 'Laki-laki', '081546696950', 0, '6af6a73ce8b8c2-26619433-69449162', NULL),
(1272, '21335', 'RIO SAPUTRA', 57, 'Laki-laki', '089333798503', 0, '6af6a73d253967-92817966-86795859', NULL),
(1273, '21336', 'ROFIK FERBIAN', 57, 'Laki-laki', '084877520294', 0, '6af6a73d51e422-94596531-80581417', NULL),
(1274, '21337', 'SINTIA BELA APRILIA', 57, 'Perempuan', '086587537178', 0, '6af6a73d821175-61576693-63849230', NULL),
(1275, '21338', 'SISKA AULIA SYAHRIDA PUTRI', 57, 'Perempuan', '085296710795', 0, '6af6a73dae8fb4-67915815-63863180', NULL),
(1276, '21339', 'SUCI TRI CAHYANI', 57, 'Perempuan', '082232285036', 0, '6af6a73ddb4828-21975354-61971747', NULL),
(1277, '21342', 'VINA FAUZIATUR ROHMAH', 57, 'Perempuan', '088106906538', 0, '6af6a73e140fa2-79209552-77501877', NULL),
(1278, '21343', 'VINO ANDIKA', 57, 'Laki-laki', '087292076361', 0, '6af6a73e40d006-14395215-99494718', NULL),
(1279, '21344', 'VIYA ANANTA PUTRI', 57, 'Perempuan', '085659161352', 0, '6af6a73e6d9657-05817358-60076282', NULL),
(1280, '21345', 'ZAHRA RAMADANI', 57, 'Perempuan', '082439622619', 0, '6af6a73e9859c1-30579894-31161515', NULL),
(1281, '21346', 'ZIDAN RAMADHANI', 57, 'Laki-laki', '084226113732', 0, '6af6a73ec51864-95020053-71695061', NULL),
(1282, '21441', 'ABYAN FARREL', 57, 'Laki-laki', '088184602688', 0, '6af6a73ef11fc8-22778392-54681332', NULL),
(1283, '21580', 'MUHAMAD ILHAM SYAHPUTRA', 57, 'Laki-laki', '081855256552', 0, '6af6a73f299683-00044754-66667155', NULL),
(1284, '22004+', 'SESHA DEWANTARI', 57, 'Perempuan', '081104906255', 0, '6af6a73f54c7a6-85338858-50124582', NULL),
(1285, '21348', 'AHMAD GILANG RAMADAN', 58, 'Laki-laki', '085607762160', 0, '6af6a73f81e5f2-56560428-85545916', NULL),
(1286, '21349', 'ALAN MAULANA', 58, 'Laki-laki', '088285786023', 0, '6af6a73fae2ea5-10269996-25824947', NULL),
(1287, '21350', 'ALVIRA ANGGRAINI', 58, 'Perempuan', '087418301077', 0, '6af6a73fda2a17-70960655-56231137', NULL),
(1288, '21351', 'ANDHIN SEKAR ENUARY', 58, 'Perempuan', '082047905204', 0, '6af6a74011c137-57974848-14123834', NULL),
(1289, '21352', 'AZIZAH LEGINA', 58, 'Perempuan', '082825989011', 0, '6af6a74040da11-89232626-99507951', NULL),
(1290, '21353', 'BANGKIT SWANDA', 58, 'Laki-laki', '087519578899', 0, '6af6a7406d9836-06838583-88657468', NULL),
(1291, '21354', 'BILQIS SAHIRAH', 58, 'Perempuan', '089805620900', 0, '6af6a7409a1843-98832772-90074582', NULL),
(1292, '21355', 'CHARININE PUTRI MUALIFAH', 58, 'Perempuan', '084643576871', 0, '6af6a740c5dca3-79302847-46771449', NULL),
(1293, '21356', 'ENJEL NOVITA SARI', 58, 'Perempuan', '082960488639', 0, '6af6a740f23386-72483371-78267913', NULL),
(1294, '21357', 'ESA BUDIONO', 58, 'Laki-laki', '088737025391', 0, '6af6a7412d2263-50769297-31137702', NULL),
(1295, '21358', 'FARHAN RAFLIANDO', 58, 'Laki-laki', '087852415525', 0, '6af6a7415a6a07-25298554-35786319', NULL),
(1296, '21359', 'GALANG ADIRA PRATAMA', 58, 'Laki-laki', '089123612497', 0, '6af6a74185f2c1-21025857-33943853', NULL),
(1297, '21360', 'GENTA DAVA RAMADHANI', 58, 'Laki-laki', '087462972995', 0, '6af6a741b2d738-10119103-44743532', NULL),
(1298, '21361', 'KIAN PRABOWO', 58, 'Laki-laki', '087648059419', 0, '6af6a741defbb8-55427409-33481898', NULL),
(1299, '21362', 'LYDWINA JAYATRI', 58, 'Perempuan', '084853479481', 0, '6af6a7421c1384-07684716-92512141', NULL),
(1300, '21363', 'M.ALFITRA KURNIAWAN', 58, 'Laki-laki', '087333678472', 0, '6af6a74248a940-04489746-98159649', NULL),
(1301, '21364', 'M.NOVAL AFRIGA', 58, 'Laki-laki', '088033702319', 0, '6af6a74276f8a4-66004103-10899349', NULL),
(1302, '21365', 'MOCHAMAD KINANTAN ALVARIZI', 58, 'Laki-laki', '087533932947', 0, '6af6a742a2e016-78447049-25006585', NULL),
(1303, '21366', 'MUHAMMAD RIZKY LANGIT RAMADHAN', 58, 'Laki-laki', '083691864041', 0, '6af6a742d47916-84640386-61301965', NULL),
(1304, '21367', 'RAFFI REXADHANI', 58, 'Laki-laki', '086474354351', 0, '6af6a7430dc967-41132204-19798630', NULL),
(1305, '21368', 'RAFI AHMAD', 58, 'Laki-laki', '089922723063', 0, '6af6a7433d5c72-44316399-93052335', NULL),
(1306, '21369', 'REHAN ALFA SAPUTRA', 58, 'Laki-laki', '082227193073', 0, '6af6a743694440-73423310-52205708', NULL),
(1307, '21370', 'RENDIKA PRATAMA', 58, 'Laki-laki', '086461974809', 0, '6af6a74394d4b4-79413622-18453882', NULL),
(1308, '21371', 'REVAN ALDITHO FAHLAN', 58, 'Laki-laki', '083319936135', 0, '6af6a743c0f770-09338900-82384878', NULL),
(1309, '21372', 'SALSABILA AZIZAH NURSAFITRI', 58, 'Perempuan', '081594312071', 0, '6af6a743edd5f5-76203606-54385554', NULL),
(1310, '21373', 'SASKIA PUTRI AURA', 58, 'Perempuan', '086288227800', 0, '6af6a744273048-32595751-84284837', NULL),
(1311, '21374', 'VALLEN CINDY ALFATIKA', 58, 'Perempuan', '083980491761', 0, '6af6a74454c122-35999567-84238089', NULL),
(1312, '21375', 'ZAKI SAPTA RAMADHAN', 58, 'Laki-laki', '084034047118', 0, '6af6a74480a801-29743296-64637898', NULL),
(1313, '21376', 'ZALFAN DZAKWAN SAPUTRA', 58, 'Laki-laki', '085570828113', 0, '6af6a744acca82-62511212-53856841', NULL),
(1314, '21377', 'ZALFANIE RAISHA PUTRI', 58, 'Perempuan', '087045593274', 0, '6af6a744d907b8-22456400-29456109', NULL),
(1315, '21400', 'NAILA RAMADHANI', 58, 'Perempuan', '082785736751', 0, '6af6a74516ef48-52508159-48978361', NULL),
(1316, '21414', 'ARTIKA LUDVIYAH', 58, 'Perempuan', '087099469983', 0, '6af6a74543a8f9-40887110-99803696', NULL),
(1317, '21442', 'FARAYIT ASYIFA', 58, 'Laki-laki', '087625464411', 0, '6af6a7456fd926-98980927-24268925', NULL),
(1318, '21380', 'ALDI NUR ARIFIN', 59, 'Laki-laki', '083987248494', 0, '6af6a7459c0668-76048083-93630732', NULL),
(1319, '21381', 'ANGGRAENI PUSPITA SARI', 59, 'Perempuan', '086928691380', 0, '6af6a745c8e913-33509484-64864552', NULL),
(1320, '21384', 'DAFFA MAHARDIKA', 59, 'Laki-laki', '086805759868', 0, '6af6a746025798-21885351-21054868', NULL),
(1321, '21385', 'DANU TRI HANDOKO', 59, 'Laki-laki', '088531118333', 0, '6af6a7463d2602-31401596-39819815', NULL),
(1322, '21386', 'ELFIRA HANDA AURORA', 59, 'Perempuan', '086242173772', 0, '6af6a74668b023-04331394-80100562', NULL),
(1323, '21387', 'ERIC APRIAN SAPUTRA', 59, 'Laki-laki', '086237376063', 0, '6af6a74693bd82-04402858-11392083', NULL),
(1324, '21388', 'FAIQ UBAID ABDILLAH', 59, 'Laki-laki', '087166868574', 0, '6af6a746c0c364-11684998-43260355', NULL),
(1325, '21389', 'GABRIEL AGUNG PRAYETNO', 59, 'Laki-laki', '085419627962', 0, '6af6a746ed1744-09948773-70295709', NULL),
(1326, '21390', 'HALIMATUS SYADIYAH', 59, 'Perempuan', '081116402431', 0, '6af6a747258909-40994058-23879027', NULL),
(1327, '21391', 'HANIF ROVI WIJAYA', 59, 'Laki-laki', '088055556030', 0, '6af6a7474fc299-23255560-69320308', NULL),
(1328, '21392', 'INTAN AULIA PUTRI', 59, 'Perempuan', '082982979741', 0, '6af6a7477c7b84-88643204-54896716', NULL),
(1329, '21393', 'LAILA NURUL FADILA', 59, 'Perempuan', '085510938155', 0, '6af6a747ace930-58823375-60654255', NULL),
(1330, '21396', 'LUTVIA ADINDA PRATAMA', 59, 'Perempuan', '086923206003', 0, '6af6a747d8d604-28330714-73228233', NULL),
(1331, '21397', 'MUHAMMAD AKHYAR ABDUL AZIZ', 59, 'Laki-laki', '086204041308', 0, '6af6a74813b534-08609486-44163518', NULL),
(1332, '21398', 'MUHAMMAD FARID', 59, 'Laki-laki', '086698759353', 0, '6af6a748427a56-94558759-91470759', NULL),
(1333, '21399', 'MUHAMMAD RISKI SAPUTRA', 59, 'Laki-laki', '086923301988', 0, '6af6a7486d4380-93185735-10136347', NULL),
(1334, '21401', 'NATASYA AZARA', 59, 'Perempuan', '088868054898', 0, '6af6a7489934c2-13803067-43773819', NULL),
(1335, '21402', 'NAUFAL FADLI', 59, 'Laki-laki', '085646751885', 0, '6af6a748c836c2-47876422-20113294', NULL),
(1336, '21403', 'NESYA FAUZIAH WAFI', 59, 'Perempuan', '089673185158', 0, '6af6a749051ce3-50418676-32022869', NULL),
(1337, '21404', 'OKTANIA TRI AZHARA', 59, 'Perempuan', '083316787198', 0, '6af6a74934f7a5-33583210-81673058', NULL),
(1338, '21405', 'PUTRA FAJAR', 59, 'Laki-laki', '082503068227', 0, '6af6a74960bb38-70036974-61272730', NULL),
(1339, '21406', 'PUTUT JATI NUGROHO', 59, 'Laki-laki', '083792347639', 0, '6af6a749919774-69610549-15706537', NULL),
(1340, '21407', 'REVANO PUTRA ZAKIAN', 59, 'Laki-laki', '083799264931', 0, '6af6a749c24d68-51703451-50423426', NULL),
(1341, '21408', 'ZIDAN CANDRA', 59, 'Laki-laki', '084239406957', 0, '6af6a749f09c21-50090735-72564932', NULL),
(1342, '22016+', 'NUR ISTIKOMAH', 59, 'Perempuan', '085078551333', 0, '6af6a74a2af8b0-81092782-31806217', NULL),
(1343, '21409', 'AFLAH AUPA RISKI', 60, 'Laki-laki', '089677466102', 0, '6af6a74a553c49-19934023-18014202', NULL),
(1344, '21410', 'ALVINO MITRA WARDANA', 60, 'Laki-laki', '081654477195', 0, '6af6a74a891152-03899607-21164298', NULL),
(1345, '21411', 'ANDIKA LUIS FETRA', 60, 'Laki-laki', '085837082260', 0, '6af6a74ab57187-30322482-56443696', NULL),
(1346, '21412', 'ANDREAS CHRISTIAN RAIN SAPUTRA', 60, 'Laki-laki', '083875303857', 0, '6af6a74ae26cc0-57452621-19411192', NULL),
(1347, '21413', 'ARDI APRILIANDO', 60, 'Laki-laki', '086231117883', 0, '6af6a74b248ca6-80430967-11319236', NULL),
(1348, '21417', 'DESWITA AZIZAH RUSMAN', 60, 'Perempuan', '088299146480', 0, '6af6a74b525ba0-05793119-47657622', NULL),
(1349, '21418', 'DIANTARA', 60, 'Laki-laki', '088588769565', 0, '6af6a74ba65040-29746953-17558419', NULL),
(1350, '21419', 'FARREL ANERDIANSYAH', 60, 'Laki-laki', '084518871744', 0, '6af6a74e3ab5a1-83703230-32138485', NULL),
(1351, '21420', 'FIKRI DANDI SETIAWAN', 60, 'Laki-laki', '089438411468', 0, '6af6a74faabc96-33292946-60833699', NULL),
(1352, '21421', 'GAMMA FITRAH RAHMATIKA', 60, 'Perempuan', '089410288290', 0, '6af6a751498245-92313781-36342516', NULL),
(1353, '21422', 'HADIYANSAH', 60, 'Laki-laki', '084070964768', 0, '6af6a7528ae034-11002395-45817353', NULL),
(1354, '21423', 'HANUNG DWI PUTRI', 60, 'Perempuan', '089916336966', 0, '6af6a753d06557-33111191-65139059', NULL);
INSERT INTO `tb_siswa` (`id_siswa`, `nis`, `nama_siswa`, `id_kelas`, `jenis_kelamin`, `no_hp`, `poin_pelanggaran`, `unique_code`, `rfid_code`) VALUES
(1355, '21424', 'INDRI AYU SAFITRI', 60, 'Perempuan', '083693985578', 0, '6af6a754197650-99437287-31285075', NULL),
(1356, '21425', 'KHOIRUR RIDHO', 60, 'Laki-laki', '088612747444', 0, '6af6a754456cf1-15537347-36394451', NULL),
(1357, '21426', 'M.HAKIKI', 60, 'Laki-laki', '084361393222', 0, '6af6a754795f04-85405526-11952070', NULL),
(1358, '21428', 'MAURIZZIO RASEL', 60, 'Laki-laki', '082591589823', 0, '6af6a754d24c36-45751744-94321479', NULL),
(1359, '21429', 'MIFTAHUL ROHMA', 60, 'Perempuan', '082465576748', 0, '6af6a7553fbc73-28871176-26176997', NULL),
(1360, '21430', 'NEZA NANGGALA', 60, 'Laki-laki', '088943866829', 0, '6af6a7556c7399-21609600-83950634', NULL),
(1361, '21431', 'NICOLAS ALBET EGI PRATAMA', 60, 'Laki-laki', '088826851692', 0, '6af6a755c85d46-28784240-71671878', NULL),
(1362, '21432', 'NUR CANTICA AGUSNOTY', 60, 'Perempuan', '085748253283', 0, '6af6a7586aa1c4-72804958-82336177', NULL),
(1363, '21433', 'REVAN KURNIAWAN', 60, 'Laki-laki', '089421518487', 0, '6af6a759d15634-61622725-88808757', NULL),
(1364, '21434', 'SALMA HIFATUN AINI', 60, 'Perempuan', '088854238082', 0, '6af6a75a264914-30506461-27059786', NULL),
(1365, '21435', 'SAVYNA WIDYA TANTI', 60, 'Perempuan', '084037867512', 0, '6af6a75a5ed612-73632628-73539697', NULL),
(1366, '21436', 'SHARAZI AL DAFIT', 60, 'Laki-laki', '082870403050', 0, '6af6a75aa2da28-44505148-85876759', NULL),
(1367, '21437', 'TRI MELINDA SARI', 60, 'Perempuan', '087371573279', 0, '6af6a75aecacc5-93565697-95860269', NULL),
(1368, '21438', 'VIFIYAN RAHMA ANJANI', 60, 'Perempuan', '086447717367', 0, '6af6a75c29c4a7-79109086-79405927', NULL),
(1369, '21439', 'YOLANDA LAURA', 60, 'Perempuan', '084658080160', 0, '6af6a75c7a0854-42605279-95259360', NULL),
(1370, '21440', 'ZAHRA DWI OKTAVIRIA', 60, 'Perempuan', '085667181604', 0, '6af6a75cccfbd7-52837829-12691319', NULL),
(1371, '21444', 'ABDULLAH AZZAM AL AQSHA', 61, 'Laki-laki', '083746317213', 0, '6af6a75e446ec3-70370071-47658920', NULL),
(1372, '21445', 'AHMAD SULTONUL  AMIN', 61, 'Laki-laki', '089697354961', 0, '6af6a75e8139d1-66146845-14127784', NULL),
(1373, '21446', 'ALBIAN ADI ANTO PUTRA', 61, 'Laki-laki', '082181241943', 0, '6af6a75eb1f2f2-92350884-26783949', NULL),
(1374, '21447', 'ALDO JAYA PUTRA', 61, 'Laki-laki', '081958682846', 0, '6af6a75edcffb7-23022996-90368269', NULL),
(1375, '21448', 'ARFA DEANIS', 61, 'Laki-laki', '084163119785', 0, '6af6a75f170853-93979098-86176742', NULL),
(1376, '21449', 'ARIF DWI ANDIKA', 61, 'Laki-laki', '089963334018', 0, '6af6a75f442297-79858242-36565299', NULL),
(1377, '21450', 'FAQIH PUTRA PRATAMA', 61, 'Laki-laki', '082812140441', 0, '6af6a75f701a79-38082441-11463468', NULL),
(1378, '21451', 'FAREL FERDIANSYAH MULYANA', 61, 'Laki-laki', '081127978094', 0, '6af6a75f9abeb8-83148412-93892040', NULL),
(1379, '21453', 'GALIH ABIMANYU', 61, 'Laki-laki', '081939042955', 0, '6af6a75fc67cc7-29535565-25278348', NULL),
(1380, '21454', 'IHZAN JAYA DARMAWAN', 61, 'Laki-laki', '089703905715', 0, '6af6a75ff31870-96741393-36171861', NULL),
(1381, '21455', 'M. ALWAN ABDILLAH', 61, 'Laki-laki', '087635473142', 0, '6af6a7602fb864-77239589-89254669', NULL),
(1382, '21456', 'M. DAFFA RAMADHAN', 61, 'Laki-laki', '086241752544', 0, '6af6a7605af7a4-08540093-40614632', NULL),
(1383, '21457', 'M. KHOIRUL RIZAL', 61, 'Laki-laki', '087825844140', 0, '6af6a76086e739-02378754-13589057', NULL),
(1384, '21458', 'MAULANA HAFIZH HUDA', 61, 'Laki-laki', '084460967357', 0, '6af6a760b27c41-34843115-88331238', NULL),
(1385, '21459', 'MUAMAR KHADAFI', 61, 'Laki-laki', '088293453178', 0, '6af6a760dec1b5-73060274-53001136', NULL),
(1386, '21460', 'MUHAMMAD ARVIN FACHRI', 61, 'Laki-laki', '086756332150', 0, '6af6a76116b5c9-16281268-29999148', NULL),
(1387, '21461', 'MUHAMMAD RAFFI PRATAMA', 61, 'Laki-laki', '081667779376', 0, '6af6a761448db7-25050003-66148941', NULL),
(1388, '21462', 'MUHAMMAD RAVA SEBASTIAN', 61, 'Laki-laki', '082445662585', 0, '6af6a76170bd36-99700128-22099125', NULL),
(1389, '21463', 'RENDRA FADILA UMAR', 61, 'Laki-laki', '085693307665', 0, '6af6a7619c5fe7-65025640-12705493', NULL),
(1390, '21464', 'REZA KURNIAWAN', 61, 'Laki-laki', '085710360983', 0, '6af6a761c9fe82-39195342-44352823', NULL),
(1391, '21465', 'RISKI SAPUTRA', 61, 'Laki-laki', '088934927891', 0, '6af6a76200d292-53678555-94273476', NULL),
(1392, '21466', 'ROBI ADAN ULIARTA', 61, 'Laki-laki', '087887950851', 0, '6af6a7622ef3d1-93178670-83439042', NULL),
(1393, '21467', 'TESAR', 61, 'Laki-laki', '084466589567', 0, '6af6a7625b0ab8-44511219-80156412', NULL),
(1394, '21468', 'WAHYUDI', 61, 'Laki-laki', '088429141456', 0, '6af6a762874eb1-06071814-69335152', NULL),
(1395, '21585+', 'M.NABIL ALIM WICAKSONO', 61, 'Laki-laki', '083303082117', 0, '6af6a762b3fb95-94766671-82497981', NULL),
(1396, '21379', 'AKBAR RANA SAUTSAR', 62, 'Laki-laki', '085567816720', 0, '6af6a762e21af6-98819819-69076401', NULL),
(1397, '21383', 'BRIYAN SAPUTRA', 62, 'Laki-laki', '089573276057', 0, '6af6a7631e6416-24951559-50599266', NULL),
(1398, '21427', 'MARISA PRAMUDITA', 62, 'Perempuan', '083694860228', 0, '6af6a7634a31b5-44099045-11857444', NULL),
(1399, '21469', 'AGUNG', 62, 'Laki-laki', '082625792787', 0, '6af6a763763425-18459339-66680382', NULL),
(1400, '21470', 'ALIF ADI NUGROHO', 62, 'Laki-laki', '087665963761', 0, '6af6a763a25143-74345686-17480946', NULL),
(1401, '21471', 'ANDINI ZAHRA AGFIANA', 62, 'Perempuan', '088995970241', 0, '6af6a763ce41a4-43399965-94151639', NULL),
(1402, '21472', 'ANDREANSYAH', 62, 'Laki-laki', '083479708607', 0, '6af6a76406ed31-10558870-47877780', NULL),
(1403, '21474', 'ARDIANSYAH RAMADHAN', 62, 'Laki-laki', '084026113008', 0, '6af6a764373955-74862594-47614506', NULL),
(1404, '21477', 'CHELVIEN CHADAVI', 62, 'Laki-laki', '089786748825', 0, '6af6a7646320b6-59201816-89096777', NULL),
(1405, '21478', 'DAFI ZULKHAIRI', 62, 'Laki-laki', '085728765136', 0, '6af6a7648ed650-97927350-39816364', NULL),
(1406, '21479', 'DIKI WIDIYANTO', 62, 'Laki-laki', '086488854841', 0, '6af6a764c0c339-43737574-18857051', NULL),
(1407, '21480', 'DIMAS PERDIANSYAH PRASETIYO', 62, 'Laki-laki', '082566942273', 0, '6af6a764ecd3b9-11940935-25957931', NULL),
(1408, '21482', 'EFFELIN RASYA', 62, 'Laki-laki', '086884882440', 0, '6af6a76526dca6-17278033-79502791', NULL),
(1409, '21483', 'ERWIN ARDIANSYAH', 62, 'Laki-laki', '083783290795', 0, '6af6a765535589-40212690-80648586', NULL),
(1410, '21484', 'FADHIILAH ANANDA MULYA', 62, 'Laki-laki', '084131575764', 0, '6af6a7657d4976-79441219-80246027', NULL),
(1411, '21485', 'FASAHAT REHAN SUBHI', 62, 'Laki-laki', '085996775663', 0, '6af6a765a9f9f7-21038797-35806746', NULL),
(1412, '21486', 'FATHAN RASYA FAIRUS', 62, 'Laki-laki', '086924716023', 0, '6af6a765d68ef5-97895628-75032649', NULL),
(1413, '21487', 'FEBYNA KHAILA SYAHNA', 62, 'Perempuan', '083392080953', 0, '6af6a766107b37-48109879-91674464', NULL),
(1414, '21489', 'HERFAN SAID', 62, 'Laki-laki', '088235363119', 0, '6af6a7663c9684-64026750-85866721', NULL),
(1415, '21490', 'KELVIN RIZKY PRATAMAYOGA', 62, 'Laki-laki', '084332894265', 0, '6af6a766699c91-74451964-69098221', NULL),
(1416, '21492', 'MUHAMMAD FERDI FIRDAUS', 62, 'Laki-laki', '086649827836', 0, '6af6a7669840a9-85969553-29572919', NULL),
(1417, '21493', 'MUHAMMAD IBNU RIZAKY', 62, 'Laki-laki', '082149938334', 0, '6af6a766c6e363-08440520-47200909', NULL),
(1418, '21494', 'NURI PUTRA RANJUA', 62, 'Laki-laki', '082351531223', 0, '6af6a766f3c6e0-63578786-86115918', NULL),
(1419, '21495', 'RADIT ALVIANO', 62, 'Laki-laki', '088110054933', 0, '6af6a767318100-62471822-13944708', NULL),
(1420, '21496', 'RAFA ASRI RAMADHANI', 62, 'Laki-laki', '082970753705', 0, '6af6a7675c1c86-12013330-15735444', NULL),
(1421, '21497', 'REIFAN SAPUTRA', 62, 'Laki-laki', '082137651678', 0, '6af6a76788d9f9-79358763-10444967', NULL),
(1422, '21498', 'REVAN GASAPUTRA', 62, 'Laki-laki', '087805745017', 0, '6af6a767b51e08-98389243-27439995', NULL),
(1423, '21499', 'REZA FERNANDO', 62, 'Laki-laki', '087010379415', 0, '6af6a767e0f158-69576971-15020716', NULL),
(1424, '21500', 'ZAKHY ARDIANSYAH', 62, 'Laki-laki', '081470939445', 0, '6af6a7681a7766-69311249-93413267', NULL),
(1425, '21501', 'RIDHO FIRMANSYAH', 62, 'Laki-laki', '085284391408', 0, '6af6a76847ecb6-28688048-95783350', NULL),
(1426, '21502', 'WISNU ILHAM KUSUMA', 62, 'Laki-laki', '087483366056', 0, '6af6a768761dc8-96373802-24002356', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) UNSIGNED NOT NULL,
  `id_guru` int(11) DEFAULT NULL,
  `username` varchar(30) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `status_message` varchar(255) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 0,
  `last_active` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `id_guru`, `username`, `status`, `status_message`, `active`, `last_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, NULL, 'superadmin', NULL, NULL, 1, '2026-12-08 00:21:58', '2026-11-12 00:36:06', '2026-11-12 00:36:06', NULL),
(2, NULL, 'goatmin', NULL, NULL, 1, '2026-11-12 05:13:53', '2026-11-12 05:12:04', '2026-11-12 05:12:04', NULL),
(3, NULL, 'goattt', NULL, NULL, 1, '2026-11-12 09:40:25', '2026-11-12 07:39:35', '2026-11-12 07:39:35', NULL);

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `auth_groups_users_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `auth_identities`
--
ALTER TABLE `auth_identities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `type_secret` (`type`,`secret`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `auth_logins`
--
ALTER TABLE `auth_logins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_type_identifier` (`id_type`,`identifier`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `auth_permissions_users`
--
ALTER TABLE `auth_permissions_users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `auth_permissions_users_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `auth_remember_tokens`
--
ALTER TABLE `auth_remember_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `selector` (`selector`),
  ADD KEY `auth_remember_tokens_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `auth_token_logins`
--
ALTER TABLE `auth_token_logins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_type_identifier` (`id_type`,`identifier`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `general_settings`
--
ALTER TABLE `general_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tb_audit_logs`
--
ALTER TABLE `tb_audit_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tb_guru`
--
ALTER TABLE `tb_guru`
  ADD PRIMARY KEY (`id_guru`),
  ADD UNIQUE KEY `unique_code` (`unique_code`),
  ADD KEY `idx_tb_guru_rfid_code` (`rfid_code`);

--
-- Indeks untuk tabel `tb_hari_libur`
--
ALTER TABLE `tb_hari_libur`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tanggal` (`tanggal`);

--
-- Indeks untuk tabel `tb_jurusan`
--
ALTER TABLE `tb_jurusan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `jurusan` (`jurusan`);

--
-- Indeks untuk tabel `tb_kehadiran`
--
ALTER TABLE `tb_kehadiran`
  ADD PRIMARY KEY (`id_kehadiran`);

--
-- Indeks untuk tabel `tb_kelas`
--
ALTER TABLE `tb_kelas`
  ADD PRIMARY KEY (`id_kelas`),
  ADD KEY `tb_kelas_id_jurusan_foreign` (`id_jurusan`),
  ADD KEY `fk_tb_kelas_id_wali_kelas` (`id_wali_kelas`);

--
-- Indeks untuk tabel `tb_perizinan`
--
ALTER TABLE `tb_perizinan`
  ADD PRIMARY KEY (`id_perizinan`),
  ADD KEY `tb_perizinan_id_siswa_foreign` (`id_siswa`);

--
-- Indeks untuk tabel `tb_presensi_guru`
--
ALTER TABLE `tb_presensi_guru`
  ADD PRIMARY KEY (`id_presensi`),
  ADD KEY `id_guru` (`id_guru`),
  ADD KEY `id_kehadiran` (`id_kehadiran`);

--
-- Indeks untuk tabel `tb_presensi_siswa`
--
ALTER TABLE `tb_presensi_siswa`
  ADD PRIMARY KEY (`id_presensi`),
  ADD KEY `id_siswa` (`id_siswa`),
  ADD KEY `id_kelas` (`id_kelas`),
  ADD KEY `id_kehadiran` (`id_kehadiran`);

--
-- Indeks untuk tabel `tb_siswa`
--
ALTER TABLE `tb_siswa`
  ADD PRIMARY KEY (`id_siswa`),
  ADD UNIQUE KEY `unique_code` (`unique_code`),
  ADD KEY `id_kelas` (`id_kelas`),
  ADD KEY `idx_tb_siswa_rfid_code` (`rfid_code`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `fk_users_id_guru` (`id_guru`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `auth_identities`
--
ALTER TABLE `auth_identities`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `auth_logins`
--
ALTER TABLE `auth_logins`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `auth_permissions_users`
--
ALTER TABLE `auth_permissions_users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_remember_tokens`
--
ALTER TABLE `auth_remember_tokens`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_token_logins`
--
ALTER TABLE `auth_token_logins`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `general_settings`
--
ALTER TABLE `general_settings`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT untuk tabel `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(9) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tb_audit_logs`
--
ALTER TABLE `tb_audit_logs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `tb_guru`
--
ALTER TABLE `tb_guru`
  MODIFY `id_guru` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `tb_hari_libur`
--
ALTER TABLE `tb_hari_libur`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tb_jurusan`
--
ALTER TABLE `tb_jurusan`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `tb_kehadiran`
--
ALTER TABLE `tb_kehadiran`
  MODIFY `id_kehadiran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tb_kelas`
--
ALTER TABLE `tb_kelas`
  MODIFY `id_kelas` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT untuk tabel `tb_perizinan`
--
ALTER TABLE `tb_perizinan`
  MODIFY `id_perizinan` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tb_presensi_guru`
--
ALTER TABLE `tb_presensi_guru`
  MODIFY `id_presensi` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tb_presensi_siswa`
--
ALTER TABLE `tb_presensi_siswa`
  MODIFY `id_presensi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `tb_siswa`
--
ALTER TABLE `tb_siswa`
  MODIFY `id_siswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1427;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  ADD CONSTRAINT `auth_groups_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `auth_identities`
--
ALTER TABLE `auth_identities`
  ADD CONSTRAINT `auth_identities_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `auth_permissions_users`
--
ALTER TABLE `auth_permissions_users`
  ADD CONSTRAINT `auth_permissions_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `auth_remember_tokens`
--
ALTER TABLE `auth_remember_tokens`
  ADD CONSTRAINT `auth_remember_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tb_kelas`
--
ALTER TABLE `tb_kelas`
  ADD CONSTRAINT `fk_tb_kelas_id_wali_kelas` FOREIGN KEY (`id_wali_kelas`) REFERENCES `tb_guru` (`id_guru`) ON UPDATE NO ACTION,
  ADD CONSTRAINT `tb_kelas_id_jurusan_foreign` FOREIGN KEY (`id_jurusan`) REFERENCES `tb_jurusan` (`id`) ON DELETE NO ACTION ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tb_perizinan`
--
ALTER TABLE `tb_perizinan`
  ADD CONSTRAINT `tb_perizinan_id_siswa_foreign` FOREIGN KEY (`id_siswa`) REFERENCES `tb_siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tb_presensi_guru`
--
ALTER TABLE `tb_presensi_guru`
  ADD CONSTRAINT `tb_presensi_guru_id_guru_foreign` FOREIGN KEY (`id_guru`) REFERENCES `tb_guru` (`id_guru`) ON DELETE CASCADE ON UPDATE SET NULL,
  ADD CONSTRAINT `tb_presensi_guru_id_kehadiran_foreign` FOREIGN KEY (`id_kehadiran`) REFERENCES `tb_kehadiran` (`id_kehadiran`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tb_presensi_siswa`
--
ALTER TABLE `tb_presensi_siswa`
  ADD CONSTRAINT `tb_presensi_siswa_id_kehadiran_foreign` FOREIGN KEY (`id_kehadiran`) REFERENCES `tb_kehadiran` (`id_kehadiran`) ON DELETE CASCADE,
  ADD CONSTRAINT `tb_presensi_siswa_id_kelas_foreign` FOREIGN KEY (`id_kelas`) REFERENCES `tb_kelas` (`id_kelas`) ON DELETE CASCADE ON UPDATE SET NULL,
  ADD CONSTRAINT `tb_presensi_siswa_id_siswa_foreign` FOREIGN KEY (`id_siswa`) REFERENCES `tb_siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tb_siswa`
--
ALTER TABLE `tb_siswa`
  ADD CONSTRAINT `tb_siswa_id_kelas_foreign` FOREIGN KEY (`id_kelas`) REFERENCES `tb_kelas` (`id_kelas`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_id_guru` FOREIGN KEY (`id_guru`) REFERENCES `tb_guru` (`id_guru`) ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
