-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 16, 2026 at 07:48 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_mindcare`
--

-- --------------------------------------------------------

--
-- Table structure for table `assessments`
--

CREATE TABLE `assessments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `total_skor` int(11) NOT NULL,
  `kategori` varchar(50) NOT NULL,
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assessments`
--

INSERT INTO `assessments` (`id`, `user_id`, `total_skor`, `kategori`, `tanggal`) VALUES
(1, 1, 9, 'Berat', '2026-11-30'),
(2, 1, 3, 'Ringan', '2026-12-13'),
(3, 1, 5, 'Sedang', '2026-12-13'),
(4, 1, 3, 'Ringan', '2026-12-13'),
(5, 1, 2, 'Ringan', '2026-12-13'),
(6, 1, 7, 'Sedang', '2026-12-13'),
(7, 1, 3, 'Ringan', '2026-12-13'),
(8, 1, 3, 'Ringan', '2026-12-13'),
(9, 1, 5, 'Sedang', '2026-12-13'),
(10, 1, 7, 'Sedang', '2026-12-13'),
(11, 1, 8, 'Berat', '2026-12-13'),
(12, 1, 2, 'Ringan', '2026-12-13'),
(13, 1, 3, 'Ringan', '2026-12-13'),
(14, 1, 2, 'Ringan', '2026-12-13'),
(15, 1, 2, 'Ringan', '2026-12-13'),
(16, 1, 2, 'Ringan', '2026-12-13'),
(17, 1, 3, 'Ringan', '2026-12-15'),
(18, 1, 2, 'Ringan', '2026-12-15'),
(19, 1, 3, 'Ringan', '2026-12-15'),
(20, 1, 4, 'Sedang', '2026-12-15'),
(21, 1, 2, 'Ringan', '2026-12-15'),
(22, 1, 7, 'Sedang', '2026-12-15'),
(23, 1, 3, 'Ringan', '2026-12-15'),
(24, 1, 3, 'Ringan', '2026-12-15'),
(25, 1, 33, 'Sedang', '2026-12-15'),
(26, 35, 29, 'Sedang', '2026-12-15'),
(27, 35, 32, 'Sedang', '2026-12-15'),
(28, 35, 32, 'Sedang', '2026-12-16'),
(29, 35, 29, 'Sedang', '2026-12-16'),
(30, 35, 42, 'Berat', '2026-12-16');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `schedule_id` int(11) DEFAULT NULL,
  `status` enum('Pending','Disetujui','Selesai') DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) DEFAULT NULL,
  `receiver_id` int(11) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `sender_id`, `receiver_id`, `message`, `created_at`) VALUES
(1, 2, 1, 'Halo, ada yang bisa saya bantu?', '2026-12-13 12:22:53'),
(2, 1, 2, 'mau konsul dok', '2026-12-13 05:40:58'),
(3, 1, 2, 'mau konsul dok', '2026-12-13 06:26:16'),
(4, 35, 24, 'Saya mau Konsul terkait akademik dok', '2026-12-15 23:46:08');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000001_create_cache_table', 1),
(2, '0001_01_01_000002_create_jobs_table', 1),
(3, '2026_11_30_101302_create_personal_access_tokens_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` int(11) NOT NULL,
  `teks_pertanyaan` text NOT NULL,
  `bobot` int(11) DEFAULT 1,
  `kategori` varchar(50) DEFAULT 'Umum'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `teks_pertanyaan`, `bobot`, `kategori`) VALUES
(14, 'Apakah Anda merasa tegang atau cemas akhir-akhir ini?', 1, 'Cemas'),
(15, 'Apakah Anda sulit untuk berhenti merasa khawatir?', 1, 'Cemas'),
(16, 'Apakah Anda merasa gelisah dan sulit duduk tenang?', 1, 'Cemas'),
(17, 'Apakah Anda mudah merasa lelah tanpa alasan jelas?', 1, 'Cemas'),
(18, 'Apakah Anda merasa jantung berdebar lebih cepat dari biasanya?', 1, 'Cemas'),
(19, 'Apakah Anda sulit berkonsentrasi saat belajar atau bekerja?', 1, 'Cemas'),
(20, 'Apakah Anda mudah tersinggung atau merasa kesal?', 1, 'Cemas'),
(21, 'Apakah Anda merasa takut akan hal buruk yang mungkin terjadi?', 1, 'Cemas'),
(22, 'Apakah Anda merasakan ketegangan di otot leher atau bahu?', 1, 'Cemas'),
(23, 'Apakah Anda sering merasa gugup tanpa sebab yang jelas?', 1, 'Cemas'),
(24, 'Apakah Anda kehilangan minat pada hal yang biasanya disukai?', 1, 'Depresi'),
(25, 'Apakah Anda merasa sedih atau murung hampir setiap hari?', 1, 'Depresi'),
(26, 'Apakah Anda merasa tidak berharga atau bersalah berlebihan?', 1, 'Depresi'),
(27, 'Apakah Anda sulit tidur atau tidur terlalu berlebihan?', 1, 'Depresi'),
(28, 'Apakah Anda merasa lelah dan tidak punya energi sepanjang hari?', 1, 'Depresi'),
(29, 'Apakah Anda kehilangan nafsu makan atau makan berlebihan?', 1, 'Depresi'),
(30, 'Apakah Anda sulit mengambil keputusan atau berkonsentrasi?', 1, 'Depresi'),
(31, 'Apakah Anda merasa masa depan suram atau tidak ada harapan?', 1, 'Depresi'),
(32, 'Apakah Anda menghindari interaksi sosial dengan teman atau keluarga?', 1, 'Depresi'),
(33, 'Apakah Anda merasa hampa atau kehilangan tujuan hidup?', 1, 'Depresi'),
(34, 'Apakah Anda merasa beban tugas kuliah terlalu berat?', 1, 'Stres Akademik'),
(35, 'Apakah Anda sulit mengatur waktu antara kuliah dan kegiatan lain?', 1, 'Stres Akademik'),
(36, 'Apakah Anda sering begadang untuk menyelesaikan tugas?', 1, 'Stres Akademik'),
(37, 'Apakah Anda merasa cemas menghadapi ujian atau presentasi?', 1, 'Stres Akademik'),
(38, 'Apakah Anda merasa prestasi akademik Anda menurun?', 1, 'Stres Akademik'),
(39, 'Apakah Anda kesulitan memahami materi perkuliahan?', 1, 'Stres Akademik'),
(40, 'Apakah Anda merasa tuntutan orang tua atau lingkungan terlalu tinggi?', 1, 'Stres Akademik'),
(41, 'Apakah Anda menunda-nunda mengerjakan tugas sampai mepet deadline?', 1, 'Stres Akademik'),
(42, 'Apakah Anda merasa tidak percaya diri dengan kemampuan akademik sendiri?', 1, 'Stres Akademik'),
(43, 'Apakah Anda sering merasa pusing atau lelah setelah belajar lama?', 1, 'Stres Akademik');

-- --------------------------------------------------------

--
-- Table structure for table `schedules`
--

CREATE TABLE `schedules` (
  `id` int(11) NOT NULL,
  `psikolog_id` int(11) DEFAULT NULL,
  `tanggal` date NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL,
  `kuota` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('mahasiswa','psikolog') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `foto_url` varchar(255) DEFAULT NULL,
  `spesialisasi` varchar(100) DEFAULT 'Psikolog Klinis',
  `pengalaman_tahun` int(11) DEFAULT 0,
  `rating` decimal(2,1) DEFAULT 0.0,
  `harga` int(11) DEFAULT 0,
  `deskripsi_singkat` varchar(255) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` varchar(20) DEFAULT NULL,
  `no_telepon` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `password`, `role`, `created_at`, `foto_url`, `spesialisasi`, `pengalaman_tahun`, `rating`, `harga`, `deskripsi_singkat`, `tanggal_lahir`, `jenis_kelamin`, `no_telepon`) VALUES
(1, 'Budi Mahasiswa', 'budi@unesa.ac.id', 'pass123', 'mahasiswa', '2026-11-23 08:20:49', NULL, 'Psikolog Klinis', 0, 0.0, 0, NULL, NULL, NULL, NULL),
(3, 'Arvy Revaldy', 'arvy@gmail.com', '123456', 'mahasiswa', '2026-12-13 01:20:56', NULL, 'Psikolog Klinis', 0, 0.0, 0, NULL, '2002-01-01', 'Perempuan', '081234567890'),
(24, 'Dr. Veenu, M.Psi', 'veenu@mail.com', '123', 'psikolog', '2026-12-13 12:05:08', 'assets/images/1.jpg', 'Psikolog Klinis', 19, 4.8, 115000, 'Stres, Trauma', NULL, NULL, NULL),
(25, 'Lika, S.Psi, M.Psi', 'lika@mail.com', '123', 'psikolog', '2026-12-13 12:05:08', 'assets/images/2.jpg', 'Psikolog Klinis', 7, 5.0, 300000, 'Keluarga & Hubungan', NULL, NULL, NULL),
(26, 'Yeni, M.Psi', 'yeni@mail.com', '123', 'psikolog', '2026-12-13 12:05:08', 'assets/images/3.jpg', 'Psikolog Klinis', 11, 4.2, 115000, 'Stres, Pengembangan Diri', NULL, NULL, NULL),
(27, 'Violenta, S.Psi, M.Psi', 'violenta@mail.com', '123', 'psikolog', '2026-12-13 12:05:08', 'assets/images/4.jpg', 'Psikolog Klinis', 10, 4.9, 59000, 'Ramah, Penjelasan Jelas', NULL, NULL, NULL),
(28, 'Inneke, M.Psi, CHt', 'inneke@mail.com', '123', 'psikolog', '2026-12-13 12:05:08', 'assets/images/5.jpg', 'Psikolog Klinis', 20, 4.4, 59000, 'Pekerjaan & Karir', NULL, NULL, NULL),
(29, 'Munazilah, M.Psi', 'munazilah@mail.com', '123', 'psikolog', '2026-12-13 12:05:08', 'assets/images/6.jpg', 'Psikolog Klinis', 10, 4.8, 59000, 'Gangguan Mood', NULL, NULL, NULL),
(30, 'Joice, S.Psi', 'joice@mail.com', '123', 'psikolog', '2026-12-13 12:05:08', 'assets/images/7.jpg', 'Psikolog Klinis', 25, 4.7, 115000, 'Pengasuhan & Anak', NULL, NULL, NULL),
(31, 'Teddy, M.Psi', 'teddy@mail.com', '123', 'psikolog', '2026-12-13 12:05:08', 'assets/images/8.jpg', 'Psikolog Klinis', 6, 4.9, 90000, 'Pekerjaan & Karir', NULL, NULL, NULL),
(32, 'Dr. Budi, Sp.KJ', 'budi.psikiater@mail.com', '123', 'psikolog', '2026-12-13 12:05:08', 'assets/images/9.jpg', 'Psikiater', 15, 4.9, 150000, 'Depresi & Kecemasan', NULL, NULL, NULL),
(33, 'Sarah, M.Psi', 'sarah@mail.com', '123', 'psikolog', '2026-12-13 12:05:08', 'assets/images/10.jpg', 'Psikolog Klinis', 8, 4.6, 75000, 'Remaja & Dewasa Muda', NULL, NULL, NULL),
(34, 'bob', 'bob@gmail.com', '123456', 'mahasiswa', '2026-12-15 14:55:12', NULL, 'Psikolog Klinis', 0, 0.0, 0, NULL, NULL, NULL, NULL),
(35, 'Gibran Rakabuming', 'gibran@gmail.com', '123456', 'mahasiswa', '2026-12-15 15:08:18', NULL, 'Psikolog Klinis', 0, 0.0, 0, NULL, '2000-12-01', 'Perempuan', '08888888');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assessments`
--
ALTER TABLE `assessments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `schedule_id` (`schedule_id`);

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
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `psikolog_id` (`psikolog_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assessments`
--
ALTER TABLE `assessments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `schedules`
--
ALTER TABLE `schedules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assessments`
--
ALTER TABLE `assessments`
  ADD CONSTRAINT `assessments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`schedule_id`) REFERENCES `schedules` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `schedules`
--
ALTER TABLE `schedules`
  ADD CONSTRAINT `schedules_ibfk_1` FOREIGN KEY (`psikolog_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
