-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 28, 2026 at 01:36 PM
-- Server version: 11.4.9-MariaDB-cll-lve
-- PHP Version: 8.4.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bere9277_db_ibnu`
--

-- --------------------------------------------------------

--
-- Table structure for table `anime`
--

CREATE TABLE `anime` (
  `id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `synopsis` text DEFAULT NULL,
  `image_url` text DEFAULT NULL,
  `genre` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `anime`
--

INSERT INTO `anime` (`id`, `title`, `synopsis`, `image_url`, `genre`, `created_at`) VALUES
(1, 'Kimetsu No Yaiba', 'Kimetsu no Yaiba bercerita tentang perjuangan sekelompok Pemburu Iblis demi membunuh Raja Iblis beserta para bawahannya yang selama ini telah mengancam kehidupan umat manusia, dengan Tanjiro Kamado sebagai karakter sentralnya.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSx3vjKEAH86rVI_tNlTKonflsWlfsPMDO_PQ&s', 'Action', '2026-01-21 16:32:54'),
(2, 'naruro', 'Naruto Uzumaki adalah seorang anak ninja dari Desa Konoha yang sering dijauhi karena di dalam tubuhnya tersegel rubah ekor sembilan, Kyubi, makhluk yang pernah menghancurkan desa. Meski hidupnya penuh kesepian dan sering diremehkan, Naruto tidak pernah menyerah. Ia bercita-cita menjadi Hokage, pemimpin desa, agar diakui dan dihormati semua orang.', 'data:image/jpeg;base64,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', 'Action, Adventure, Shounen, Fantasy, Martial Arts, Drama', '2026-01-23 12:44:09');

-- --------------------------------------------------------

--
-- Table structure for table `articles`
--

CREATE TABLE `articles` (
  `id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `content` text NOT NULL,
  `image_url` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `articles`
--

INSERT INTO `articles` (`id`, `title`, `content`, `image_url`, `created_at`) VALUES
(1, 'Cara Memulai Nonton Anime', 'Mulai dari genre favorit kamu seperti action, slice of life, atau romance.', 'https://picsum.photos/600/300?1', '2026-01-21 16:15:01'),
(2, 'Tips Konsisten Nonton', 'Gunakan watchlist dan tentukan target episode harian.', 'https://picsum.photos/600/300?2', '2026-01-21 16:15:01'),
(3, 'Rekomendasi Genre', 'Action: AOT, Romance: Kimi ni Todoke, Comedy: Gintama.', 'https://picsum.photos/600/300?3', '2026-01-21 16:15:01');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `created_at`) VALUES
(4, NULL, 'ganteng@gmail.com', '$2y$10$gPguxdg4Qz8/9ij9E540Iud/n.CFtvMXvlAV8ByCljPZ2VhjYgKH6', '2026-01-21 17:09:49'),
(5, NULL, 'tester@gmail.com', '$2y$10$rL7hLP9W1tysTXxe8zUNK.r8vfQ8F4GAQOx.AhTT8mvs4qTh1Jp2C', '2026-01-21 17:14:59'),
(6, NULL, 'ibnuramadhan082@gmail.com', '$2y$10$cniCXCNFD7GnezInwVM1NuZ.nK6YjDbHGPu1olZA8oV36n1FdZnye', '2026-01-23 12:17:18'),
(7, NULL, 'ibnu@gmail.com', '$2y$10$1BoNEkYF2xCC.ahE6pSfuOOMqOl/u9wOiUE1cR5Xzvwvf6/iGrMxe', '2026-01-23 12:29:40'),
(8, NULL, 'test1@gmail.com', '$2y$10$qAGAhUH92YhAcSPhvfwe0OelLWBl7/rQp.M8Cm6PlyeibMdkd7gVu', '2026-01-24 01:12:23'),
(9, NULL, 'tester123@gmail.com', '$2y$10$TKl0y/2y5fIt4B/9r6KFv.LszVQwdUiHf7A6fLTKiT1rEwn9G99rG', '2026-01-24 04:51:34'),
(10, 'aaeaea', 'ea@gmail.com', '$2y$10$dcvNy1PFxg3Y23Zn0Wy71eavIjC8YuqH4l4HTio8STLRc8o5nrAQK', '2026-01-24 05:40:42'),
(11, 'ibnuramadhan', 'ramadhan@gmail.com', '$2y$10$qKnYXRyMDR4vhTEtORix0espBvoqpUXx3xh7.TxG9SP3.6mZVy/lO', '2026-01-24 06:11:08');

-- --------------------------------------------------------

--
-- Table structure for table `watchlist`
--

CREATE TABLE `watchlist` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `anime_id` int(11) NOT NULL,
  `status` enum('Watching','Completed','Plan') DEFAULT 'Plan',
  `progress_episode` int(11) DEFAULT 0,
  `note` text DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `watchlist`
--

INSERT INTO `watchlist` (`id`, `user_id`, `anime_id`, `status`, `progress_episode`, `note`, `updated_at`) VALUES
(2, 4, 1, 'Watching', 5, 'anjay keren', '2026-01-21 17:10:09'),
(3, 5, 1, 'Watching', 10, '65', '2026-01-21 17:17:27'),
(5, 7, 2, 'Watching', 10, '', '2026-01-23 23:40:50'),
(6, 8, 1, 'Completed', 12, 'Belum seleesai', '2026-01-24 01:16:39');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `anime`
--
ALTER TABLE `anime`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `watchlist`
--
ALTER TABLE `watchlist`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `anime_id` (`anime_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `anime`
--
ALTER TABLE `anime`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `articles`
--
ALTER TABLE `articles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `watchlist`
--
ALTER TABLE `watchlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `watchlist`
--
ALTER TABLE `watchlist`
  ADD CONSTRAINT `watchlist_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `watchlist_ibfk_2` FOREIGN KEY (`anime_id`) REFERENCES `anime` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
