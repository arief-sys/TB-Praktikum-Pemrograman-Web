-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               12.0.2-MariaDB-log - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for tiket_bioskop
CREATE DATABASE IF NOT EXISTS `tiket_bioskop` /*!40100 DEFAULT CHARACTER SET armscii8 COLLATE armscii8_bin */;
USE `tiket_bioskop`;

-- Dumping structure for table tiket_bioskop.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) NOT NULL,
  `value` longtext NOT NULL,
  `expiration` int(11) NOT NULL,
  UNIQUE KEY `cache_key_unique` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tiket_bioskop.cache: ~0 rows (approximately)

-- Dumping structure for table tiket_bioskop.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  UNIQUE KEY `cache_locks_key_unique` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tiket_bioskop.cache_locks: ~0 rows (approximately)

-- Dumping structure for table tiket_bioskop.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tiket_bioskop.migrations: ~7 rows (approximately)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '2026_01_01_172526_create_users_table', 1),
	(2, '2026_01_01_172605_create_movies_table', 1),
	(3, '2026_01_01_172700_create_studios_table', 1),
	(4, '2026_01_01_172712_create_showtimes_table', 1),
	(5, '2026_01_01_172821_create_tickets_table', 1),
	(6, '2026_01_01_181406_create_cache_tables', 2),
	(7, '2026_01_01_181444_create_sessions_table', 3);

-- Dumping structure for table tiket_bioskop.movies
CREATE TABLE IF NOT EXISTS `movies` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `genre` varchar(255) NOT NULL,
  `duration` int(11) NOT NULL,
  `director` varchar(255) NOT NULL,
  `cast` varchar(255) NOT NULL,
  `release_date` date NOT NULL,
  `rating` decimal(3,1) NOT NULL DEFAULT 0.0,
  `poster_url` varchar(255) DEFAULT NULL,
  `status` enum('now_playing','coming_soon','ended') NOT NULL DEFAULT 'coming_soon',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tiket_bioskop.movies: ~4 rows (approximately)
INSERT INTO `movies` (`id`, `title`, `description`, `genre`, `duration`, `director`, `cast`, `release_date`, `rating`, `poster_url`, `status`, `created_at`, `updated_at`) VALUES
	(6, 'Avatar Last Air Bender', 'Seorang Pengendali 4 element dasar', 'fantasy, adventure, action', 120, 'Nickledeon', 'Aang', '2026-01-02', 10.0, '/storage/posters/KlrFMV4p1YhWizIfXzSHHudMZd9ITBgPcAQlRj1k.jpg', 'now_playing', '2026-01-01 11:30:00', '2026-01-01 11:52:44'),
	(8, 'Oppenheimer', 'Reviewers say \'Oppenheimer\' by Christopher Nolan is a complex biopic delving into J. Robert Oppenheimer\'s role in atomic bomb development. Themes of moral dilemmas, scientific responsibility, and nuclear impact are prominent. Cillian Murphy\'s performance, technical aspects, and historical accuracy receive praise. However, some find the pacing slow, narrative disjointed, and runtime excessive. Critics also note a lack of emotional depth and underdeveloped characters. Despite these issues, Nolan\'s direction, visual style, and thought-provoking nature are widely appreciated.', 'Drama, Thriller', 180, 'Christopher Nolan', 'J. Robert Oppenheimer', '2026-01-19', 8.2, '/storage/posters/TAX2Zh2vsLLL1jruYZEjfdwq5Dd9GMgrSGYjUBHg.jpg', 'now_playing', '2026-01-02 16:48:51', '2026-01-02 16:51:15'),
	(9, 'Final Destination: Bloodlines', 'Para pengulas mengatakan \'Final Destination: Bloodlines\' berhasil menghadirkan adegan kematian yang inventif, atmosfer yang menegangkan, dan kepatuhan pada elemen inti waralaba.', 'Horro, Thriller', 110, 'Zach Lipovsky, Adam B. Stein', 'Stefani Reyes', '2026-01-26', 6.7, '/storage/posters/5ZhcZIaO2h2Va9WElACDLveFtRjbgXY9qLo2ThoL.jpg', 'coming_soon', '2026-01-02 16:55:01', '2026-01-02 16:59:21'),
	(10, 'F1: The Movie', 'Para pengulas mengatakan \'F1: The Movie\' menawarkan adegan balapan yang mendebarkan dan sinematografi yang mengesankan, menarik bagi penggemar maupun pendatang baru.', 'Action, Drama, Sport', 155, 'Joseph Kosinski', 'Brad Pitt', '2026-01-25', 7.7, '/storage/posters/pxetYLECRuLhwVJFOq0NamDh2oWPSt471t7CjqNV.jpg', 'now_playing', '2026-01-02 16:59:06', '2026-01-02 17:00:02');

-- Dumping structure for table tiket_bioskop.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tiket_bioskop.sessions: ~1 rows (approximately)
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('chpwRiw0p15St9cZv8Cld0UrtcFTRkpDOnIQFmlD', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiMEpzd0VTQWZPSFNaaGJQeFVEUnZtUVM5dWlrR1dFRGkzVllYOUVLNCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6MTU6ImFkbWluLmRhc2hib2FyZCI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1767514518);

-- Dumping structure for table tiket_bioskop.showtimes
CREATE TABLE IF NOT EXISTS `showtimes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `movie_id` bigint(20) unsigned NOT NULL,
  `date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `studio_id` bigint(20) unsigned NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `available_seats` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `showtimes_movie_id_foreign` (`movie_id`),
  KEY `showtimes_studio_id_foreign` (`studio_id`),
  CONSTRAINT `showtimes_movie_id_foreign` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `showtimes_studio_id_foreign` FOREIGN KEY (`studio_id`) REFERENCES `studios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tiket_bioskop.showtimes: ~2 rows (approximately)
INSERT INTO `showtimes` (`id`, `movie_id`, `date`, `start_time`, `end_time`, `studio_id`, `price`, `available_seats`, `created_at`, `updated_at`) VALUES
	(10, 10, '2026-01-25', '20:15:00', '22:15:00', 4, 50000.00, 90, '2026-01-02 17:00:55', '2026-01-02 17:00:55'),
	(11, 8, '2026-01-18', '18:20:00', '20:20:00', 4, 50000.00, 90, '2026-01-02 17:03:02', '2026-01-02 17:03:02');

-- Dumping structure for table tiket_bioskop.studios
CREATE TABLE IF NOT EXISTS `studios` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `capacity` int(11) NOT NULL,
  `type` varchar(255) NOT NULL,
  `facilities` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `studios_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tiket_bioskop.studios: ~1 rows (approximately)
INSERT INTO `studios` (`id`, `name`, `capacity`, `type`, `facilities`, `created_at`, `updated_at`) VALUES
	(4, 'Studio VIP', 90, '3D', 'exlusive', '2026-01-01 11:24:25', '2026-01-01 11:24:25');

-- Dumping structure for table tiket_bioskop.tickets
CREATE TABLE IF NOT EXISTS `tickets` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `ticket_number` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `showtime_id` bigint(20) unsigned NOT NULL,
  `seat_number` int(11) NOT NULL,
  `total_price` decimal(8,2) NOT NULL,
  `payment_status` enum('pending','paid','cancelled') NOT NULL DEFAULT 'pending',
  `ticket_status` enum('active','used','cancelled') NOT NULL DEFAULT 'active',
  `payment_proof` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tickets_ticket_number_unique` (`ticket_number`),
  KEY `tickets_user_id_foreign` (`user_id`),
  KEY `tickets_showtime_id_foreign` (`showtime_id`),
  CONSTRAINT `tickets_showtime_id_foreign` FOREIGN KEY (`showtime_id`) REFERENCES `showtimes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tickets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=142 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tiket_bioskop.tickets: ~2 rows (approximately)
INSERT INTO `tickets` (`id`, `ticket_number`, `user_id`, `showtime_id`, `seat_number`, `total_price`, `payment_status`, `ticket_status`, `payment_proof`, `created_at`, `updated_at`) VALUES
	(139, 'TKT-69585C58DF00E', 7, 10, 85, 50000.00, 'paid', 'active', 'payment_proofs/zCdPqM8lwuS1zXKBSL6zi75KfWXTOWLdvFvW57bj.png', '2026-01-02 17:01:28', '2026-01-02 17:02:10'),
	(140, 'TKT-69585CDED3846', 7, 11, 86, 50000.00, 'paid', 'active', 'payment_proofs/IrzlnhHFSiuCvyPPUlWlNyjBW52GLpQUbSE65LK0.jpg', '2026-01-02 17:03:42', '2026-01-04 01:05:32');

-- Dumping structure for table tiket_bioskop.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tiket_bioskop.users: ~2 rows (approximately)
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Admin Tiket', 'admin@cinemahub.com', NULL, '$2y$12$394PxyY/biUqoZ0TZ0NQfeqSFZ46237ROpXybOSHtHCl3M7jFnIou', 'admin', NULL, '2026-01-01 11:03:29', '2026-01-01 11:03:29'),
	(6, 'Arief', 'arief@cinemahub.com', NULL, '$2y$12$m7x7tFoe9.xEMhE71goEyuF7fI.0JmoTBsrKVZ/oBcC06f8x6mWP6', 'user', NULL, '2026-01-01 12:38:41', '2026-01-01 12:38:41'),
	(7, 'arief', 'arief@arief', NULL, '$2y$12$OayfDw0AW9lueCe8iIRahOEK1W.bc40fsgJbiafnNGq6lbZf3ahn2', 'user', NULL, '2026-01-01 23:48:08', '2026-01-01 23:48:08');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
