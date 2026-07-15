-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 15, 2026 at 05:44 PM
-- Server version: 8.0.30
-- PHP Version: 8.3.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dineflow_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `recipient_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 3, '2026-06-06 09:17:28', '2026-06-06 09:17:28'),
(2, 4, '2026-06-07 11:46:06', '2026-06-07 11:46:06'),
(3, 1, '2026-06-08 08:39:11', '2026-06-08 08:39:11'),
(4, 5, '2026-06-10 00:00:25', '2026-06-10 00:00:25'),
(5, 2, '2026-06-22 23:55:56', '2026-06-22 23:55:56');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint UNSIGNED NOT NULL,
  `cart_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id`, `cart_id`, `product_id`, `quantity`, `created_at`, `updated_at`) VALUES
(6, 3, 5, 2, '2026-06-08 08:39:11', '2026-06-08 08:39:16'),
(15, 5, 4, 1, '2026-06-22 23:55:56', '2026-06-22 23:55:56');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `icon`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Japanese Food', 'japanese-food', NULL, NULL, '2026-06-06 06:13:07', '2026-06-09 07:07:09'),
(2, 'Fast Food', 'fast-food', NULL, NULL, '2026-06-06 06:13:07', '2026-06-06 06:13:07'),
(3, 'Dessert', 'dessert', NULL, NULL, '2026-06-06 06:13:07', '2026-06-06 06:13:07'),
(4, 'Coffee', 'coffee', NULL, NULL, '2026-06-06 06:13:07', '2026-06-06 06:13:07'),
(5, 'Healthy Food', 'healthy-food', NULL, NULL, '2026-06-06 06:13:07', '2026-06-06 06:13:07'),
(6, 'Drinks', 'drinks', NULL, NULL, '2026-06-06 06:13:07', '2026-06-06 06:13:07'),
(7, 'Snack', 'snack', NULL, NULL, '2026-06-06 06:13:07', '2026-06-06 06:13:07');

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
(4, '2026_05_31_092631_create_permission_tables', 1),
(5, '2026_05_31_113000_create_categories_table', 1),
(6, '2026_05_31_113256_create_products_table', 1),
(7, '2026_05_31_195611_create_orders_table', 1),
(8, '2026_05_31_195619_create_order_items_table', 1),
(9, '2026_05_31_195629_create_payments_table', 1),
(10, '2026_06_01_070837_create_product_images_table', 1),
(11, '2026_06_01_070914_create_carts_table', 1),
(12, '2026_06_01_070922_create_cart_items_table', 1),
(13, '2026_06_01_071027_create_reviews_table', 1),
(14, '2026_06_01_071111_create_addresses_table', 1),
(15, '2026_06_01_071129_create_wishlists_table', 1),
(16, '2026_06_01_071145_create_seller_statistics_table', 1),
(17, '2026_06_05_171111_create_notifications_table', 1),
(18, '2026_06_07_065851_add_is_suspended_to_users_table', 2),
(19, '2026_06_07_084455_add_is_verified_to_users_table', 3),
(20, '2026_06_07_101132_add_avatar_to_users_table', 4),
(21, '2026_06_07_125208_add_otp_fields_to_users_table', 5),
(22, '2026_06_07_133338_add_otp_security_fields_to_users_table', 6),
(23, '2026_06_07_152012_add_otp_last_sent_at_to_users_table', 7),
(24, '2026_06_08_145604_create_settings_table', 8),
(25, '2026_06_09_045708_update_payment_status_enum', 9),
(26, '2026_06_09_083333_add_shipping_method_to_orders_table', 10),
(27, '2026_06_13_164523_add_image_to_reviews_table', 11),
(28, '2026_07_02_132930_add_last_logout_at_to_users_table', 12),
(29, '2026_07_15_153547_add_midtrans_fields_to_payments_table', 13);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 3),
(3, 'App\\Models\\User', 4),
(3, 'App\\Models\\User', 5);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `is_read`, `created_at`, `updated_at`) VALUES
(1, 3, 'Order Created', 'Your order INV-6A244C5D2E41D has been successfully created.', 1, '2026-06-06 09:35:41', '2026-06-06 09:35:46'),
(2, 3, 'Order Created', 'Your order INV-6A245006AB644 has been successfully created.', 1, '2026-06-06 09:51:18', '2026-06-06 15:12:46'),
(3, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:13:58', '2026-06-06 15:12:46'),
(4, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:02', '2026-06-06 15:12:46'),
(5, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:04', '2026-06-06 15:12:46'),
(6, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:06', '2026-06-06 15:12:46'),
(7, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:08', '2026-06-06 15:12:46'),
(8, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:09', '2026-06-06 15:12:46'),
(9, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:11', '2026-06-06 15:12:46'),
(10, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:13', '2026-06-06 15:12:46'),
(11, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:14', '2026-06-06 15:12:46'),
(12, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:16', '2026-06-06 15:12:46'),
(13, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:17', '2026-06-06 15:12:46'),
(14, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:18', '2026-06-06 15:12:46'),
(15, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:19', '2026-06-06 15:12:46'),
(16, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:20', '2026-06-06 15:12:46'),
(17, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:23', '2026-06-06 15:12:46'),
(18, 3, 'Payment Verified', 'Payment for order INV-6A245006AB644 has been verified.', 1, '2026-06-06 12:14:24', '2026-06-06 15:12:46'),
(19, 3, 'Order Created', 'Your order INV-JFMDZMQ8IJ has been successfully created.', 0, '2026-06-06 23:19:39', '2026-06-06 23:19:39'),
(20, 2, 'Seller Account Verified', 'Your seller account has been verified. You can now access the seller dashboard.', 1, '2026-06-07 23:52:11', '2026-06-09 06:34:49'),
(21, 2, 'Seller Account Verified', 'Your seller account has been verified. You can now access the seller dashboard.', 1, '2026-06-07 23:53:24', '2026-06-09 06:34:49'),
(22, 2, 'Seller Account Verified', 'Your seller account has been verified. You can now access the seller dashboard.', 1, '2026-06-08 00:06:13', '2026-06-09 06:34:49'),
(23, 2, 'Seller Account Verified', 'Your seller account has been verified. You can now access the seller dashboard.', 1, '2026-06-08 00:06:21', '2026-06-09 06:34:49'),
(24, 2, 'Seller Account Verified', 'Your seller account has been verified. You can now access the seller dashboard.', 1, '2026-06-08 00:06:49', '2026-06-09 06:34:49'),
(25, 2, 'Seller Account Verified', 'Your seller account has been verified. You can now access the seller dashboard.', 1, '2026-06-08 00:06:58', '2026-06-09 06:34:49'),
(26, 2, 'Seller Account Verified', 'Your seller account has been verified. You can now access the seller dashboard.', 1, '2026-06-08 00:07:34', '2026-06-09 06:34:49'),
(27, 2, 'Seller Account Verified', 'Your seller account has been verified. You can now access the seller dashboard.', 1, '2026-06-08 00:09:56', '2026-06-09 06:34:49'),
(28, 2, 'Seller Account Verified', 'Your seller account has been verified. You can now access the seller dashboard.', 1, '2026-06-08 00:42:42', '2026-06-09 06:34:49'),
(29, 2, 'Seller Account Verified', 'Your seller account has been verified. You can now access the seller dashboard.', 1, '2026-06-08 00:52:40', '2026-06-09 06:34:49'),
(30, 2, 'Seller Account Verified', 'Your seller account has been verified. You can now access the seller dashboard.', 1, '2026-06-08 00:57:03', '2026-06-09 06:34:49'),
(31, 2, 'Seller Account Verified', 'Your seller account has been verified. You can now access the seller dashboard.', 1, '2026-06-08 01:00:15', '2026-06-09 06:34:49'),
(32, 2, 'Seller Account Verified', 'Your seller account has been verified. You can now access the seller dashboard.', 1, '2026-06-08 01:01:07', '2026-06-09 06:34:49'),
(33, 4, 'Order Created', 'Your order INV-SOI1SOR4OV has been successfully created.', 1, '2026-06-08 21:05:50', '2026-06-09 06:34:15'),
(34, 4, 'Order Created', 'Your order INV-IOMSZIWEXX has been successfully created.', 1, '2026-06-09 00:39:40', '2026-06-09 06:34:15'),
(35, 4, 'Order Created', 'Your order INV-BLGODVUSVG has been successfully created.', 1, '2026-06-09 01:34:50', '2026-06-09 06:34:15'),
(36, 4, 'Order Created', 'Your order INV-Q2BDGSI99I has been successfully created.', 1, '2026-06-09 03:42:07', '2026-06-09 06:34:15'),
(37, 4, 'Order Created', 'Your order INV-F8GCTBBEDA has been successfully created.', 1, '2026-06-09 05:05:50', '2026-06-09 06:34:15'),
(38, 4, 'Payment Rejected', 'Your payment was rejected. Please upload a valid payment proof.', 1, '2026-06-09 05:08:38', '2026-06-09 06:34:15'),
(39, 4, 'Payment Verified', 'Your payment has been verified and your order is being processed.', 1, '2026-06-09 05:09:01', '2026-06-09 06:34:15'),
(40, 4, 'Order Status Updated', 'Your order has been shipped.', 1, '2026-06-09 05:11:46', '2026-06-09 06:34:15'),
(41, 4, 'Order Status Updated', 'Your order has been delivered.', 1, '2026-06-09 05:12:14', '2026-06-09 06:34:15'),
(42, 4, 'Order Status Updated', 'Your order is now being processed.', 1, '2026-06-09 06:35:10', '2026-06-09 06:49:57'),
(43, 4, 'Order Status Updated', 'Your order has been shipped.', 1, '2026-06-09 06:39:23', '2026-06-09 06:49:57'),
(44, 4, 'Order Status Updated', 'Your order has been delivered.', 1, '2026-06-09 06:39:28', '2026-06-09 06:49:57'),
(45, 4, 'Payment Verified', 'Your payment has been verified and your order is being processed.', 1, '2026-06-09 06:46:06', '2026-06-09 06:49:57'),
(46, 4, 'Order Status Updated', 'Your order has been shipped.', 1, '2026-06-09 06:47:25', '2026-06-09 06:49:57'),
(47, 4, 'Order Status Updated', 'Your order has been delivered.', 1, '2026-06-09 06:47:32', '2026-06-09 06:49:57'),
(48, 4, 'Order Created', 'Your order INV-5LBFU7QP8J has been successfully created.', 1, '2026-06-09 10:51:01', '2026-06-16 06:23:05'),
(49, 5, 'Order Created', 'Your order INV-0IRAKMQWXK has been successfully created.', 0, '2026-06-10 00:01:18', '2026-06-10 00:01:18'),
(50, 1, 'New Payment Proof', 'Muhammad Andrew uploaded a payment proof for order INV-5LBFU7QP8J', 1, '2026-06-22 23:59:05', '2026-06-23 00:00:53'),
(51, 4, 'Payment Verified', 'Your payment has been verified and your order is being processed.', 1, '2026-06-23 00:02:37', '2026-06-25 07:12:12'),
(52, 2, 'New Paid Order', 'You received a paid order for Pepperoni Pizza', 1, '2026-06-23 00:02:44', '2026-06-24 18:47:40'),
(53, 4, 'Order Created', 'Your order INV-2Z6VQ4TTDM has been successfully created.', 0, '2026-07-15 09:43:51', '2026-07-15 09:43:51'),
(54, 4, 'Order Created', 'Your order INV-0VRH5SE85L has been successfully created.', 0, '2026-07-15 09:54:02', '2026-07-15 09:54:02');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `invoice_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_price` decimal(12,2) NOT NULL,
  `shipping_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('pending','processed','shipped','delivered','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `address`, `phone`, `invoice_number`, `total_price`, `shipping_method`, `status`, `notes`, `created_at`, `updated_at`) VALUES
(7, 4, 'Bekasi', '08187878623', 'INV-Q2BDGSI99I', '55000.00', 'express', 'delivered', 'Cepetan ya mas', '2026-06-09 03:42:07', '2026-06-09 06:47:32'),
(8, 4, 'Bekasi Swisw', '089869871943', 'INV-F8GCTBBEDA', '150000.00', 'regular', 'delivered', 'Heyy', '2026-06-09 05:05:50', '2026-06-09 06:39:28'),
(9, 4, 'Bekasi Utara', '08986987192', 'INV-5LBFU7QP8J', '210000.00', 'express', 'processed', 'Yang banyak ya mas toping nya', '2026-06-09 10:51:01', '2026-06-23 00:02:37'),
(10, 5, 'kebalen', '08986987192', 'INV-0IRAKMQWXK', '55000.00', 'express', 'pending', NULL, '2026-06-10 00:01:18', '2026-06-10 00:01:18'),
(11, 4, 'Bekasi', '08986987192', 'INV-FLWCYLGI86', '42000.00', 'regular', 'pending', 'Yang fresh ya mas minta ke tokonya', '2026-07-15 09:16:17', '2026-07-15 09:16:17'),
(12, 4, 'Bekasi', '08986987192', 'INV-2Z6VQ4TTDM', '42000.00', 'regular', 'pending', 'Yang fresh ya mas minta ke tokonya', '2026-07-15 09:43:50', '2026-07-15 09:43:50'),
(13, 4, 'Bekasi', '089869871943', 'INV-0VRH5SE85L', '32000.00', 'regular', 'pending', NULL, '2026-07-15 09:54:02', '2026-07-15 09:54:02');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`, `subtotal`, `created_at`, `updated_at`) VALUES
(7, 7, 5, 1, '35000.00', '35000.00', '2026-06-09 03:42:07', '2026-06-09 03:42:07'),
(8, 8, 5, 4, '35000.00', '140000.00', '2026-06-09 05:05:50', '2026-06-09 05:05:50'),
(9, 9, 4, 2, '95000.00', '190000.00', '2026-06-09 10:51:01', '2026-06-09 10:51:01'),
(10, 10, 5, 1, '35000.00', '35000.00', '2026-06-10 00:01:18', '2026-06-10 00:01:18'),
(11, 11, 7, 1, '32000.00', '32000.00', '2026-07-15 09:16:17', '2026-07-15 09:16:17'),
(12, 12, 7, 1, '32000.00', '32000.00', '2026-07-15 09:43:50', '2026-07-15 09:43:50'),
(13, 13, 11, 1, '22000.00', '22000.00', '2026-07-15 09:54:02', '2026-07-15 09:54:02');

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
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `snap_token` text COLLATE utf8mb4_unicode_ci,
  `payment_proof` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(12,2) NOT NULL,
  `status` enum('pending','pending_verification','paid','failed') COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `payment_method`, `transaction_id`, `snap_token`, `payment_proof`, `amount`, `status`, `paid_at`, `created_at`, `updated_at`) VALUES
(7, 7, 'dinepay', NULL, NULL, 'payment-proofs/hwLdTWgIEOKTIakPJnsszXldOg3nSkP8sfEIo53a.png', '55000.00', 'paid', NULL, '2026-06-09 03:42:07', '2026-06-09 06:46:06'),
(8, 8, 'dinepay', NULL, NULL, 'payment-proofs/uWffNODNDLMrJKwnTEiUeoK8sCYbNvfOHQ2LkXAJ.png', '150000.00', 'paid', NULL, '2026-06-09 05:05:50', '2026-06-09 05:09:01'),
(9, 9, 'qris', NULL, NULL, 'payment-proofs/0RGVYbNHw8E0OUKSBKSxsq2J7Gkt5hTiWO82jSJt.png', '210000.00', 'paid', NULL, '2026-06-09 10:51:01', '2026-06-23 00:02:37'),
(10, 10, 'qris', NULL, NULL, NULL, '55000.00', 'pending', NULL, '2026-06-10 00:01:18', '2026-06-10 00:01:18'),
(11, 11, 'qris', NULL, NULL, NULL, '42000.00', 'pending', NULL, '2026-07-15 09:16:17', '2026-07-15 09:16:17'),
(12, 12, 'qris', 'INV-2Z6VQ4TTDM', 'b63113e9-af3e-4296-9e7a-ee47a74eba43', NULL, '42000.00', 'pending', NULL, '2026-07-15 09:43:50', '2026-07-15 09:43:51'),
(13, 13, 'qris', 'INV-0VRH5SE85L', '520fd9f7-5226-4e36-ad68-c8fa3fa7b499', NULL, '32000.00', 'pending', NULL, '2026-07-15 09:54:02', '2026-07-15 09:54:02');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(12,2) NOT NULL,
  `stock` int NOT NULL DEFAULT '0',
  `preparation_time` int NOT NULL DEFAULT '15',
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `category_id` bigint UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `seller_id`, `name`, `slug`, `description`, `price`, `stock`, `preparation_time`, `image`, `is_featured`, `category_id`, `is_active`, `created_at`, `updated_at`) VALUES
(4, 2, 'Pepperoni Pizza', 'pepperoni-pizza', 'Pepperoni Pizza is one of the best menu selections at DineFlow marketplace.', '95000.00', 2, 44, 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=1200&auto=format&fit=crop', 0, 2, 1, '2026-06-06 06:13:07', '2026-07-01 23:06:57'),
(5, 2, 'Matcha Latte', 'matcha-latte', 'Matcha Latte is one of the best menu selections at DineFlow marketplace.', '35000.00', 23, 42, 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=1200&auto=format&fit=crop', 0, 6, 1, '2026-06-06 06:13:07', '2026-06-30 00:39:16'),
(7, 2, 'Chocolate Croissant', 'chocolate-croissant', 'Chocolate Croissant is one of the best menu selections at DineFlow marketplace.', '32000.00', 18, 14, 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=1200&auto=format&fit=crop', 0, 3, 1, '2026-06-06 06:13:07', '2026-06-06 06:13:07'),
(9, 2, 'Healthy Salad Bowl', 'healthy-salad-bowl', 'Healthy Salad Bowl is one of the best menu selections at DineFlow marketplace.', '48000.00', 14, 30, 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=1200&auto=format&fit=crop', 0, 5, 1, '2026-06-06 06:13:07', '2026-06-06 06:13:07'),
(11, 2, 'Fresh Lemon Tea', 'fresh-lemon-tea', 'Fresh Lemon Tea is one of the best menu selections at DineFlow marketplace.', '22000.00', 40, 36, 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=1200&auto=format&fit=crop', 0, 6, 1, '2026-06-06 06:13:07', '2026-06-06 06:13:07');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `rating` int NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `images` json DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `product_id`, `rating`, `comment`, `created_at`, `updated_at`, `images`) VALUES
(1, 4, 5, 5, 'Enak banget, Creamy dan Nikmat', '2026-06-09 10:49:46', '2026-06-09 10:49:46', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'web', '2026-06-06 06:13:06', '2026-06-06 06:13:06'),
(2, 'seller', 'web', '2026-06-06 06:13:06', '2026-06-06 06:13:06'),
(3, 'buyer', 'web', '2026-06-06 06:13:06', '2026-06-06 06:13:06');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `seller_statistics`
--

CREATE TABLE `seller_statistics` (
  `id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `total_products` int NOT NULL DEFAULT '0',
  `total_orders` int NOT NULL DEFAULT '0',
  `total_revenue` decimal(12,2) NOT NULL DEFAULT '0.00',
  `average_rating` double NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('2zC43udlOzDNaxUeEOxfIhnTHJhpSheyn3emSKjK', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXE2bkdwRklaYjJ3eU1CRmFrNVowNENFQTNYR09BNlppTTFSZDZvdyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHA6Ly9kaW5lZmxvdy50ZXN0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1783153487),
('9D7JwiKhCvYpqLyqWlblHAbKo2R85lwWWLPnUS7q', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia3Jqc1hPTkNQenpqZnZPbXhKclhhdVRVME1ETkxMS29aR2VQZUNubyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHA6Ly9kaW5lZmxvdy50ZXN0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1783151118),
('bvPr74QrddcSUpSiOMx3oEaoVH85QpGor49sgV3G', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiSTBvQ0FnZm5BUUVIZHRWOTNHdUhFc2VGaVBsREJFNExqcGdXSmJUQSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyOToiaHR0cDovL2RpbmVmbG93LnRlc3Qvd2lzaGxpc3QiO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czoyMDoiaHR0cDovL2RpbmVmbG93LnRlc3QiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjE3OiJwZW5kaW5nX290cF9lbWFpbCI7czoyMToiYmVhdHMuY2liaWtAZ21haWwuY29tIjtzOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1783094844),
('EfcB2dxoG4OIhVQiR0IUSKu3E1BtL07DnQG8v58u', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFdMd1pvZmkzbG90R3FUSFVlM21DYkRJUnFzcjFSbnBHd1FvV1dnRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHA6Ly9kaW5lZmxvdy50ZXN0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1783120474),
('hX6LR7alcpZGtacP1aTibIU2cmMYgKtw9soqhyhO', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3FaM05IbUJUdzVFVDFkaHg0ZGo1NjRKQUlQbW4yQjJybDFMdzY4byI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHA6Ly9kaW5lZmxvdy50ZXN0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1783120474),
('IW30H9PFMJchUDcp7dp2R6tM62GrdkIkEl4lFt3q', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlBTWTlaVzhmVGJNcFJib2tWZlFRRTd3MElkNEVScnhOMjRBQ0VxNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHA6Ly9kaW5lZmxvdy50ZXN0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1783094653),
('rGjF7Tzdz1M5YwYZfJQmIJivVyDCHxn1UxGwqsr9', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoibGVjNHJPVlVacVRtVVlXRDhvaDdnVTJzcEpHdEp1Wjdodjk0bEZOVSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHA6Ly9kaW5lZmxvdy50ZXN0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czoxNzoicGVuZGluZ19vdHBfZW1haWwiO3M6MjE6ImJlYXRzLmNpYmlrQGdtYWlsLmNvbSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1783120619),
('srZu7xy1pBJvdaYd4UVBK098702pLH0BAxC7eZW6', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoidU9UYzViejJacGY1YlBuanY4Wlc0ZGJMQ0hDaGdYU0J2RHZoSW9mNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly9kaW5lZmxvdy50ZXN0L215LW9yZGVycyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6MTc6InBlbmRpbmdfb3RwX2VtYWlsIjtzOjIzOiJhbmRyZXcuYmltYTI3QGdtYWlsLmNvbSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NDt9', 1784135806),
('WqL2TVS5tg7jmRDjREonwPZRleNv1Fd1TCFXCaoi', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTThaN1dlQjNxVktxSDZYNURDT3FMbFV2VG50MkJGMm5wZDhTcFNEVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHA6Ly9kaW5lZmxvdy50ZXN0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1783085195),
('YlJ6Q6S7N5BKYPPBL8TzOtEixSPddTB8gixTaQsf', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiZUpEOGh6ZlhpekdiVG9WY2t5RXRsQ0N5M0NnNWJKSE9xV2hWV2EyVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly9kaW5lZmxvdy50ZXN0L3dpc2hsaXN0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czoxNzoicGVuZGluZ19vdHBfZW1haWwiO3M6MjM6ImFuZHJldy5iaW1hMjdAZ21haWwuY29tIjtzOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTo0O30=', 1783085931);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint UNSIGNED NOT NULL,
  `marketplace_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DineFlow',
  `support_email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'support@dineflow.test',
  `delivery_fee` int NOT NULL DEFAULT '12000',
  `delivery_time` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '30 - 45 Minutes',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `marketplace_name`, `support_email`, `delivery_fee`, `delivery_time`, `created_at`, `updated_at`) VALUES
(1, 'DineFlow', 'support@dineflow.test', 10000, '30 - 45 Minutes', '2026-06-08 07:58:06', '2026-06-09 07:08:02');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `otp_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `otp_expires_at` timestamp NULL DEFAULT NULL,
  `last_login_at` timestamp NULL DEFAULT NULL,
  `last_logout_at` timestamp NULL DEFAULT NULL,
  `otp_attempts` int NOT NULL DEFAULT '0',
  `otp_locked_until` timestamp NULL DEFAULT NULL,
  `otp_last_sent_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_suspended` tinyint(1) NOT NULL DEFAULT '0',
  `is_verified` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `avatar`, `email_verified_at`, `password`, `otp_code`, `otp_expires_at`, `last_login_at`, `last_logout_at`, `otp_attempts`, `otp_locked_until`, `otp_last_sent_at`, `remember_token`, `created_at`, `updated_at`, `is_suspended`, `is_verified`) VALUES
(1, 'Admin', 'beats.cibik@gmail.com', 'avatars/0KV7yeEAVAmM22jOPeAnByy3IrJJaYgAHi7D2lCA.png', '2026-06-07 12:01:26', '$2y$12$rlAsUx74dK4cWOQaYxJgE.DoS5ouSpuFIC0ciys/1U4EHrusAa9kW', NULL, NULL, '2026-07-03 13:41:47', NULL, 0, NULL, '2026-07-03 13:41:25', NULL, '2026-06-06 06:13:06', '2026-07-03 13:41:47', 0, 0),
(2, 'Andrew Sejahtera', 'akunpbdrew@gmail.com', 'avatars/Oavi6qouhsNXUtIbbf1M0wynJlMLtUBeyRwrfkQt.jpg', NULL, '$2y$12$NGblKQNSKHfowIp4/nVTcOVIH5q1JoZuMR1Tt1jfAkGfER2VlFehO', NULL, NULL, '2026-06-08 10:57:52', NULL, 0, NULL, '2026-06-08 10:56:56', NULL, '2026-06-06 06:13:07', '2026-06-15 01:11:36', 0, 1),
(3, 'Buyer DineFlow', 'buyer@dineflow.com', NULL, NULL, '$2y$12$0gZPtmZ5X96r.Sr/kPEuPeIA5JfhbuiIVKGfr56WBiXUMc.STO4PG', NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, '2026-06-06 06:13:07', '2026-06-07 01:41:29', 0, 0),
(4, 'Muhammad Andrew', 'andrew.bima27@gmail.com', NULL, NULL, '$2y$12$9ZeAxhu.2iT3EPVQNtsF6.LlWM4Bg1L2KGmm1t74RYv.lYfKAWUKq', NULL, NULL, '2026-07-15 09:11:07', '2026-07-02 09:00:42', 0, NULL, '2026-07-15 09:10:43', NULL, '2026-06-07 05:07:58', '2026-07-15 09:11:07', 0, 1),
(5, 'dafa fireno', 'dafafireno@gmail.com', NULL, NULL, '$2y$12$GpColYdqN5ku59r8lQQn0ODRvlTZETiyOY711MfLoTexWDr253C5m', NULL, NULL, '2026-06-09 23:59:51', NULL, 0, NULL, '2026-06-09 23:58:56', NULL, '2026-06-09 23:58:55', '2026-06-09 23:59:51', 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wishlists`
--

INSERT INTO `wishlists` (`id`, `user_id`, `product_id`, `created_at`, `updated_at`) VALUES
(15, 4, 11, '2026-07-03 06:02:03', '2026-07-03 06:02:03'),
(16, 4, 9, '2026-07-03 06:02:08', '2026-07-03 06:02:08');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `addresses_user_id_foreign` (`user_id`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_user_id_foreign` (`user_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cart_items_cart_id_foreign` (`cart_id`),
  ADD KEY `cart_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_invoice_number_unique` (`invoice_number`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_order_id_foreign` (`order_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD KEY `products_seller_id_foreign` (`seller_id`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_images_product_id_foreign` (`product_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`),
  ADD KEY `reviews_product_id_foreign` (`product_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `seller_statistics`
--
ALTER TABLE `seller_statistics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seller_statistics_seller_id_foreign` (`seller_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wishlists_user_id_foreign` (`user_id`),
  ADD KEY `wishlists_product_id_foreign` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `seller_statistics`
--
ALTER TABLE `seller_statistics`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `product_images_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seller_statistics`
--
ALTER TABLE `seller_statistics`
  ADD CONSTRAINT `seller_statistics_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
