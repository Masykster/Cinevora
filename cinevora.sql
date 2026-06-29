-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jun 05, 2026 at 12:43 AM
-- Server version: 8.0.30
-- PHP Version: 8.4.21

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";
SET SESSION sql_require_primary_key = 0;


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cinevora`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-livewire-rate-limiter:16d36dff9abd246c67dfac3e63b993a169af77e6', 'i:1;', 1780581440),
('laravel-cache-livewire-rate-limiter:16d36dff9abd246c67dfac3e63b993a169af77e6:timer', 'i:1780581440;', 1780581440);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cafe_orders`
--

CREATE TABLE `cafe_orders` (
  `id` bigint UNSIGNED NOT NULL,
  `transaction_id` bigint UNSIGNED NOT NULL,
  `status` enum('pending','preparing','ready','completed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `prepared_at` timestamp NULL DEFAULT NULL,
  `ready_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `icon`, `created_at`, `updated_at`) VALUES
(1, 'Food', 'food', '🍔', '2026-04-18 10:58:27', '2026-04-18 10:58:27'),
(2, 'Beverage', 'beverage', '🥤', '2026-04-18 10:58:27', '2026-04-18 10:58:27'),
(3, 'Snack', 'snack', '🍿', '2026-04-18 10:58:27', '2026-04-18 10:58:27'),
(4, 'Combo', 'combo', '🎬', '2026-04-18 10:58:27', '2026-04-18 10:58:27');

-- --------------------------------------------------------

--
-- Table structure for table `cinemas`
--

CREATE TABLE `cinemas` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cinemas`
--

INSERT INTO `cinemas` (`id`, `name`, `city`, `address`, `description`, `image`, `phone`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Cinevora Grand City', 'Jakarta', 'Jl. Sudirman No. 88, Grand City Mall Lt. 5, Jakarta Selatan', 'Bioskop premium dengan teknologi layar terbaru di jantung kota Jakarta.', NULL, '021-5550001', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(2, 'Cinevora Pakuwon', 'Surabaya', 'Jl. Pakuwon Indah No. 12, Pakuwon Mall Lt. 3, Surabaya', 'Pengalaman menonton film terbaik di Surabaya dengan fasilitas lengkap.', NULL, '031-5550002', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(3, 'Cinevora Dago', 'Bandung', 'Jl. Ir. H. Juanda No. 45, Dago Plaza Lt. 4, Bandung', 'Bioskop modern dengan suasana cozy di kawasan Dago, Bandung.', NULL, '022-5550003', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(4, 'Cinevora Paragon', 'Semarang', 'Jl. Pemuda No. 150, Paragon City Mall Lt. 5, Semarang', 'Destinasi hiburan terlengkap di Semarang dengan 3 studio berkualitas.', NULL, '024-5550004', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(5, 'Cinevora Kuta', 'Bali', 'Jl. Sunset Road No. 77, Beachwalk Mall Lt. 3, Kuta, Bali', 'Nikmati film favorit di pulau dewata dengan kenyamanan premium.', NULL, '0361-5550005', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL);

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
(4, '2026_04_18_000001_create_cinemas_table', 1),
(5, '2026_04_18_000002_create_studios_table', 1),
(6, '2026_04_18_000003_create_seats_table', 1),
(7, '2026_04_18_000004_create_movies_table', 1),
(8, '2026_04_18_000005_create_schedules_table', 1),
(9, '2026_04_18_000006_create_categories_table', 1),
(10, '2026_04_18_000007_create_products_table', 1),
(11, '2026_04_18_000008_create_vouchers_table', 1),
(12, '2026_04_18_000009_create_transactions_table', 1),
(13, '2026_04_18_000010_create_tickets_table', 1),
(14, '2026_04_18_000011_create_order_items_table', 1),
(15, '2026_04_18_000012_create_cafe_orders_table', 1),
(16, '2026_04_18_100001_add_hardening_columns', 1),
(17, '2026_04_18_124014_create_notifications_table', 1),
(18, '2026_06_03_045459_add_xendit_columns_to_transactions_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `movies`
--

CREATE TABLE `movies` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `synopsis` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `genre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `director` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cast` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `duration` int NOT NULL,
  `poster` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `banner` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trailer_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rating` decimal(3,1) NOT NULL DEFAULT '0.0',
  `release_date` date NOT NULL,
  `status` enum('now_playing','coming_soon','ended') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'coming_soon',
  `age_rating` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'SU',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `movies`
--

INSERT INTO `movies` (`id`, `title`, `synopsis`, `genre`, `director`, `cast`, `duration`, `poster`, `banner`, `trailer_url`, `rating`, `release_date`, `status`, `age_rating`, `created_at`, `updated_at`, `deleted_at`) VALUES
(51, 'The Mandalorian and Grogu', 'The evil Empire has fallen, and Imperial warlords remain scattered throughout the galaxy. As the fledgling New Republic works to protect everything the Rebellion fought for, they have enlisted the help of legendary Mandalorian bounty hunter Din Djarin and his young apprentice Grogu.', 'Action, Adventure, Science Fiction', 'Jon Favreau', 'Pedro Pascal, Jeremy Allen White, Sigourney Weaver, Brendan Wayne, Lateef Crowder', 132, 'https://image.tmdb.org/t/p/w500/5Vi8dSauVwH1HOsiZceDMbRr1Ca.jpg', 'https://image.tmdb.org/t/p/original/6zg7A9ICOthNR2TSXlT51KvXrsA.jpg', 'https://youtu.be/uwild1rw7Aw?si=3304hLGHa5Cv6Icu', 6.9, '2026-05-20', 'now_playing', 'SU', '2026-06-02 20:35:16', '2026-06-02 20:35:16', NULL),
(52, 'Backrooms', 'A strange doorway appears in the basement of a furniture showroom.', 'Horror, Mystery, Science Fiction', 'Kane Parsons', 'Chiwetel Ejiofor, Renate Reinsve, Mark Duplass, Finn Bennett, Lukita Maxwell', 111, 'https://image.tmdb.org/t/p/w500/rhGx6E3qRNMgj3i5su2oukNHwIQ.jpg', 'https://image.tmdb.org/t/p/original/mCpwRayjXMFzKHbjbzc5JRKfq1O.jpg', 'https://youtu.be/0HjdiohVOik?si=TTJhzIl-8MS6qndz', 6.7, '2026-05-27', 'coming_soon', 'SU', '2026-06-02 20:40:40', '2026-06-02 20:40:40', NULL),
(53, 'The Amazing Digital Circus: The Last Act', 'With Caine gone and the circus dark, the cast are left with only the mistakes and traumas of their pasts to keep them company. As the prospect of eternity closes in around them, they discover the truth about the Digital Circus and its history. Will they come to terms with what they uncover, or will they make… the other choice? Also, presumably at some point someone says something funny, because this ending can’t be THAT depressing, can it? A theatrical screening of episode 8 and the all new, hour-long episode 9.', 'Animation, Drama, Science Fiction, Thriller', 'Gooseworx', 'Lizzie Freeman, Michael Kovach, Amanda Hufford, Marissa Lenti, Sean Chiplock', 93, 'https://image.tmdb.org/t/p/w500/uoZeXWuUS2z2F7VaC1iS5RS5cnk.jpg', 'https://image.tmdb.org/t/p/original/uETSwIud6TRC7XFW3hLQK5meMg3.jpg', NULL, 0.0, '2026-06-03', 'coming_soon', 'SU', '2026-06-04 06:57:26', '2026-06-04 06:57:26', NULL),
(54, 'Bring Me the Horizon: L.I.V.E. in São Paulo', 'BRIT-winning and Grammy-nominated band Bring Me The Horizon\'s biggest headline show to date. Shot at São Paulo’s Allianz Parque Stadium, performed in front of a sold-out crowd of 50,000, the film expands the visual universe of POST HUMAN by blending cinematic visuals, fan-submitted videos and showcasing characters such as E.V.E, Selene & M8. It delivers an immersive experience that rivals that electric night in Brazil. The performance spans the full evolution of BMTH’s discography, from Sempiternal and That’s the Spirit to amo and the POST HUMAN albums. L.I.V.E. in São Paulo brings the viewer in, and never lets them go.', 'Music, Documentary', 'Oliver Sykes', 'Oliver Sykes, Lee Malia, Matt Kean, John Jones, Matt Nicholls', 114, 'https://image.tmdb.org/t/p/w500/dHnCH7HoVE7MBwc2lvgbSM3jXg7.jpg', 'https://image.tmdb.org/t/p/original/DNbBOXZX78rCTHyAJaILCSkKgk.jpg', NULL, 7.5, '2026-03-25', 'now_playing', 'SU', '2026-06-04 14:07:00', '2026-06-04 14:07:00', NULL),
(55, 'Nimrods', 'Three friends journey from Kansas City to Los Angeles, mistakenly believing that their band is opening for Green Day on New Year’s Eve.', 'Comedy, Music', 'Lee Kirk', 'Mason Thames, Ryan Foust, Jenna Fischer, Angela Kinsey, Keen Ruffalo', 102, 'https://image.tmdb.org/t/p/w500/aebmSpFu1lUV78PtOpqMUn4d82B.jpg', 'https://image.tmdb.org/t/p/original/aVRRKTGJnnWvah99gLZaRG0wS17.jpg', NULL, 0.0, '2026-08-14', 'coming_soon', 'SU', '2026-06-04 14:10:52', '2026-06-04 14:10:52', NULL),
(56, 'Dune: Part Three', 'As Emperor, Paul Atreides grapples with the consequences of his rise to power as political conspiracies and a galaxy-spanning holy war threaten the future he alone can foresee.', 'Action, Adventure, Science Fiction', 'Denis Villeneuve', 'Timothée Chalamet, Zendaya, Jason Momoa, Florence Pugh, Rebecca Ferguson', 210, 'https://image.tmdb.org/t/p/w500/b4wekkUaxExzOeGe7hKXzhnyXHt.jpg', 'https://image.tmdb.org/t/p/original/5jnVGQXsc0oXLlWD9q6KuwacWQ2.jpg', NULL, 0.0, '2026-12-16', 'coming_soon', 'SU', '2026-06-04 14:22:00', '2026-06-04 14:22:00', NULL),
(57, 'Supergirl', 'When an unexpected and ruthless adversary strikes too close to home, Kara Zor-El, aka Supergirl, reluctantly joins forces with an unlikely companion on an epic, interstellar journey of vengeance and justice.', 'Action, Adventure, Science Fiction', 'Craig Gillespie', 'Milly Alcock, Matthias Schoenaerts, Eve Ridley, David Krumholtz, Emily Beecham', 108, 'https://image.tmdb.org/t/p/w500/niSvU02l2BONH9ivubV6K1a5QiK.jpg', 'https://image.tmdb.org/t/p/original/8CIgg0gCHIYz0jrx5IcZEOy047J.jpg', NULL, 0.0, '2026-06-24', 'coming_soon', 'SU', '2026-06-04 14:23:40', '2026-06-04 14:23:40', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint UNSIGNED NOT NULL,
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint UNSIGNED NOT NULL,
  `transaction_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL,
  `price` int NOT NULL,
  `subtotal` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` int NOT NULL,
  `stock` int NOT NULL DEFAULT '0',
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `price`, `stock`, `image`, `is_available`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Hot Dog Classic', 'Hot dog dengan saus mustard dan ketchup.', 28000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(2, 1, 'Chicken Nuggets (6 pcs)', 'Nugget ayam crispy dengan saus pilihan.', 32000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(3, 1, 'French Fries Large', 'Kentang goreng renyah ukuran besar.', 25000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(4, 1, 'Cheese Burger', 'Burger daging sapi dengan keju cheddar melted.', 38000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(5, 2, 'Coca Cola Large', 'Coca Cola dingin ukuran besar (500ml).', 22000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(6, 2, 'Iced Tea', 'Es teh manis segar.', 15000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(7, 2, 'Mineral Water', 'Air mineral 600ml.', 10000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(8, 2, 'Caramel Frappe', 'Minuman kopi blended dengan karamel dan whipped cream.', 35000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(9, 2, 'Mango Smoothie', 'Smoothie mangga segar dengan yogurt.', 30000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(10, 3, 'Popcorn Small', 'Popcorn caramel ukuran kecil.', 20000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(11, 3, 'Popcorn Large', 'Popcorn caramel ukuran besar.', 35000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(12, 3, 'Nachos & Cheese', 'Tortilla chips dengan saus keju hangat.', 30000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(13, 3, 'Onion Rings', 'Bawang goreng crispy.', 22000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(14, 4, 'Movie Combo A', 'Popcorn Large + 2x Coca Cola Large. Hemat Rp12.000!', 65000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(15, 4, 'Movie Combo B', 'Popcorn Large + 2x Iced Tea + Nachos & Cheese. Hemat Rp15.000!', 75000, 0, NULL, 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `schedules`
--

CREATE TABLE `schedules` (
  `id` bigint UNSIGNED NOT NULL,
  `movie_id` bigint UNSIGNED NOT NULL,
  `studio_id` bigint UNSIGNED NOT NULL,
  `show_date` date NOT NULL,
  `show_time` time NOT NULL,
  `price_weekday` int NOT NULL,
  `price_weekend` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `schedules`
--

INSERT INTO `schedules` (`id`, `movie_id`, `studio_id`, `show_date`, `show_time`, `price_weekday`, `price_weekend`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(330, 51, 4, '2026-06-04', '21:00:00', 35000, 50000, 1, '2026-06-02 22:01:49', '2026-06-02 22:01:49', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `seats`
--

CREATE TABLE `seats` (
  `id` bigint UNSIGNED NOT NULL,
  `studio_id` bigint UNSIGNED NOT NULL,
  `row_label` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `seat_number` int NOT NULL,
  `code` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('regular','vip','disabled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'regular',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `seats`
--

INSERT INTO `seats` (`id`, `studio_id`, `row_label`, `seat_number`, `code`, `type`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(2, 1, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(3, 1, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(4, 1, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(5, 1, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(6, 1, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(7, 1, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(8, 1, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(9, 1, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(10, 1, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(11, 1, 'A', 11, 'A11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(12, 1, 'A', 12, 'A12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(13, 1, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(14, 1, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(15, 1, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(16, 1, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(17, 1, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(18, 1, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(19, 1, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(20, 1, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(21, 1, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(22, 1, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(23, 1, 'B', 11, 'B11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(24, 1, 'B', 12, 'B12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(25, 1, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(26, 1, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(27, 1, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(28, 1, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(29, 1, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(30, 1, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(31, 1, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(32, 1, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(33, 1, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(34, 1, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(35, 1, 'C', 11, 'C11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(36, 1, 'C', 12, 'C12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(37, 1, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(38, 1, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(39, 1, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(40, 1, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(41, 1, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(42, 1, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(43, 1, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(44, 1, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(45, 1, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(46, 1, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(47, 1, 'D', 11, 'D11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(48, 1, 'D', 12, 'D12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(49, 1, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(50, 1, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(51, 1, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(52, 1, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(53, 1, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(54, 1, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(55, 1, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(56, 1, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(57, 1, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(58, 1, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(59, 1, 'E', 11, 'E11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(60, 1, 'E', 12, 'E12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(61, 1, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(62, 1, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(63, 1, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(64, 1, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(65, 1, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(66, 1, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(67, 1, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(68, 1, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(69, 1, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(70, 1, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(71, 1, 'F', 11, 'F11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(72, 1, 'F', 12, 'F12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(73, 1, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(74, 1, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(75, 1, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(76, 1, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(77, 1, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(78, 1, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(79, 1, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(80, 1, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(81, 1, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(82, 1, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(83, 1, 'G', 11, 'G11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(84, 1, 'G', 12, 'G12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(85, 1, 'H', 1, 'H1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(86, 1, 'H', 2, 'H2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(87, 1, 'H', 3, 'H3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(88, 1, 'H', 4, 'H4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(89, 1, 'H', 5, 'H5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(90, 1, 'H', 6, 'H6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(91, 1, 'H', 7, 'H7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(92, 1, 'H', 8, 'H8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(93, 1, 'H', 9, 'H9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(94, 1, 'H', 10, 'H10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(95, 1, 'H', 11, 'H11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(96, 1, 'H', 12, 'H12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(97, 2, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(98, 2, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(99, 2, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(100, 2, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(101, 2, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(102, 2, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(103, 2, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(104, 2, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(105, 2, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(106, 2, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(107, 2, 'A', 11, 'A11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(108, 2, 'A', 12, 'A12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(109, 2, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(110, 2, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(111, 2, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(112, 2, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(113, 2, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(114, 2, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(115, 2, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(116, 2, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(117, 2, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(118, 2, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(119, 2, 'B', 11, 'B11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(120, 2, 'B', 12, 'B12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(121, 2, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(122, 2, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(123, 2, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(124, 2, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(125, 2, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(126, 2, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(127, 2, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(128, 2, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(129, 2, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(130, 2, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(131, 2, 'C', 11, 'C11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(132, 2, 'C', 12, 'C12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(133, 2, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(134, 2, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(135, 2, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(136, 2, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(137, 2, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(138, 2, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(139, 2, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(140, 2, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(141, 2, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(142, 2, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(143, 2, 'D', 11, 'D11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(144, 2, 'D', 12, 'D12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(145, 2, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(146, 2, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(147, 2, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(148, 2, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(149, 2, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(150, 2, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(151, 2, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(152, 2, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(153, 2, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(154, 2, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(155, 2, 'E', 11, 'E11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(156, 2, 'E', 12, 'E12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(157, 2, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(158, 2, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(159, 2, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(160, 2, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(161, 2, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(162, 2, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(163, 2, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(164, 2, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(165, 2, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(166, 2, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(167, 2, 'F', 11, 'F11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(168, 2, 'F', 12, 'F12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(169, 2, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(170, 2, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(171, 2, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(172, 2, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(173, 2, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(174, 2, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(175, 2, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(176, 2, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(177, 2, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(178, 2, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(179, 2, 'G', 11, 'G11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(180, 2, 'G', 12, 'G12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(181, 2, 'H', 1, 'H1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(182, 2, 'H', 2, 'H2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(183, 2, 'H', 3, 'H3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(184, 2, 'H', 4, 'H4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(185, 2, 'H', 5, 'H5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(186, 2, 'H', 6, 'H6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(187, 2, 'H', 7, 'H7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(188, 2, 'H', 8, 'H8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(189, 2, 'H', 9, 'H9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(190, 2, 'H', 10, 'H10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(191, 2, 'H', 11, 'H11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(192, 2, 'H', 12, 'H12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(193, 3, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(194, 3, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(195, 3, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(196, 3, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(197, 3, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(198, 3, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(199, 3, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(200, 3, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(201, 3, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(202, 3, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(203, 3, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(204, 3, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(205, 3, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(206, 3, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(207, 3, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(208, 3, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(209, 3, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(210, 3, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(211, 3, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(212, 3, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(213, 3, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(214, 3, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(215, 3, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(216, 3, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(217, 3, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(218, 3, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(219, 3, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(220, 3, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(221, 3, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(222, 3, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(223, 3, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(224, 3, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(225, 3, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(226, 3, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(227, 3, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(228, 3, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(229, 3, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(230, 3, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(231, 3, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(232, 3, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(233, 3, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(234, 3, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(235, 3, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(236, 3, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(237, 3, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(238, 3, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(239, 3, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(240, 3, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(241, 3, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(242, 3, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(243, 3, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(244, 3, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(245, 3, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(246, 3, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(247, 3, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(248, 3, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(249, 3, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(250, 3, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(251, 3, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(252, 3, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(253, 3, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(254, 3, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(255, 3, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(256, 3, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(257, 3, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(258, 3, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(259, 3, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(260, 3, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(261, 3, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(262, 3, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(263, 4, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(264, 4, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(265, 4, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(266, 4, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(267, 4, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(268, 4, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(269, 4, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(270, 4, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(271, 4, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(272, 4, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(273, 4, 'A', 11, 'A11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(274, 4, 'A', 12, 'A12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(275, 4, 'A', 13, 'A13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(276, 4, 'A', 14, 'A14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(277, 4, 'A', 15, 'A15', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(278, 4, 'A', 16, 'A16', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(279, 4, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(280, 4, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(281, 4, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(282, 4, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(283, 4, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(284, 4, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(285, 4, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(286, 4, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(287, 4, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(288, 4, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(289, 4, 'B', 11, 'B11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(290, 4, 'B', 12, 'B12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(291, 4, 'B', 13, 'B13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(292, 4, 'B', 14, 'B14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(293, 4, 'B', 15, 'B15', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(294, 4, 'B', 16, 'B16', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(295, 4, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(296, 4, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(297, 4, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(298, 4, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(299, 4, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(300, 4, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(301, 4, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(302, 4, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(303, 4, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(304, 4, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(305, 4, 'C', 11, 'C11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(306, 4, 'C', 12, 'C12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(307, 4, 'C', 13, 'C13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(308, 4, 'C', 14, 'C14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(309, 4, 'C', 15, 'C15', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(310, 4, 'C', 16, 'C16', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(311, 4, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(312, 4, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(313, 4, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(314, 4, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(315, 4, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(316, 4, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(317, 4, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(318, 4, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(319, 4, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(320, 4, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(321, 4, 'D', 11, 'D11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(322, 4, 'D', 12, 'D12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(323, 4, 'D', 13, 'D13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(324, 4, 'D', 14, 'D14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(325, 4, 'D', 15, 'D15', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(326, 4, 'D', 16, 'D16', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(327, 4, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(328, 4, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(329, 4, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(330, 4, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(331, 4, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(332, 4, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(333, 4, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(334, 4, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(335, 4, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(336, 4, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(337, 4, 'E', 11, 'E11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(338, 4, 'E', 12, 'E12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(339, 4, 'E', 13, 'E13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(340, 4, 'E', 14, 'E14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(341, 4, 'E', 15, 'E15', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(342, 4, 'E', 16, 'E16', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(343, 4, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(344, 4, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(345, 4, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(346, 4, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(347, 4, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(348, 4, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(349, 4, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(350, 4, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(351, 4, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(352, 4, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(353, 4, 'F', 11, 'F11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(354, 4, 'F', 12, 'F12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(355, 4, 'F', 13, 'F13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(356, 4, 'F', 14, 'F14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(357, 4, 'F', 15, 'F15', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(358, 4, 'F', 16, 'F16', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(359, 4, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(360, 4, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(361, 4, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(362, 4, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(363, 4, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(364, 4, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(365, 4, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(366, 4, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(367, 4, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(368, 4, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(369, 4, 'G', 11, 'G11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(370, 4, 'G', 12, 'G12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(371, 4, 'G', 13, 'G13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(372, 4, 'G', 14, 'G14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(373, 4, 'G', 15, 'G15', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(374, 4, 'G', 16, 'G16', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(375, 4, 'H', 1, 'H1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(376, 4, 'H', 2, 'H2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(377, 4, 'H', 3, 'H3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(378, 4, 'H', 4, 'H4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(379, 4, 'H', 5, 'H5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(380, 4, 'H', 6, 'H6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(381, 4, 'H', 7, 'H7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(382, 4, 'H', 8, 'H8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(383, 4, 'H', 9, 'H9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(384, 4, 'H', 10, 'H10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(385, 4, 'H', 11, 'H11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(386, 4, 'H', 12, 'H12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(387, 4, 'H', 13, 'H13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(388, 4, 'H', 14, 'H14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(389, 4, 'H', 15, 'H15', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(390, 4, 'H', 16, 'H16', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(391, 4, 'I', 1, 'I1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(392, 4, 'I', 2, 'I2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(393, 4, 'I', 3, 'I3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(394, 4, 'I', 4, 'I4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(395, 4, 'I', 5, 'I5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(396, 4, 'I', 6, 'I6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(397, 4, 'I', 7, 'I7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(398, 4, 'I', 8, 'I8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(399, 4, 'I', 9, 'I9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(400, 4, 'I', 10, 'I10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(401, 4, 'I', 11, 'I11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(402, 4, 'I', 12, 'I12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(403, 4, 'I', 13, 'I13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(404, 4, 'I', 14, 'I14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(405, 4, 'I', 15, 'I15', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(406, 4, 'I', 16, 'I16', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(407, 4, 'J', 1, 'J1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(408, 4, 'J', 2, 'J2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(409, 4, 'J', 3, 'J3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(410, 4, 'J', 4, 'J4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(411, 4, 'J', 5, 'J5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(412, 4, 'J', 6, 'J6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(413, 4, 'J', 7, 'J7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(414, 4, 'J', 8, 'J8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(415, 4, 'J', 9, 'J9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(416, 4, 'J', 10, 'J10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(417, 4, 'J', 11, 'J11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(418, 4, 'J', 12, 'J12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(419, 4, 'J', 13, 'J13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(420, 4, 'J', 14, 'J14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(421, 4, 'J', 15, 'J15', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(422, 4, 'J', 16, 'J16', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(423, 5, 'A', 1, 'A1', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(424, 5, 'A', 2, 'A2', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(425, 5, 'A', 3, 'A3', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(426, 5, 'A', 4, 'A4', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(427, 5, 'A', 5, 'A5', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(428, 5, 'A', 6, 'A6', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(429, 5, 'A', 7, 'A7', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(430, 5, 'A', 8, 'A8', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(431, 5, 'B', 1, 'B1', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(432, 5, 'B', 2, 'B2', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(433, 5, 'B', 3, 'B3', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(434, 5, 'B', 4, 'B4', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(435, 5, 'B', 5, 'B5', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(436, 5, 'B', 6, 'B6', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(437, 5, 'B', 7, 'B7', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(438, 5, 'B', 8, 'B8', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(439, 5, 'C', 1, 'C1', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(440, 5, 'C', 2, 'C2', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(441, 5, 'C', 3, 'C3', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(442, 5, 'C', 4, 'C4', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(443, 5, 'C', 5, 'C5', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(444, 5, 'C', 6, 'C6', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(445, 5, 'C', 7, 'C7', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(446, 5, 'C', 8, 'C8', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(447, 5, 'D', 1, 'D1', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(448, 5, 'D', 2, 'D2', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(449, 5, 'D', 3, 'D3', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(450, 5, 'D', 4, 'D4', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(451, 5, 'D', 5, 'D5', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(452, 5, 'D', 6, 'D6', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(453, 5, 'D', 7, 'D7', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(454, 5, 'D', 8, 'D8', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(455, 5, 'E', 1, 'E1', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(456, 5, 'E', 2, 'E2', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(457, 5, 'E', 3, 'E3', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(458, 5, 'E', 4, 'E4', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(459, 5, 'E', 5, 'E5', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(460, 5, 'E', 6, 'E6', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(461, 5, 'E', 7, 'E7', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(462, 5, 'E', 8, 'E8', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(463, 6, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(464, 6, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(465, 6, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(466, 6, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(467, 6, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(468, 6, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(469, 6, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(470, 6, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(471, 6, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(472, 6, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(473, 6, 'A', 11, 'A11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(474, 6, 'A', 12, 'A12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(475, 6, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(476, 6, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(477, 6, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(478, 6, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(479, 6, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(480, 6, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(481, 6, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(482, 6, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(483, 6, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(484, 6, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(485, 6, 'B', 11, 'B11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(486, 6, 'B', 12, 'B12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(487, 6, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(488, 6, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(489, 6, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(490, 6, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(491, 6, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(492, 6, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(493, 6, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(494, 6, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(495, 6, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(496, 6, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(497, 6, 'C', 11, 'C11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(498, 6, 'C', 12, 'C12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(499, 6, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(500, 6, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(501, 6, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(502, 6, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(503, 6, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(504, 6, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(505, 6, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(506, 6, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(507, 6, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(508, 6, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(509, 6, 'D', 11, 'D11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(510, 6, 'D', 12, 'D12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(511, 6, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(512, 6, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(513, 6, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(514, 6, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(515, 6, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(516, 6, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(517, 6, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(518, 6, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(519, 6, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(520, 6, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(521, 6, 'E', 11, 'E11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(522, 6, 'E', 12, 'E12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(523, 6, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(524, 6, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(525, 6, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(526, 6, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(527, 6, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(528, 6, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(529, 6, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(530, 6, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(531, 6, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(532, 6, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(533, 6, 'F', 11, 'F11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(534, 6, 'F', 12, 'F12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(535, 6, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(536, 6, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(537, 6, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(538, 6, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(539, 6, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(540, 6, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(541, 6, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(542, 6, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(543, 6, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(544, 6, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(545, 6, 'G', 11, 'G11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(546, 6, 'G', 12, 'G12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(547, 6, 'H', 1, 'H1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(548, 6, 'H', 2, 'H2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(549, 6, 'H', 3, 'H3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(550, 6, 'H', 4, 'H4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(551, 6, 'H', 5, 'H5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(552, 6, 'H', 6, 'H6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(553, 6, 'H', 7, 'H7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(554, 6, 'H', 8, 'H8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(555, 6, 'H', 9, 'H9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(556, 6, 'H', 10, 'H10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(557, 6, 'H', 11, 'H11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(558, 6, 'H', 12, 'H12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(559, 7, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(560, 7, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(561, 7, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(562, 7, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(563, 7, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(564, 7, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(565, 7, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(566, 7, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(567, 7, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(568, 7, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(569, 7, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(570, 7, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(571, 7, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(572, 7, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(573, 7, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(574, 7, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(575, 7, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(576, 7, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(577, 7, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(578, 7, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(579, 7, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(580, 7, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(581, 7, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(582, 7, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(583, 7, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(584, 7, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(585, 7, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(586, 7, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(587, 7, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(588, 7, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(589, 7, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(590, 7, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(591, 7, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(592, 7, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(593, 7, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(594, 7, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(595, 7, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(596, 7, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(597, 7, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(598, 7, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(599, 7, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(600, 7, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(601, 7, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(602, 7, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(603, 7, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(604, 7, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(605, 7, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(606, 7, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(607, 7, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26');
INSERT INTO `seats` (`id`, `studio_id`, `row_label`, `seat_number`, `code`, `type`, `is_active`, `created_at`, `updated_at`) VALUES
(608, 7, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(609, 7, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(610, 7, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(611, 7, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(612, 7, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(613, 7, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(614, 7, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(615, 7, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(616, 7, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(617, 7, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(618, 7, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(619, 7, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(620, 7, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(621, 7, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(622, 7, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(623, 7, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(624, 7, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(625, 7, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(626, 7, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(627, 7, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(628, 7, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(629, 8, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(630, 8, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(631, 8, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(632, 8, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(633, 8, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(634, 8, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(635, 8, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(636, 8, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(637, 8, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(638, 8, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(639, 8, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(640, 8, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(641, 8, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(642, 8, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(643, 8, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(644, 8, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(645, 8, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(646, 8, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(647, 8, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(648, 8, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(649, 8, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(650, 8, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(651, 8, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(652, 8, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(653, 8, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(654, 8, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(655, 8, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(656, 8, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(657, 8, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(658, 8, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(659, 8, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(660, 8, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(661, 8, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(662, 8, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(663, 8, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(664, 8, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(665, 8, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(666, 8, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(667, 8, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(668, 8, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(669, 8, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(670, 8, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(671, 8, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(672, 8, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(673, 8, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(674, 8, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(675, 8, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(676, 8, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(677, 8, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(678, 8, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(679, 8, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(680, 8, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(681, 8, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(682, 8, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(683, 8, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(684, 8, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(685, 8, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(686, 8, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(687, 8, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(688, 8, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(689, 8, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(690, 8, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(691, 8, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(692, 8, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(693, 8, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(694, 8, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(695, 8, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(696, 8, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(697, 8, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(698, 8, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(699, 9, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(700, 9, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(701, 9, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(702, 9, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(703, 9, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(704, 9, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(705, 9, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(706, 9, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(707, 9, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(708, 9, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(709, 9, 'A', 11, 'A11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(710, 9, 'A', 12, 'A12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(711, 9, 'A', 13, 'A13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(712, 9, 'A', 14, 'A14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(713, 9, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(714, 9, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(715, 9, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(716, 9, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(717, 9, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(718, 9, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(719, 9, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(720, 9, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(721, 9, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(722, 9, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(723, 9, 'B', 11, 'B11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(724, 9, 'B', 12, 'B12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(725, 9, 'B', 13, 'B13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(726, 9, 'B', 14, 'B14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(727, 9, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(728, 9, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(729, 9, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(730, 9, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(731, 9, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(732, 9, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(733, 9, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(734, 9, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(735, 9, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(736, 9, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(737, 9, 'C', 11, 'C11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(738, 9, 'C', 12, 'C12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(739, 9, 'C', 13, 'C13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(740, 9, 'C', 14, 'C14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(741, 9, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(742, 9, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(743, 9, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(744, 9, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(745, 9, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(746, 9, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(747, 9, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(748, 9, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(749, 9, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(750, 9, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(751, 9, 'D', 11, 'D11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(752, 9, 'D', 12, 'D12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(753, 9, 'D', 13, 'D13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(754, 9, 'D', 14, 'D14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(755, 9, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(756, 9, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(757, 9, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(758, 9, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(759, 9, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(760, 9, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(761, 9, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(762, 9, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(763, 9, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(764, 9, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(765, 9, 'E', 11, 'E11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(766, 9, 'E', 12, 'E12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(767, 9, 'E', 13, 'E13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(768, 9, 'E', 14, 'E14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(769, 9, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(770, 9, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(771, 9, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(772, 9, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(773, 9, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(774, 9, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(775, 9, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(776, 9, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(777, 9, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(778, 9, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(779, 9, 'F', 11, 'F11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(780, 9, 'F', 12, 'F12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(781, 9, 'F', 13, 'F13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(782, 9, 'F', 14, 'F14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(783, 9, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(784, 9, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(785, 9, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(786, 9, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(787, 9, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(788, 9, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(789, 9, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(790, 9, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(791, 9, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(792, 9, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(793, 9, 'G', 11, 'G11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(794, 9, 'G', 12, 'G12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(795, 9, 'G', 13, 'G13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(796, 9, 'G', 14, 'G14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(797, 9, 'H', 1, 'H1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(798, 9, 'H', 2, 'H2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(799, 9, 'H', 3, 'H3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(800, 9, 'H', 4, 'H4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(801, 9, 'H', 5, 'H5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(802, 9, 'H', 6, 'H6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(803, 9, 'H', 7, 'H7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(804, 9, 'H', 8, 'H8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(805, 9, 'H', 9, 'H9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(806, 9, 'H', 10, 'H10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(807, 9, 'H', 11, 'H11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(808, 9, 'H', 12, 'H12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(809, 9, 'H', 13, 'H13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(810, 9, 'H', 14, 'H14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(811, 9, 'I', 1, 'I1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(812, 9, 'I', 2, 'I2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(813, 9, 'I', 3, 'I3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(814, 9, 'I', 4, 'I4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(815, 9, 'I', 5, 'I5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(816, 9, 'I', 6, 'I6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(817, 9, 'I', 7, 'I7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(818, 9, 'I', 8, 'I8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(819, 9, 'I', 9, 'I9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(820, 9, 'I', 10, 'I10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(821, 9, 'I', 11, 'I11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(822, 9, 'I', 12, 'I12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(823, 9, 'I', 13, 'I13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(824, 9, 'I', 14, 'I14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(825, 9, 'J', 1, 'J1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(826, 9, 'J', 2, 'J2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(827, 9, 'J', 3, 'J3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(828, 9, 'J', 4, 'J4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(829, 9, 'J', 5, 'J5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(830, 9, 'J', 6, 'J6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(831, 9, 'J', 7, 'J7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(832, 9, 'J', 8, 'J8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(833, 9, 'J', 9, 'J9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(834, 9, 'J', 10, 'J10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(835, 9, 'J', 11, 'J11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(836, 9, 'J', 12, 'J12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(837, 9, 'J', 13, 'J13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(838, 9, 'J', 14, 'J14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(839, 10, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(840, 10, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(841, 10, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(842, 10, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(843, 10, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(844, 10, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(845, 10, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(846, 10, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(847, 10, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(848, 10, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(849, 10, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(850, 10, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(851, 10, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(852, 10, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(853, 10, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(854, 10, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(855, 10, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(856, 10, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(857, 10, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(858, 10, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(859, 10, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(860, 10, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(861, 10, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(862, 10, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(863, 10, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(864, 10, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(865, 10, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(866, 10, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(867, 10, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(868, 10, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(869, 10, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(870, 10, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(871, 10, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(872, 10, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(873, 10, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(874, 10, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(875, 10, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(876, 10, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(877, 10, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(878, 10, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(879, 10, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(880, 10, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(881, 10, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(882, 10, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(883, 10, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(884, 10, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(885, 10, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(886, 10, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(887, 10, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(888, 10, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(889, 10, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(890, 10, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(891, 10, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(892, 10, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(893, 10, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(894, 10, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(895, 10, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(896, 10, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(897, 10, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(898, 10, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(899, 10, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(900, 10, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(901, 10, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(902, 10, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(903, 10, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(904, 10, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(905, 10, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(906, 10, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(907, 10, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(908, 10, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(909, 10, 'H', 1, 'H1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(910, 10, 'H', 2, 'H2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(911, 10, 'H', 3, 'H3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(912, 10, 'H', 4, 'H4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(913, 10, 'H', 5, 'H5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(914, 10, 'H', 6, 'H6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(915, 10, 'H', 7, 'H7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(916, 10, 'H', 8, 'H8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(917, 10, 'H', 9, 'H9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(918, 10, 'H', 10, 'H10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(919, 11, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(920, 11, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(921, 11, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(922, 11, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(923, 11, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(924, 11, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(925, 11, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(926, 11, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(927, 11, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(928, 11, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(929, 11, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(930, 11, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(931, 11, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(932, 11, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(933, 11, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(934, 11, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(935, 11, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(936, 11, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(937, 11, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(938, 11, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(939, 11, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(940, 11, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(941, 11, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(942, 11, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(943, 11, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(944, 11, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(945, 11, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(946, 11, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(947, 11, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(948, 11, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(949, 11, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(950, 11, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(951, 11, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(952, 11, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(953, 11, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(954, 11, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(955, 11, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(956, 11, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(957, 11, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(958, 11, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(959, 11, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(960, 11, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(961, 11, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(962, 11, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(963, 11, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(964, 11, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(965, 11, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(966, 11, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(967, 11, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(968, 11, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(969, 11, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(970, 11, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(971, 11, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(972, 11, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(973, 11, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(974, 11, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(975, 11, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(976, 11, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(977, 11, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(978, 11, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(979, 11, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(980, 11, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(981, 11, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(982, 11, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(983, 11, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(984, 11, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(985, 11, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(986, 11, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(987, 11, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(988, 11, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(989, 12, 'A', 1, 'A1', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(990, 12, 'A', 2, 'A2', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(991, 12, 'A', 3, 'A3', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(992, 12, 'A', 4, 'A4', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(993, 12, 'A', 5, 'A5', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(994, 12, 'A', 6, 'A6', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(995, 12, 'B', 1, 'B1', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(996, 12, 'B', 2, 'B2', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(997, 12, 'B', 3, 'B3', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(998, 12, 'B', 4, 'B4', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(999, 12, 'B', 5, 'B5', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1000, 12, 'B', 6, 'B6', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1001, 12, 'C', 1, 'C1', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1002, 12, 'C', 2, 'C2', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1003, 12, 'C', 3, 'C3', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1004, 12, 'C', 4, 'C4', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1005, 12, 'C', 5, 'C5', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1006, 12, 'C', 6, 'C6', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1007, 12, 'D', 1, 'D1', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1008, 12, 'D', 2, 'D2', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1009, 12, 'D', 3, 'D3', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1010, 12, 'D', 4, 'D4', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1011, 12, 'D', 5, 'D5', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1012, 12, 'D', 6, 'D6', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1013, 13, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1014, 13, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1015, 13, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1016, 13, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1017, 13, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1018, 13, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1019, 13, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1020, 13, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1021, 13, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1022, 13, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1023, 13, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1024, 13, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1025, 13, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1026, 13, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1027, 13, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1028, 13, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1029, 13, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1030, 13, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1031, 13, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1032, 13, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1033, 13, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1034, 13, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1035, 13, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1036, 13, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1037, 13, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1038, 13, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1039, 13, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1040, 13, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1041, 13, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1042, 13, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1043, 13, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1044, 13, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1045, 13, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1046, 13, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1047, 13, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1048, 13, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1049, 13, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1050, 13, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1051, 13, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1052, 13, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1053, 13, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1054, 13, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1055, 13, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1056, 13, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1057, 13, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1058, 13, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1059, 13, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1060, 13, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1061, 13, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1062, 13, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1063, 13, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1064, 13, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1065, 13, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1066, 13, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1067, 13, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1068, 13, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1069, 13, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1070, 13, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1071, 13, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1072, 13, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1073, 13, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1074, 13, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1075, 13, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1076, 13, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1077, 13, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1078, 13, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1079, 13, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1080, 13, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1081, 13, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1082, 13, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1083, 13, 'H', 1, 'H1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1084, 13, 'H', 2, 'H2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1085, 13, 'H', 3, 'H3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1086, 13, 'H', 4, 'H4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1087, 13, 'H', 5, 'H5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1088, 13, 'H', 6, 'H6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1089, 13, 'H', 7, 'H7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1090, 13, 'H', 8, 'H8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1091, 13, 'H', 9, 'H9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1092, 13, 'H', 10, 'H10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1093, 14, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1094, 14, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1095, 14, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1096, 14, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1097, 14, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1098, 14, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1099, 14, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1100, 14, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1101, 14, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1102, 14, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1103, 14, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1104, 14, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1105, 14, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1106, 14, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1107, 14, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1108, 14, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1109, 14, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1110, 14, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1111, 14, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1112, 14, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1113, 14, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1114, 14, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1115, 14, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1116, 14, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1117, 14, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1118, 14, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1119, 14, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1120, 14, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1121, 14, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1122, 14, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1123, 14, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1124, 14, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1125, 14, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1126, 14, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1127, 14, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1128, 14, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1129, 14, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1130, 14, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1131, 14, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1132, 14, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1133, 14, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1134, 14, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1135, 14, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1136, 14, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1137, 14, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1138, 14, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1139, 14, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1140, 14, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1141, 14, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1142, 14, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1143, 14, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1144, 14, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1145, 14, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1146, 14, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1147, 14, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1148, 14, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1149, 14, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1150, 14, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1151, 14, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1152, 14, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1153, 14, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1154, 14, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1155, 14, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1156, 14, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1157, 14, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1158, 14, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1159, 14, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1160, 14, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1161, 14, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1162, 14, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1163, 15, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1164, 15, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1165, 15, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1166, 15, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1167, 15, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1168, 15, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1169, 15, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1170, 15, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1171, 15, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1172, 15, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1173, 15, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1174, 15, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1175, 15, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1176, 15, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1177, 15, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1178, 15, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1179, 15, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1180, 15, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1181, 15, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1182, 15, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1183, 15, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1184, 15, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1185, 15, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1186, 15, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1187, 15, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1188, 15, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1189, 15, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1190, 15, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1191, 15, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1192, 15, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1193, 15, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1194, 15, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1195, 15, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1196, 15, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1197, 15, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1198, 15, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1199, 15, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1200, 15, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1201, 15, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1202, 15, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1203, 15, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1204, 15, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1205, 15, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1206, 15, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1207, 15, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26');
INSERT INTO `seats` (`id`, `studio_id`, `row_label`, `seat_number`, `code`, `type`, `is_active`, `created_at`, `updated_at`) VALUES
(1208, 15, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1209, 15, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1210, 15, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1211, 16, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1212, 16, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1213, 16, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1214, 16, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1215, 16, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1216, 16, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1217, 16, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1218, 16, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1219, 16, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1220, 16, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1221, 16, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1222, 16, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1223, 16, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1224, 16, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1225, 16, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1226, 16, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1227, 16, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1228, 16, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1229, 16, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1230, 16, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1231, 16, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1232, 16, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1233, 16, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1234, 16, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1235, 16, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1236, 16, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1237, 16, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1238, 16, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1239, 16, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1240, 16, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1241, 16, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1242, 16, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1243, 16, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1244, 16, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1245, 16, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1246, 16, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1247, 16, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1248, 16, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1249, 16, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1250, 16, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1251, 16, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1252, 16, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1253, 16, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1254, 16, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1255, 16, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1256, 16, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1257, 16, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1258, 16, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1259, 16, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1260, 16, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1261, 16, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1262, 16, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1263, 16, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1264, 16, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1265, 16, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1266, 16, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1267, 16, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1268, 16, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1269, 16, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1270, 16, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1271, 16, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1272, 16, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1273, 16, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1274, 16, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1275, 16, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1276, 16, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1277, 16, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1278, 16, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1279, 16, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1280, 16, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1281, 17, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1282, 17, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1283, 17, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1284, 17, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1285, 17, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1286, 17, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1287, 17, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1288, 17, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1289, 17, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1290, 17, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1291, 17, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1292, 17, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1293, 17, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1294, 17, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1295, 17, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1296, 17, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1297, 17, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1298, 17, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1299, 17, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1300, 17, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1301, 17, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1302, 17, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1303, 17, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1304, 17, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1305, 17, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1306, 17, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1307, 17, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1308, 17, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1309, 17, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1310, 17, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1311, 17, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1312, 17, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1313, 17, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1314, 17, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1315, 17, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1316, 17, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1317, 17, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1318, 17, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1319, 17, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1320, 17, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1321, 17, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1322, 17, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1323, 17, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1324, 17, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1325, 17, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1326, 17, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1327, 17, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1328, 17, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1329, 17, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1330, 17, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1331, 17, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1332, 17, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1333, 17, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1334, 17, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1335, 17, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1336, 17, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1337, 17, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1338, 17, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1339, 17, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1340, 17, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1341, 17, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1342, 17, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1343, 17, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1344, 17, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1345, 17, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1346, 17, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1347, 17, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1348, 17, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1349, 17, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1350, 17, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1351, 18, 'A', 1, 'A1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1352, 18, 'A', 2, 'A2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1353, 18, 'A', 3, 'A3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1354, 18, 'A', 4, 'A4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1355, 18, 'A', 5, 'A5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1356, 18, 'A', 6, 'A6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1357, 18, 'A', 7, 'A7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1358, 18, 'A', 8, 'A8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1359, 18, 'A', 9, 'A9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1360, 18, 'A', 10, 'A10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1361, 18, 'A', 11, 'A11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1362, 18, 'A', 12, 'A12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1363, 18, 'A', 13, 'A13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1364, 18, 'A', 14, 'A14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1365, 18, 'B', 1, 'B1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1366, 18, 'B', 2, 'B2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1367, 18, 'B', 3, 'B3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1368, 18, 'B', 4, 'B4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1369, 18, 'B', 5, 'B5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1370, 18, 'B', 6, 'B6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1371, 18, 'B', 7, 'B7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1372, 18, 'B', 8, 'B8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1373, 18, 'B', 9, 'B9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1374, 18, 'B', 10, 'B10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1375, 18, 'B', 11, 'B11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1376, 18, 'B', 12, 'B12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1377, 18, 'B', 13, 'B13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1378, 18, 'B', 14, 'B14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1379, 18, 'C', 1, 'C1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1380, 18, 'C', 2, 'C2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1381, 18, 'C', 3, 'C3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1382, 18, 'C', 4, 'C4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1383, 18, 'C', 5, 'C5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1384, 18, 'C', 6, 'C6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1385, 18, 'C', 7, 'C7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1386, 18, 'C', 8, 'C8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1387, 18, 'C', 9, 'C9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1388, 18, 'C', 10, 'C10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1389, 18, 'C', 11, 'C11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1390, 18, 'C', 12, 'C12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1391, 18, 'C', 13, 'C13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1392, 18, 'C', 14, 'C14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1393, 18, 'D', 1, 'D1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1394, 18, 'D', 2, 'D2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1395, 18, 'D', 3, 'D3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1396, 18, 'D', 4, 'D4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1397, 18, 'D', 5, 'D5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1398, 18, 'D', 6, 'D6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1399, 18, 'D', 7, 'D7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1400, 18, 'D', 8, 'D8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1401, 18, 'D', 9, 'D9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1402, 18, 'D', 10, 'D10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1403, 18, 'D', 11, 'D11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1404, 18, 'D', 12, 'D12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1405, 18, 'D', 13, 'D13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1406, 18, 'D', 14, 'D14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1407, 18, 'E', 1, 'E1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1408, 18, 'E', 2, 'E2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1409, 18, 'E', 3, 'E3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1410, 18, 'E', 4, 'E4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1411, 18, 'E', 5, 'E5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1412, 18, 'E', 6, 'E6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1413, 18, 'E', 7, 'E7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1414, 18, 'E', 8, 'E8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1415, 18, 'E', 9, 'E9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1416, 18, 'E', 10, 'E10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1417, 18, 'E', 11, 'E11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1418, 18, 'E', 12, 'E12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1419, 18, 'E', 13, 'E13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1420, 18, 'E', 14, 'E14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1421, 18, 'F', 1, 'F1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1422, 18, 'F', 2, 'F2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1423, 18, 'F', 3, 'F3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1424, 18, 'F', 4, 'F4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1425, 18, 'F', 5, 'F5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1426, 18, 'F', 6, 'F6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1427, 18, 'F', 7, 'F7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1428, 18, 'F', 8, 'F8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1429, 18, 'F', 9, 'F9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1430, 18, 'F', 10, 'F10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1431, 18, 'F', 11, 'F11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1432, 18, 'F', 12, 'F12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1433, 18, 'F', 13, 'F13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1434, 18, 'F', 14, 'F14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1435, 18, 'G', 1, 'G1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1436, 18, 'G', 2, 'G2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1437, 18, 'G', 3, 'G3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1438, 18, 'G', 4, 'G4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1439, 18, 'G', 5, 'G5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1440, 18, 'G', 6, 'G6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1441, 18, 'G', 7, 'G7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1442, 18, 'G', 8, 'G8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1443, 18, 'G', 9, 'G9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1444, 18, 'G', 10, 'G10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1445, 18, 'G', 11, 'G11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1446, 18, 'G', 12, 'G12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1447, 18, 'G', 13, 'G13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1448, 18, 'G', 14, 'G14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1449, 18, 'H', 1, 'H1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1450, 18, 'H', 2, 'H2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1451, 18, 'H', 3, 'H3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1452, 18, 'H', 4, 'H4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1453, 18, 'H', 5, 'H5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1454, 18, 'H', 6, 'H6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1455, 18, 'H', 7, 'H7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1456, 18, 'H', 8, 'H8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1457, 18, 'H', 9, 'H9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1458, 18, 'H', 10, 'H10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1459, 18, 'H', 11, 'H11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1460, 18, 'H', 12, 'H12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1461, 18, 'H', 13, 'H13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1462, 18, 'H', 14, 'H14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1463, 18, 'I', 1, 'I1', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1464, 18, 'I', 2, 'I2', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1465, 18, 'I', 3, 'I3', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1466, 18, 'I', 4, 'I4', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1467, 18, 'I', 5, 'I5', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1468, 18, 'I', 6, 'I6', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1469, 18, 'I', 7, 'I7', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1470, 18, 'I', 8, 'I8', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1471, 18, 'I', 9, 'I9', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1472, 18, 'I', 10, 'I10', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1473, 18, 'I', 11, 'I11', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1474, 18, 'I', 12, 'I12', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1475, 18, 'I', 13, 'I13', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1476, 18, 'I', 14, 'I14', 'regular', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1477, 19, 'A', 1, 'A1', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1478, 19, 'A', 2, 'A2', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1479, 19, 'A', 3, 'A3', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1480, 19, 'A', 4, 'A4', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1481, 19, 'A', 5, 'A5', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1482, 19, 'A', 6, 'A6', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1483, 19, 'B', 1, 'B1', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1484, 19, 'B', 2, 'B2', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1485, 19, 'B', 3, 'B3', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1486, 19, 'B', 4, 'B4', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1487, 19, 'B', 5, 'B5', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1488, 19, 'B', 6, 'B6', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1489, 19, 'C', 1, 'C1', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1490, 19, 'C', 2, 'C2', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1491, 19, 'C', 3, 'C3', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1492, 19, 'C', 4, 'C4', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1493, 19, 'C', 5, 'C5', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1494, 19, 'C', 6, 'C6', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1495, 19, 'D', 1, 'D1', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1496, 19, 'D', 2, 'D2', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1497, 19, 'D', 3, 'D3', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1498, 19, 'D', 4, 'D4', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1499, 19, 'D', 5, 'D5', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(1500, 19, 'D', 6, 'D6', 'vip', 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26');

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

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('jMTu71CVG4kV12aeWHPoezg0376vEJ8UD4ivl4sV', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJCWTRyeW4xbGp0UGhCM00yUTlkakpZbW1ZNFN6S0VPemNGOG5UYjRsIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL21vdmllc1wvNTciLCJyb3V0ZSI6Im1vdmllcy5zaG93In0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxLCJwYXNzd29yZF9oYXNoX3dlYiI6IjE0YmE0MzliNzUwZGE4Y2U1MDMwNzBlMDE0ZjAxYjZkYTcwYzIzYmIzNGZmYWI4NGZmYzI3MDQ1MjE4YzQxNTciLCJ0YWJsZXMiOnsiN2Y0ODc4YTA3N2FlNmRkZmE1NWNjNDk4ODA0NzdmODVfY29sdW1ucyI6W3sidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJwb3N0ZXIiLCJsYWJlbCI6IlBvc3RlciIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJ0aXRsZSIsImxhYmVsIjoiSnVkdWwgRmlsbSIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJnZW5yZSIsImxhYmVsIjoiR2VucmUiLCJpc0hpZGRlbiI6ZmFsc2UsImlzVG9nZ2xlZCI6dHJ1ZSwiaXNUb2dnbGVhYmxlIjpmYWxzZSwiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjpudWxsfSx7InR5cGUiOiJjb2x1bW4iLCJuYW1lIjoicmVsZWFzZV9kYXRlIiwibGFiZWwiOiJUYW5nZ2FsIFJpbGlzIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6InN0YXR1cyIsImxhYmVsIjoiU3RhdHVzIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH1dLCJjNzQxMGE3YTQwYmZhZDRjM2MwYTQzMTIxMzZlM2QxYV9jb2x1bW5zIjpbeyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6InRpdGxlIiwibGFiZWwiOiJUaXRsZSIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJnZW5yZSIsImxhYmVsIjoiR2VucmUiLCJpc0hpZGRlbiI6ZmFsc2UsImlzVG9nZ2xlZCI6dHJ1ZSwiaXNUb2dnbGVhYmxlIjpmYWxzZSwiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjpudWxsfSx7InR5cGUiOiJjb2x1bW4iLCJuYW1lIjoiZGlyZWN0b3IiLCJsYWJlbCI6IkRpcmVjdG9yIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6ImNhc3QiLCJsYWJlbCI6IkNhc3QiLCJpc0hpZGRlbiI6ZmFsc2UsImlzVG9nZ2xlZCI6dHJ1ZSwiaXNUb2dnbGVhYmxlIjpmYWxzZSwiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjpudWxsfSx7InR5cGUiOiJjb2x1bW4iLCJuYW1lIjoiZHVyYXRpb24iLCJsYWJlbCI6IkR1cmF0aW9uIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6InBvc3RlciIsImxhYmVsIjoiUG9zdGVyIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6ImJhbm5lciIsImxhYmVsIjoiQmFubmVyIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6InRyYWlsZXJfdXJsIiwibGFiZWwiOiJUcmFpbGVyIHVybCIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJyYXRpbmciLCJsYWJlbCI6IlJhdGluZyIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJyZWxlYXNlX2RhdGUiLCJsYWJlbCI6IlJlbGVhc2UgZGF0ZSIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJzdGF0dXMiLCJsYWJlbCI6IlN0YXR1cyIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJhZ2VfcmF0aW5nIiwibGFiZWwiOiJBZ2UgcmF0aW5nIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6ImNyZWF0ZWRfYXQiLCJsYWJlbCI6IkNyZWF0ZWQgYXQiLCJpc0hpZGRlbiI6ZmFsc2UsImlzVG9nZ2xlZCI6ZmFsc2UsImlzVG9nZ2xlYWJsZSI6dHJ1ZSwiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0Ijp0cnVlfSx7InR5cGUiOiJjb2x1bW4iLCJuYW1lIjoidXBkYXRlZF9hdCIsImxhYmVsIjoiVXBkYXRlZCBhdCIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjpmYWxzZSwiaXNUb2dnbGVhYmxlIjp0cnVlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOnRydWV9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJkZWxldGVkX2F0IiwibGFiZWwiOiJEZWxldGVkIGF0IiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOmZhbHNlLCJpc1RvZ2dsZWFibGUiOnRydWUsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6dHJ1ZX1dLCIwM2E0NGQ4YWRkOGJhODQ3ZGMwM2UzMTE5OTMzNDI1Y19jb2x1bW5zIjpbeyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6Im1vdmllLnRpdGxlIiwibGFiZWwiOiJNb3ZpZSIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJzdHVkaW8ubmFtZSIsImxhYmVsIjoiU3R1ZGlvIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6InNob3dfZGF0ZSIsImxhYmVsIjoiU2hvdyBkYXRlIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6InNob3dfdGltZSIsImxhYmVsIjoiU2hvdyB0aW1lIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6InByaWNlX3dlZWtkYXkiLCJsYWJlbCI6IlByaWNlIHdlZWtkYXkiLCJpc0hpZGRlbiI6ZmFsc2UsImlzVG9nZ2xlZCI6dHJ1ZSwiaXNUb2dnbGVhYmxlIjpmYWxzZSwiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjpudWxsfSx7InR5cGUiOiJjb2x1bW4iLCJuYW1lIjoicHJpY2Vfd2Vla2VuZCIsImxhYmVsIjoiUHJpY2Ugd2Vla2VuZCIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJpc19hY3RpdmUiLCJsYWJlbCI6IklzIGFjdGl2ZSIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJjcmVhdGVkX2F0IiwibGFiZWwiOiJDcmVhdGVkIGF0IiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOmZhbHNlLCJpc1RvZ2dsZWFibGUiOnRydWUsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6dHJ1ZX0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6InVwZGF0ZWRfYXQiLCJsYWJlbCI6IlVwZGF0ZWQgYXQiLCJpc0hpZGRlbiI6ZmFsc2UsImlzVG9nZ2xlZCI6ZmFsc2UsImlzVG9nZ2xlYWJsZSI6dHJ1ZSwiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0Ijp0cnVlfSx7InR5cGUiOiJjb2x1bW4iLCJuYW1lIjoiZGVsZXRlZF9hdCIsImxhYmVsIjoiRGVsZXRlZCBhdCIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjpmYWxzZSwiaXNUb2dnbGVhYmxlIjp0cnVlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOnRydWV9XSwiZTY0NDgzM2Y0ZTRlMDg3MTIzMTVkYTcxYjMzZmFjZDJfY29sdW1ucyI6W3sidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJuYW1lIiwibGFiZWwiOiJOYW1lIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6ImVtYWlsIiwibGFiZWwiOiJFbWFpbCBhZGRyZXNzIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6ImVtYWlsX3ZlcmlmaWVkX2F0IiwibGFiZWwiOiJFbWFpbCB2ZXJpZmllZCBhdCIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJyb2xlIiwibGFiZWwiOiJSb2xlIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6InBob25lIiwibGFiZWwiOiJQaG9uZSIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJhdmF0YXIiLCJsYWJlbCI6IkF2YXRhciIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJjcmVhdGVkX2F0IiwibGFiZWwiOiJDcmVhdGVkIGF0IiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOmZhbHNlLCJpc1RvZ2dsZWFibGUiOnRydWUsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6dHJ1ZX0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6InVwZGF0ZWRfYXQiLCJsYWJlbCI6IlVwZGF0ZWQgYXQiLCJpc0hpZGRlbiI6ZmFsc2UsImlzVG9nZ2xlZCI6ZmFsc2UsImlzVG9nZ2xlYWJsZSI6dHJ1ZSwiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0Ijp0cnVlfV19LCJmaWxhbWVudCI6W119', 1780583040);

-- --------------------------------------------------------

--
-- Table structure for table `studios`
--

CREATE TABLE `studios` (
  `id` bigint UNSIGNED NOT NULL,
  `cinema_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('regular','imax','vip') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'regular',
  `capacity` int NOT NULL,
  `rows` int NOT NULL DEFAULT '10',
  `cols` int NOT NULL DEFAULT '12',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `studios`
--

INSERT INTO `studios` (`id`, `cinema_id`, `name`, `type`, `capacity`, `rows`, `cols`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Studio 1', 'regular', 96, 8, 12, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(2, 1, 'Studio 2', 'regular', 96, 8, 12, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(3, 1, 'Studio 3', 'regular', 70, 7, 10, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(4, 1, 'IMAX Hall', 'imax', 160, 10, 16, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(5, 1, 'VIP Lounge', 'vip', 40, 5, 8, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(6, 2, 'Studio 1', 'regular', 96, 8, 12, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(7, 2, 'Studio 2', 'regular', 70, 7, 10, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(8, 2, 'Studio 3', 'regular', 70, 7, 10, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(9, 2, 'IMAX Theater', 'imax', 140, 10, 14, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(10, 3, 'Studio 1', 'regular', 80, 8, 10, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(11, 3, 'Studio 2', 'regular', 70, 7, 10, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(12, 3, 'VIP Cinema', 'vip', 24, 4, 6, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(13, 4, 'Studio 1', 'regular', 80, 8, 10, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(14, 4, 'Studio 2', 'regular', 70, 7, 10, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(15, 4, 'Studio 3', 'regular', 48, 6, 8, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(16, 5, 'Studio 1', 'regular', 70, 7, 10, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(17, 5, 'Studio 2', 'regular', 70, 7, 10, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(18, 5, 'IMAX Hall', 'imax', 126, 9, 14, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL),
(19, 5, 'VIP Suite', 'vip', 24, 4, 6, 1, '2026-04-18 10:58:26', '2026-04-18 10:58:26', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

CREATE TABLE `tickets` (
  `id` bigint UNSIGNED NOT NULL,
  `transaction_id` bigint UNSIGNED NOT NULL,
  `schedule_id` bigint UNSIGNED NOT NULL,
  `seat_id` bigint UNSIGNED NOT NULL,
  `price` int NOT NULL,
  `barcode` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`id`, `transaction_id`, `schedule_id`, `seat_id`, `price`, `barcode`, `created_at`, `updated_at`) VALUES
(5, 2, 330, 350, 35000, 'TKT-01934E6A586D', '2026-06-02 22:03:23', '2026-06-02 22:03:23'),
(6, 2, 330, 351, 35000, 'TKT-C77E0B052434', '2026-06-02 22:03:23', '2026-06-02 22:03:23'),
(7, 3, 330, 352, 35000, 'TKT-90883C63F718', '2026-06-02 22:04:26', '2026-06-02 22:04:26'),
(8, 3, 330, 369, 35000, 'TKT-67E60A517395', '2026-06-02 22:04:26', '2026-06-02 22:04:26'),
(9, 4, 330, 379, 35000, 'TKT-B1BDA6F9624D', '2026-06-02 22:08:33', '2026-06-02 22:08:33'),
(10, 5, 330, 317, 35000, 'TKT-923279697F2E', '2026-06-03 04:50:33', '2026-06-03 04:50:33'),
(11, 5, 330, 318, 35000, 'TKT-D28240918A78', '2026-06-03 04:50:33', '2026-06-03 04:50:33'),
(12, 6, 330, 338, 35000, 'TKT-16580BE365E7', '2026-06-03 04:56:14', '2026-06-03 04:56:14'),
(13, 7, 330, 273, 35000, 'TKT-592B4AB33455', '2026-06-03 05:02:21', '2026-06-03 05:02:21'),
(14, 8, 330, 274, 35000, 'TKT-AA0084BCAC49', '2026-06-03 05:03:54', '2026-06-03 05:03:54'),
(15, 9, 330, 354, 35000, 'TKT-587FE5395D98', '2026-06-03 05:11:07', '2026-06-03 05:11:07'),
(16, 10, 330, 370, 35000, 'TKT-AAC2D2BE9401', '2026-06-03 05:13:07', '2026-06-03 05:13:07'),
(17, 11, 330, 263, 35000, 'TKT-0DB9F7D871B8', '2026-06-03 05:15:50', '2026-06-03 05:15:50'),
(18, 11, 330, 264, 35000, 'TKT-5093D48C4D37', '2026-06-03 05:15:50', '2026-06-03 05:15:50'),
(19, 11, 330, 265, 35000, 'TKT-8AA5CD155019', '2026-06-03 05:15:50', '2026-06-03 05:15:50'),
(20, 11, 330, 266, 35000, 'TKT-0C56754D3577', '2026-06-03 05:15:50', '2026-06-03 05:15:50'),
(21, 11, 330, 267, 35000, 'TKT-3280559AF087', '2026-06-03 05:15:50', '2026-06-03 05:15:50');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `voucher_id` bigint UNSIGNED DEFAULT NULL,
  `invoice_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total` int NOT NULL,
  `discount` int NOT NULL DEFAULT '0',
  `grand_total` int NOT NULL,
  `status` enum('pending','paid','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `xendit_invoice_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `xendit_invoice_url` text COLLATE utf8mb4_unicode_ci,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `booking_code` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `voucher_id`, `invoice_number`, `total`, `discount`, `grand_total`, `status`, `xendit_invoice_id`, `xendit_invoice_url`, `payment_method`, `booking_code`, `paid_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 3, NULL, 'INV-20260419-04137', 160000, 0, 160000, 'pending', NULL, NULL, NULL, NULL, NULL, '2026-04-18 21:34:40', '2026-04-18 21:24:40', '2026-04-18 21:24:40'),
(2, 9, NULL, 'INV-20260603-8227D', 70000, 0, 70000, 'pending', NULL, NULL, NULL, NULL, NULL, '2026-06-02 22:13:23', '2026-06-02 22:03:23', '2026-06-02 22:03:23'),
(3, 9, NULL, 'INV-20260603-A912E', 70000, 0, 70000, 'pending', NULL, NULL, NULL, NULL, NULL, '2026-06-02 22:14:26', '2026-06-02 22:04:26', '2026-06-02 22:04:26'),
(4, 1, NULL, 'INV-20260603-37ACC', 35000, 0, 35000, 'paid', '6a1fb707e1a14a7a10060fdc', 'https://checkout-staging.xendit.co/web/6a1fb707e1a14a7a10060fdc', 'QRIS', '30511', '2026-06-02 22:12:29', NULL, '2026-06-02 22:08:33', '2026-06-02 22:12:29'),
(5, 10, NULL, 'INV-20260603-2BE03', 70000, 0, 70000, 'pending', '6a201512e1a14a7a1006bfa6', 'https://checkout-staging.xendit.co/web/6a201512e1a14a7a1006bfa6', NULL, NULL, NULL, '2026-06-03 05:00:33', '2026-06-03 04:50:33', '2026-06-03 04:50:43'),
(6, 10, NULL, 'INV-20260603-11A0C', 35000, 0, 35000, 'pending', '6a2016f0e1a14a7a1006c2ac', 'https://checkout-staging.xendit.co/web/6a2016f0e1a14a7a1006c2ac', NULL, NULL, NULL, '2026-06-03 05:06:14', '2026-06-03 04:56:14', '2026-06-03 04:58:41'),
(7, 9, NULL, 'INV-20260603-7B164', 35000, 0, 35000, 'paid', '6a2017d45a94e76df9c49d8a', 'https://checkout-staging.xendit.co/web/6a2017d45a94e76df9c49d8a', 'QR_CODE', '55064', '2026-06-03 05:10:56', NULL, '2026-06-03 05:02:21', '2026-06-03 05:10:56'),
(8, 9, NULL, 'INV-20260603-547D6', 35000, 0, 35000, 'paid', '6a20182f5a94e76df9c49e15', 'https://checkout-staging.xendit.co/web/6a20182f5a94e76df9c49e15', 'QR_CODE', '68156', '2026-06-03 05:04:42', NULL, '2026-06-03 05:03:54', '2026-06-03 05:04:42'),
(9, 9, NULL, 'INV-20260603-520F8', 35000, 0, 35000, 'paid', '6a2019e35a94e76df9c4a096', 'https://checkout-staging.xendit.co/web/6a2019e35a94e76df9c4a096', 'RETAIL_OUTLET', '14944', '2026-06-03 05:11:39', NULL, '2026-06-03 05:11:07', '2026-06-03 05:11:39'),
(10, 10, NULL, 'INV-20260603-27E1B', 35000, 0, 35000, 'paid', '6a201a84e1a14a7a1006c8f3', 'https://checkout-staging.xendit.co/web/6a201a84e1a14a7a1006c8f3', 'EWALLET', '64641', '2026-06-03 05:14:50', NULL, '2026-06-03 05:13:07', '2026-06-03 05:14:50'),
(11, 10, NULL, 'INV-20260603-A33F2', 175000, 0, 175000, 'pending', '6a201b00e1a14a7a1006c9e7', 'https://checkout-staging.xendit.co/web/6a201b00e1a14a7a1006c9e7', NULL, NULL, NULL, '2026-06-03 05:25:50', '2026-06-03 05:15:50', '2026-06-03 05:16:01');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('user','cinema_admin','cafe_admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `phone`, `avatar`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin Cinevora', 'admin@cinevora.com', '2026-04-18 10:58:24', '$2y$12$Sye0/fQ0ttAGcHMF/4syGOtNskyTS4UdeZwft3cOzQKvmwgGwN9NO', 'cinema_admin', '081234567890', NULL, NULL, '2026-04-18 10:58:24', '2026-04-18 10:58:24'),
(2, 'Cafe Staff', 'cafe@cinevora.com', '2026-04-18 10:58:24', '$2y$12$UVIZESyQSYDGHbd.rt1jn.QI58l/OQtOUn34.JzO0lkL0RmRW.mpS', 'cafe_admin', '081234567891', NULL, NULL, '2026-04-18 10:58:24', '2026-04-18 10:58:24'),
(3, 'Budi Santoso', 'budi@example.com', '2026-04-18 10:58:24', '$2y$12$XmcB4YSG1OGTiQ.1XLQTQeO8PMv9txNqN68c/Lw1CmUZvWJwApZna', 'user', '081200000001', NULL, NULL, '2026-04-18 10:58:25', '2026-04-18 10:58:25'),
(4, 'Siti Rahayu', 'siti@example.com', '2026-04-18 10:58:25', '$2y$12$iWRaMc6STrC2EwqR0iCfdOownzHLdR0C35nV7AMplDe3JrbsQdcB.', 'user', '081200000002', NULL, NULL, '2026-04-18 10:58:25', '2026-04-18 10:58:25'),
(5, 'Andi Pratama', 'andi@example.com', '2026-04-18 10:58:25', '$2y$12$6.aXLINfPNuR.NDMbgjmDOJDBuqoc6TeVitrYYDe5MnqLsrbMeP8K', 'user', '081200000003', NULL, NULL, '2026-04-18 10:58:25', '2026-04-18 10:58:25'),
(6, 'Dewi Lestari', 'dewi@example.com', '2026-04-18 10:58:25', '$2y$12$ke/Gw7cZie578MGr8GuxcOs2WXLbC3/rE2HyCiBTD64EMf936hd.2', 'user', '081200000004', NULL, NULL, '2026-04-18 10:58:25', '2026-04-18 10:58:25'),
(7, 'Rizky Fadillah', 'rizky@example.com', '2026-04-18 10:58:25', '$2y$12$hkbWlZs7CUaTSmJz3jQOqOoY45uWgSxM6MKgYwatlP6EDqA/01QWq', 'user', '081200000005', NULL, NULL, '2026-04-18 10:58:26', '2026-04-18 10:58:26'),
(8, 'Super Admin', 'superadmin@cinevora.com', NULL, '$2y$12$b8EO9VqtTs9LV7FCeL63x.KRn4E4aM3kXttbAdGsxFEV2HLxkh8aK', 'cinema_admin', '081234567899', NULL, NULL, '2026-06-02 18:17:29', '2026-06-02 18:17:29'),
(9, 'Abdullah Masykur', 'masykur6060@gmail.com', NULL, '$2y$12$NCqLuipsE1/1NDy4smoRCuWFb1/nT9zNewFxYWNA8Dxn8R8T/D4cW', 'user', NULL, NULL, NULL, '2026-06-02 22:03:04', '2026-06-02 22:03:04'),
(10, 'cesya', 'cesya@gmail.com', NULL, '$2y$12$MTvyaafhq1C0vQx2cNmilurSffRfQe6rz43oio1ksL6XCBbwzGv..', 'user', NULL, NULL, NULL, '2026-06-03 04:50:03', '2026-06-03 04:50:03');

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('percentage','fixed') COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` int NOT NULL,
  `target` enum('ticket','fnb','all') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'all',
  `quota` int NOT NULL,
  `used_count` int NOT NULL DEFAULT '0',
  `min_purchase` int NOT NULL DEFAULT '0',
  `max_discount` int DEFAULT NULL,
  `valid_from` date NOT NULL,
  `valid_until` date NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vouchers`
--

INSERT INTO `vouchers` (`id`, `code`, `description`, `type`, `value`, `target`, `quota`, `used_count`, `min_purchase`, `max_discount`, `valid_from`, `valid_until`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'NONTONHEMAT', 'Diskon 15% untuk pembelian tiket', 'percentage', 15, 'ticket', 100, 0, 50000, NULL, '2026-04-13', '2026-05-18', 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(2, 'MAKANGRATIS', 'Potongan Rp20.000 untuk pembelian F&B', 'fixed', 20000, 'fnb', 50, 0, 50000, NULL, '2026-04-15', '2026-05-02', 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(3, 'CINEVORA50', 'Diskon 50% maksimal Rp50.000 untuk semua pembelian', 'percentage', 50, 'all', 20, 0, 100000, NULL, '2026-04-18', '2026-04-25', 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL),
(4, 'WELCOMEBACK', 'Potongan Rp10.000 untuk semua pembelian', 'fixed', 10000, 'all', 200, 0, 30000, NULL, '2026-04-08', '2026-06-17', 1, '2026-04-18 10:58:27', '2026-04-18 10:58:27', NULL);

--
-- Indexes for dumped tables
--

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
-- Indexes for table `cafe_orders`
--
ALTER TABLE `cafe_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cafe_orders_transaction_id_foreign` (`transaction_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indexes for table `cinemas`
--
ALTER TABLE `cinemas`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_transaction_id_foreign` (`transaction_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indexes for table `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `schedules_movie_id_show_date_index` (`movie_id`,`show_date`),
  ADD KEY `schedules_studio_id_show_date_show_time_index` (`studio_id`,`show_date`,`show_time`);

--
-- Indexes for table `seats`
--
ALTER TABLE `seats`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `seats_studio_id_code_unique` (`studio_id`,`code`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `studios`
--
ALTER TABLE `studios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `studios_cinema_id_foreign` (`cinema_id`);

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tickets_barcode_unique` (`barcode`),
  ADD KEY `tickets_transaction_id_foreign` (`transaction_id`),
  ADD KEY `tickets_schedule_id_foreign` (`schedule_id`),
  ADD KEY `tickets_seat_id_foreign` (`seat_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transactions_invoice_number_unique` (`invoice_number`),
  ADD UNIQUE KEY `transactions_booking_code_unique` (`booking_code`),
  ADD KEY `transactions_voucher_id_foreign` (`voucher_id`),
  ADD KEY `transactions_user_id_status_index` (`user_id`,`status`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vouchers_code_unique` (`code`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cafe_orders`
--
ALTER TABLE `cafe_orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `cinemas`
--
ALTER TABLE `cinemas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `movies`
--
ALTER TABLE `movies`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `schedules`
--
ALTER TABLE `schedules`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=331;

--
-- AUTO_INCREMENT for table `seats`
--
ALTER TABLE `seats`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1501;

--
-- AUTO_INCREMENT for table `studios`
--
ALTER TABLE `studios`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cafe_orders`
--
ALTER TABLE `cafe_orders`
  ADD CONSTRAINT `cafe_orders_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `schedules`
--
ALTER TABLE `schedules`
  ADD CONSTRAINT `schedules_movie_id_foreign` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `schedules_studio_id_foreign` FOREIGN KEY (`studio_id`) REFERENCES `studios` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seats`
--
ALTER TABLE `seats`
  ADD CONSTRAINT `seats_studio_id_foreign` FOREIGN KEY (`studio_id`) REFERENCES `studios` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `studios`
--
ALTER TABLE `studios`
  ADD CONSTRAINT `studios_cinema_id_foreign` FOREIGN KEY (`cinema_id`) REFERENCES `cinemas` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `tickets_schedule_id_foreign` FOREIGN KEY (`schedule_id`) REFERENCES `schedules` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tickets_seat_id_foreign` FOREIGN KEY (`seat_id`) REFERENCES `seats` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tickets_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
