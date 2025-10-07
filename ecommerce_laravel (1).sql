-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 07, 2025 at 02:54 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ecommerce_laravel`
--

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
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` int(11) NOT NULL,
  `image` varchar(100) NOT NULL,
  `id_pro` int(11) NOT NULL,
  `id_client` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `total` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `name`, `price`, `image`, `id_pro`, `id_client`, `quantity`, `total`) VALUES
(27, 'Smart Watch', 1000, 'images/phpBCB0.tmp.jpg', 11, 11, 3, 3000),
(28, 'iphone', 29920, 'images\\3.jpg', 1, 19, 1, 0),
(29, 'cheamse', 193, 'images\\php32AF.tmp.jpg', 10, 11, 1, 193),
(30, 'rolex', 450, 'images\\phpC8E3.tmp.jpg', 6, 11, 1, 450),
(31, 'Air Bods', 200, 'images\\php43BF.tmp.jpg', 2, 11, 1, 200),
(32, 'iphone', 29920, 'images3.jpg', 1, 14, 1, 29920),
(33, 'Air Bods', 200, 'imagesphp43BF.tmp.jpg', 2, 14, 1, 200),
(34, 'casio watch', 300, 'imagesphp20BB.tmp.jpg', 5, 14, 1, 300);

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `name`, `image`) VALUES
(1, 'phones', 'images/3.jpg'),
(2, 'shoes', 'img/cat-img-2.jpg'),
(3, 'clothes', 'img/cat-img-1.jpg'),
(4, 'watches', 'img/cat-img-3.jpg'),
(5, 'electrons', 'img/cat-img-4.jpg'),
(6, 'features', 'img/cat-img-4.jpg'),
(7, 'parfans', 'img/product-7.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `location` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `name`, `email`, `location`) VALUES
(1, 'abdo', 'abdo@gmail.comm', 'tanta'),
(2, 'ahmed', 'ahmed@gmail.com', 'giza'),
(3, 'basmala', 'basmala@gmail.com', 'cairo'),
(4, 'hesham ', 'hesham@gmail.com', 'alex'),
(5, 'mona', 'mona@gmail.com', 'eluxar'),
(11, 'عبدالرحمن هشام فاروق ابواليزيذ', 'abdo@gmail.com', 'حى أول طنطا'),
(13, 'عبدالرحمن هشام فاروق ابواليزيذ', 'khaled@gmail.com', 'حى أول طنطا'),
(14, 'diala', 'ali2013.1987@yahoo.com', 'حى أول طنطا'),
(15, 'diala', 'diala@gmail.com', 'حى أول طنطا'),
(16, 'عبدالرحمن هشام فاروق ابواليزيذ', 'ali2013.1987@yahoo.com', '22'),
(17, 'عبدالرحمن هشام فاروق ابواليزيذ', 'ali2013.1987@yahoo.com', 'حى أول طنطا'),
(18, 'عبدالرحمن هشام فاروق ابواليزيذ', 'ahmed@gamil.com', 'حى أول طنطا'),
(19, 'diala', 'hkhkhkh', 'حى أول طنطا'),
(20, 'diala', 'abdo@gmail.com', 'حى أول طنطا');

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
-- Table structure for table `massages`
--

CREATE TABLE `massages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `phone` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `status` int(11) NOT NULL,
  `massage` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `massages`
--

INSERT INTO `massages` (`id`, `name`, `lastname`, `phone`, `email`, `status`, `massage`) VALUES
(1, 'abdo', 'hesham', 1222404725, 'abdo@gmail.com', 1, 'hello'),
(2, 'ahmed', 'hesham', 1061868993, 'ahmed@gmail.com', 1, 'welcome'),
(6, 'ali', 'fayes', 1234, 'ali2013.1987@yahoo.com', 0, 'hello'),
(10, 'ahmed', 'hesham', 1313, 'abdo@gmail.com', 0, 'welcome'),
(37, 'diala', 'abdo', 1222404725, 'diala@gmail.com', 0, 'welcome iam diala'),
(38, '', '', 0, '', 0, ''),
(39, 'khaild', 'nafea', 1222404725, 'khaled@gmail.com', 0, 'JELLO IAM khaild'),
(40, '', '', 0, '', 0, '');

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
(2, '0001_01_01_000002_create_jobs_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL,
  `category` int(11) NOT NULL,
  `SKU` int(11) NOT NULL,
  `TAGS` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `desr` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `title`, `image`, `category`, `SKU`, `TAGS`, `price`, `desr`) VALUES
(1, 'iphone', 'images\\3.jpg', 1, 23, 21, 29920, 'iphone is very expensive'),
(2, 'Air Bods', 'images\\php43BF.tmp.jpg', 5, 30, 20, 200, 'this is very good'),
(3, 'Air Gorden', 'images\\phpD211.tmp.jpg', 2, 20, 200, 20000, 'this is very good'),
(4, 'Nike', 'images\\phpA6A8.tmp.jpg', 2, 12, 23, 500, 'this is very good'),
(5, 'casio watch', 'images\\php20BB.tmp.jpg', 2, 20, 10, 300, 'this is very good'),
(6, 'rolex', 'images\\phpC8E3.tmp.jpg', 2, 21, 21, 450, 'this is very good'),
(7, 'T-shirt', 'images\\php81B5.tmp.jpg', 3, 10, 40, 700, 'this is very good'),
(8, 'Jacket', 'images\\phpE453.tmp.jpg', 3, 30, 23, 100, 'this is very good'),
(9, 'bloza', 'images\\php8007.tmp.jpg', 3, 10, 30, 600, 'this is very good'),
(10, 'cheamse', 'images\\php32AF.tmp.jpg', 3, 20, 24, 193, 'this is very good'),
(11, 'Smart Watch', 'images\\phpBCB0.tmp.jpg', 4, 40, 30, 1000, 'this is very good'),
(12, 'Air phone', 'images\\php4F1D.tmp.jpg', 5, 100, 32, 200, 'this is very good'),
(13, 'Parfan ck', 'images\\phpAD37.tmp.jpg', 7, 97, 82, 23231, 'this is very good'),
(14, 'Maktup', 'images/php600D.tmp.jpg', 1, 21, 21, 290, 'this is very good');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `pr` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `pr`) VALUES
(1, 'abdelrahman hesham', 'abdo@gmail.com', '123', 1),
(2, 'basmala', 'basmala@gmail.com', '2007', 2),
(3, 'ahmed', 'ahmed@gmail.com', '11323', 1),
(4, 'ahmed', 'ahmed@gmail.com', '11323', 1),
(5, 'hh', 'ahmed', '11323', 1),
(6, 'ahmed', 'ahmed@gmail.com', '11323', 1),
(7, 'ahmed', 'ahmed@gmail.com', '11323', 0),
(8, 'ahmed', 'ahmed@gm.c', '11323', 1),
(9, 'ali', 'ahmed', '11323', 2),
(10, 'ali', 'ahmed', '11323', 2),
(11, 'hazem', 'ahmed', '11323', 2),
(12, 'fawzey', 'ahmed', '11323', 2),
(13, 'fawzey', 'ahmed@gm.com', '11323', 2),
(14, 'fawzey', 'ahmed@gm.com', '11323', 2),
(15, 'hana', 'ahmed@gm.com', '11323', 1),
(16, 'aa', 'ahmed@gm.com', '11323', 1),
(17, 'le;q', 'ahmed@gm.com', '11323', 2),
(18, 'l\'lKK;', 'ahmed@gm.com', '11323', 2),
(19, 'qkq\'k', 'ahmed@gm.com', '11323', 9);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_client` (`id_client`),
  ADD KEY `id_pro` (`id_pro`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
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
-- Indexes for table `massages`
--
ALTER TABLE `massages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category` (`category`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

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
-- AUTO_INCREMENT for table `massages`
--
ALTER TABLE `massages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`id_client`) REFERENCES `clients` (`id`),
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`id_pro`) REFERENCES `products` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category`) REFERENCES `category` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
