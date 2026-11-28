-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 14 Feb 2026 pada 15.06
-- Versi server: 8.4.3
-- Versi PHP: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `penguatan_olahraga`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `achievement_submissions`
--

CREATE TABLE `achievement_submissions` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` enum('prestasi','proposal') COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_date` date NOT NULL,
  `attachment_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `admin_comment` text COLLATE utf8mb4_unicode_ci,
  `reviewed_by` bigint UNSIGNED DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `achievement_submissions`
--

INSERT INTO `achievement_submissions` (`id`, `user_id`, `title`, `category`, `description`, `event_date`, `attachment_path`, `attachment_name`, `status`, `admin_comment`, `reviewed_by`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(1, 5, 'achivement', 'prestasi', 'lampiran', '2026-02-08', 'achievement-attachments/Nj52KMCjVZb0ZL7umWRZq0nRJTRuYyIBFSbTtkuQ.pdf', 'kartu-A-2026-00008-B.pdf', 'approved', 'ok', 3, '2026-02-06 07:22:15', '2026-02-06 07:20:24', '2026-02-06 07:22:15');

-- --------------------------------------------------------

--
-- Struktur dari tabel `attendance_records`
--

CREATE TABLE `attendance_records` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `fitness_schedule_id` bigint UNSIGNED NOT NULL,
  `status` enum('present','absent','late','excused') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'absent',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `attendance_records`
--

INSERT INTO `attendance_records` (`id`, `user_id`, `fitness_schedule_id`, `status`, `notes`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 5, 1, 'present', 'sparing', '2026-02-05 17:52:22', '2026-02-05 17:52:22', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `badges`
--

CREATE TABLE `badges` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('kehadiran','kebugaran','psikososial','kesiapsiagaan') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'kehadiran',
  `requirement_count` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `badges`
--

INSERT INTO `badges` (`id`, `name`, `description`, `icon`, `type`, `requirement_count`, `created_at`, `updated_at`) VALUES
(1, 'Olahraga Rutin', 'kompetitif dan finance', 'fas fa-medal', 'kebugaran', 1, '2026-02-03 05:34:46', '2026-02-03 05:34:46');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `disaster_materials`
--

CREATE TABLE `disaster_materials` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('teks','video','infografis','pdf') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'teks',
  `content_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content_text` text COLLATE utf8mb4_unicode_ci,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `difficulty_level` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `disaster_materials`
--

INSERT INTO `disaster_materials` (`id`, `title`, `description`, `type`, `content_url`, `content_text`, `category`, `difficulty_level`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'educatiio', 'education', 'video', 'www.ewfw.com', NULL, 'Gempa Bumi', 1, 1, '2026-02-06 19:59:20', '2026-02-06 19:59:20', NULL),
(2, 'pembinaan', 'membina gimana cara mengatasi atau menghilangkan trauma dan memperbaiki mental mereka yg terdampak bencana', 'video', 'www.ewfw.com', 'menyiarkan vidio kepada audiens untuk memberitahu gimna dan apa isi dari edukasi pembinaan tersebut', 'Banjir', 3, 1, '2026-02-10 08:02:06', '2026-02-10 08:02:06', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `disaster_simulations`
--

CREATE TABLE `disaster_simulations` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `simulation_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `disaster_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `max_participants` int DEFAULT NULL,
  `evaluation_notes` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `disaster_simulations`
--

INSERT INTO `disaster_simulations` (`id`, `title`, `description`, `simulation_date`, `start_time`, `end_time`, `location`, `disaster_type`, `max_participants`, `evaluation_notes`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'education', 'education', '2026-02-07', '12:26:00', '14:26:00', 'desa', 'Gempa Bumi', NULL, NULL, 1, '2026-02-06 20:27:04', '2026-02-06 20:27:04', NULL),
(2, 'educations', 'simulasi gimana jika ada banjir susulan apakah yang harus dilakukan', '2026-02-16', '09:00:00', '11:30:00', 'aceh', 'Banjir', NULL, NULL, 1, '2026-02-10 08:05:00', '2026-02-10 08:05:00', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `equipment_loan_requests`
--

CREATE TABLE `equipment_loan_requests` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `sport_id` bigint UNSIGNED NOT NULL,
  `item_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int UNSIGNED NOT NULL DEFAULT '1',
  `needed_date` date NOT NULL,
  `return_date` date DEFAULT NULL,
  `purpose` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `admin_comment` text COLLATE utf8mb4_unicode_ci,
  `reviewed_by` bigint UNSIGNED DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `equipment_loan_requests`
--

INSERT INTO `equipment_loan_requests` (`id`, `user_id`, `sport_id`, `item_name`, `quantity`, `needed_date`, `return_date`, `purpose`, `status`, `admin_comment`, `reviewed_by`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(1, 5, 3, 'bola', 1, '2026-02-06', '2026-02-12', 'tournamen', 'approved', NULL, 3, '2026-02-05 20:24:17', '2026-02-05 20:18:21', '2026-02-05 20:24:17'),
(2, 5, 3, 'gawang', 1, '2026-02-06', '2026-02-21', 'latihan', 'approved', 'boleh', 3, '2026-02-06 07:18:19', '2026-02-06 07:17:53', '2026-02-06 07:18:19'),
(3, 5, 2, 'raket', 1, '2026-02-09', '2026-02-17', 'uuntk latihan', 'rejected', 'sorry', 3, '2026-02-12 20:20:27', '2026-02-08 19:38:28', '2026-02-12 20:20:27');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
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
-- Struktur dari tabel `fitness_progress_notes`
--

CREATE TABLE `fitness_progress_notes` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `sport_id` bigint UNSIGNED NOT NULL,
  `note_date` date NOT NULL,
  `progress_notes` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `performance_level` int NOT NULL,
  `endurance_level` int NOT NULL,
  `strength_level` int NOT NULL,
  `recommendations` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `fitness_schedules`
--

CREATE TABLE `fitness_schedules` (
  `id` bigint UNSIGNED NOT NULL,
  `sport_id` bigint UNSIGNED NOT NULL,
  `schedule_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `max_participants` int DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `fitness_schedules`
--

INSERT INTO `fitness_schedules` (`id`, `sport_id`, `schedule_date`, `start_time`, `end_time`, `location`, `description`, `max_participants`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 3, '2026-02-02', '03:02:00', '04:02:00', 'lapangan', 'sparing', 10, 1, '2026-02-03 07:04:50', '2026-02-03 07:04:50', NULL),
(2, 3, '2026-02-14', '15:00:00', '17:30:00', 'lapangan umum', 'latian rutin', 100, 1, '2026-02-10 07:51:15', '2026-02-10 07:51:15', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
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
-- Struktur dari tabel `job_batches`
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
-- Struktur dari tabel `landing_galleries`
--

CREATE TABLE `landing_galleries` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('photo','video') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'photo',
  `media_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `thumbnail_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `landing_news`
--

CREATE TABLE `landing_news` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `excerpt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` text COLLATE utf8mb4_unicode_ci,
  `published_at` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `landing_schedules`
--

CREATE TABLE `landing_schedules` (
  `id` bigint UNSIGNED NOT NULL,
  `sport_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_home` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_away` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `match_date` datetime NOT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('scheduled','live','finished') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'scheduled',
  `score_home` smallint UNSIGNED DEFAULT NULL,
  `score_away` smallint UNSIGNED DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `landing_schedules`
--

INSERT INTO `landing_schedules` (`id`, `sport_id`, `title`, `team_home`, `team_away`, `match_date`, `location`, `status`, `score_home`, `score_away`, `is_featured`, `created_at`, `updated_at`) VALUES
(1, 2, 'tournamen', 'merah', 'biru', '2026-02-07 21:15:00', 'desa', 'scheduled', NULL, NULL, 1, '2026-02-06 07:16:06', '2026-02-06 07:16:06');

-- --------------------------------------------------------

--
-- Struktur dari tabel `landing_standings`
--

CREATE TABLE `landing_standings` (
  `id` bigint UNSIGNED NOT NULL,
  `sport_id` bigint UNSIGNED NOT NULL,
  `position` int UNSIGNED NOT NULL DEFAULT '1',
  `team_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `played` int UNSIGNED NOT NULL DEFAULT '0',
  `wins` int UNSIGNED NOT NULL DEFAULT '0',
  `draws` int UNSIGNED NOT NULL DEFAULT '0',
  `losses` int UNSIGNED NOT NULL DEFAULT '0',
  `goals_for` int UNSIGNED NOT NULL DEFAULT '0',
  `goals_against` int UNSIGNED NOT NULL DEFAULT '0',
  `points` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `landing_stats`
--

CREATE TABLE `landing_stats` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `log_date` date DEFAULT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `display_order` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `landing_stats`
--

INSERT INTO `landing_stats` (`id`, `title`, `value`, `unit`, `description`, `log_date`, `image_url`, `is_active`, `display_order`, `created_at`, `updated_at`) VALUES
(1, 'proker', '90', '1', 'sebuah proker aktivitas', '2026-02-13', '/storage/landing-stats/7AEbfhX9YzNlCSj9VmT9EfSNtIAsgrh0r2HXEaFx.jpg', 1, 1, '2026-02-14 07:35:38', '2026-02-14 07:52:04');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_02_01_000003_create_sports_table', 2),
(5, '2026_02_01_000004_create_fitness_schedules_table', 3),
(6, '2026_02_01_000005_create_attendance_records_table', 4),
(7, '2026_02_01_000006_create_fitness_progress_notes_table', 5),
(8, '2026_02_01_000007_create_psychosocial_activities_table', 6),
(9, '2026_02_01_000008_create_psychosocial_notes_table', 7),
(10, '2026_02_01_000009_create_disaster_materials_table', 8),
(11, '2026_02_01_000010_create_disaster_simulations_table', 9),
(12, '2026_02_01_000011_create_badges_table', 10),
(13, '2026_02_01_000012_create_user_badges_table', 11),
(14, '2026_02_01_000013_create_notifications_table', 12),
(15, '2026_02_02_000001_update_psychosocial_activities_table', 13),
(16, '2026_02_02_000002_update_psychosocial_notes_table', 14),
(17, '2026_02_03_000001_fix_psychosocial_activities_columns', 14),
(18, '2026_02_03_000002_add_participant_code_to_users_table', 15),
(19, '2026_02_05_000001_add_barcode_status_to_users_table', 16),
(20, '2026_02_06_000001_create_achievement_submissions_table', 17),
(21, '2026_02_06_000002_create_equipment_loan_requests_table', 18),
(22, '2026_02_06_000003_create_landing_schedules_table', 19),
(23, '2026_02_06_000004_create_landing_standings_table', 19),
(24, '2026_02_06_000005_create_landing_news_table', 19),
(25, '2026_02_06_000006_create_landing_galleries_table', 19),
(26, '2026_02_14_000001_create_landing_stats_table', 20),
(27, '2026_02_14_000002_add_image_url_to_landing_stats_table', 21);

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('info','warning','success','error') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'info',
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `related_model` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `related_id` int DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `type`, `category`, `related_model`, `related_id`, `is_read`, `read_at`, `created_at`, `updated_at`) VALUES
(1, 8, 'Kartu Peserta Siap', 'Admin telah menyiapkan kartu peserta Anda. Silakan buka halaman Kartu Peserta untuk mengunduh barcode dan kartu identitas.', 'success', 'kartu', 'App\\Models\\User', 8, 0, NULL, '2026-02-05 08:47:16', '2026-02-05 08:47:16'),
(2, 5, 'Kartu Peserta Siap', 'Admin telah menyiapkan kartu peserta Anda. Silakan buka halaman Kartu Peserta untuk mengunduh barcode dan kartu identitas.', 'success', 'kartu', 'App\\Models\\User', 5, 0, NULL, '2026-02-05 08:47:33', '2026-02-05 08:47:33'),
(3, 4, 'Kartu Peserta Siap', 'Admin telah menyiapkan kartu peserta Anda. Silakan buka halaman Kartu Peserta untuk mengunduh barcode dan kartu identitas.', 'success', 'kartu', 'App\\Models\\User', 4, 0, NULL, '2026-02-05 08:49:00', '2026-02-05 08:49:00'),
(4, 5, 'Peminjaman Alat Disetujui', 'Permintaan peminjaman \"bola\" telah disetujui.', 'success', 'peminjaman-alat', 'App\\Models\\EquipmentLoanRequest', 1, 0, NULL, '2026-02-05 20:24:17', '2026-02-05 20:24:17'),
(5, 5, 'Peminjaman Alat Disetujui', 'Permintaan peminjaman \"gawang\" telah disetujui.', 'success', 'peminjaman-alat', 'App\\Models\\EquipmentLoanRequest', 2, 0, NULL, '2026-02-06 07:18:19', '2026-02-06 07:18:19'),
(6, 5, 'Prestasi/Proposal Disetujui', 'Pengajuan \"achivement\" telah disetujui oleh admin.', 'success', 'prestasi-proposal', 'App\\Models\\AchievementSubmission', 1, 0, NULL, '2026-02-06 07:22:15', '2026-02-06 07:22:15'),
(7, NULL, 'Permintaan Kartu Peserta', 'Peserta rey meminta kartu identitas/barcode.', 'info', 'kartu-request', 'App\\Models\\User', 7, 1, '2026-02-10 06:39:51', '2026-02-09 20:28:37', '2026-02-10 06:39:51'),
(8, NULL, 'Permintaan Kartu Peserta', 'Peserta rey meminta kartu identitas/barcode.', 'info', 'kartu-request', 'App\\Models\\User', 7, 1, '2026-02-10 06:39:51', '2026-02-09 20:29:11', '2026-02-10 06:39:51'),
(9, NULL, 'Permintaan Kartu Peserta', 'Peserta rey meminta kartu identitas/barcode.', 'info', 'kartu-request', 'App\\Models\\User', 7, 1, '2026-02-10 06:39:51', '2026-02-09 20:29:18', '2026-02-10 06:39:51'),
(10, 7, 'Kartu Peserta Siap', 'Admin telah menyiapkan kartu peserta Anda. Silakan buka halaman Kartu Peserta untuk mengunduh barcode dan kartu identitas.', 'success', 'kartu', 'App\\Models\\User', 7, 0, NULL, '2026-02-09 20:30:23', '2026-02-09 20:30:23'),
(11, 5, 'Peminjaman Alat Disetujui', 'Permintaan peminjaman \"raket\" telah disetujui.', 'success', 'peminjaman-alat', 'App\\Models\\EquipmentLoanRequest', 3, 0, NULL, '2026-02-12 20:20:17', '2026-02-12 20:20:17'),
(12, 5, 'Peminjaman Alat Ditolak', 'Permintaan peminjaman \"raket\" ditolak. Catatan: sorry', 'warning', 'peminjaman-alat', 'App\\Models\\EquipmentLoanRequest', 3, 0, NULL, '2026-02-12 20:20:27', '2026-02-12 20:20:27');

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `psychosocial_activities`
--

CREATE TABLE `psychosocial_activities` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `duration_minutes` int DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `psychosocial_activities`
--

INSERT INTO `psychosocial_activities` (`id`, `name`, `description`, `category`, `duration_minutes`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'lari', 'tournamen physics', 'Trauma Healing', 15, 1, '2026-02-02 22:47:16', '2026-02-03 07:05:13', NULL),
(2, 'program pembinaan olahraga', 'kegiatan dilakukan bertujuan memperbaiki mental dengan cara olahraga yang membuat mereka perbaiki mental dan kesehatan dan kebugaraan tubuh', 'Trauma Healing', 15, 1, '2026-02-10 07:54:26', '2026-02-10 07:54:26', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `psychosocial_notes`
--

CREATE TABLE `psychosocial_notes` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `psychosocial_activity_id` bigint UNSIGNED DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `resilience_score` int NOT NULL,
  `mood` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `psychosocial_notes`
--

INSERT INTO `psychosocial_notes` (`id`, `user_id`, `psychosocial_activity_id`, `notes`, `resilience_score`, `mood`, `created_at`, `updated_at`) VALUES
(1, 9, 2, 'membaik karena mereka sedikit melupakan kejadian karena olahraga yg dilakukan', 7, 'Baik', '2026-02-10 07:57:08', '2026-02-10 07:57:08');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('b4Vg1dw0zHNhYtDTvsKj6IwrbVi9fkTE3mMX5wAn', 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoidFF5NjZxNHVJcDEwbGE2cXZTYWdRWVdTNDYxZElLRW82a0ltclhRdyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZXNlcnRhL2FjaGlldmVtZW50cyI7czo1OiJyb3V0ZSI7czoyNjoicGVzZXJ0YS5hY2hpZXZlbWVudHMuaW5kZXgiO31zOjU0OiJsb2dpbl9wZXNlcnRhXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NTt9', 1771080882),
('MqIfagnrTlqpk0S8HuPXoVaxUEm5tE5xns6va5x6', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGt0eGxacHFETER1RGZlR3MwMW9zQzNVNnpqeUJuMlNDeHd5eGNUQSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo3OiJsYW5kaW5nIjt9fQ==', 1771081337);

-- --------------------------------------------------------

--
-- Struktur dari tabel `sports`
--

CREATE TABLE `sports` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `difficulty_level` int NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sports`
--

INSERT INTO `sports` (`id`, `name`, `description`, `category`, `difficulty_level`, `icon`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'lari', 'tour', 'individu', 3, 'sports-icons/Dtc5CTRj3idbsC9yKEBdR8GA2By2RnnXl7pzujQc.webp', '2026-02-02 09:16:12', '2026-02-06 20:25:20', NULL),
(2, 'Badminton', 'tournamen', 'kekuatan', 3, 'https://fontawesome.com/icons/packs/chisel', '2026-02-02 22:38:15', '2026-02-02 22:38:15', NULL),
(3, 'basket', 'basketball spar', 'kekuatan', 3, 'https://fontawesome.com/icons/packs/chisel', '2026-02-03 07:02:15', '2026-02-03 07:02:15', NULL),
(4, 'basket', NULL, 'tim', 2, NULL, '2026-02-10 07:43:54', '2026-02-10 07:43:54', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'peserta',
  `age` int DEFAULT NULL,
  `gender` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `school` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `guardian_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `guardian_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bio` text COLLATE utf8mb4_unicode_ci,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `sport_interest_id` bigint UNSIGNED DEFAULT NULL,
  `participant_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `barcode_svg` longtext COLLATE utf8mb4_unicode_ci,
  `barcode_status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'belum_ada_barcode',
  `barcode_sent_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `role`, `age`, `gender`, `school`, `phone`, `guardian_name`, `guardian_phone`, `bio`, `email_verified_at`, `password`, `is_active`, `remember_token`, `created_at`, `updated_at`, `sport_interest_id`, `participant_code`, `barcode_svg`, `barcode_status`, `barcode_sent_at`) VALUES
(1, 'Administrator', 'admin@example.com', 'admin', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-02-01 04:47:35', '12345678', 1, 'ML7ruNmYzS', '2026-02-01 04:47:35', '2026-02-01 04:47:35', NULL, NULL, NULL, 'belum_ada_barcode', NULL),
(2, 'Peserta Contoh', 'peserta@example.com', 'peserta', 15, NULL, 'SMP Contoh', NULL, NULL, NULL, NULL, '2026-02-01 04:47:35', '$2y$12$UiFO/XT1zlkMV2Nvl9140uJnhfnkVD214fYp7P6ONs8onwZAsLoGK', 1, 'zU2v7jYd7X', '2026-02-01 04:47:36', '2026-02-01 04:47:36', NULL, NULL, NULL, 'belum_ada_barcode', NULL),
(3, 'M. RIYADHI RIFQI', 'm@gmail.com', 'admin', 20, 'laki-laki', 'universitas', '083876743950', 'rfq', NULL, NULL, NULL, '$2y$12$IxFkL2w7LasndzwpCGRfpu7FLWmBKZRIW5A0tDx9yUxVPuC.GQhbS', 1, '3AVb89CukGE6IKZY1lqVtTo9W7thOdQIqgdB7X49KN2RCzrXo0Nmsspwk8Qj', '2026-02-01 05:20:07', '2026-02-01 05:20:07', NULL, NULL, NULL, 'belum_ada_barcode', NULL),
(4, 'saa', 's@gmail.com', 'peserta', 21, NULL, 'universitas', '081375011367', 'sh', NULL, NULL, NULL, '$2y$12$48beI7Ds.PUClDLzoT357uP0NCeJWChZOjeifGAX9JyQMgI2dsFw2', 1, NULL, '2026-02-01 05:21:55', '2026-02-03 07:00:40', 2, 'S-2026-00004-B', '<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<svg xmlns=\"http://www.w3.org/2000/svg\" version=\"1.1\" width=\"300\" height=\"300\" viewBox=\"0 0 300 300\"><rect x=\"0\" y=\"0\" width=\"300\" height=\"300\" fill=\"#ffffff\"/><g transform=\"scale(6.667)\"><g transform=\"translate(2,2)\"><path fill-rule=\"evenodd\" d=\"M12 0L12 4L11 4L11 1L10 1L10 2L9 2L9 1L8 1L8 3L10 3L10 4L8 4L8 8L6 8L6 9L8 9L8 10L9 10L9 9L10 9L10 10L11 10L11 9L10 9L10 8L9 8L9 5L10 5L10 4L11 4L11 6L10 6L10 7L11 7L11 6L12 6L12 9L13 9L13 12L11 12L11 11L10 11L10 12L6 12L6 11L7 11L7 10L6 10L6 11L4 11L4 10L3 10L3 9L4 9L4 8L3 8L3 9L2 9L2 8L0 8L0 11L1 11L1 12L2 12L2 13L4 13L4 14L3 14L3 15L5 15L5 13L4 13L4 12L6 12L6 13L7 13L7 14L6 14L6 15L7 15L7 14L8 14L8 13L10 13L10 14L9 14L9 15L8 15L8 17L7 17L7 16L6 16L6 17L7 17L7 18L6 18L6 19L7 19L7 20L6 20L6 21L7 21L7 22L6 22L6 23L5 23L5 24L3 24L3 21L4 21L4 22L5 22L5 19L4 19L4 20L1 20L1 19L3 19L3 17L2 17L2 18L1 18L1 19L0 19L0 20L1 20L1 21L0 21L0 22L1 22L1 23L0 23L0 27L2 27L2 26L5 26L5 24L6 24L6 25L7 25L7 24L6 24L6 23L8 23L8 24L10 24L10 25L11 25L11 24L10 24L10 23L9 23L9 21L10 21L10 22L12 22L12 21L11 21L11 20L13 20L13 21L15 21L15 19L14 19L14 18L13 18L13 16L15 16L15 17L16 17L16 18L17 18L17 17L18 17L18 16L19 16L19 14L18 14L18 13L19 13L19 12L20 12L20 17L21 17L21 18L22 18L22 17L23 17L23 18L24 18L24 20L25 20L25 21L23 21L23 19L21 19L21 21L19 21L19 20L20 20L20 19L17 19L17 20L16 20L16 22L18 22L18 24L17 24L17 23L15 23L15 22L13 22L13 26L11 26L11 27L10 27L10 26L9 26L9 25L8 25L8 26L6 26L6 27L8 27L8 28L10 28L10 29L8 29L8 30L6 30L6 29L7 29L7 28L6 28L6 29L5 29L5 27L4 27L4 29L5 29L5 31L4 31L4 32L2 32L2 33L4 33L4 32L5 32L5 33L7 33L7 32L8 32L8 35L9 35L9 33L10 33L10 35L11 35L11 33L10 33L10 31L9 31L9 30L11 30L11 31L12 31L12 34L13 34L13 33L15 33L15 32L16 32L16 34L18 34L18 33L19 33L19 32L20 32L20 31L19 31L19 32L18 32L18 29L16 29L16 30L17 30L17 31L15 31L15 32L13 32L13 29L14 29L14 30L15 30L15 28L16 28L16 27L15 27L15 26L14 26L14 23L15 23L15 24L16 24L16 25L17 25L17 26L18 26L18 27L17 27L17 28L19 28L19 26L21 26L21 27L20 27L20 29L19 29L19 30L20 30L20 29L22 29L22 30L21 30L21 33L20 33L20 34L19 34L19 36L21 36L21 38L20 38L20 37L19 37L19 38L20 38L20 39L18 39L18 38L16 38L16 39L17 39L17 40L16 40L16 41L18 41L18 40L19 40L19 41L23 41L23 40L22 40L22 39L21 39L21 38L23 38L23 39L25 39L25 40L24 40L24 41L25 41L25 40L26 40L26 39L27 39L27 41L28 41L28 40L29 40L29 41L30 41L30 40L31 40L31 41L33 41L33 40L34 40L34 38L35 38L35 37L36 37L36 40L35 40L35 41L36 41L36 40L38 40L38 39L39 39L39 41L40 41L40 39L39 39L39 38L41 38L41 37L39 37L39 38L38 38L38 39L37 39L37 36L39 36L39 35L40 35L40 33L41 33L41 29L40 29L40 27L41 27L41 26L40 26L40 25L38 25L38 27L37 27L37 26L34 26L34 25L35 25L35 24L32 24L32 23L34 23L34 22L36 22L36 21L35 21L35 19L37 19L37 18L38 18L38 19L39 19L39 17L40 17L40 20L37 20L37 22L38 22L38 21L40 21L40 22L39 22L39 23L37 23L37 24L40 24L40 22L41 22L41 17L40 17L40 15L41 15L41 14L39 14L39 16L38 16L38 17L37 17L37 18L36 18L36 17L34 17L34 16L35 16L35 15L36 15L36 13L35 13L35 12L37 12L37 14L38 14L38 12L39 12L39 11L40 11L40 13L41 13L41 11L40 11L40 8L38 8L38 9L39 9L39 10L37 10L37 11L35 11L35 9L37 9L37 8L34 8L34 9L32 9L32 10L30 10L30 9L29 9L29 8L30 8L30 7L31 7L31 8L32 8L32 7L33 7L33 4L32 4L32 5L30 5L30 4L29 4L29 3L30 3L30 2L31 2L31 3L33 3L33 1L32 1L32 0L30 0L30 1L29 1L29 3L27 3L27 2L28 2L28 0L27 0L27 2L26 2L26 1L24 1L24 0L23 0L23 4L22 4L22 5L20 5L20 4L19 4L19 3L21 3L21 2L22 2L22 1L20 1L20 0L19 0L19 1L20 1L20 2L19 2L19 3L18 3L18 1L17 1L17 4L15 4L15 3L16 3L16 0L15 0L15 1L14 1L14 0ZM31 1L31 2L32 2L32 1ZM13 2L13 4L12 4L12 5L13 5L13 4L14 4L14 5L15 5L15 4L14 4L14 3L15 3L15 2ZM25 2L25 3L24 3L24 4L26 4L26 2ZM17 4L17 5L18 5L18 6L17 6L17 7L18 7L18 6L19 6L19 8L16 8L16 9L14 9L14 11L16 11L16 10L17 10L17 12L19 12L19 11L18 11L18 10L20 10L20 12L21 12L21 13L23 13L23 12L21 12L21 8L20 8L20 6L19 6L19 5L18 5L18 4ZM23 5L23 8L22 8L22 9L23 9L23 10L22 10L22 11L25 11L25 10L24 10L24 9L23 9L23 8L26 8L26 5ZM28 5L28 6L27 6L27 7L28 7L28 8L27 8L27 11L26 11L26 13L25 13L25 12L24 12L24 13L25 13L25 14L24 14L24 15L26 15L26 16L25 16L25 17L24 17L24 16L23 16L23 14L21 14L21 15L22 15L22 16L23 16L23 17L24 17L24 18L25 18L25 20L26 20L26 21L25 21L25 22L23 22L23 24L22 24L22 25L23 25L23 26L24 26L24 28L25 28L25 29L26 29L26 30L24 30L24 29L23 29L23 27L22 27L22 29L23 29L23 30L22 30L22 31L25 31L25 32L26 32L26 30L27 30L27 31L29 31L29 30L31 30L31 31L30 31L30 32L29 32L29 33L30 33L30 34L29 34L29 37L28 37L28 32L27 32L27 33L26 33L26 34L24 34L24 33L23 33L23 32L22 32L22 34L20 34L20 35L23 35L23 36L24 36L24 37L25 37L25 39L26 39L26 38L27 38L27 39L29 39L29 37L30 37L30 38L32 38L32 39L31 39L31 40L32 40L32 39L33 39L33 38L34 38L34 37L32 37L32 34L31 34L31 33L32 33L32 32L34 32L34 29L35 29L35 31L36 31L36 32L39 32L39 33L40 33L40 31L36 31L36 30L39 30L39 27L40 27L40 26L39 26L39 27L38 27L38 29L37 29L37 27L36 27L36 29L35 29L35 27L34 27L34 26L33 26L33 27L32 27L32 26L30 26L30 25L32 25L32 24L31 24L31 23L30 23L30 22L34 22L34 20L32 20L32 21L31 21L31 19L32 19L32 16L30 16L30 17L29 17L29 18L31 18L31 19L30 19L30 21L29 21L29 19L28 19L28 16L29 16L29 13L30 13L30 14L31 14L31 15L32 15L32 13L31 13L31 12L30 12L30 11L29 11L29 10L28 10L28 8L29 8L29 7L30 7L30 5ZM13 6L13 8L15 8L15 7L16 7L16 6L15 6L15 7L14 7L14 6ZM21 6L21 7L22 7L22 6ZM24 6L24 7L25 7L25 6ZM28 6L28 7L29 7L29 6ZM31 6L31 7L32 7L32 6ZM8 8L8 9L9 9L9 8ZM19 8L19 9L20 9L20 8ZM1 9L1 10L2 10L2 11L3 11L3 12L4 12L4 11L3 11L3 10L2 10L2 9ZM32 10L32 12L33 12L33 14L35 14L35 13L34 13L34 12L35 12L35 11L33 11L33 10ZM27 11L27 12L28 12L28 13L27 13L27 14L26 14L26 15L27 15L27 14L28 14L28 13L29 13L29 11ZM37 11L37 12L38 12L38 11ZM14 12L14 13L13 13L13 15L18 15L18 14L17 14L17 13L16 13L16 12ZM0 13L0 14L1 14L1 13ZM11 14L11 15L9 15L9 16L12 16L12 14ZM0 15L0 16L2 16L2 15ZM33 15L33 16L34 16L34 15ZM4 16L4 17L5 17L5 16ZM16 16L16 17L17 17L17 16ZM26 16L26 17L25 17L25 18L26 18L26 20L27 20L27 21L28 21L28 20L27 20L27 16ZM8 17L8 18L7 18L7 19L8 19L8 21L9 21L9 20L11 20L11 19L13 19L13 20L14 20L14 19L13 19L13 18L12 18L12 17L11 17L11 19L10 19L10 18L9 18L9 17ZM33 17L33 19L34 19L34 17ZM17 20L17 21L18 21L18 20ZM1 21L1 22L2 22L2 21ZM21 22L21 23L22 23L22 22ZM28 22L28 23L27 23L27 24L28 24L28 26L29 26L29 25L30 25L30 24L29 24L29 22ZM1 23L1 26L2 26L2 25L3 25L3 24L2 24L2 23ZM19 23L19 24L18 24L18 26L19 26L19 25L20 25L20 23ZM24 23L24 24L23 24L23 25L24 25L24 26L25 26L25 25L26 25L26 23ZM8 26L8 27L9 27L9 26ZM26 26L26 27L25 27L25 28L26 28L26 29L27 29L27 28L28 28L28 27L27 27L27 26ZM14 27L14 28L15 28L15 27ZM29 27L29 28L30 28L30 27ZM31 27L31 29L32 29L32 31L33 31L33 29L32 29L32 27ZM33 27L33 28L34 28L34 27ZM1 28L1 29L2 29L2 31L3 31L3 28ZM11 28L11 30L12 30L12 28ZM0 30L0 31L1 31L1 30ZM5 31L5 32L7 32L7 31ZM0 32L0 33L1 33L1 32ZM17 32L17 33L18 33L18 32ZM33 33L33 36L36 36L36 33ZM37 33L37 35L39 35L39 34L38 34L38 33ZM26 34L26 35L24 35L24 36L26 36L26 35L27 35L27 34ZM30 34L30 36L31 36L31 34ZM34 34L34 35L35 35L35 34ZM14 35L14 36L16 36L16 37L17 37L17 36L16 36L16 35ZM9 36L9 37L8 37L8 38L9 38L9 39L8 39L8 41L9 41L9 39L10 39L10 41L11 41L11 40L12 40L12 41L13 41L13 40L15 40L15 38L14 38L14 37L13 37L13 40L12 40L12 37L11 37L11 36ZM10 37L10 39L11 39L11 37ZM27 37L27 38L28 38L28 37ZM0 0L0 7L7 7L7 0ZM1 1L1 6L6 6L6 1ZM2 2L2 5L5 5L5 2ZM34 0L34 7L41 7L41 0ZM35 1L35 6L40 6L40 1ZM36 2L36 5L39 5L39 2ZM0 34L0 41L7 41L7 34ZM1 35L1 40L6 40L6 35ZM2 36L2 39L5 39L5 36Z\" fill=\"#000000\"/></g></g></svg>\n', 'belum_ada_barcode', NULL),
(5, 'rey', 'rey@gmail.com', 'peserta', 19, 'Laki-laki', 'kei', '081375015673', 'rfq', '8453565677', 'achive', NULL, '$2y$12$vHxLN38R0qodqB8DWa0vu.7NvMe7SEy/TRqZox7J8bT63SF6a7GsO', 1, 'QWMRHv63cIO0JqJ5w540jahuYDpPyKEKL3OlhytkkvMkYnKo2tSaNy6mWski', '2026-02-01 06:31:06', '2026-02-05 17:28:26', 2, 'R-2026-00005-B', '<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<svg xmlns=\"http://www.w3.org/2000/svg\" version=\"1.1\" width=\"300\" height=\"300\" viewBox=\"0 0 300 300\"><rect x=\"0\" y=\"0\" width=\"300\" height=\"300\" fill=\"#ffffff\"/><g transform=\"scale(6.667)\"><g transform=\"translate(2,2)\"><path fill-rule=\"evenodd\" d=\"M8 0L8 4L9 4L9 5L8 5L8 7L9 7L9 6L10 6L10 7L11 7L11 8L12 8L12 11L11 11L11 9L10 9L10 8L9 8L9 9L8 9L8 11L7 11L7 10L6 10L6 9L7 9L7 8L4 8L4 9L2 9L2 8L0 8L0 9L2 9L2 11L1 11L1 13L0 13L0 14L1 14L1 15L2 15L2 16L0 16L0 17L2 17L2 16L3 16L3 18L4 18L4 16L6 16L6 17L5 17L5 18L6 18L6 19L7 19L7 18L8 18L8 20L10 20L10 19L11 19L11 20L12 20L12 21L13 21L13 23L12 23L12 24L11 24L11 23L10 23L10 26L11 26L11 27L10 27L10 28L11 28L11 27L12 27L12 26L13 26L13 29L12 29L12 30L11 30L11 29L8 29L8 30L6 30L6 29L7 29L7 28L8 28L8 27L9 27L9 25L7 25L7 24L9 24L9 22L8 22L8 21L7 21L7 20L0 20L0 28L1 28L1 29L0 29L0 30L1 30L1 29L2 29L2 30L3 30L3 31L2 31L2 32L0 32L0 33L3 33L3 32L4 32L4 31L7 31L7 32L5 32L5 33L8 33L8 34L9 34L9 35L8 35L8 37L9 37L9 38L10 38L10 37L9 37L9 36L11 36L11 37L13 37L13 39L12 39L12 40L11 40L11 39L8 39L8 41L13 41L13 39L14 39L14 37L16 37L16 39L17 39L17 41L18 41L18 39L19 39L19 38L20 38L20 37L21 37L21 38L22 38L22 37L23 37L23 39L20 39L20 40L19 40L19 41L22 41L22 40L23 40L23 41L25 41L25 40L24 40L24 39L28 39L28 40L29 40L29 41L30 41L30 40L31 40L31 39L30 39L30 38L29 38L29 37L31 37L31 38L33 38L33 37L35 37L35 39L33 39L33 40L32 40L32 41L34 41L34 40L35 40L35 41L36 41L36 40L37 40L37 41L38 41L38 40L37 40L37 39L38 39L38 38L40 38L40 39L39 39L39 41L40 41L40 40L41 40L41 37L38 37L38 36L37 36L37 35L39 35L39 36L40 36L40 35L41 35L41 29L40 29L40 27L41 27L41 17L40 17L40 16L41 16L41 13L36 13L36 12L35 12L35 13L36 13L36 14L40 14L40 15L39 15L39 17L36 17L36 16L35 16L35 17L32 17L32 16L34 16L34 15L33 15L33 13L34 13L34 12L33 12L33 13L32 13L32 16L30 16L30 14L31 14L31 13L30 13L30 11L29 11L29 10L28 10L28 9L27 9L27 10L26 10L26 9L25 9L25 6L26 6L26 8L28 8L28 7L29 7L29 9L32 9L32 10L33 10L33 11L35 11L35 9L36 9L36 11L37 11L37 12L38 12L38 11L37 11L37 9L38 9L38 10L39 10L39 12L41 12L41 8L37 8L37 9L36 9L36 8L35 8L35 9L34 9L34 10L33 10L33 9L32 9L32 7L33 7L33 6L32 6L32 3L30 3L30 2L29 2L29 0L23 0L23 1L22 1L22 0L20 0L20 1L18 1L18 0L16 0L16 2L15 2L15 0L11 0L11 5L10 5L10 2L9 2L9 1L10 1L10 0ZM32 0L32 1L31 1L31 2L33 2L33 0ZM12 1L12 3L13 3L13 4L12 4L12 6L11 6L11 7L12 7L12 6L13 6L13 10L14 10L14 8L16 8L16 9L15 9L15 10L16 10L16 12L17 12L17 11L18 11L18 13L15 13L15 11L14 11L14 13L15 13L15 14L16 14L16 15L17 15L17 14L18 14L18 17L16 17L16 16L15 16L15 17L14 17L14 14L13 14L13 15L12 15L12 16L11 16L11 17L10 17L10 18L11 18L11 17L14 17L14 18L12 18L12 20L14 20L14 19L15 19L15 17L16 17L16 18L18 18L18 17L19 17L19 19L18 19L18 21L17 21L17 19L16 19L16 20L15 20L15 21L14 21L14 23L13 23L13 24L12 24L12 25L13 25L13 26L14 26L14 25L15 25L15 24L16 24L16 25L17 25L17 23L16 23L16 21L17 21L17 22L18 22L18 23L19 23L19 24L18 24L18 26L16 26L16 27L18 27L18 26L19 26L19 28L18 28L18 29L19 29L19 30L18 30L18 31L20 31L20 33L19 33L19 32L18 32L18 33L19 33L19 35L18 35L18 34L16 34L16 35L15 35L15 33L17 33L17 32L15 32L15 31L14 31L14 30L13 30L13 31L12 31L12 32L11 32L11 33L13 33L13 32L14 32L14 34L13 34L13 36L14 36L14 35L15 35L15 36L16 36L16 37L18 37L18 36L19 36L19 37L20 37L20 34L21 34L21 35L22 35L22 36L21 36L21 37L22 37L22 36L23 36L23 37L24 37L24 36L23 36L23 35L22 35L22 34L23 34L23 33L24 33L24 35L25 35L25 38L28 38L28 39L29 39L29 38L28 38L28 37L29 37L29 35L28 35L28 36L27 36L27 37L26 37L26 35L27 35L27 34L25 34L25 33L29 33L29 34L30 34L30 33L32 33L32 30L33 30L33 31L34 31L34 32L36 32L36 31L37 31L37 34L39 34L39 33L40 33L40 32L39 32L39 31L40 31L40 29L39 29L39 27L38 27L38 26L40 26L40 24L39 24L39 23L40 23L40 22L37 22L37 23L36 23L36 25L35 25L35 24L33 24L33 23L32 23L32 21L31 21L31 20L33 20L33 19L32 19L32 17L29 17L29 14L30 14L30 13L29 13L29 14L28 14L28 13L26 13L26 10L25 10L25 9L24 9L24 10L25 10L25 11L22 11L22 12L21 12L21 13L19 13L19 11L20 11L20 10L22 10L22 9L20 9L20 6L21 6L21 7L22 7L22 8L24 8L24 6L25 6L25 3L26 3L26 4L27 4L27 7L28 7L28 4L29 4L29 7L30 7L30 8L31 8L31 7L32 7L32 6L31 6L31 7L30 7L30 5L31 5L31 4L30 4L30 3L29 3L29 2L28 2L28 1L27 1L27 2L26 2L26 1L23 1L23 2L25 2L25 3L24 3L24 4L23 4L23 3L22 3L22 5L23 5L23 7L22 7L22 6L21 6L21 3L20 3L20 2L22 2L22 1L20 1L20 2L19 2L19 5L18 5L18 6L17 6L17 5L16 5L16 3L14 3L14 2L13 2L13 1ZM17 1L17 2L18 2L18 1ZM17 3L17 4L18 4L18 3ZM13 4L13 6L14 6L14 7L15 7L15 6L16 6L16 7L17 7L17 9L16 9L16 10L18 10L18 11L19 11L19 10L18 10L18 8L19 8L19 6L20 6L20 5L19 5L19 6L18 6L18 7L17 7L17 6L16 6L16 5L15 5L15 6L14 6L14 4ZM4 9L4 10L3 10L3 11L2 11L2 12L3 12L3 13L5 13L5 14L8 14L8 15L9 15L9 14L10 14L10 13L11 13L11 14L12 14L12 13L13 13L13 12L11 12L11 11L10 11L10 10L9 10L9 11L8 11L8 12L7 12L7 11L6 11L6 12L5 12L5 11L4 11L4 10L5 10L5 9ZM3 11L3 12L4 12L4 11ZM9 11L9 13L8 13L8 14L9 14L9 13L10 13L10 11ZM27 11L27 12L29 12L29 11ZM31 11L31 12L32 12L32 11ZM6 12L6 13L7 13L7 12ZM22 12L22 13L23 13L23 12ZM24 12L24 13L25 13L25 14L26 14L26 15L27 15L27 19L26 19L26 17L25 17L25 16L24 16L24 17L23 17L23 16L22 16L22 15L24 15L24 14L22 14L22 15L20 15L20 16L19 16L19 17L21 17L21 18L20 18L20 19L21 19L21 20L19 20L19 21L18 21L18 22L19 22L19 21L22 21L22 20L23 20L23 21L25 21L25 22L22 22L22 23L21 23L21 22L20 22L20 23L21 23L21 24L19 24L19 25L23 25L23 28L24 28L24 27L25 27L25 26L26 26L26 27L27 27L27 28L26 28L26 29L22 29L22 26L21 26L21 28L19 28L19 29L22 29L22 30L21 30L21 33L23 33L23 32L24 32L24 33L25 33L25 30L26 30L26 32L27 32L27 31L28 31L28 32L29 32L29 33L30 33L30 32L31 32L31 30L32 30L32 29L34 29L34 27L30 27L30 26L31 26L31 25L32 25L32 26L33 26L33 25L32 25L32 24L30 24L30 22L29 22L29 21L30 21L30 20L31 20L31 18L29 18L29 17L28 17L28 14L26 14L26 13L25 13L25 12ZM3 14L3 16L4 16L4 14ZM6 15L6 16L7 16L7 17L6 17L6 18L7 18L7 17L9 17L9 16L7 16L7 15ZM22 17L22 18L23 18L23 17ZM24 17L24 19L23 19L23 20L24 20L24 19L25 19L25 20L26 20L26 21L27 21L27 22L28 22L28 24L27 24L27 23L26 23L26 22L25 22L25 23L22 23L22 24L23 24L23 25L24 25L24 26L25 26L25 25L29 25L29 22L28 22L28 21L29 21L29 20L28 20L28 21L27 21L27 20L26 20L26 19L25 19L25 17ZM35 17L35 18L36 18L36 17ZM0 18L0 19L2 19L2 18ZM28 18L28 19L29 19L29 18ZM37 18L37 19L36 19L36 20L35 20L35 19L34 19L34 21L33 21L33 22L36 22L36 21L39 21L39 20L40 20L40 19L39 19L39 18ZM1 21L1 22L2 22L2 23L1 23L1 26L2 26L2 27L1 27L1 28L2 28L2 29L3 29L3 28L4 28L4 27L3 27L3 25L4 25L4 26L7 26L7 27L5 27L5 29L6 29L6 28L7 28L7 27L8 27L8 26L7 26L7 25L6 25L6 24L7 24L7 23L6 23L6 22L7 22L7 21L6 21L6 22L5 22L5 21ZM10 21L10 22L11 22L11 21ZM3 22L3 23L2 23L2 24L4 24L4 25L5 25L5 24L6 24L6 23L4 23L4 22ZM14 23L14 24L13 24L13 25L14 25L14 24L15 24L15 23ZM24 24L24 25L25 25L25 24ZM34 25L34 26L35 26L35 25ZM36 25L36 26L38 26L38 25ZM28 26L28 28L29 28L29 26ZM14 27L14 29L15 29L15 30L16 30L16 31L17 31L17 29L16 29L16 28L15 28L15 27ZM35 27L35 28L36 28L36 29L35 29L35 30L39 30L39 29L38 29L38 28L36 28L36 27ZM31 28L31 29L32 29L32 28ZM26 29L26 30L28 30L28 29ZM10 30L10 31L8 31L8 32L9 32L9 33L10 33L10 31L11 31L11 30ZM29 30L29 31L30 31L30 30ZM22 31L22 32L23 32L23 31ZM33 33L33 36L36 36L36 33ZM34 34L34 35L35 35L35 34ZM17 35L17 36L18 36L18 35ZM31 35L31 36L32 36L32 35ZM36 37L36 39L35 39L35 40L36 40L36 39L37 39L37 38L38 38L38 37ZM14 40L14 41L16 41L16 40ZM0 0L0 7L7 7L7 0ZM1 1L1 6L6 6L6 1ZM2 2L2 5L5 5L5 2ZM34 0L34 7L41 7L41 0ZM35 1L35 6L40 6L40 1ZM36 2L36 5L39 5L39 2ZM0 34L0 41L7 41L7 34ZM1 35L1 40L6 40L6 35ZM2 36L2 39L5 39L5 36Z\" fill=\"#000000\"/></g></g></svg>\n', 'belum_ada_barcode', NULL),
(6, 'rehan', 'rehan@gmail.com', 'peserta', 20, 'Laki-laki', 'universitas', '0813750156735', 'rfq', '0235836', 'kembangkan bakat', NULL, '$2y$12$9v4BI6rvo44OIvxqCjuHSO2EoPPdweeT8XKlFo3wj9XuVmScmwxea', 1, NULL, '2026-02-03 06:08:39', '2026-02-03 06:54:11', 2, 'R-2026-00006-B', '<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<svg xmlns=\"http://www.w3.org/2000/svg\" version=\"1.1\" width=\"300\" height=\"300\" viewBox=\"0 0 300 300\"><rect x=\"0\" y=\"0\" width=\"300\" height=\"300\" fill=\"#ffffff\"/><g transform=\"scale(6.667)\"><g transform=\"translate(2,2)\"><path fill-rule=\"evenodd\" d=\"M8 0L8 4L9 4L9 5L8 5L8 7L9 7L9 8L10 8L10 9L7 9L7 8L4 8L4 9L3 9L3 10L6 10L6 11L5 11L5 12L4 12L4 18L3 18L3 17L2 17L2 15L3 15L3 14L1 14L1 13L3 13L3 11L2 11L2 10L1 10L1 11L2 11L2 12L0 12L0 14L1 14L1 15L0 15L0 16L1 16L1 19L0 19L0 20L2 20L2 18L3 18L3 19L5 19L5 20L4 20L4 21L0 21L0 23L1 23L1 26L2 26L2 27L1 27L1 28L2 28L2 30L6 30L6 31L5 31L5 33L7 33L7 32L8 32L8 34L9 34L9 35L8 35L8 37L9 37L9 38L10 38L10 39L12 39L12 40L11 40L11 41L13 41L13 39L14 39L14 40L15 40L15 39L16 39L16 41L18 41L18 40L19 40L19 41L23 41L23 40L24 40L24 41L25 41L25 38L26 38L26 39L27 39L27 41L28 41L28 38L29 38L29 41L30 41L30 40L31 40L31 41L33 41L33 40L35 40L35 41L36 41L36 40L37 40L37 39L36 39L36 40L35 40L35 39L32 39L32 38L34 38L34 37L35 37L35 38L36 38L36 37L37 37L37 38L38 38L38 39L39 39L39 41L40 41L40 40L41 40L41 39L40 39L40 38L39 38L39 37L38 37L38 36L37 36L37 35L39 35L39 34L37 34L37 32L36 32L36 30L37 30L37 31L38 31L38 30L37 30L37 29L38 29L38 28L37 28L37 29L36 29L36 26L38 26L38 27L39 27L39 29L40 29L40 31L41 31L41 29L40 29L40 28L41 28L41 21L40 21L40 20L41 20L41 17L40 17L40 16L41 16L41 13L38 13L38 14L40 14L40 15L39 15L39 16L38 16L38 15L37 15L37 13L36 13L36 14L35 14L35 13L33 13L33 10L32 10L32 13L30 13L30 14L29 14L29 13L28 13L28 14L27 14L27 13L25 13L25 10L26 10L26 12L28 12L28 11L29 11L29 12L31 12L31 11L29 11L29 9L30 9L30 10L31 10L31 9L33 9L33 8L32 8L32 7L33 7L33 4L32 4L32 3L33 3L33 2L32 2L32 1L31 1L31 0L30 0L30 1L31 1L31 2L29 2L29 0L27 0L27 1L26 1L26 0L25 0L25 1L26 1L26 2L27 2L27 3L24 3L24 2L23 2L23 1L24 1L24 0L22 0L22 2L20 2L20 1L19 1L19 2L18 2L18 0L15 0L15 1L16 1L16 2L17 2L17 3L16 3L16 4L15 4L15 2L14 2L14 1L13 1L13 2L12 2L12 3L13 3L13 6L12 6L12 7L11 7L11 6L10 6L10 7L9 7L9 5L10 5L10 1L9 1L9 0ZM11 0L11 1L12 1L12 0ZM27 1L27 2L28 2L28 4L30 4L30 5L27 5L27 7L28 7L28 8L26 8L26 5L25 5L25 4L23 4L23 2L22 2L22 4L21 4L21 3L20 3L20 5L21 5L21 7L20 7L20 6L19 6L19 7L20 7L20 8L21 8L21 7L22 7L22 4L23 4L23 7L24 7L24 6L25 6L25 9L24 9L24 10L25 10L25 9L26 9L26 10L27 10L27 9L29 9L29 7L30 7L30 9L31 9L31 7L32 7L32 6L31 6L31 5L32 5L32 4L31 4L31 3L29 3L29 2L28 2L28 1ZM13 2L13 3L14 3L14 2ZM11 4L11 5L12 5L12 4ZM17 4L17 5L15 5L15 7L14 7L14 6L13 6L13 7L12 7L12 8L11 8L11 9L10 9L10 10L8 10L8 12L7 12L7 11L6 11L6 12L5 12L5 15L6 15L6 16L7 16L7 17L5 17L5 18L7 18L7 19L6 19L6 20L5 20L5 21L4 21L4 22L5 22L5 23L4 23L4 24L3 24L3 22L1 22L1 23L2 23L2 24L3 24L3 25L2 25L2 26L3 26L3 25L5 25L5 23L6 23L6 24L7 24L7 23L6 23L6 22L8 22L8 21L6 21L6 20L7 20L7 19L8 19L8 20L9 20L9 22L10 22L10 25L9 25L9 26L8 26L8 25L6 25L6 26L7 26L7 27L2 27L2 28L3 28L3 29L4 29L4 28L7 28L7 29L6 29L6 30L7 30L7 29L8 29L8 30L9 30L9 27L11 27L11 25L17 25L17 24L16 24L16 23L15 23L15 21L17 21L17 22L18 22L18 23L19 23L19 24L18 24L18 25L19 25L19 26L18 26L18 28L19 28L19 31L18 31L18 30L17 30L17 31L16 31L16 32L15 32L15 31L14 31L14 29L15 29L15 30L16 30L16 29L17 29L17 28L15 28L15 27L14 27L14 26L12 26L12 27L13 27L13 29L12 29L12 28L10 28L10 29L11 29L11 30L10 30L10 31L9 31L9 34L11 34L11 33L10 33L10 31L11 31L11 32L12 32L12 31L13 31L13 33L12 33L12 34L14 34L14 33L17 33L17 34L18 34L18 33L17 33L17 31L18 31L18 32L21 32L21 31L23 31L23 33L19 33L19 36L20 36L20 37L18 37L18 38L19 38L19 39L20 39L20 40L21 40L21 38L22 38L22 39L23 39L23 38L22 38L22 37L23 37L23 36L22 36L22 37L21 37L21 35L20 35L20 34L22 34L22 35L23 35L23 33L24 33L24 34L26 34L26 33L29 33L29 34L28 34L28 35L25 35L25 36L24 36L24 37L26 37L26 36L27 36L27 38L28 38L28 37L29 37L29 38L30 38L30 39L31 39L31 38L30 38L30 37L31 37L31 36L29 36L29 34L30 34L30 35L31 35L31 34L30 34L30 33L31 33L31 32L34 32L34 31L33 31L33 30L32 30L32 29L35 29L35 30L36 30L36 29L35 29L35 28L33 28L33 27L32 27L32 26L34 26L34 25L37 25L37 24L38 24L38 26L40 26L40 24L39 24L39 23L40 23L40 22L39 22L39 23L38 23L38 22L37 22L37 23L36 23L36 24L34 24L34 22L32 22L32 20L31 20L31 19L33 19L33 18L32 18L32 14L33 14L33 16L34 16L34 17L38 17L38 16L37 16L37 15L34 15L34 14L33 14L33 13L32 13L32 14L30 14L30 15L31 15L31 16L30 16L30 17L29 17L29 19L27 19L27 18L26 18L26 16L27 16L27 17L28 17L28 15L29 15L29 14L28 14L28 15L26 15L26 14L25 14L25 13L23 13L23 12L24 12L24 11L23 11L23 12L22 12L22 13L20 13L20 14L18 14L18 13L19 13L19 12L20 12L20 9L19 9L19 8L18 8L18 9L19 9L19 11L18 11L18 12L17 12L17 9L16 9L16 8L17 8L17 7L18 7L18 6L17 6L17 5L18 5L18 4ZM16 6L16 7L15 7L15 8L16 8L16 7L17 7L17 6ZM28 6L28 7L29 7L29 6ZM30 6L30 7L31 7L31 6ZM0 8L0 9L2 9L2 8ZM12 8L12 10L11 10L11 13L13 13L13 14L15 14L15 15L14 15L14 16L17 16L17 17L15 17L15 18L11 18L11 17L13 17L13 15L12 15L12 16L11 16L11 14L10 14L10 15L9 15L9 13L8 13L8 15L7 15L7 14L6 14L6 15L7 15L7 16L11 16L11 17L8 17L8 18L10 18L10 19L11 19L11 21L10 21L10 22L11 22L11 24L12 24L12 23L13 23L13 21L12 21L12 20L13 20L13 19L16 19L16 18L17 18L17 20L19 20L19 21L18 21L18 22L19 22L19 21L20 21L20 24L19 24L19 25L23 25L23 26L22 26L22 27L19 27L19 28L20 28L20 30L22 30L22 29L25 29L25 30L23 30L23 31L25 31L25 30L27 30L27 31L26 31L26 32L29 32L29 33L30 33L30 31L28 31L28 29L25 29L25 28L24 28L24 27L25 27L25 26L27 26L27 27L26 27L26 28L30 28L30 27L31 27L31 26L30 26L30 22L31 22L31 21L29 21L29 20L30 20L30 19L29 19L29 20L27 20L27 21L26 21L26 22L25 22L25 23L26 23L26 24L28 24L28 21L29 21L29 26L30 26L30 27L28 27L28 25L25 25L25 24L24 24L24 25L23 25L23 24L22 24L22 22L23 22L23 23L24 23L24 22L23 22L23 21L24 21L24 20L25 20L25 19L24 19L24 18L25 18L25 14L23 14L23 15L22 15L22 14L20 14L20 15L16 15L16 14L17 14L17 13L13 13L13 11L12 11L12 10L13 10L13 8ZM35 8L35 9L34 9L34 10L35 10L35 11L34 11L34 12L35 12L35 11L36 11L36 12L38 12L38 11L37 11L37 9L38 9L38 10L39 10L39 9L41 9L41 8L37 8L37 9L36 9L36 8ZM6 9L6 10L7 10L7 9ZM14 9L14 10L15 10L15 11L14 11L14 12L16 12L16 9ZM21 9L21 11L22 11L22 9ZM40 10L40 11L41 11L41 10ZM9 11L9 12L10 12L10 11ZM6 12L6 13L7 13L7 12ZM20 15L20 16L21 16L21 15ZM18 16L18 17L17 17L17 18L18 18L18 19L20 19L20 21L21 21L21 22L22 22L22 21L23 21L23 20L24 20L24 19L23 19L23 17L24 17L24 16L23 16L23 17L19 17L19 16ZM18 17L18 18L19 18L19 17ZM30 17L30 18L31 18L31 17ZM20 18L20 19L21 19L21 21L22 21L22 18ZM35 18L35 20L33 20L33 21L35 21L35 22L36 22L36 21L39 21L39 20L40 20L40 19L39 19L39 18ZM35 20L35 21L36 21L36 20ZM11 21L11 22L12 22L12 21ZM8 23L8 24L9 24L9 23ZM14 23L14 24L15 24L15 23ZM31 23L31 25L34 25L34 24L33 24L33 23ZM24 25L24 26L25 26L25 25ZM16 26L16 27L17 27L17 26ZM7 27L7 28L8 28L8 27ZM22 27L22 28L21 28L21 29L22 29L22 28L23 28L23 27ZM31 28L31 29L30 29L30 30L31 30L31 29L32 29L32 28ZM0 29L0 30L1 30L1 29ZM3 31L3 32L0 32L0 33L3 33L3 32L4 32L4 31ZM6 31L6 32L7 32L7 31ZM24 32L24 33L25 33L25 32ZM33 33L33 36L36 36L36 33ZM34 34L34 35L35 35L35 34ZM40 34L40 37L41 37L41 34ZM10 35L10 38L12 38L12 39L13 39L13 38L14 38L14 37L15 37L15 38L16 38L16 39L17 39L17 38L16 38L16 37L17 37L17 36L14 36L14 35L12 35L12 36L11 36L11 35ZM12 36L12 38L13 38L13 36ZM20 37L20 38L21 38L21 37ZM8 39L8 41L10 41L10 40L9 40L9 39ZM0 0L0 7L7 7L7 0ZM1 1L1 6L6 6L6 1ZM2 2L2 5L5 5L5 2ZM34 0L34 7L41 7L41 0ZM35 1L35 6L40 6L40 1ZM36 2L36 5L39 5L39 2ZM0 34L0 41L7 41L7 34ZM1 35L1 40L6 40L6 35ZM2 36L2 39L5 39L5 36Z\" fill=\"#000000\"/></g></g></svg>\n', 'belum_ada_barcode', NULL),
(7, 'rey', 'emraw@gmail.com', 'peserta', 17, 'Laki-laki', 'univ', '083876743913747', 'sheee', '33137488134', 'terbaik', NULL, '$2y$12$O5GR9ie08QDTdtgc0jFKceVvql0xKWZzk/ga.V/6luUlVe93VBOIi', 1, NULL, '2026-02-05 06:48:54', '2026-02-09 20:30:14', 2, 'R-2026-00007-B', '<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<svg xmlns=\"http://www.w3.org/2000/svg\" version=\"1.1\" width=\"300\" height=\"300\" viewBox=\"0 0 300 300\"><rect x=\"0\" y=\"0\" width=\"300\" height=\"300\" fill=\"#ffffff\"/><g transform=\"scale(6.667)\"><g transform=\"translate(2,2)\"><path fill-rule=\"evenodd\" d=\"M8 0L8 1L9 1L9 0ZM10 0L10 2L9 2L9 4L10 4L10 5L9 5L9 6L8 6L8 8L10 8L10 9L12 9L12 10L13 10L13 13L12 13L12 11L11 11L11 10L9 10L9 9L7 9L7 8L6 8L6 9L5 9L5 8L3 8L3 9L2 9L2 8L0 8L0 9L1 9L1 10L0 10L0 11L2 11L2 10L4 10L4 12L5 12L5 13L3 13L3 12L2 12L2 13L3 13L3 14L2 14L2 15L4 15L4 16L5 16L5 17L8 17L8 15L10 15L10 17L9 17L9 18L11 18L11 19L12 19L12 21L14 21L14 19L16 19L16 20L15 20L15 21L18 21L18 22L17 22L17 24L16 24L16 23L15 23L15 22L12 22L12 23L14 23L14 24L13 24L13 25L10 25L10 24L11 24L11 22L10 22L10 23L9 23L9 21L11 21L11 20L8 20L8 18L6 18L6 19L3 19L3 18L4 18L4 17L1 17L1 13L0 13L0 17L1 17L1 18L2 18L2 20L1 20L1 19L0 19L0 20L1 20L1 21L0 21L0 22L1 22L1 23L2 23L2 24L3 24L3 27L2 27L2 26L1 26L1 27L0 27L0 33L8 33L8 34L9 34L9 35L10 35L10 37L9 37L9 36L8 36L8 38L10 38L10 37L11 37L11 36L12 36L12 37L13 37L13 38L11 38L11 39L10 39L10 41L11 41L11 40L12 40L12 41L15 41L15 40L16 40L16 39L17 39L17 38L19 38L19 39L18 39L18 40L19 40L19 39L20 39L20 37L21 37L21 38L22 38L22 36L21 36L21 35L20 35L20 37L19 37L19 35L17 35L17 34L20 34L20 33L21 33L21 31L22 31L22 32L23 32L23 31L24 31L24 30L25 30L25 32L24 32L24 33L22 33L22 34L23 34L23 38L25 38L25 36L24 36L24 35L25 35L25 34L24 34L24 33L25 33L25 32L26 32L26 37L28 37L28 38L26 38L26 40L24 40L24 39L22 39L22 40L23 40L23 41L26 41L26 40L27 40L27 41L28 41L28 40L29 40L29 39L28 39L28 38L29 38L29 36L30 36L30 37L31 37L31 38L30 38L30 39L32 39L32 40L31 40L31 41L33 41L33 39L32 39L32 38L33 38L33 37L35 37L35 38L36 38L36 39L34 39L34 40L36 40L36 39L37 39L37 38L36 38L36 37L38 37L38 40L39 40L39 38L40 38L40 40L41 40L41 36L39 36L39 37L38 37L38 36L37 36L37 35L38 35L38 33L39 33L39 35L40 35L40 32L39 32L39 30L37 30L37 27L38 27L38 28L39 28L39 27L41 27L41 25L40 25L40 24L41 24L41 23L40 23L40 24L39 24L39 25L40 25L40 26L38 26L38 25L36 25L36 26L35 26L35 24L37 24L37 23L36 23L36 22L37 22L37 21L36 21L36 22L35 22L35 19L36 19L36 20L38 20L38 23L39 23L39 22L40 22L40 21L39 21L39 20L40 20L40 19L41 19L41 18L40 18L40 17L39 17L39 18L37 18L37 17L38 17L38 16L39 16L39 15L38 15L38 14L40 14L40 16L41 16L41 11L40 11L40 9L41 9L41 8L40 8L40 9L36 9L36 10L38 10L38 11L36 11L36 12L38 12L38 11L40 11L40 12L39 12L39 13L36 13L36 14L35 14L35 16L37 16L37 17L35 17L35 18L34 18L34 16L33 16L33 19L32 19L32 17L31 17L31 15L33 15L33 13L32 13L32 14L31 14L31 13L30 13L30 17L29 17L29 19L30 19L30 17L31 17L31 22L27 22L27 20L26 20L26 19L28 19L28 17L26 17L26 16L27 16L27 15L28 15L28 14L29 14L29 13L28 13L28 14L26 14L26 13L27 13L27 12L28 12L28 10L29 10L29 9L31 9L31 10L30 10L30 11L29 11L29 12L32 12L32 11L33 11L33 12L34 12L34 13L35 13L35 12L34 12L34 10L33 10L33 5L32 5L32 8L31 8L31 5L30 5L30 3L31 3L31 4L33 4L33 3L32 3L32 2L33 2L33 0L32 0L32 1L31 1L31 2L30 2L30 3L29 3L29 4L28 4L28 3L26 3L26 2L27 2L27 0L24 0L24 1L26 1L26 2L25 2L25 3L24 3L24 4L23 4L23 6L22 6L22 5L20 5L20 4L21 4L21 3L23 3L23 0L22 0L22 2L20 2L20 1L21 1L21 0L20 0L20 1L18 1L18 2L19 2L19 3L20 3L20 4L18 4L18 3L17 3L17 1L16 1L16 0L12 0L12 1L11 1L11 0ZM29 0L29 1L28 1L28 2L29 2L29 1L30 1L30 0ZM12 1L12 2L10 2L10 4L12 4L12 5L10 5L10 6L9 6L9 7L10 7L10 6L11 6L11 7L12 7L12 8L13 8L13 9L15 9L15 10L14 10L14 13L15 13L15 14L16 14L16 15L13 15L13 14L12 14L12 13L11 13L11 12L10 12L10 13L9 13L9 10L7 10L7 9L6 9L6 10L7 10L7 11L5 11L5 12L7 12L7 13L6 13L6 14L5 14L5 16L7 16L7 15L8 15L8 13L9 13L9 14L11 14L11 16L12 16L12 17L11 17L11 18L12 18L12 17L13 17L13 18L14 18L14 17L13 17L13 16L16 16L16 15L17 15L17 17L20 17L20 16L21 16L21 17L22 17L22 16L23 16L23 15L24 15L24 14L25 14L25 13L26 13L26 11L27 11L27 9L26 9L26 8L28 8L28 6L29 6L29 8L30 8L30 6L29 6L29 5L26 5L26 4L24 4L24 6L23 6L23 7L24 7L24 8L25 8L25 9L24 9L24 11L23 11L23 8L22 8L22 6L21 6L21 7L20 7L20 5L18 5L18 4L17 4L17 8L18 8L18 10L17 10L17 9L16 9L16 8L13 8L13 7L14 7L14 5L15 5L15 4L14 4L14 3L12 3L12 2L13 2L13 1ZM15 1L15 2L16 2L16 1ZM12 6L12 7L13 7L13 6ZM15 6L15 7L16 7L16 6ZM18 6L18 7L19 7L19 8L20 8L20 7L19 7L19 6ZM24 6L24 7L25 7L25 8L26 8L26 7L27 7L27 6L26 6L26 7L25 7L25 6ZM34 8L34 9L35 9L35 8ZM4 9L4 10L5 10L5 9ZM19 9L19 10L20 10L20 9ZM15 10L15 11L17 11L17 12L19 12L19 13L22 13L22 12L21 12L21 11L22 11L22 10L21 10L21 11L17 11L17 10ZM31 10L31 11L32 11L32 10ZM7 11L7 12L8 12L8 11ZM24 11L24 12L23 12L23 13L25 13L25 11ZM6 14L6 15L7 15L7 14ZM18 14L18 16L19 16L19 15L20 15L20 14ZM22 14L22 15L23 15L23 14ZM12 15L12 16L13 16L13 15ZM25 15L25 16L26 16L26 15ZM37 15L37 16L38 16L38 15ZM23 17L23 18L25 18L25 19L24 19L24 20L25 20L25 19L26 19L26 17ZM18 18L18 19L17 19L17 20L18 20L18 21L19 21L19 20L18 20L18 19L19 19L19 18ZM20 18L20 19L21 19L21 20L20 20L20 22L19 22L19 23L18 23L18 24L17 24L17 25L18 25L18 27L17 27L17 26L16 26L16 27L15 27L15 28L12 28L12 29L13 29L13 30L12 30L12 31L11 31L11 28L8 28L8 30L7 30L7 29L6 29L6 28L7 28L7 27L5 27L5 26L7 26L7 25L5 25L5 24L4 24L4 21L3 21L3 20L2 20L2 23L3 23L3 24L4 24L4 27L5 27L5 29L3 29L3 28L2 28L2 27L1 27L1 29L3 29L3 30L7 30L7 31L6 31L6 32L7 32L7 31L8 31L8 33L9 33L9 29L10 29L10 35L11 35L11 33L13 33L13 34L12 34L12 36L14 36L14 34L15 34L15 33L13 33L13 32L12 32L12 31L13 31L13 30L14 30L14 31L15 31L15 32L18 32L18 33L19 33L19 32L20 32L20 31L17 31L17 30L18 30L18 29L20 29L20 27L21 27L21 30L24 30L24 29L25 29L25 30L26 30L26 32L27 32L27 30L29 30L29 31L28 31L28 32L30 32L30 33L28 33L28 35L27 35L27 36L29 36L29 34L30 34L30 36L32 36L32 35L31 35L31 34L32 34L32 32L34 32L34 31L36 31L36 32L37 32L37 33L38 33L38 32L37 32L37 31L36 31L36 29L35 29L35 28L36 28L36 27L35 27L35 26L34 26L34 25L33 25L33 24L34 24L34 23L35 23L35 22L34 22L34 19L33 19L33 20L32 20L32 21L33 21L33 22L31 22L31 24L32 24L32 25L31 25L31 26L32 26L32 28L33 28L33 30L32 30L32 29L31 29L31 30L30 30L30 28L31 28L31 27L30 27L30 26L28 26L28 27L27 27L27 30L26 30L26 29L25 29L25 28L26 28L26 27L25 27L25 25L27 25L27 24L29 24L29 25L30 25L30 24L29 24L29 23L27 23L27 22L26 22L26 21L23 21L23 22L22 22L22 20L23 20L23 19L21 19L21 18ZM36 18L36 19L37 19L37 18ZM6 19L6 20L5 20L5 23L6 23L6 24L8 24L8 25L9 25L9 27L12 27L12 26L10 26L10 25L9 25L9 23L8 23L8 22L7 22L7 21L8 21L8 20L7 20L7 19ZM6 20L6 21L7 21L7 20ZM28 20L28 21L30 21L30 20ZM6 22L6 23L7 23L7 22ZM23 22L23 23L24 23L24 24L23 24L23 26L24 26L24 25L25 25L25 23L24 23L24 22ZM33 22L33 23L34 23L34 22ZM0 24L0 25L1 25L1 24ZM14 24L14 25L13 25L13 27L14 27L14 25L16 25L16 24ZM19 24L19 25L21 25L21 24ZM32 25L32 26L33 26L33 25ZM19 26L19 27L20 27L20 26ZM21 26L21 27L22 27L22 26ZM16 27L16 28L15 28L15 29L16 29L16 30L15 30L15 31L16 31L16 30L17 30L17 27ZM24 27L24 28L23 28L23 29L24 29L24 28L25 28L25 27ZM28 28L28 29L29 29L29 28ZM34 29L34 30L35 30L35 29ZM31 30L31 32L32 32L32 30ZM40 30L40 31L41 31L41 30ZM3 31L3 32L4 32L4 31ZM16 33L16 34L17 34L17 33ZM30 33L30 34L31 34L31 33ZM33 33L33 36L36 36L36 33ZM34 34L34 35L35 35L35 34ZM16 35L16 36L15 36L15 37L14 37L14 38L13 38L13 39L12 39L12 40L14 40L14 39L16 39L16 36L17 36L17 35ZM8 39L8 41L9 41L9 39ZM20 40L20 41L21 41L21 40ZM0 0L0 7L7 7L7 0ZM1 1L1 6L6 6L6 1ZM2 2L2 5L5 5L5 2ZM34 0L34 7L41 7L41 0ZM35 1L35 6L40 6L40 1ZM36 2L36 5L39 5L39 2ZM0 34L0 41L7 41L7 34ZM1 35L1 40L6 40L6 35ZM2 36L2 39L5 39L5 36Z\" fill=\"#000000\"/></g></g></svg>\n', 'belum_ada_barcode', NULL),
(8, 'aril', 'aril@gmail.com', 'peserta', 20, 'Laki-laki', 'sekolahg', '081375011367', 'sh', '26361', 'qgfwfw', NULL, '$2y$12$/cxfwlWIdmOVKYMIHOyui.2tIdUiezZhFlop9IzEv2bRQ/SCMavkC', 1, NULL, '2026-02-05 06:51:02', '2026-02-05 06:53:03', 2, 'A-2026-00008-B', '<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<svg xmlns=\"http://www.w3.org/2000/svg\" version=\"1.1\" width=\"300\" height=\"300\" viewBox=\"0 0 300 300\"><rect x=\"0\" y=\"0\" width=\"300\" height=\"300\" fill=\"#ffffff\"/><g transform=\"scale(6.667)\"><g transform=\"translate(2,2)\"><path fill-rule=\"evenodd\" d=\"M8 0L8 1L9 1L9 0ZM10 0L10 2L8 2L8 5L9 5L9 3L10 3L10 4L11 4L11 5L10 5L10 8L8 8L8 9L7 9L7 8L6 8L6 9L7 9L7 10L4 10L4 8L0 8L0 9L1 9L1 10L0 10L0 11L1 11L1 12L4 12L4 11L7 11L7 12L5 12L5 13L4 13L4 14L1 14L1 13L0 13L0 15L2 15L2 16L0 16L0 18L1 18L1 20L0 20L0 23L3 23L3 24L1 24L1 26L0 26L0 27L2 27L2 25L3 25L3 26L4 26L4 27L7 27L7 26L10 26L10 27L11 27L11 25L12 25L12 24L13 24L13 26L14 26L14 28L9 28L9 29L14 29L14 28L16 28L16 27L15 27L15 26L18 26L18 27L19 27L19 29L17 29L17 32L16 32L16 29L15 29L15 30L14 30L14 33L13 33L13 34L12 34L12 33L10 33L10 30L9 30L9 32L8 32L8 30L6 30L6 29L7 29L7 28L4 28L4 30L2 30L2 29L1 29L1 28L0 28L0 29L1 29L1 30L0 30L0 31L1 31L1 30L2 30L2 31L3 31L3 33L7 33L7 32L8 32L8 34L11 34L11 35L9 35L9 37L8 37L8 41L11 41L11 40L12 40L12 38L14 38L14 40L13 40L13 41L14 41L14 40L16 40L16 41L17 41L17 37L16 37L16 36L17 36L17 35L16 35L16 36L15 36L15 37L13 37L13 36L14 36L14 33L15 33L15 32L16 32L16 34L17 34L17 33L18 33L18 34L21 34L21 35L22 35L22 36L23 36L23 37L22 37L22 38L24 38L24 39L23 39L23 40L22 40L22 39L21 39L21 40L20 40L20 41L24 41L24 40L25 40L25 41L26 41L26 40L25 40L25 39L27 39L27 41L28 41L28 40L29 40L29 39L27 39L27 38L25 38L25 37L26 37L26 36L27 36L27 37L28 37L28 38L30 38L30 37L28 37L28 35L30 35L30 36L31 36L31 35L32 35L32 38L33 38L33 39L31 39L31 40L30 40L30 41L31 41L31 40L32 40L32 41L33 41L33 40L34 40L34 37L36 37L36 38L35 38L35 40L36 40L36 41L38 41L38 40L36 40L36 38L37 38L37 39L39 39L39 41L40 41L40 39L39 39L39 37L41 37L41 35L40 35L40 33L41 33L41 31L40 31L40 33L39 33L39 31L38 31L38 30L39 30L39 29L40 29L40 27L41 27L41 23L40 23L40 22L41 22L41 20L40 20L40 15L41 15L41 13L40 13L40 9L41 9L41 8L40 8L40 9L39 9L39 8L36 8L36 9L34 9L34 8L33 8L33 6L32 6L32 5L33 5L33 4L32 4L32 3L33 3L33 2L32 2L32 3L31 3L31 1L33 1L33 0L30 0L30 1L29 1L29 0L28 0L28 2L30 2L30 3L29 3L29 4L28 4L28 3L27 3L27 0L26 0L26 2L25 2L25 1L24 1L24 0L19 0L19 1L18 1L18 0L16 0L16 2L15 2L15 0L13 0L13 1L12 1L12 0ZM11 1L11 2L10 2L10 3L11 3L11 4L12 4L12 1ZM13 1L13 2L14 2L14 1ZM19 1L19 2L16 2L16 3L15 3L15 4L18 4L18 6L17 6L17 5L14 5L14 4L13 4L13 5L11 5L11 8L10 8L10 9L11 9L11 11L8 11L8 10L9 10L9 9L8 9L8 10L7 10L7 11L8 11L8 13L5 13L5 16L4 16L4 15L3 15L3 16L2 16L2 17L3 17L3 18L2 18L2 19L3 19L3 18L7 18L7 19L6 19L6 20L3 20L3 21L1 21L1 22L7 22L7 21L9 21L9 22L10 22L10 23L9 23L9 24L11 24L11 23L14 23L14 22L15 22L15 24L16 24L16 25L17 25L17 24L18 24L18 26L19 26L19 25L20 25L20 27L22 27L22 30L21 30L21 28L20 28L20 29L19 29L19 30L18 30L18 33L19 33L19 32L20 32L20 33L21 33L21 32L22 32L22 35L23 35L23 36L24 36L24 35L23 35L23 33L24 33L24 34L25 34L25 35L28 35L28 32L29 32L29 31L27 31L27 29L29 29L29 30L31 30L31 31L30 31L30 32L32 32L32 31L33 31L33 29L34 29L34 32L35 32L35 31L36 31L36 32L37 32L37 33L38 33L38 31L36 31L36 30L38 30L38 29L39 29L39 27L40 27L40 25L38 25L38 24L40 24L40 23L38 23L38 24L37 24L37 23L35 23L35 22L36 22L36 21L35 21L35 22L34 22L34 20L37 20L37 22L40 22L40 21L38 21L38 19L39 19L39 17L38 17L38 16L39 16L39 14L38 14L38 16L37 16L37 17L36 17L36 18L37 18L37 19L35 19L35 16L34 16L34 15L33 15L33 16L34 16L34 19L33 19L33 17L30 17L30 16L32 16L32 15L31 15L31 14L33 14L33 12L32 12L32 13L31 13L31 12L30 12L30 11L33 11L33 10L30 10L30 9L29 9L29 10L28 10L28 5L27 5L27 4L25 4L25 2L23 2L23 1L22 1L22 2L21 2L21 1ZM20 2L20 3L19 3L19 4L20 4L20 3L21 3L21 2ZM22 2L22 3L23 3L23 2ZM23 4L23 5L24 5L24 7L23 7L23 6L22 6L22 7L23 7L23 8L25 8L25 4ZM29 4L29 7L30 7L30 8L31 8L31 7L32 7L32 6L31 6L31 7L30 7L30 4ZM13 5L13 6L12 6L12 7L13 7L13 6L14 6L14 9L13 9L13 8L12 8L12 10L13 10L13 11L11 11L11 12L10 12L10 13L11 13L11 14L12 14L12 16L10 16L10 14L9 14L9 13L8 13L8 14L6 14L6 15L8 15L8 16L6 16L6 17L8 17L8 18L9 18L9 19L10 19L10 20L9 20L9 21L10 21L10 22L11 22L11 21L12 21L12 20L13 20L13 19L10 19L10 18L11 18L11 17L12 17L12 18L14 18L14 21L13 21L13 22L14 22L14 21L15 21L15 20L16 20L16 24L17 24L17 23L18 23L18 24L19 24L19 23L18 23L18 22L19 22L19 21L20 21L20 22L22 22L22 23L24 23L24 31L25 31L25 30L26 30L26 29L27 29L27 28L28 28L28 27L27 27L27 26L28 26L28 24L27 24L27 23L26 23L26 21L28 21L28 20L30 20L30 21L29 21L29 22L28 22L28 23L30 23L30 22L32 22L32 23L31 23L31 25L30 25L30 24L29 24L29 25L30 25L30 26L29 26L29 27L30 27L30 28L29 28L29 29L31 29L31 27L33 27L33 28L34 28L34 27L35 27L35 25L34 25L34 27L33 27L33 26L32 26L32 23L33 23L33 24L35 24L35 23L34 23L34 22L32 22L32 21L31 21L31 20L32 20L32 19L31 19L31 18L29 18L29 19L28 19L28 17L29 17L29 16L28 16L28 17L27 17L27 16L25 16L25 17L27 17L27 20L26 20L26 21L25 21L25 22L22 22L22 21L20 21L20 20L21 20L21 17L22 17L22 18L24 18L24 20L23 20L23 19L22 19L22 20L23 20L23 21L24 21L24 20L25 20L25 18L24 18L24 17L23 17L23 16L22 16L22 15L21 15L21 16L20 16L20 14L19 14L19 16L18 16L18 17L17 17L17 18L16 18L16 17L14 17L14 16L17 16L17 15L18 15L18 13L16 13L16 12L14 12L14 9L16 9L16 8L17 8L17 9L18 9L18 10L16 10L16 11L18 11L18 12L21 12L21 11L18 11L18 10L20 10L20 9L19 9L19 8L20 8L20 7L21 7L21 5L19 5L19 6L18 6L18 7L17 7L17 6L16 6L16 8L15 8L15 6L14 6L14 5ZM8 6L8 7L9 7L9 6ZM19 6L19 7L20 7L20 6ZM26 6L26 7L27 7L27 6ZM21 8L21 10L22 10L22 11L23 11L23 13L22 13L22 14L24 14L24 15L27 15L27 13L28 13L28 14L30 14L30 13L28 13L28 12L26 12L26 11L27 11L27 8L26 8L26 10L24 10L24 9L22 9L22 8ZM32 8L32 9L33 9L33 8ZM38 9L38 10L37 10L37 12L34 12L34 13L36 13L36 14L35 14L35 15L36 15L36 14L37 14L37 12L39 12L39 11L38 11L38 10L39 10L39 9ZM3 10L3 11L4 11L4 10ZM12 12L12 14L14 14L14 15L13 15L13 16L12 16L12 17L13 17L13 16L14 16L14 15L16 15L16 14L15 14L15 13L13 13L13 12ZM24 12L24 13L25 13L25 14L26 14L26 13L25 13L25 12ZM19 16L19 17L18 17L18 18L17 18L17 19L18 19L18 21L17 21L17 22L18 22L18 21L19 21L19 19L20 19L20 16ZM9 17L9 18L10 18L10 17ZM37 17L37 18L38 18L38 17ZM18 18L18 19L19 19L19 18ZM7 19L7 20L6 20L6 21L7 21L7 20L8 20L8 19ZM30 19L30 20L31 20L31 19ZM10 20L10 21L11 21L11 20ZM5 23L5 26L7 26L7 25L8 25L8 23ZM6 24L6 25L7 25L7 24ZM22 24L22 25L23 25L23 24ZM37 26L37 27L36 27L36 29L37 29L37 27L39 27L39 26ZM25 27L25 28L27 28L27 27ZM5 30L5 31L6 31L6 32L7 32L7 31L6 31L6 30ZM20 30L20 31L21 31L21 30ZM22 30L22 31L23 31L23 30ZM11 31L11 32L12 32L12 31ZM1 32L1 33L2 33L2 32ZM26 32L26 33L27 33L27 32ZM29 33L29 34L30 34L30 35L31 35L31 34L32 34L32 33L31 33L31 34L30 34L30 33ZM33 33L33 36L36 36L36 33ZM34 34L34 35L35 35L35 34ZM38 34L38 36L37 36L37 38L38 38L38 36L39 36L39 34ZM11 35L11 37L12 37L12 36L13 36L13 35ZM18 35L18 36L20 36L20 35ZM9 37L9 39L11 39L11 38L10 38L10 37ZM15 37L15 39L16 39L16 37ZM19 37L19 38L18 38L18 39L20 39L20 38L21 38L21 37ZM18 40L18 41L19 41L19 40ZM0 0L0 7L7 7L7 0ZM1 1L1 6L6 6L6 1ZM2 2L2 5L5 5L5 2ZM34 0L34 7L41 7L41 0ZM35 1L35 6L40 6L40 1ZM36 2L36 5L39 5L39 2ZM0 34L0 41L7 41L7 34ZM1 35L1 40L6 40L6 35ZM2 36L2 39L5 39L5 36Z\" fill=\"#000000\"/></g></g></svg>\n', 'belum_ada_barcode', NULL),
(9, 'diva', 'dhivafarahdilla@gmail.com', 'peserta', 20, 'Perempuan', 'universitas', '081356696893', 'nurul', '081356696893', 'asal bumi', NULL, '$2y$12$lf3axhnFCrNFfLoujbdlquP/tutASQLiI8OsB/Cs3MhyDjG51JLNi', 1, NULL, '2026-02-10 07:46:26', '2026-02-10 07:46:29', 4, 'D-2026-00009-B', '<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<svg xmlns=\"http://www.w3.org/2000/svg\" version=\"1.1\" width=\"300\" height=\"300\" viewBox=\"0 0 300 300\"><rect x=\"0\" y=\"0\" width=\"300\" height=\"300\" fill=\"#ffffff\"/><g transform=\"scale(6.667)\"><g transform=\"translate(2,2)\"><path fill-rule=\"evenodd\" d=\"M9 0L9 1L8 1L8 2L10 2L10 0ZM11 0L11 3L8 3L8 4L9 4L9 5L8 5L8 7L9 7L9 8L6 8L6 9L5 9L5 8L0 8L0 9L1 9L1 10L3 10L3 9L5 9L5 10L4 10L4 11L5 11L5 12L6 12L6 13L4 13L4 14L3 14L3 13L2 13L2 12L3 12L3 11L2 11L2 12L1 12L1 13L2 13L2 14L0 14L0 16L1 16L1 17L0 17L0 19L1 19L1 20L0 20L0 21L1 21L1 22L0 22L0 33L1 33L1 30L2 30L2 31L3 31L3 32L4 32L4 33L8 33L8 35L9 35L9 36L8 36L8 41L9 41L9 40L10 40L10 41L11 41L11 40L10 40L10 39L9 39L9 37L10 37L10 38L11 38L11 35L10 35L10 34L12 34L12 33L13 33L13 35L12 35L12 36L14 36L14 37L12 37L12 38L13 38L13 39L12 39L12 41L18 41L18 40L17 40L17 39L16 39L16 38L20 38L20 37L16 37L16 34L17 34L17 35L19 35L19 34L20 34L20 35L21 35L21 36L22 36L22 35L21 35L21 34L22 34L22 33L23 33L23 34L24 34L24 33L28 33L28 34L26 34L26 36L23 36L23 37L21 37L21 40L22 40L22 41L23 41L23 40L24 40L24 41L27 41L27 40L29 40L29 41L30 41L30 40L29 40L29 37L28 37L28 36L29 36L29 33L30 33L30 35L31 35L31 36L32 36L32 37L35 37L35 38L34 38L34 39L32 39L32 38L31 38L31 37L30 37L30 39L31 39L31 40L33 40L33 41L34 41L34 39L35 39L35 41L36 41L36 39L37 39L37 38L36 38L36 37L37 37L37 35L39 35L39 34L40 34L40 33L41 33L41 31L40 31L40 33L39 33L39 32L37 32L37 31L38 31L38 30L41 30L41 29L39 29L39 28L40 28L40 26L41 26L41 24L40 24L40 23L39 23L39 24L38 24L38 27L39 27L39 28L38 28L38 29L36 29L36 28L37 28L37 25L32 25L32 24L31 24L31 22L32 22L32 23L33 23L33 22L32 22L32 20L33 20L33 21L34 21L34 22L35 22L35 21L36 21L36 22L38 22L38 21L39 21L39 20L37 20L37 17L34 17L34 18L33 18L33 19L31 19L31 18L32 18L32 16L33 16L33 13L34 13L34 14L35 14L35 13L34 13L34 12L33 12L33 10L34 10L34 11L35 11L35 12L36 12L36 11L35 11L35 10L38 10L38 8L37 8L37 9L36 9L36 8L35 8L35 9L34 9L34 8L33 8L33 9L30 9L30 8L32 8L32 7L33 7L33 6L32 6L32 7L31 7L31 6L30 6L30 8L29 8L29 6L28 6L28 5L30 5L30 4L31 4L31 5L32 5L32 3L33 3L33 0L30 0L30 1L32 1L32 2L31 2L31 3L29 3L29 0L28 0L28 1L27 1L27 0L26 0L26 2L27 2L27 3L25 3L25 2L24 2L24 3L25 3L25 4L28 4L28 5L27 5L27 6L26 6L26 5L25 5L25 6L24 6L24 7L25 7L25 6L26 6L26 8L24 8L24 9L23 9L23 8L22 8L22 7L23 7L23 5L22 5L22 4L20 4L20 3L22 3L22 2L21 2L21 1L24 1L24 0L19 0L19 1L20 1L20 2L18 2L18 3L19 3L19 4L18 4L18 5L17 5L17 4L16 4L16 5L15 5L15 2L16 2L16 3L17 3L17 1L18 1L18 0L16 0L16 1L15 1L15 0L14 0L14 3L12 3L12 2L13 2L13 0ZM11 3L11 4L10 4L10 5L11 5L11 4L12 4L12 3ZM28 3L28 4L29 4L29 3ZM13 4L13 5L12 5L12 6L11 6L11 7L10 7L10 6L9 6L9 7L10 7L10 8L9 8L9 10L8 10L8 9L6 9L6 10L7 10L7 11L6 11L6 12L8 12L8 13L6 13L6 14L7 14L7 15L4 15L4 17L3 17L3 16L2 16L2 15L1 15L1 16L2 16L2 17L1 17L1 19L2 19L2 20L1 20L1 21L3 21L3 22L4 22L4 23L5 23L5 24L3 24L3 23L2 23L2 24L1 24L1 25L3 25L3 26L4 26L4 28L2 28L2 29L3 29L3 30L4 30L4 32L5 32L5 31L6 31L6 32L7 32L7 31L8 31L8 30L9 30L9 32L8 32L8 33L9 33L9 32L11 32L11 30L13 30L13 31L12 31L12 32L16 32L16 33L14 33L14 34L16 34L16 33L17 33L17 34L18 34L18 33L17 33L17 32L18 32L18 31L19 31L19 33L22 33L22 32L23 32L23 33L24 33L24 32L23 32L23 31L24 31L24 30L25 30L25 32L26 32L26 31L27 31L27 30L30 30L30 29L32 29L32 30L31 30L31 32L30 32L30 31L28 31L28 33L29 33L29 32L30 32L30 33L31 33L31 34L32 34L32 32L36 32L36 29L35 29L35 28L36 28L36 26L34 26L34 29L32 29L32 28L33 28L33 27L32 27L32 26L31 26L31 24L30 24L30 22L29 22L29 21L31 21L31 20L30 20L30 19L29 19L29 18L30 18L30 17L31 17L31 16L32 16L32 13L33 13L33 12L32 12L32 10L31 10L31 11L29 11L29 10L30 10L30 9L29 9L29 8L28 8L28 9L27 9L27 10L25 10L25 9L24 9L24 10L23 10L23 11L24 11L24 13L23 13L23 12L20 12L20 10L21 10L21 9L22 9L22 8L20 8L20 10L19 10L19 11L18 11L18 9L19 9L19 7L20 7L20 4L19 4L19 7L18 7L18 6L17 6L17 7L16 7L16 6L15 6L15 5L14 5L14 4ZM12 6L12 7L11 7L11 8L10 8L10 10L11 10L11 11L10 11L10 13L13 13L13 12L11 12L11 11L13 11L13 9L15 9L15 8L13 8L13 9L12 9L12 7L13 7L13 6ZM14 6L14 7L15 7L15 6ZM21 6L21 7L22 7L22 6ZM27 6L27 7L28 7L28 6ZM16 8L16 9L18 9L18 8ZM39 8L39 10L40 10L40 8ZM11 9L11 10L12 10L12 9ZM28 9L28 10L27 10L27 11L26 11L26 12L25 12L25 13L26 13L26 15L29 15L29 13L28 13L28 12L29 12L29 11L28 11L28 10L29 10L29 9ZM14 10L14 11L15 11L15 13L16 13L16 14L15 14L15 15L14 15L14 16L12 16L12 15L13 15L13 14L9 14L9 13L8 13L8 14L9 14L9 16L6 16L6 17L5 17L5 18L6 18L6 19L3 19L3 21L4 21L4 22L5 22L5 20L6 20L6 21L8 21L8 20L6 20L6 19L8 19L8 18L9 18L9 22L8 22L8 24L6 24L6 25L4 25L4 26L6 26L6 27L7 27L7 26L8 26L8 24L10 24L10 25L9 25L9 27L8 27L8 29L7 29L7 28L5 28L5 29L4 29L4 30L6 30L6 31L7 31L7 30L8 30L8 29L10 29L10 30L11 30L11 26L12 26L12 27L13 27L13 25L16 25L16 26L15 26L15 27L14 27L14 28L15 28L15 29L13 29L13 28L12 28L12 29L13 29L13 30L14 30L14 31L16 31L16 30L17 30L17 31L18 31L18 29L19 29L19 30L20 30L20 32L22 32L22 31L23 31L23 29L24 29L24 28L25 28L25 29L26 29L26 28L27 28L27 29L28 29L28 27L30 27L30 28L31 28L31 27L30 27L30 24L29 24L29 22L26 22L26 21L27 21L27 20L24 20L24 19L28 19L28 21L29 21L29 19L28 19L28 18L29 18L29 17L30 17L30 16L27 16L27 17L28 17L28 18L25 18L25 17L26 17L26 16L22 16L22 15L23 15L23 13L20 13L20 14L21 14L21 16L22 16L22 17L18 17L18 16L17 16L17 17L16 17L16 16L15 16L15 15L19 15L19 16L20 16L20 15L19 15L19 13L18 13L18 14L17 14L17 13L16 13L16 12L17 12L17 10ZM8 11L8 12L9 12L9 11ZM37 11L37 13L36 13L36 14L38 14L38 13L40 13L40 14L41 14L41 13L40 13L40 12L41 12L41 11L40 11L40 12L38 12L38 11ZM31 12L31 13L30 13L30 15L31 15L31 13L32 13L32 12ZM34 15L34 16L38 16L38 15ZM39 15L39 16L40 16L40 15ZM10 16L10 17L11 17L11 18L10 18L10 20L12 20L12 21L10 21L10 22L9 22L9 23L11 23L11 25L10 25L10 26L11 26L11 25L13 25L13 24L14 24L14 23L15 23L15 22L16 22L16 21L14 21L14 20L16 20L16 19L14 19L14 20L13 20L13 17L11 17L11 16ZM6 17L6 18L8 18L8 17ZM15 17L15 18L16 18L16 17ZM22 17L22 18L21 18L21 19L20 19L20 18L19 18L19 19L20 19L20 20L19 20L19 23L18 23L18 21L17 21L17 23L16 23L16 25L17 25L17 27L16 27L16 29L15 29L15 30L16 30L16 29L17 29L17 28L19 28L19 27L21 27L21 26L18 26L18 25L22 25L22 26L23 26L23 27L22 27L22 28L21 28L21 29L20 29L20 30L21 30L21 31L22 31L22 29L23 29L23 28L24 28L24 27L25 27L25 28L26 28L26 27L27 27L27 26L29 26L29 24L28 24L28 25L24 25L24 24L26 24L26 23L25 23L25 21L22 21L22 22L23 22L23 25L22 25L22 24L21 24L21 23L20 23L20 21L21 21L21 19L24 19L24 18L23 18L23 17ZM40 17L40 18L39 18L39 19L40 19L40 18L41 18L41 17ZM17 18L17 20L18 20L18 18ZM34 18L34 21L35 21L35 18ZM36 20L36 21L37 21L37 20ZM12 21L12 22L14 22L14 21ZM40 21L40 22L41 22L41 21ZM6 22L6 23L7 23L7 22ZM12 23L12 24L13 24L13 23ZM19 23L19 24L20 24L20 23ZM36 23L36 24L37 24L37 23ZM17 24L17 25L18 25L18 24ZM6 25L6 26L7 26L7 25ZM23 25L23 26L24 26L24 25ZM9 27L9 28L10 28L10 27ZM6 29L6 30L7 30L7 29ZM34 29L34 30L33 30L33 31L34 31L34 30L35 30L35 29ZM33 33L33 36L36 36L36 33ZM34 34L34 35L35 35L35 34ZM14 35L14 36L15 36L15 35ZM27 35L27 36L26 36L26 37L23 37L23 39L22 39L22 40L23 40L23 39L25 39L25 40L27 40L27 39L26 39L26 37L27 37L27 36L28 36L28 35ZM38 36L38 37L40 37L40 38L41 38L41 36ZM14 37L14 38L16 38L16 37ZM38 38L38 39L39 39L39 40L37 40L37 41L39 41L39 40L40 40L40 39L39 39L39 38ZM13 39L13 40L14 40L14 39ZM0 0L0 7L7 7L7 0ZM1 1L1 6L6 6L6 1ZM2 2L2 5L5 5L5 2ZM34 0L34 7L41 7L41 0ZM35 1L35 6L40 6L40 1ZM36 2L36 5L39 5L39 2ZM0 34L0 41L7 41L7 34ZM1 35L1 40L6 40L6 35ZM2 36L2 39L5 39L5 36Z\" fill=\"#000000\"/></g></g></svg>\n', 'belum_ada_barcode', NULL);
INSERT INTO `users` (`id`, `name`, `email`, `role`, `age`, `gender`, `school`, `phone`, `guardian_name`, `guardian_phone`, `bio`, `email_verified_at`, `password`, `is_active`, `remember_token`, `created_at`, `updated_at`, `sport_interest_id`, `participant_code`, `barcode_svg`, `barcode_status`, `barcode_sent_at`) VALUES
(10, 'diva', 'diva123@gmail.com', 'peserta', 20, 'Perempuan', 'universitas', '081356696893', 'nurul', '0888 9999 2222', 'asal bumi', NULL, '$2y$12$.cP.NVq6zpIJS9xBb2VmrefG88S7qblWNWPJ3G7w.QnThlSwVM8zm', 1, NULL, '2026-02-10 08:06:54', '2026-02-10 08:06:54', 3, 'D-2026-00010-B', '<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<svg xmlns=\"http://www.w3.org/2000/svg\" version=\"1.1\" width=\"300\" height=\"300\" viewBox=\"0 0 300 300\"><rect x=\"0\" y=\"0\" width=\"300\" height=\"300\" fill=\"#ffffff\"/><g transform=\"scale(6.667)\"><g transform=\"translate(2,2)\"><path fill-rule=\"evenodd\" d=\"M9 0L9 1L8 1L8 2L9 2L9 3L8 3L8 4L9 4L9 5L8 5L8 7L9 7L9 8L6 8L6 9L5 9L5 8L0 8L0 12L1 12L1 13L2 13L2 12L3 12L3 13L4 13L4 14L3 14L3 16L1 16L1 15L2 15L2 14L0 14L0 16L1 16L1 17L0 17L0 19L1 19L1 21L2 21L2 18L1 18L1 17L4 17L4 19L3 19L3 20L4 20L4 19L8 19L8 18L10 18L10 19L9 19L9 22L8 22L8 23L7 23L7 22L6 22L6 21L8 21L8 20L6 20L6 21L3 21L3 23L2 23L2 22L0 22L0 28L1 28L1 26L2 26L2 28L4 28L4 26L5 26L5 29L2 29L2 32L4 32L4 33L8 33L8 35L9 35L9 36L8 36L8 41L9 41L9 40L10 40L10 41L11 41L11 40L10 40L10 39L9 39L9 36L10 36L10 38L11 38L11 34L12 34L12 33L13 33L13 35L12 35L12 36L14 36L14 37L12 37L12 38L13 38L13 39L12 39L12 41L18 41L18 40L17 40L17 39L16 39L16 38L20 38L20 37L16 37L16 34L17 34L17 35L19 35L19 34L20 34L20 35L21 35L21 36L22 36L22 35L21 35L21 34L22 34L22 33L23 33L23 34L24 34L24 33L28 33L28 34L26 34L26 36L23 36L23 37L21 37L21 40L22 40L22 41L23 41L23 40L24 40L24 41L27 41L27 40L29 40L29 41L30 41L30 40L29 40L29 37L28 37L28 36L29 36L29 33L30 33L30 35L31 35L31 36L32 36L32 37L35 37L35 38L34 38L34 39L32 39L32 38L31 38L31 37L30 37L30 39L31 39L31 40L33 40L33 41L34 41L34 39L35 39L35 41L36 41L36 39L37 39L37 38L36 38L36 37L37 37L37 35L39 35L39 34L40 34L40 33L41 33L41 31L40 31L40 33L39 33L39 32L37 32L37 31L38 31L38 30L41 30L41 29L39 29L39 28L40 28L40 26L41 26L41 24L40 24L40 23L39 23L39 24L38 24L38 27L39 27L39 28L38 28L38 29L36 29L36 28L37 28L37 25L31 25L31 26L32 26L32 27L33 27L33 28L32 28L32 29L30 29L30 30L27 30L27 31L26 31L26 32L25 32L25 30L24 30L24 31L23 31L23 29L24 29L24 28L25 28L25 29L26 29L26 28L27 28L27 29L28 29L28 27L30 27L30 28L31 28L31 27L30 27L30 24L31 24L31 22L32 22L32 20L33 20L33 21L34 21L34 22L35 22L35 21L36 21L36 22L38 22L38 21L39 21L39 20L37 20L37 17L34 17L34 18L33 18L33 19L31 19L31 18L32 18L32 16L33 16L33 13L34 13L34 14L35 14L35 13L34 13L34 12L33 12L33 10L34 10L34 11L35 11L35 12L36 12L36 11L35 11L35 10L38 10L38 8L37 8L37 9L36 9L36 8L35 8L35 9L34 9L34 8L33 8L33 9L30 9L30 8L32 8L32 7L33 7L33 6L32 6L32 7L31 7L31 6L30 6L30 8L29 8L29 6L28 6L28 5L30 5L30 4L31 4L31 5L32 5L32 3L33 3L33 0L30 0L30 1L32 1L32 2L31 2L31 3L29 3L29 0L28 0L28 1L27 1L27 0L26 0L26 2L27 2L27 3L25 3L25 2L24 2L24 3L25 3L25 4L28 4L28 5L27 5L27 6L26 6L26 5L25 5L25 6L24 6L24 7L25 7L25 6L26 6L26 8L24 8L24 9L23 9L23 8L22 8L22 7L23 7L23 5L22 5L22 4L20 4L20 3L22 3L22 2L21 2L21 1L24 1L24 0L19 0L19 1L20 1L20 2L18 2L18 3L19 3L19 4L18 4L18 5L17 5L17 4L16 4L16 5L15 5L15 2L16 2L16 3L17 3L17 1L18 1L18 0L16 0L16 1L15 1L15 0L14 0L14 3L12 3L12 2L13 2L13 0L11 0L11 1L10 1L10 0ZM11 3L11 4L10 4L10 5L11 5L11 4L12 4L12 3ZM28 3L28 4L29 4L29 3ZM13 4L13 8L12 8L12 6L11 6L11 7L10 7L10 6L9 6L9 7L10 7L10 8L9 8L9 9L10 9L10 8L12 8L12 9L11 9L11 10L10 10L10 11L9 11L9 10L8 10L8 9L6 9L6 10L4 10L4 9L3 9L3 10L1 10L1 12L2 12L2 11L3 11L3 12L5 12L5 14L8 14L8 15L4 15L4 17L6 17L6 18L8 18L8 17L6 17L6 16L8 16L8 15L9 15L9 14L13 14L13 15L12 15L12 16L14 16L14 15L15 15L15 16L16 16L16 17L15 17L15 18L16 18L16 17L17 17L17 16L18 16L18 17L22 17L22 18L21 18L21 19L20 19L20 18L19 18L19 19L20 19L20 20L19 20L19 23L18 23L18 21L17 21L17 23L16 23L16 25L13 25L13 24L14 24L14 23L15 23L15 22L16 22L16 21L14 21L14 20L16 20L16 19L14 19L14 20L13 20L13 17L11 17L11 16L10 16L10 17L11 17L11 20L10 20L10 22L9 22L9 23L8 23L8 26L7 26L7 25L6 25L6 24L7 24L7 23L6 23L6 22L4 22L4 23L5 23L5 24L1 24L1 25L3 25L3 26L4 26L4 25L6 25L6 26L7 26L7 27L6 27L6 28L7 28L7 29L5 29L5 30L3 30L3 31L4 31L4 32L5 32L5 31L6 31L6 32L8 32L8 33L9 33L9 32L11 32L11 30L13 30L13 31L12 31L12 32L16 32L16 33L14 33L14 34L16 34L16 33L17 33L17 34L18 34L18 33L17 33L17 32L18 32L18 31L19 31L19 33L22 33L22 32L23 32L23 33L24 33L24 32L23 32L23 31L22 31L22 29L23 29L23 28L24 28L24 27L25 27L25 28L26 28L26 27L27 27L27 26L29 26L29 24L30 24L30 22L29 22L29 21L31 21L31 20L30 20L30 19L29 19L29 18L30 18L30 17L31 17L31 16L32 16L32 13L33 13L33 12L32 12L32 10L31 10L31 11L29 11L29 10L30 10L30 9L29 9L29 8L28 8L28 9L27 9L27 10L25 10L25 9L24 9L24 10L23 10L23 11L24 11L24 13L23 13L23 12L20 12L20 10L21 10L21 9L22 9L22 8L20 8L20 10L19 10L19 11L18 11L18 9L19 9L19 7L20 7L20 4L19 4L19 7L18 7L18 6L17 6L17 7L16 7L16 6L15 6L15 5L14 5L14 4ZM14 6L14 7L15 7L15 6ZM21 6L21 7L22 7L22 6ZM27 6L27 7L28 7L28 6ZM13 8L13 9L12 9L12 10L11 10L11 11L13 11L13 9L15 9L15 8ZM16 8L16 9L18 9L18 8ZM39 8L39 10L40 10L40 8ZM28 9L28 10L27 10L27 11L26 11L26 12L25 12L25 13L26 13L26 15L29 15L29 13L28 13L28 12L29 12L29 11L28 11L28 10L29 10L29 9ZM6 10L6 11L5 11L5 12L6 12L6 13L8 13L8 14L9 14L9 13L10 13L10 12L9 12L9 11L8 11L8 12L6 12L6 11L7 11L7 10ZM14 10L14 11L15 11L15 13L16 13L16 14L15 14L15 15L19 15L19 16L20 16L20 15L19 15L19 13L18 13L18 14L17 14L17 13L16 13L16 12L17 12L17 10ZM37 11L37 13L36 13L36 14L38 14L38 13L40 13L40 14L41 14L41 13L40 13L40 12L41 12L41 11L40 11L40 12L38 12L38 11ZM11 12L11 13L13 13L13 12ZM31 12L31 13L30 13L30 15L31 15L31 13L32 13L32 12ZM20 13L20 14L21 14L21 16L22 16L22 17L23 17L23 18L24 18L24 19L21 19L21 21L20 21L20 23L19 23L19 24L20 24L20 23L21 23L21 24L22 24L22 25L18 25L18 24L17 24L17 25L16 25L16 26L15 26L15 27L14 27L14 28L15 28L15 29L13 29L13 28L12 28L12 29L13 29L13 30L14 30L14 31L16 31L16 30L17 30L17 31L18 31L18 29L19 29L19 30L20 30L20 32L22 32L22 31L21 31L21 30L20 30L20 29L21 29L21 28L22 28L22 27L23 27L23 26L24 26L24 25L28 25L28 24L29 24L29 22L26 22L26 21L27 21L27 20L24 20L24 19L28 19L28 21L29 21L29 19L28 19L28 18L29 18L29 17L30 17L30 16L27 16L27 17L28 17L28 18L25 18L25 17L26 17L26 16L22 16L22 15L23 15L23 13ZM34 15L34 16L38 16L38 15ZM39 15L39 16L40 16L40 15ZM40 17L40 18L39 18L39 19L40 19L40 18L41 18L41 17ZM17 18L17 20L18 20L18 18ZM34 18L34 21L35 21L35 18ZM11 20L11 21L12 21L12 22L14 22L14 21L12 21L12 20ZM36 20L36 21L37 21L37 20ZM22 21L22 22L23 22L23 25L22 25L22 26L23 26L23 25L24 25L24 24L26 24L26 23L25 23L25 21ZM40 21L40 22L41 22L41 21ZM9 23L9 24L10 24L10 25L9 25L9 27L8 27L8 28L11 28L11 26L12 26L12 27L13 27L13 25L11 25L11 23ZM12 23L12 24L13 24L13 23ZM36 23L36 24L37 24L37 23ZM10 25L10 26L11 26L11 25ZM17 25L17 27L16 27L16 29L15 29L15 30L16 30L16 29L17 29L17 28L19 28L19 27L21 27L21 26L18 26L18 25ZM34 26L34 29L32 29L32 30L31 30L31 32L30 32L30 31L28 31L28 33L29 33L29 32L30 32L30 33L31 33L31 34L32 34L32 32L36 32L36 29L35 29L35 28L36 28L36 26ZM0 29L0 33L1 33L1 29ZM8 29L8 30L6 30L6 31L9 31L9 29ZM34 29L34 30L32 30L32 31L34 31L34 30L35 30L35 29ZM33 33L33 36L36 36L36 33ZM9 34L9 35L10 35L10 34ZM34 34L34 35L35 35L35 34ZM14 35L14 36L15 36L15 35ZM27 35L27 36L26 36L26 37L23 37L23 39L22 39L22 40L23 40L23 39L25 39L25 40L27 40L27 39L26 39L26 37L27 37L27 36L28 36L28 35ZM38 36L38 37L40 37L40 38L41 38L41 36ZM14 37L14 38L16 38L16 37ZM38 38L38 39L39 39L39 40L37 40L37 41L39 41L39 40L40 40L40 39L39 39L39 38ZM13 39L13 40L14 40L14 39ZM0 0L0 7L7 7L7 0ZM1 1L1 6L6 6L6 1ZM2 2L2 5L5 5L5 2ZM34 0L34 7L41 7L41 0ZM35 1L35 6L40 6L40 1ZM36 2L36 5L39 5L39 2ZM0 34L0 41L7 41L7 34ZM1 35L1 40L6 40L6 35ZM2 36L2 39L5 39L5 36Z\" fill=\"#000000\"/></g></g></svg>\n', 'belum_ada_barcode', NULL),
(11, 'pais', 'pais@gmail.com', 'peserta', 21, 'Laki-laki', 'universitas', '08976577', 'aril', '08976577', NULL, NULL, '$2y$12$SdNlqbiQBBo6OLx/k.xlCev9QKpMdQmeh7wz2s5gTIPlxmokSb7Su', 1, NULL, '2026-02-11 09:55:12', '2026-02-11 09:55:12', 4, NULL, NULL, 'belum_ada_barcode', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `user_badges`
--

CREATE TABLE `user_badges` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `badge_id` bigint UNSIGNED NOT NULL,
  `earned_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `user_badges`
--

INSERT INTO `user_badges` (`id`, `user_id`, `badge_id`, `earned_date`, `created_at`, `updated_at`) VALUES
(1, 5, 1, '2026-02-06', '2026-02-06 07:22:15', '2026-02-06 07:22:15');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `achievement_submissions`
--
ALTER TABLE `achievement_submissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `achievement_submissions_user_id_foreign` (`user_id`),
  ADD KEY `achievement_submissions_reviewed_by_foreign` (`reviewed_by`);

--
-- Indeks untuk tabel `attendance_records`
--
ALTER TABLE `attendance_records`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attendance_records_user_id_fitness_schedule_id_unique` (`user_id`,`fitness_schedule_id`),
  ADD KEY `attendance_records_fitness_schedule_id_foreign` (`fitness_schedule_id`);

--
-- Indeks untuk tabel `badges`
--
ALTER TABLE `badges`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `disaster_materials`
--
ALTER TABLE `disaster_materials`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `disaster_simulations`
--
ALTER TABLE `disaster_simulations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `equipment_loan_requests`
--
ALTER TABLE `equipment_loan_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `equipment_loan_requests_user_id_foreign` (`user_id`),
  ADD KEY `equipment_loan_requests_sport_id_foreign` (`sport_id`),
  ADD KEY `equipment_loan_requests_reviewed_by_foreign` (`reviewed_by`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `fitness_progress_notes`
--
ALTER TABLE `fitness_progress_notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fitness_progress_notes_user_id_foreign` (`user_id`),
  ADD KEY `fitness_progress_notes_sport_id_foreign` (`sport_id`);

--
-- Indeks untuk tabel `fitness_schedules`
--
ALTER TABLE `fitness_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fitness_schedules_sport_id_foreign` (`sport_id`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `landing_galleries`
--
ALTER TABLE `landing_galleries`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `landing_news`
--
ALTER TABLE `landing_news`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `landing_schedules`
--
ALTER TABLE `landing_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `landing_schedules_sport_id_foreign` (`sport_id`);

--
-- Indeks untuk tabel `landing_standings`
--
ALTER TABLE `landing_standings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `landing_standings_sport_id_foreign` (`sport_id`);

--
-- Indeks untuk tabel `landing_stats`
--
ALTER TABLE `landing_stats`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `psychosocial_activities`
--
ALTER TABLE `psychosocial_activities`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `psychosocial_notes`
--
ALTER TABLE `psychosocial_notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `psychosocial_notes_user_id_foreign` (`user_id`),
  ADD KEY `psychosocial_notes_psychosocial_activity_id_foreign` (`psychosocial_activity_id`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `sports`
--
ALTER TABLE `sports`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_participant_code_unique` (`participant_code`),
  ADD KEY `users_role_index` (`role`),
  ADD KEY `users_sport_interest_id_foreign` (`sport_interest_id`),
  ADD KEY `users_barcode_status_index` (`barcode_status`);

--
-- Indeks untuk tabel `user_badges`
--
ALTER TABLE `user_badges`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_badges_user_id_badge_id_unique` (`user_id`,`badge_id`),
  ADD KEY `user_badges_badge_id_foreign` (`badge_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `achievement_submissions`
--
ALTER TABLE `achievement_submissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `attendance_records`
--
ALTER TABLE `attendance_records`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `badges`
--
ALTER TABLE `badges`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `disaster_materials`
--
ALTER TABLE `disaster_materials`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `disaster_simulations`
--
ALTER TABLE `disaster_simulations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `equipment_loan_requests`
--
ALTER TABLE `equipment_loan_requests`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `fitness_progress_notes`
--
ALTER TABLE `fitness_progress_notes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `fitness_schedules`
--
ALTER TABLE `fitness_schedules`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `landing_galleries`
--
ALTER TABLE `landing_galleries`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `landing_news`
--
ALTER TABLE `landing_news`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `landing_schedules`
--
ALTER TABLE `landing_schedules`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `landing_standings`
--
ALTER TABLE `landing_standings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `landing_stats`
--
ALTER TABLE `landing_stats`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT untuk tabel `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `psychosocial_activities`
--
ALTER TABLE `psychosocial_activities`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `psychosocial_notes`
--
ALTER TABLE `psychosocial_notes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `sports`
--
ALTER TABLE `sports`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `user_badges`
--
ALTER TABLE `user_badges`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `achievement_submissions`
--
ALTER TABLE `achievement_submissions`
  ADD CONSTRAINT `achievement_submissions_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `achievement_submissions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `attendance_records`
--
ALTER TABLE `attendance_records`
  ADD CONSTRAINT `attendance_records_fitness_schedule_id_foreign` FOREIGN KEY (`fitness_schedule_id`) REFERENCES `fitness_schedules` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `attendance_records_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `equipment_loan_requests`
--
ALTER TABLE `equipment_loan_requests`
  ADD CONSTRAINT `equipment_loan_requests_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `equipment_loan_requests_sport_id_foreign` FOREIGN KEY (`sport_id`) REFERENCES `sports` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `equipment_loan_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `fitness_progress_notes`
--
ALTER TABLE `fitness_progress_notes`
  ADD CONSTRAINT `fitness_progress_notes_sport_id_foreign` FOREIGN KEY (`sport_id`) REFERENCES `sports` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fitness_progress_notes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `fitness_schedules`
--
ALTER TABLE `fitness_schedules`
  ADD CONSTRAINT `fitness_schedules_sport_id_foreign` FOREIGN KEY (`sport_id`) REFERENCES `sports` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `landing_schedules`
--
ALTER TABLE `landing_schedules`
  ADD CONSTRAINT `landing_schedules_sport_id_foreign` FOREIGN KEY (`sport_id`) REFERENCES `sports` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `landing_standings`
--
ALTER TABLE `landing_standings`
  ADD CONSTRAINT `landing_standings_sport_id_foreign` FOREIGN KEY (`sport_id`) REFERENCES `sports` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `psychosocial_notes`
--
ALTER TABLE `psychosocial_notes`
  ADD CONSTRAINT `psychosocial_notes_psychosocial_activity_id_foreign` FOREIGN KEY (`psychosocial_activity_id`) REFERENCES `psychosocial_activities` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `psychosocial_notes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_sport_interest_id_foreign` FOREIGN KEY (`sport_interest_id`) REFERENCES `sports` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `user_badges`
--
ALTER TABLE `user_badges`
  ADD CONSTRAINT `user_badges_badge_id_foreign` FOREIGN KEY (`badge_id`) REFERENCES `badges` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_badges_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
