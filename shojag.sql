-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Mar 20, 2025 at 04:53 AM
-- Server version: 8.0.41-0ubuntu0.24.04.1
-- PHP Version: 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `shojag`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `phone`, `type`, `password`, `created_at`, `updated_at`) VALUES
(1, 'Shojag', 'shojagapp@gmail.com', NULL, 'Admin', '$2y$12$HCVb7tns3vONiggzbRH8kO.Ba8/XTqVp/Vd5vf8jByJKJRuwfXWI6', NULL, '2024-11-09 09:38:34'),
(2, 'Police Admin', 'policeadmin@gmail.com', NULL, 'Police Admin', '$2y$12$8bj.Ydueg2RTPN2dLCKDVuYJTEygAfeUV16xvU068QropGHigR.Gq', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `admin_password_reset_tokens`
--

CREATE TABLE `admin_password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `alertreports`
--

CREATE TABLE `alertreports` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int NOT NULL,
  `alert_id` int NOT NULL,
  `comment` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `alertreports`
--

INSERT INTO `alertreports` (`id`, `user_id`, `alert_id`, `comment`, `created_at`, `updated_at`) VALUES
(1, 58, 58, 'bdbdbd', '2025-02-17 11:37:53', '2025-02-17 11:37:53'),
(2, 141, 192, 'igughj', '2025-03-06 10:12:58', '2025-03-06 10:12:58');

-- --------------------------------------------------------

--
-- Table structure for table `alerts`
--

CREATE TABLE `alerts` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `category_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `incident_id` int UNSIGNED DEFAULT NULL,
  `custom_incident` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mac_address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `geo_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int DEFAULT '1' COMMENT '1 = active, 2= responded, 3 = closed',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `alerts`
--

INSERT INTO `alerts` (`id`, `user_id`, `category_ids`, `incident_id`, `custom_incident`, `ip_address`, `mac_address`, `description`, `latitude`, `longitude`, `address`, `geo_address`, `image`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(2, 64, '2,3,4,1', 5, NULL, '175.41.44.22', NULL, 'tast multyple', 23.835049677839528, 90.37288338105407, 'hhdgd', '1105 Road No. 6A, 1216, Pallabi, Dhaka', NULL, 1, '2024-11-11 21:46:45', '2024-11-11 21:46:45', NULL),
(3, 64, '2,3,4,1', 5, NULL, '103.137.229.149', NULL, 'I found a phone in dohs', 23.826017189068807, 90.36546908318996, 'test', '113 Rd No. 4, 1216, Pallabi, Dhaka', NULL, 1, '2024-11-11 22:30:19', '2024-11-11 22:30:19', NULL),
(4, 47, '2,3,1', NULL, 'I found a mobile', '103.137.229.149', NULL, 'Collect from me', 23.83568, 90.3730709, NULL, 'House#1102, Pallabi, Dhaka', NULL, 1, '2024-11-11 23:00:03', '2024-11-11 23:00:03', NULL),
(11, 64, '2,3,4,1', 5, NULL, '103.137.229.149', NULL, 'this is test alert', 23.8357007, 90.3730657, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2024-11-21 00:25:54', '2024-11-21 00:25:54', NULL),
(12, 64, '2', NULL, 'Police Alert', '103.137.229.149', NULL, 'fire in my home', 23.8356842, 90.3730367, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2024-11-21 00:30:11', '2024-11-21 00:30:11', NULL),
(13, 48, '2,3,4,1', 3, NULL, '103.137.229.149', NULL, 'Lost an Item', 23.835663549327027, 90.37301380187273, NULL, '1101 Avenue 7, 1216, Pallabi, Dhaka', 'alert/1732102246_temp_8ab35ee1-f844-4160-9f2f-70a1476c999d5318655930911471197.jpg', 1, '2024-11-21 00:30:46', '2024-11-21 00:30:46', NULL),
(14, 64, '2,3,4,1', 3, NULL, '103.137.229.149', NULL, 'road accident', 23.8356807, 90.373018, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2024-11-21 00:33:41', '2024-11-21 00:33:41', NULL),
(15, 64, '2,1', 5, NULL, '103.137.229.149', NULL, 'hello world', 23.8356814, 90.3730306, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2024-11-21 00:34:11', '2024-11-21 00:34:11', NULL),
(16, 64, '3,4,1', 5, NULL, '103.137.229.149', NULL, 'test alert notification', 23.8356945, 90.3730532, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2024-11-21 00:34:29', '2024-11-21 00:34:29', NULL),
(17, 64, '2,3,4,1', 3, NULL, '103.137.229.149', NULL, 'hello world', 23.8356823, 90.3730355, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2024-11-21 01:02:27', '2024-11-21 01:02:27', NULL),
(19, 64, '2,3,4,1', 1, NULL, '103.137.229.149', NULL, 'Asif vai pani lagbe', 23.8356467, 90.3730829, NULL, 'House#1102, Pallabi, Dhaka', NULL, 1, '2024-11-21 02:10:58', '2024-11-21 02:10:58', NULL),
(21, 64, '2,3,4,1', 5, NULL, '103.137.229.149', NULL, 'hello asif vai', 23.8356826, 90.3730568, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2024-11-21 02:22:11', '2024-11-21 02:22:11', NULL),
(25, 64, '2,3,4,1', 3, NULL, '103.137.229.149', NULL, 'A report of a planned or ongoing act intended to cause mass harm or fear.', 23.8356702, 90.3730285, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2024-12-05 00:51:31', '2024-12-05 00:51:31', NULL),
(26, 64, '2,3,4,1', 4, NULL, '103.137.229.149', NULL, 'Lost an Item', 23.8357521, 90.3731827, NULL, 'House#1102, Pallabi, Dhaka', NULL, 1, '2024-12-06 01:30:10', '2024-12-06 01:30:10', NULL),
(30, 43, '2,1', 5, NULL, '119.30.41.8', NULL, 'Found a wallet in mirpur-2', 23.786346599999987, 90.36771540000001, '101', '1 Amtola Oli Mkt Rd, Mirpur, Dhaka', 'alert/1735498126_temp_056c4e1d-5494-4eec-a8a5-c2da212193588192366195634134279.jpg', 3, '2024-12-30 00:48:46', '2024-12-30 00:48:46', NULL),
(31, 64, '4,3,2,1', 1, NULL, '103.137.229.149', NULL, 'Fire in DOHS', 23.8356886, 90.373081, NULL, 'House#1102, Pallabi, Dhaka', 'alert/1735544043_temp_1000020261.jpg', 1, '2024-12-30 13:34:03', '2024-12-30 13:34:03', NULL),
(33, 87, '2,3,4,1', NULL, 'Custom Incident', '103.137.229.149', NULL, ' A sudden health crisis requiring immediate medical attention.', 23.8286889, 90.3638791, 'fghjkkli', 'Shop No-08, 1216, মিরপুর, ঢাকা', 'alert/1735561949_temp_938f1bc2-b4a6-4927-8e84-23b93adc709c4618837022536614567.jpg', 1, '2024-12-30 18:32:29', '2024-12-30 18:32:29', NULL),
(34, 87, '1,3', NULL, 'Custom Incident', '103.137.229.149', NULL, 'Report of misplaced or stolen personal belongings requiring recovery', 23.8286889, 90.3638791, 'jkutyfriyj', '12 Begum Rokeya Ave, 1216, Mirpur, Dhaka', NULL, 1, '2024-12-30 18:34:10', '2024-12-30 18:34:10', NULL),
(37, 64, '2,3,4,1', 8, 'Custom Incident', '103.137.229.149', NULL, 'test alert', 23.8356678, 90.3730262, NULL, '1101 Avenue 7, 1216, Pallabi, Dhaka', NULL, 1, '2025-01-02 17:59:44', '2025-01-02 17:59:44', NULL),
(41, 87, '1', NULL, NULL, '103.137.229.149', NULL, 'A case of identity theft was reported, where an individual’s personal information was used to make unauthorized transactions', 23.833584376889245, 90.37267518068069, 'fff', 'R9MC+PHG, Pallabi, Dhaka', NULL, 1, '2025-01-05 11:43:05', '2025-01-05 11:43:05', NULL),
(42, 64, '2,3,4,1', 10, NULL, '103.137.229.149', NULL, 'test by Nurul Islam', 23.8357046, 90.373025, NULL, 'R9PF+863, Pallabi, Dhaka', 'alert/1736083090_temp_1000020509.jpg', 1, '2025-01-05 19:18:10', '2025-01-05 19:18:10', NULL),
(44, 64, '2,3,4,1', 5, NULL, '101.2.166.4', NULL, 'Found a phone in Cox’s Bazar beach', 21.426251799999985, 91.9790276, NULL, 'CXGH+GJ, Cox\'s Bazar', NULL, 1, '2025-01-06 18:21:32', '2025-01-12 17:16:52', '2025-01-12 17:16:52'),
(45, 43, '1', 4, NULL, '119.30.32.14', NULL, 'We can\'t find', 21.153838600000004, 92.0013343, 'Sea', 'Bangladesh,', 'alert/1736216578_temp_11b3d8b8-777a-47a7-b594-0256fbf9787a146592130373071450.jpg', 3, '2025-01-07 08:22:58', '2025-01-07 08:22:58', NULL),
(46, 92, '1', 5, NULL, '103.31.152.253', NULL, 'Next plan ki?', 20.634969500000032, 92.3226871, NULL, 'J8PF+23G,', 'alert/1736250862_temp_ecee2dc7-0f8c-4713-a436-574280ee987d4308241779039951715.jpg', 3, '2025-01-07 17:54:22', '2025-01-07 17:54:22', NULL),
(58, 64, '2,3,4,1', 2, NULL, '103.137.229.149', NULL, 'মিরপুর ১২ তে ডাকাতি হচ্ছে', 23.8357138, 90.37304, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-13 17:43:00', '2025-01-13 17:43:00', NULL),
(65, 69, '2,3,4,1', NULL, 'Custom Incident', '103.137.229.149', NULL, 'A residential burglary was reported, with valuables stolen while the homeowners were away for the weekend.', 23.4618792, 90.2227957, 'ন নভ', 'Kawli Para,', NULL, 1, '2025-01-14 18:38:35', '2025-01-14 18:38:35', NULL),
(67, 43, '2,1', 2, NULL, '37.111.235.242', NULL, 'mobile lost', 23.835677999999977, 90.37302779999999, NULL, 'R9PF+863, Pallabi, Dhaka', 'alert/1736858711_temp_c83742d3-c1c6-4deb-b06a-f9fea1ca57067422580969786468760.jpg', 3, '2025-01-14 18:45:11', '2025-01-14 18:45:11', NULL),
(82, 59, '3', NULL, 'Custom', '103.137.229.149', NULL, 'A residential burglary was reported, with valuables stolen while the homeowners were away for the weekend.', 23.3055983, 90.6730233, NULL, '1101 Avenue 7, 1216, Pallabi, Dhaka', NULL, 1, '2025-01-15 18:49:02', '2025-01-15 18:49:02', NULL),
(83, 23, '3', 2, 'Custom Incident', '103.137.229.149', NULL, 'A residential burglary was reported, with valuables stolen while the homeowners were away for the weekend.', 23.3055983, 90.6730233, NULL, '1101 Avenue 7, 1216, Pallabi, Dhaka', NULL, 1, '2025-01-15 18:49:22', '2025-01-15 18:49:22', NULL),
(86, 69, '2', NULL, 'Police Alert', '103.120.34.128', NULL, 'A residential burglary was reported, with valuables stolen while the homeowners were away for the weekend.', 23.7984851, 90.3617162, NULL, 'Molla Para Road,', NULL, 1, '2025-01-15 23:40:46', '2025-01-15 23:40:46', NULL),
(87, 69, '2', NULL, 'Police Alert', '103.137.229.149', NULL, 'An event causing disorder, such as riots, protests, or violent altercations.', 23.8357068, 90.3730328, 'ugug', 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-16 14:26:15', '2025-01-16 14:26:15', NULL),
(88, 69, '1', 3, 'Custom', '103.137.229.149', NULL, 'description', 23.833760199999983, 90.3738308, 'opt10', 'R9MF+9PW, Mirpur, Dhaka', NULL, 1, '2025-01-16 16:06:34', '2025-01-16 16:06:34', NULL),
(100, 43, '1', 3, NULL, '119.30.45.13', NULL, 'An event causing disorder, such as riots, protests, or violent altercations.', 23.786026200000016, 90.36724339999999, 'test', '247b S Pirerbag, 1216, Mirpur, Dhaka', NULL, 3, '2025-01-21 09:41:25', '2025-01-21 09:41:25', NULL),
(106, 64, '2,3,4,1', 3, NULL, '103.137.229.149', NULL, 'test police response', 23.8356946, 90.37303, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-25 14:38:32', '2025-01-25 14:38:32', NULL),
(107, 64, '2,3,4,1', 3, NULL, '103.137.229.149', NULL, 'hello world', 23.8359078, 90.3705689, NULL, 'House 436 Road No. 6, 1216, Pallabi, Dhaka', NULL, 1, '2025-01-26 15:47:14', '2025-01-26 15:47:14', NULL),
(113, 43, '1', 4, NULL, '37.111.212.207', NULL, 'A fire broke out in an apartment complex, prompting an emergency evacuation. Firefighters managed to contain the blaze.', 23.785951, 90.3672554, NULL, '247b S Pirerbag, 1216, Mirpur, Dhaka', NULL, 3, '2025-01-26 21:09:41', '2025-01-26 21:09:41', NULL),
(114, 43, '2', NULL, 'Police Alert', '37.111.212.234', NULL, 'A fire broke out in an apartment complex, prompting an emergency evacuation. Firefighters managed to contain the blaze.', 23.7860114, 90.3673054, NULL, '247b S Pirerbag, 1216, Mirpur, Dhaka', NULL, 3, '2025-01-26 21:15:13', '2025-01-26 21:15:13', NULL),
(115, 43, '2', NULL, 'Police Alert', '37.111.212.207', NULL, 'A fire broke out in an apartment complex, prompting an emergency evacuation. Firefighters managed to contain the blaze.', 23.7859555, 90.3672218, NULL, 'Q9P8+9R8, Mirpur, Dhaka', NULL, 3, '2025-01-26 21:15:24', '2025-01-26 21:15:24', NULL),
(116, 43, '2', NULL, 'Police Alert', '37.111.212.207', NULL, 'A fire broke out in an apartment complex, prompting an emergency evacuation. Firefighters managed to contain the blaze.', 23.7859311, 90.3672628, NULL, '247/1, মিরপুর, ঢাকা', NULL, 3, '2025-01-26 21:16:03', '2025-01-26 21:16:03', NULL),
(117, 43, '2', NULL, 'Police Alert', '37.111.212.207', NULL, 'test police alert', 23.7860419, 90.3673675, NULL, '247b S Pirerbag, 1216, Mirpur, Dhaka', NULL, 3, '2025-01-26 21:20:27', '2025-01-26 21:20:27', NULL),
(125, 64, '2,1', 5, NULL, '103.137.229.149', NULL, 'police + comm', 23.8357009, 90.3730414, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-27 11:18:39', '2025-01-27 11:18:39', NULL),
(126, 64, '2,3', 1, NULL, '103.137.229.149', NULL, 'fire and police', 23.8357084, 90.3730348, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-27 11:32:14', '2025-01-27 11:32:14', NULL),
(127, 64, '2,3', 1, NULL, '103.137.229.149', NULL, 'fire & police', 23.835716, 90.3730364, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-27 11:33:31', '2025-01-27 11:33:31', NULL),
(128, 64, '1', NULL, 'only community', '103.137.229.149', NULL, 'only community', 23.8357151, 90.373033, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 3, '2025-01-27 11:43:44', '2025-01-27 11:43:44', NULL),
(129, 64, '2', NULL, 'Police Alert', '103.137.229.149', NULL, 'only police', 23.8357013, 90.3730379, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-27 11:45:39', '2025-01-27 11:45:39', NULL),
(131, 127, '1', 5, NULL, '103.137.229.149', NULL, 'রেস্পন্সিবল', 23.835697, 90.373038, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-27 18:28:02', '2025-01-27 18:49:14', '2025-01-27 18:49:14'),
(132, 127, '2,3,4,1', 2, NULL, '103.137.229.149', NULL, 'নাম পরিক্ষা', 23.8357127, 90.3730313, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-27 18:30:24', '2025-01-27 18:49:14', '2025-01-27 18:49:14'),
(133, 127, '2,3,4,1', 3, NULL, '103.137.229.149', NULL, 'A fire broke out in an apartment complex, prompting an emergency evacuation. Firefighters managed to contain the blaze.', 23.8357046, 90.3730367, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-27 18:32:04', '2025-01-27 18:49:14', '2025-01-27 18:49:14'),
(134, 127, '2,3,4,1', 3, NULL, '103.137.229.149', NULL, 'incident name test', 23.8356991, 90.3730388, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-27 18:40:36', '2025-01-27 18:49:14', '2025-01-27 18:49:14'),
(135, 127, '2,3,4,1', NULL, 'custom test', '103.137.229.149', NULL, 'custom', 23.835708, 90.3730337, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-27 18:41:38', '2025-01-27 18:49:14', '2025-01-27 18:49:14'),
(139, 128, '1', 2, NULL, '103.137.229.149', NULL, 'শুধু কমিউনিটি', 23.8357045, 90.3730415, 'ফ্যাল্ট', 'R9PF+863, Pallabi, Dhaka', 'alert/1737983876_temp_568101b8-97ee-4c42-882c-478a95dc3a511320426654177703082.jpg', 1, '2025-01-27 19:17:56', '2025-01-27 19:22:05', '2025-01-27 19:22:05'),
(140, 128, '2', NULL, 'Police Alert', '103.137.229.149', NULL, 'পুলিশ অ্যালার্ট', 23.8357019, 90.3730439, 'ভসব্বস', 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-27 19:18:59', '2025-01-27 19:22:05', '2025-01-27 19:22:05'),
(141, 128, '2,1', 3, NULL, '103.137.229.149', NULL, 'কমিউনিটি আর পুলিশ', 23.8357005, 90.3730351, 'গস্কসবস', 'R9PF+863, Pallabi, Dhaka', 'alert/1737984007_temp_1000005240.jpg', 1, '2025-01-27 19:20:07', '2025-01-27 19:22:05', '2025-01-27 19:22:05'),
(142, 58, '2,3,4,1', NULL, 'Custom Incident', '103.137.229.149', NULL, 'sokol alertg', 23.8357148, 90.3730328, 'zbzbzn*', 'R9PF+863, Pallabi, Dhaka', 'alert/1737984208_temp_1000005220.jpg', 1, '2025-01-27 19:23:28', '2025-01-27 19:23:28', NULL),
(143, 58, '4,1', 3, NULL, '103.120.34.128', NULL, 'মিরপুর 11 তে ডাকাতি হচ্ছে', 23.773547033417504, 90.3908986931433, NULL, 'Q9FR+4FW, 1215, Tejgaon, Dhaka', 'alert/1738006378_temp_1000005172.jpg', 1, '2025-01-28 01:32:58', '2025-01-28 01:32:58', NULL),
(151, 58, '1', NULL, 'Custom Incident', '103.137.229.149', NULL, 'A fire broke out in an apartment complex, prompting an emergency evacuation. Firefighters managed to contain the blaze.', 23.8356953, 90.3731011, NULL, 'House#1102, Pallabi, Dhaka', NULL, 1, '2025-01-28 16:09:58', '2025-01-28 16:09:58', NULL),
(152, 58, '1', 4, 'Custom Incident', '103.137.229.149', NULL, 'A fire broke out in an apartment complex, prompting an emergency evacuation. Firefighters managed to contain the blaze.', 23.8357471, 90.3730389, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-28 16:10:26', '2025-01-28 16:10:26', NULL),
(153, 58, '1', 5, NULL, '103.137.229.149', NULL, 'A fire broke out in an apartment complex, prompting an emergency evacuation. Firefighters managed to contain the blaze.', 23.8356955, 90.3731017, NULL, 'House#1102, Pallabi, Dhaka', NULL, 1, '2025-01-28 16:12:47', '2025-01-28 16:12:47', NULL),
(154, 58, '1', 5, NULL, '103.137.229.149', NULL, 'A fire broke out in an apartment complex, prompting an emergency evacuation. Firefighters managed to contain the blaze.', 23.8357114, 90.3730911, NULL, 'House#1102, Pallabi, Dhaka', NULL, 3, '2025-01-28 16:13:07', '2025-01-28 16:13:07', NULL),
(155, 58, '4', NULL, 'Ambulance Alert', '103.137.229.149', NULL, 'A physical altercation at a nightclub led to injuries, with law enforcement detaining the involved individuals.', 23.8357482, 90.3730388, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 3, '2025-01-28 16:13:56', '2025-01-28 16:13:56', NULL),
(157, 58, '4', NULL, 'Ambulance Alert', '103.137.229.149', NULL, 'A physical altercation at a nightclub led to injuries, with law enforcement detaining the involved individuals.', 23.8357802, 90.3730062, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 3, '2025-01-28 16:34:33', '2025-01-28 16:34:33', NULL),
(158, 58, '4', NULL, 'Ambulance Alert', '103.137.229.149', NULL, 'A physical altercation at a nightclub led to injuries, with law enforcement detaining the involved individuals.', 23.835739078979255, 90.37308152907575, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-28 16:36:38', '2025-01-28 16:36:38', NULL),
(159, 58, '1', 2, NULL, '103.137.229.149', NULL, 'A physical altercation at a nightclub led to injuries, with law enforcement detaining the involved individuals.', 23.8357481, 90.3730388, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 3, '2025-01-28 16:37:05', '2025-01-28 16:37:05', NULL),
(160, 58, '1', 2, NULL, '103.137.229.149', NULL, 'A physical altercation at a nightclub led to injuries, with law enforcement detaining the involved individuals.', 23.8357618, 90.3730277, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-01-28 16:38:13', '2025-01-28 16:38:13', NULL),
(166, 58, '1', 2, NULL, '103.137.229.149', NULL, 'new dakati alert', 23.835778999999995, 90.37301730000001, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-02-10 12:31:48', '2025-02-10 12:31:48', NULL),
(167, 43, '1', 5, NULL, '103.83.235.169', NULL, 'Authorities are searching for a missing teenager last seen at a shopping mall yesterday evening.', 13.719879000000004, 100.4958658, 'test', '69 Soi Krungthonburi 4, 10600, Khet Khlong San,', NULL, 3, '2025-02-10 12:33:10', '2025-02-10 12:33:10', NULL),
(168, 58, '1', 4, NULL, '103.137.229.149', NULL, 'Authorities are searching for a missing teenager last seen at a shopping mall yesterday evening.', 23.8357828, 90.3730208, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-02-12 14:32:03', '2025-02-12 14:32:03', NULL),
(169, 94, '1', NULL, 'Custom Incident', '74.125.215.142', NULL, 'Authorities are searching for a missing teenager last seen at a shopping mall yesterday evening.', 40.7127, -74.0073, 'hnujcw', NULL, NULL, 1, '2025-02-12 14:46:14', '2025-02-16 11:34:07', '2025-02-16 11:34:07'),
(174, 69, '1', NULL, 'Custom Incident', '103.137.229.149', NULL, 'Authorities are searching for a missing teenager last seen at a shopping mall yesterday evening.', 23.8041, 90.4152, NULL, 'Road 71,', NULL, 1, '2025-02-16 17:51:58', '2025-02-16 17:51:58', NULL),
(175, 64, '1', 5, NULL, '61.247.187.22', NULL, 'Authorities are searching for a missing teenager last seen at a shopping mall yesterday evening.', 23.835709608955803, 90.37306471982936, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-02-17 18:29:51', '2025-02-17 18:29:51', NULL),
(176, 69, '1', NULL, 'Custom Incident', '103.137.229.149', NULL, 'Authorities are searching for a missing teenager last seen at a shopping mall yesterday evening.', 23.8038963, 90.3614768, NULL, 'Mirpur College, 1216, Mirpur, Dhaka', NULL, 1, '2025-02-20 14:53:13', '2025-02-20 14:53:13', NULL),
(177, 69, '1', 2, NULL, '103.137.229.149', NULL, 'A criminal act where valuables are forcefully taken from a person or place.', 23.8039, 90.361482, NULL, 'Mirpur College, 1216, Mirpur, Dhaka', NULL, 1, '2025-02-20 15:39:54', '2025-02-20 15:39:54', NULL),
(178, 64, '1', 5, NULL, '103.137.229.149', NULL, 'Authorities are searching for a missing teenager last seen at a shopping mall yesterday evening.', 23.835687300000007, 90.37306799999999, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-02-20 15:40:51', '2025-02-20 15:40:51', NULL),
(179, 58, '1', 4, NULL, '103.137.229.149', NULL, 'Authorities are searching for a missing teenager last seen at a shopping mall yesterday evening.', 23.8357018, 90.3730644, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-02-20 17:45:02', '2025-02-20 17:45:02', NULL),
(180, 64, '1', 2, NULL, '103.137.229.149', NULL, 'A criminal act where valuables are forcefully taken from a person or place.', 23.8357153, 90.3730672, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-02-20 17:45:27', '2025-02-20 17:45:27', NULL),
(181, 58, '1', 4, NULL, '103.137.229.149', NULL, 'Authorities are searching for a missing teenager last seen at a shopping mall yesterday evening.', 23.8357207, 90.3730498, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-02-20 19:32:26', '2025-02-20 19:32:26', NULL),
(182, 58, '1', 4, NULL, '103.137.229.149', NULL, 'A criminal act where valuables are forcefully taken from a person or place.', 23.8357151, 90.3730555, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-02-20 19:32:46', '2025-02-20 19:32:46', NULL),
(183, 69, '1', NULL, 'Custom Incident', '103.137.229.149', NULL, 'A criminal act where valuables are forcefully taken from a person or place.', 23.835426800000008, 90.37318119999996, NULL, '1101 Avenue 7, 1216, Pallabi, Dhaka', NULL, 1, '2025-02-20 19:33:07', '2025-02-20 19:33:07', NULL),
(184, 58, '1', NULL, 'Robberyg', '103.137.229.149', NULL, 'A criminal act where valuables are forcefully taken from a person or place.', 23.8357019, 90.3730652, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-02-20 19:50:01', '2025-02-20 19:50:01', NULL),
(185, 58, '1', NULL, 'Custom Incident', '103.137.229.149', NULL, 'A case of identity theft was reported, where an individual’s personal information was used to make unauthorized transactions', 23.8357043, 90.3730535, 'vzbzb', 'R9PF+863, Pallabi, Dhaka', 'alert/1740059433_temp_d1382398-9d7d-4efa-b4ed-a76370619ded2595218054302177994.jpg', 1, '2025-02-20 19:50:33', '2025-02-20 19:50:33', NULL),
(188, 43, '1', NULL, 'Test Alert in BK', '49.237.45.166', NULL, 'A case of identity theft was reported, where an individual’s personal information was used to make unauthorized transactions', 13.719400399999998, 100.49561970000002, 'test5', '226 Krung Thon Buri Road, 10600, Khet Khlong San,', 'alert/1740298838_temp_1000000761.jpg', 1, '2025-02-23 14:20:38', '2025-02-23 14:20:38', NULL),
(191, 64, '1', 2, NULL, '103.137.229.149', NULL, 'dakati hocche hhjj', 23.8357464, 90.3730559, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-02-23 19:41:32', '2025-02-23 19:41:32', NULL),
(192, 65, '1', NULL, 'Custom Incident', '103.137.229.149', NULL, 'A case of identity theft was reported, where an individual’s personal information was used to make unauthorised transactions', 23.8324474, 90.3636866, NULL, 'R9J7+XCG, Pallabi, Dhaka', NULL, 1, '2025-02-23 19:44:22', '2025-02-23 19:44:22', NULL),
(194, 65, '1', NULL, 'Custom Incident', '103.137.229.149', NULL, 'A vehicle collision resulting in injuries, property damage, or traffic disruption.', 23.8356881, 90.3730093, 'g%', 'R9PF+863, Pallabi, Dhaka', 'alert/1741239808_temp_1000006227.jpg', 1, '2025-03-06 11:43:28', '2025-03-06 11:43:29', NULL),
(196, 65, '1', 14, NULL, '103.137.229.149', NULL, 'women absusinf', 23.8356984, 90.3730879, NULL, 'House#1102, Pallabi, Dhaka', 'alert/1741593532_temp_1af83414-46a1-4a17-9a83-434f402c880c6707574871278699368.jpg', 1, '2025-03-10 13:58:52', '2025-03-10 13:58:52', NULL),
(197, 57, '1', 23, 'Custom Incident', '103.187.94.114', NULL, 'A case where a wild or domestic animal injures a person or causes a threat.', 23.7654922, 90.3636554, 'duuhd', '6, Mohammadpur, Dhaka', NULL, 1, '2025-03-11 01:35:34', '2025-03-11 01:35:34', NULL),
(202, 58, '2', NULL, 'Police Alert', '103.137.229.149', NULL, 'fire in industrial branch ', 23.8357564, 90.3730803, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-03-12 14:19:38', '2025-03-12 14:19:38', NULL),
(203, 149, '1', 1, NULL, '103.137.229.149', NULL, 'IPhone Stolen', 23.8357497, 90.3731101, '1000', 'R9PF+863, Pallabi, Dhaka', 'alert/1741768945_temp_1000023055.jpg', 1, '2025-03-12 14:42:25', '2025-03-12 14:42:25', NULL),
(204, 149, '3', 15, NULL, '103.137.229.149', NULL, 'বাসায় আগুন লাগলো', 23.8357557, 90.3731369, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-03-12 14:47:12', '2025-03-12 14:47:12', NULL),
(205, 149, '3', 16, NULL, '103.137.229.149', NULL, 'আগুন আগুন', 23.835689, 90.3731467, NULL, 'House#1102, Pallabi, Dhaka', NULL, 1, '2025-03-12 14:47:55', '2025-03-12 14:47:55', NULL),
(206, 65, '1,2,4,3', 15, NULL, '103.137.229.149', NULL, 'A case where a wild or domestic animal injures a person or causes a threat.', 23.8359467, 90.3731917, NULL, 'R9PF+97G, Pallabi, Dhaka', NULL, 1, '2025-03-12 14:54:31', '2025-03-12 14:54:31', NULL),
(207, 69, '4', NULL, 'Ambulance Alert', '103.137.229.149', NULL, 'ambulance lagbe', 23.835728, 90.3731056, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-03-12 15:22:23', '2025-03-12 15:22:23', NULL),
(208, 45, '1', 1, 'Custom Incident', '103.217.111.244', NULL, 'Money Bag Churi hoe gasae. Pele janan', 23.751156899999994, 90.36275269999997, 'Flat 3B', 'Q927+J4P, Dhaka', 'alert/1741798810_temp_710821a9-aaba-4b56-856f-9ba1b4d726043662771974507486486.jpg', 3, '2025-03-12 23:00:10', '2025-03-12 23:00:10', NULL),
(209, 58, '2', NULL, 'Police Alert', '103.137.229.149', NULL, 'test police alert', 23.8357274, 90.3730297, NULL, 'R9PF+863, Pallabi, Dhaka', NULL, 1, '2025-03-13 19:12:46', '2025-03-13 19:12:46', NULL),
(210, 45, '2,1', 2, 'Custom Incident', '103.217.111.244', NULL, 'amar basay dataki hochhe', 23.751167800000015, 90.36279380000002, 'xc', 'Q927+J4P, Dhaka', 'alert/1742047365_temp_f6ccd012-0d53-4da0-bc69-0995b99084f38744086120907635831.jpg', 3, '2025-03-15 20:02:45', '2025-03-15 20:02:45', NULL),
(211, 45, '2,1', NULL, 'Robbery', '103.217.111.244', NULL, '৫-১০ জন মিলে আমার বাসাতে এসেছে। সবার হাতে দেশীয় অস্ত্র।', 23.751162199999982, 90.36277669999998, NULL, 'Q927+J4P, Dhaka', NULL, 3, '2025-03-17 20:38:46', '2025-03-17 20:38:46', NULL),
(212, 45, '2', NULL, 'Police Alert', '103.217.111.244', NULL, 'আমার বাসাতে ডাকাতি হচ্ছে,  সবার হাতে দেশে অস্ত্র আমাকে সাহায্য করুন।', 23.751133199999995, 90.36278010000001, NULL, '91 Sher-E-Bangla Rd, Dhaka', NULL, 3, '2025-03-17 20:39:52', '2025-03-17 20:39:52', NULL),
(213, 43, '2', NULL, 'Police Alert', '103.83.235.169', NULL, 'Test Police Alert', 23.785970700000014, 90.3675814, 'fat 9D', '247/1, মিরপুর, ঢাকা', NULL, 1, '2025-03-17 23:47:21', '2025-03-17 23:47:21', NULL),
(214, 56, '2,1', 6, 'ga', '103.187.94.114', NULL, 'kichu bokhate chele rastae bhangchur korche', 23.7655877, 90.36367380000002, NULL, '7, Mohammadpur, Dhaka', NULL, 1, '2025-03-18 01:14:37', '2025-03-18 01:14:37', NULL),
(215, 43, '1', 1, NULL, '37.111.204.190', NULL, 'I lost my mobile', 23.7280146, 90.3970858, 'Shohid Minar', 'P9HX+72R, Ramna, Dhaka', 'alert/1742266966_temp_145ce2b1-0775-41ea-9a12-80424232db34871393364406289970.jpg', 1, '2025-03-18 09:02:46', '2025-03-18 09:02:46', NULL),
(216, 56, '1', 6, NULL, '37.111.212.90', NULL, 'kichu chele utpat korche', 23.7280531, 90.3970705, NULL, 'P9HX+72R, Ramna, Dhaka', 'alert/1742266979_temp_a918e000-3814-4e99-95f3-49eaf895c39b2479008652338479260.jpg', 1, '2025-03-18 09:02:59', '2025-03-18 09:02:59', NULL),
(217, 45, '2,1', 2, 'Dak', '37.111.212.61', NULL, '5 jon dakat', 23.728027300000004, 90.40957249999997, NULL, 'Building # 8, 1205, রমনা, ঢাকা', NULL, 1, '2025-03-18 11:22:28', '2025-03-18 11:22:28', NULL),
(218, 43, '2', NULL, 'Police Alert', '37.111.204.190', NULL, 'Test Police alert', 23.727766699999993, 90.41002200000003, 'Sorastra vobon', 'G.P.O., 1205, Motijheel, Dhaka', NULL, 1, '2025-03-18 13:23:14', '2025-03-18 13:23:14', NULL),
(219, 58, '2', NULL, 'Police Alert', '103.199.84.254', NULL, 'নিউ টেস্ট অ্যালার্ট ফর লোকেশন', 23.8358622, 90.3672909, '১১০১', 'House 501, পল্লবী, ঢাকা', NULL, 1, '2025-03-18 14:35:13', '2025-03-18 14:35:13', NULL),
(220, 69, '1', 11, NULL, '103.199.84.254', NULL, '5', 23.8359467, 90.3731917, NULL, 'R9PF+97G, Pallabi, Dhaka', NULL, 1, '2025-03-19 12:11:51', '2025-03-19 12:11:51', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `alert_responses`
--

CREATE TABLE `alert_responses` (
  `id` bigint UNSIGNED NOT NULL,
  `alert_id` int NOT NULL,
  `responder_id` int NOT NULL,
  `responder_type` int DEFAULT NULL,
  `message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `alert_responses`
--

INSERT INTO `alert_responses` (`id`, `alert_id`, `responder_id`, `responder_type`, `message`, `created_at`, `updated_at`, `deleted_at`) VALUES
(2, 1, 56, 1, 'dhoa dekha jache', '2024-11-11 20:19:40', '2024-11-11 20:19:40', NULL),
(3, 1, 64, 1, 'kothay', '2024-11-11 20:24:11', '2024-11-11 20:24:11', NULL),
(9, 2, 85, 2, 'ok', '2024-11-11 22:14:45', '2024-11-11 22:14:45', NULL),
(12, 4, 48, 1, 'আসিফ ভাই নিয়ে গেছ', '2024-11-11 23:53:54', '2024-11-11 23:53:54', NULL),
(13, 4, 65, 1, NULL, '2024-11-12 01:50:16', '2024-11-12 01:50:16', NULL),
(15, 3, 66, 2, NULL, '2024-11-12 19:57:12', '2024-11-12 19:57:12', NULL),
(16, 3, 58, 1, 'hello3now', '2024-11-12 19:58:51', '2024-11-12 19:58:51', NULL),
(17, 6, 64, 1, 'nice', '2024-11-12 20:14:44', '2024-11-12 20:14:44', NULL),
(18, 6, 66, 2, NULL, '2024-11-18 02:00:21', '2024-11-18 02:00:21', NULL),
(19, 1, 66, 2, 'pppoopp', '2024-11-19 00:10:02', '2024-11-19 00:10:02', NULL),
(20, 3, 65, 1, NULL, '2024-11-19 19:41:22', '2024-11-19 19:41:22', NULL),
(23, 1, 67, 3, NULL, '2024-11-21 00:13:02', '2024-11-21 00:13:02', NULL),
(30, 17, 86, 2, 'yes nuru', '2024-11-21 01:03:10', '2024-11-21 01:03:10', NULL),
(31, 18, 86, 2, 'yessss', '2024-11-21 01:35:14', '2024-11-21 01:35:14', NULL),
(32, 18, 64, 1, 'what’s happened', '2024-11-21 01:36:33', '2024-11-21 01:36:33', NULL),
(33, 12, 84, 2, 'I am coming', '2024-11-21 02:13:11', '2024-11-21 02:13:11', NULL),
(34, 20, 84, 2, 'Coming Bhai', '2024-11-21 02:19:20', '2024-11-21 02:19:20', NULL),
(36, 13, 65, 1, NULL, '2024-11-22 01:52:42', '2024-11-22 01:52:42', NULL),
(37, 22, 48, 1, 'নুরুল ভাই আসতে পারবো নাহ', '2024-11-29 02:39:08', '2024-11-29 02:39:08', NULL),
(38, 25, 65, 1, 'sldfhjodsughdopti', '2024-12-05 00:51:50', '2024-12-05 00:51:50', NULL),
(39, 25, 43, 1, 'coming', '2024-12-05 01:42:45', '2024-12-05 01:42:45', NULL),
(40, 22, 7, 2, NULL, '2024-12-05 21:16:36', '2024-12-05 21:16:36', NULL),
(41, 25, 7, 2, 'fgdfgh', '2024-12-05 21:16:52', '2024-12-05 21:16:52', NULL),
(42, 16, 7, 2, '6464', '2024-12-05 21:17:16', '2024-12-05 21:17:16', NULL),
(43, 24, 65, 1, NULL, '2024-12-09 19:55:14', '2024-12-09 19:55:14', NULL),
(44, 4, 43, 1, 'amar Mobile', '2024-12-14 22:17:54', '2024-12-14 22:17:54', NULL),
(45, 13, 64, 1, 'test response', '2024-12-29 11:41:27', '2024-12-29 11:41:27', NULL),
(46, 3, 87, 1, NULL, '2024-12-30 16:19:29', '2024-12-30 16:19:29', NULL),
(47, 35, 45, 1, 'testing response', '2024-12-31 17:56:56', '2024-12-31 17:56:56', NULL),
(48, 37, 58, 1, 'kicu bolbo na', '2025-01-02 17:59:59', '2025-01-02 17:59:59', NULL),
(50, 37, 90, 2, NULL, '2025-01-02 18:42:39', '2025-01-02 18:42:39', NULL),
(51, 37, 67, 3, 'bdnhs', '2025-01-02 18:45:02', '2025-01-02 18:45:02', NULL),
(52, 38, 56, 1, 'matro notification ashlo', '2025-01-03 21:33:41', '2025-01-03 21:33:41', NULL),
(53, 39, 84, 2, 'I am comming', '2025-01-03 22:08:33', '2025-01-03 22:08:33', NULL),
(54, 38, 84, 2, 'Do not worry. comming', '2025-01-03 22:09:29', '2025-01-03 22:09:29', NULL),
(55, 42, 58, 1, 'hfyfgf', '2025-01-05 19:18:24', '2025-01-05 19:18:24', NULL),
(56, 43, 64, 1, 'bchv', '2025-01-05 19:33:18', '2025-01-05 19:33:18', NULL),
(57, 44, 58, 1, 'ki mobile?', '2025-01-06 18:27:05', '2025-01-06 18:27:05', NULL),
(58, 44, 86, 2, 'yes', '2025-01-07 08:20:12', '2025-01-07 08:20:12', NULL),
(59, 45, 92, 1, 'I\'m checking', '2025-01-07 08:23:20', '2025-01-07 08:23:20', NULL),
(60, 45, 58, 1, '🚣‍♂️', '2025-01-07 08:29:40', '2025-01-07 08:29:40', NULL),
(61, 46, 58, 1, 'kono plan ase?', '2025-01-07 18:05:51', '2025-01-07 18:05:51', NULL),
(62, 47, 43, 1, 'coming', '2025-01-13 00:12:30', '2025-01-13 00:12:30', NULL),
(63, 48, 56, 1, 'ki hoise', '2025-01-13 01:56:16', '2025-01-13 01:56:16', NULL),
(64, 58, 58, 1, 'dakat ke', '2025-01-13 17:43:41', '2025-01-13 17:43:41', NULL),
(66, 85, 56, 1, 'hi', '2025-01-15 21:49:35', '2025-01-15 21:49:35', NULL),
(67, 89, 70, 2, NULL, '2025-01-16 16:30:39', '2025-01-16 16:30:39', NULL),
(68, 80, 70, 2, NULL, '2025-01-16 16:30:57', '2025-01-16 16:30:57', NULL),
(69, 40, 70, 2, NULL, '2025-01-16 16:31:09', '2025-01-16 16:31:09', NULL),
(70, 34, 70, 2, NULL, '2025-01-16 16:31:18', '2025-01-16 16:31:18', NULL),
(71, 43, 66, 2, NULL, '2025-01-16 16:32:01', '2025-01-16 16:32:01', NULL),
(72, 33, 66, 2, NULL, '2025-01-16 16:32:11', '2025-01-16 16:32:11', NULL),
(73, 89, 67, 3, NULL, '2025-01-16 16:32:54', '2025-01-16 16:32:54', NULL),
(74, 88, 67, 3, 'fff', '2025-01-16 16:33:07', '2025-01-16 16:33:07', NULL),
(75, 86, 67, 3, NULL, '2025-01-16 16:58:54', '2025-01-16 16:58:54', NULL),
(76, 87, 67, 3, NULL, '2025-01-16 16:59:09', '2025-01-16 16:59:09', NULL),
(77, 84, 66, 2, NULL, '2025-01-16 16:59:52', '2025-01-16 16:59:52', NULL),
(78, 81, 66, 2, NULL, '2025-01-16 17:00:00', '2025-01-16 17:00:00', NULL),
(79, 89, 68, 4, NULL, '2025-01-16 17:00:45', '2025-01-16 17:00:45', NULL),
(80, 84, 68, 4, NULL, '2025-01-16 17:00:54', '2025-01-16 17:00:54', NULL),
(81, 87, 68, 4, NULL, '2025-01-16 17:01:07', '2025-01-16 17:01:07', NULL),
(82, 41, 66, 2, NULL, '2025-01-16 17:31:10', '2025-01-16 17:31:10', NULL),
(83, 88, 58, 1, NULL, '2025-01-16 21:57:00', '2025-01-16 21:57:00', NULL),
(84, 91, 84, 2, 'I am comming. Do not worry.', '2025-01-16 22:07:22', '2025-01-16 22:07:22', NULL),
(85, 40, 69, 1, 'FIGC thy CTC uvghjb vujhijhhhnigiigviiv ugghihg ug', '2025-01-17 20:33:06', '2025-01-17 20:33:06', NULL),
(86, 99, 65, 1, NULL, '2025-01-20 18:40:23', '2025-01-20 18:40:23', NULL),
(87, 71, 94, 1, '01234567890', '2025-01-21 12:05:25', '2025-01-21 12:05:25', NULL),
(88, 90, 94, 1, '01234567890', '2025-01-21 12:05:39', '2025-01-21 12:05:39', NULL),
(89, 16, 94, 1, '01234567890', '2025-01-21 12:06:10', '2025-01-21 12:06:10', NULL),
(90, 89, 94, 1, '01234567890', '2025-01-21 14:32:49', '2025-01-21 14:32:49', NULL),
(91, 101, 84, 2, 'Astaci', '2025-01-22 18:29:49', '2025-01-22 18:29:49', NULL),
(92, 101, 64, 1, 'nice', '2025-01-22 18:30:30', '2025-01-22 18:30:30', NULL),
(93, 2, 58, 1, 'gcugug', '2025-01-25 14:36:11', '2025-01-25 14:36:11', NULL),
(94, 106, 66, 2, 'mmm', '2025-01-25 14:40:54', '2025-01-25 14:40:54', NULL),
(95, 106, 67, 3, 'vjchh', '2025-01-25 14:41:03', '2025-01-25 14:41:03', NULL),
(96, 106, 65, 1, 'g hcuvuv', '2025-01-25 14:42:32', '2025-01-25 14:42:32', NULL),
(97, 106, 68, 4, 'f yc', '2025-01-25 14:42:52', '2025-01-25 14:42:52', NULL),
(98, 109, 64, 1, 'nice', '2025-01-26 19:16:16', '2025-01-26 19:16:16', NULL),
(99, 109, 66, 2, 'coming', '2025-01-26 19:17:15', '2025-01-26 19:17:15', NULL),
(100, 109, 71, 3, NULL, '2025-01-26 19:18:46', '2025-01-26 19:18:46', NULL),
(101, 109, 68, 4, '35464', '2025-01-26 19:19:49', '2025-01-26 19:19:49', NULL),
(102, 109, 69, 1, 'iyhimnhu', '2025-01-26 19:20:52', '2025-01-26 19:20:52', NULL),
(104, 131, 58, 1, 'bsbshshshbsbsb', '2025-01-27 18:29:21', '2025-01-27 18:29:21', NULL),
(105, 139, 64, 1, 'nice sam', '2025-01-27 19:18:26', '2025-01-27 19:18:26', NULL),
(106, 140, 66, 2, '216514', '2025-01-27 19:19:26', '2025-01-27 19:19:26', NULL),
(107, 141, 66, 2, 'ituy', '2025-01-27 19:20:24', '2025-01-27 19:20:24', NULL),
(108, 141, 64, 1, 'ok', '2025-01-27 19:20:40', '2025-01-27 19:20:40', NULL),
(109, 143, 64, 1, 'good boy', '2025-01-28 01:33:39', '2025-01-28 01:33:39', NULL),
(110, 143, 56, 1, 'do you need help.. what accident?', '2025-01-28 02:04:35', '2025-01-28 02:04:35', NULL),
(111, 143, 65, 1, 'is it ok now', '2025-01-28 11:15:06', '2025-01-28 11:15:06', NULL),
(112, 145, 84, 2, 'Police will come quickly', '2025-01-28 12:49:31', '2025-01-28 12:49:31', NULL),
(113, 145, 93, 1, 'I am nearby', '2025-01-28 12:50:14', '2025-01-28 12:50:14', NULL),
(114, 159, 64, 1, 'nice', '2025-01-28 16:37:42', '2025-01-28 16:37:42', NULL),
(115, 120, 58, 1, NULL, '2025-01-30 15:24:03', '2025-01-30 15:24:03', NULL),
(116, 124, 45, 1, 'xcv', '2025-02-03 19:34:49', '2025-02-03 19:34:49', NULL),
(117, 164, 64, 1, 'good', '2025-02-08 19:04:48', '2025-02-08 19:04:48', NULL),
(118, 164, 58, 1, 'bujhlam', '2025-02-08 19:04:57', '2025-02-08 19:04:57', NULL),
(119, 164, 43, 1, 'got it', '2025-02-08 19:12:25', '2025-02-08 19:12:25', NULL),
(120, 168, 65, 1, NULL, '2025-02-12 16:27:43', '2025-02-12 16:27:43', NULL),
(121, 166, 65, 1, '3.02', '2025-02-13 13:16:28', '2025-02-13 13:16:28', NULL),
(122, 2, 65, 1, NULL, '2025-02-16 11:53:21', '2025-02-16 11:53:21', NULL),
(123, 172, 58, 1, NULL, '2025-02-16 12:45:54', '2025-02-16 12:45:54', NULL),
(124, 175, 58, 1, 'dibona reply', '2025-02-17 18:30:25', '2025-02-17 18:30:25', NULL),
(125, 177, 58, 1, 'dd', '2025-02-20 15:40:44', '2025-02-20 15:40:44', NULL),
(126, 178, 58, 1, 'cff', '2025-02-20 15:41:04', '2025-02-20 15:41:04', NULL),
(127, 26, 69, 1, 'o', '2025-02-20 19:33:41', '2025-02-20 19:33:41', NULL),
(128, 185, 64, 1, 'hgagsg', '2025-02-20 19:50:55', '2025-02-20 19:50:55', NULL),
(129, 193, 93, 1, 'tor chok bhalo koira khuila dek', '2025-02-24 22:58:40', '2025-02-24 22:58:40', NULL),
(130, 192, 58, 1, NULL, '2025-02-26 01:27:57', '2025-02-26 01:27:57', NULL),
(131, 166, 64, 1, 'hbb', '2025-02-27 15:48:14', '2025-02-27 15:48:14', NULL),
(132, 41, 58, 1, 'hb', '2025-02-27 19:42:56', '2025-02-27 19:42:56', NULL),
(133, 143, 87, 1, 'jk', '2025-03-01 00:38:17', '2025-03-01 00:38:17', NULL),
(134, 192, 141, 1, 'chhg', '2025-03-06 10:12:48', '2025-03-06 10:12:48', NULL),
(135, 34, 58, 1, 'ভভ', '2025-03-09 23:16:16', '2025-03-09 23:16:16', NULL),
(136, 196, 58, 1, NULL, '2025-03-10 15:31:46', '2025-03-10 15:31:46', NULL),
(137, 194, 58, 1, NULL, '2025-03-10 15:32:27', '2025-03-10 15:32:27', NULL),
(138, 197, 43, 1, 'ok', '2025-03-11 01:46:43', '2025-03-11 01:46:43', NULL),
(139, 197, 45, 1, 'কি গ্রুপ', '2025-03-11 04:49:51', '2025-03-11 04:49:51', NULL),
(142, 198, 147, 2, 'ddjyukiouomhli', '2025-03-12 12:43:51', '2025-03-12 12:43:51', NULL),
(143, 199, 147, 2, NULL, '2025-03-12 13:07:29', '2025-03-12 13:07:29', NULL),
(145, 202, 147, 2, NULL, '2025-03-12 14:19:54', '2025-03-12 14:19:54', NULL),
(148, 205, 148, 3, NULL, '2025-03-12 14:48:53', '2025-03-12 14:48:53', NULL),
(149, 206, 149, 1, 'ওকে', '2025-03-12 14:55:07', '2025-03-12 14:55:07', NULL),
(150, 206, 148, 3, 'ncncv', '2025-03-12 14:55:33', '2025-03-12 14:55:33', NULL),
(154, 206, 70, 2, NULL, '2025-03-12 15:14:26', '2025-03-12 15:14:26', NULL),
(155, 209, 84, 2, 'I would be available', '2025-03-13 19:14:00', '2025-03-13 19:14:00', NULL),
(156, 210, 84, 2, 'ami kasai aci. Donot worry. astaci.', '2025-03-17 20:41:27', '2025-03-17 20:41:27', NULL),
(157, 211, 84, 2, 'ami Force nia astaci.', '2025-03-17 20:41:54', '2025-03-17 20:41:54', NULL),
(158, 86, 90, 2, NULL, '2025-03-17 23:32:54', '2025-03-17 23:32:54', NULL),
(159, 213, 90, 2, 'test', '2025-03-17 23:48:29', '2025-03-17 23:48:29', NULL),
(160, 210, 56, 1, 'আমি কাছেই আছি লোকজন নিয়ে আসছি। বিয়ে পাবেন না', '2025-03-18 01:17:16', '2025-03-18 01:17:16', NULL),
(161, 215, 45, 1, 'I have found a mobile. Please share the details.', '2025-03-18 09:04:35', '2025-03-18 09:04:35', NULL),
(162, 217, 84, 2, 'ami astaci', '2025-03-18 11:24:22', '2025-03-18 11:24:22', NULL),
(163, 217, 56, 1, 'bhor paben na.. amra ashchi', '2025-03-18 11:25:10', '2025-03-18 11:25:10', NULL),
(164, 218, 84, 2, 'Coming soon', '2025-03-18 13:23:36', '2025-03-18 13:23:36', NULL),
(165, 219, 90, 2, 'okay', '2025-03-18 14:37:37', '2025-03-18 14:37:37', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Community', 'Category for emergency alerts', '2024-09-15 14:19:07', '2024-09-15 14:19:07'),
(2, 'Police', 'Category for Police alerts', '2024-09-15 14:19:07', '2024-09-15 14:19:07'),
(3, 'Fire Service', 'Category for Fire Service alerts', '2024-09-15 14:19:07', '2024-09-15 14:19:07'),
(4, 'Abbulance', 'Category for Abbulance alerts', '2024-09-15 14:19:07', '2024-09-15 14:19:07');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fnflocations`
--

CREATE TABLE `fnflocations` (
  `id` bigint UNSIGNED NOT NULL,
  `fnf_id` int NOT NULL,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `label` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fnflocations`
--

INSERT INTO `fnflocations` (`id`, `fnf_id`, `latitude`, `longitude`, `label`, `created_at`, `updated_at`) VALUES
(4, 12, 23.12, 90.23, 'home', '2024-12-19 01:20:00', '2024-12-19 01:20:00'),
(5, 12, 23.23, 90.012, 'WoRk', '2024-12-19 01:25:58', '2024-12-19 01:25:58'),
(6, 12, 23.18, 90.11, 'WoRkdhjekhyekryprk', '2024-12-19 01:33:36', '2024-12-19 01:33:36'),
(7, 12, 23.18, 90.11, 'WoRkdhjekhyekryprk', '2024-12-19 03:45:11', '2024-12-19 03:45:11'),
(54, 21, 23.844834658204093, 90.3709156003959, 'cc', '2024-12-31 15:51:06', '2024-12-31 15:51:06'),
(60, 31, 23.843868032013944, 90.37289190988861, 'home', '2024-12-31 20:32:04', '2024-12-31 20:32:04'),
(65, 47, 23.846630127930766, 90.37327704016417, 'aaa', '2025-01-02 11:11:30', '2025-01-02 11:11:30'),
(70, 11, 23.839668098490748, 90.37233873475094, 'home', '2025-01-02 19:22:08', '2025-01-02 19:22:08'),
(82, 36, 23.785137843072462, 90.36756628260383, 'Home', '2025-01-06 11:40:08', '2025-01-06 11:40:08'),
(83, 36, 23.831419570604368, 90.37351692840735, 'Office', '2025-01-06 18:20:30', '2025-01-06 18:20:30'),
(88, 64, 23.75048847019727, 90.3631474666343, 'Home', '2025-01-17 12:24:19', '2025-01-17 12:24:19'),
(89, 64, 23.779961380992674, 90.41505930565648, 'Office', '2025-01-17 12:24:58', '2025-01-17 12:24:58'),
(102, 81, 23.835735788587655, 90.3730083970907, 'office', '2025-01-26 19:27:37', '2025-01-26 19:27:37'),
(109, 35, 23.838748496976933, 90.37229003453268, '365465845614h', '2025-01-27 17:09:11', '2025-01-27 17:09:11'),
(113, 4, 23.84297260061672, 90.37528803022343, 'ddd', '2025-01-28 19:10:22', '2025-01-28 19:10:22'),
(117, 51, 23.835376105786793, 90.37300312323765, 'Office', '2025-02-03 18:11:33', '2025-02-03 18:11:33'),
(118, 83, 23.84734816331779, 90.37279786082019, '12', '2025-02-08 19:00:44', '2025-02-08 19:00:44'),
(122, 14, 23.835730910075128, 90.37300023750521, 'supreox', '2025-02-20 16:08:06', '2025-02-20 16:08:06'),
(125, 75, 23.8194004884338, 90.36507968201693, '11 number', '2025-02-20 19:27:12', '2025-02-20 19:27:12'),
(126, 75, 23.830962481988138, 90.36406956062234, 'dohs gate', '2025-02-20 19:28:34', '2025-02-20 19:28:34'),
(127, 92, 23.83132633227845, 90.36503894490966, 'gate', '2025-02-20 19:54:25', '2025-02-20 19:54:25'),
(128, 92, 23.825136472143313, 90.36521379306885, '12', '2025-02-20 19:54:46', '2025-02-20 19:54:46'),
(129, 73, 23.829358048098356, 90.36387016861778, '12223333', '2025-02-20 20:18:27', '2025-02-20 20:18:27'),
(159, 8, 23.83535026680798, 90.37295072494567, 'supreox', '2025-02-26 10:40:51', '2025-02-26 10:40:51'),
(160, 8, 23.798426032358805, 90.36182200260777, 'home', '2025-02-27 20:24:29', '2025-02-27 20:24:29'),
(161, 14, 23.798490911085636, 90.36172848019038, 'home', '2025-02-28 12:04:51', '2025-02-28 12:04:51'),
(165, 48, 23.79851720650622, 90.36171120992697, 'বাসা', '2025-03-01 00:45:03', '2025-03-01 00:45:03'),
(166, 94, 23.798460371510146, 90.36164907943589, 'Home', '2025-03-03 00:04:29', '2025-03-03 00:04:29'),
(167, 63, 23.750711656727532, 90.36279315343819, 'Home', '2025-03-07 19:56:37', '2025-03-07 19:56:37');

-- --------------------------------------------------------

--
-- Table structure for table `fnfs`
--

CREATE TABLE `fnfs` (
  `id` bigint UNSIGNED NOT NULL,
  `parent_id` int NOT NULL,
  `child_id` int NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `share_status` enum('off','limited','unlimited') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `time_limit` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fnfs`
--

INSERT INTO `fnfs` (`id`, `parent_id`, `child_id`, `status`, `latitude`, `longitude`, `share_status`, `time_limit`, `created_at`, `updated_at`, `deleted_at`) VALUES
(4, 65, 87, 2, 23.8356789, 90.3731498, 'unlimited', NULL, '2024-12-05 22:43:35', '2025-03-12 14:52:42', NULL),
(8, 69, 58, 2, 23.8356813, 90.3731564, 'unlimited', NULL, '2024-12-05 22:44:30', '2025-03-20 10:17:40', NULL),
(11, 87, 65, 2, 23.7041, 90.4152, 'unlimited', NULL, '2024-12-05 22:45:21', '2025-03-19 16:11:32', NULL),
(12, 47, 64, 2, 23.8357759, 90.3730536, 'unlimited', NULL, '2024-12-01 09:51:35', '2025-03-12 14:36:38', NULL),
(14, 58, 69, 2, 23.8359467, 90.3731917, 'unlimited', NULL, '2024-12-05 22:46:55', '2025-03-19 10:27:08', NULL),
(23, 48, 69, 2, 23.8359467, 90.3731917, 'unlimited', NULL, '2024-12-14 19:00:36', '2025-03-19 10:27:08', NULL),
(24, 48, 47, 2, NULL, NULL, 'unlimited', NULL, '2024-12-14 19:04:57', NULL, NULL),
(29, 69, 87, 2, 23.8356789, 90.3731498, 'unlimited', NULL, '2024-12-14 19:14:39', '2025-03-12 14:52:42', NULL),
(33, 65, 69, 2, 23.8359467, 90.3731917, 'unlimited', NULL, '2024-12-05 22:45:57', '2025-03-19 10:27:08', NULL),
(37, 43, 56, 2, 23.7648032, 90.3835613, 'off', NULL, '2024-12-31 11:48:23', NULL, NULL),
(38, 45, 56, 2, 23.7654714, 90.3636842, 'limited', '2025-02-27 20:24:58', '2024-12-31 11:53:35', '2025-02-27 19:44:14', NULL),
(39, 56, 45, 2, 23.7281626, 90.4095989, 'limited', '2025-03-18 11:42:04', '2024-12-31 11:57:14', '2025-03-18 11:24:45', NULL),
(47, 87, 58, 2, 23.8356813, 90.3731564, 'unlimited', NULL, '2024-12-31 16:27:13', '2025-03-20 10:17:40', NULL),
(48, 58, 87, 2, 23.8356789, 90.3731498, 'unlimited', NULL, '2024-12-31 16:36:12', '2025-03-12 14:52:42', NULL),
(51, 43, 58, 2, 23.8356813, 90.3731564, 'unlimited', NULL, '2024-12-31 18:58:01', '2025-03-20 10:17:40', NULL),
(52, 43, 45, 2, 23.7281626, 90.4095989, 'limited', '2025-03-18 11:42:11', '2024-12-31 19:01:56', '2025-03-18 11:24:45', NULL),
(53, 87, 64, 2, 23.8357759, 90.3730536, 'unlimited', NULL, '2025-01-01 17:42:28', '2025-03-12 14:36:38', NULL),
(55, 64, 87, 2, 23.8355751, 90.3729716, 'off', NULL, '2025-01-01 18:11:40', NULL, NULL),
(57, 43, 92, 2, 20.6349794, 92.3226915, 'off', NULL, '2025-01-07 08:14:11', NULL, NULL),
(58, 92, 64, 2, 23.8357759, 90.3730536, 'unlimited', NULL, '2025-01-07 17:56:08', '2025-03-12 14:36:38', NULL),
(59, 92, 47, 1, NULL, NULL, 'unlimited', NULL, '2025-01-07 17:56:39', NULL, NULL),
(60, 92, 48, 2, 23.835721, 90.3730767, 'unlimited', NULL, '2025-01-07 17:56:56', '2025-02-20 11:59:26', NULL),
(63, 45, 93, 2, 23.751333, 90.362752, 'unlimited', NULL, '2025-01-17 11:39:06', '2025-03-19 19:53:31', NULL),
(64, 93, 45, 2, 23.7511111, 90.3623949, 'unlimited', NULL, '2025-01-17 11:40:56', '2025-03-20 10:45:23', NULL),
(68, 65, 45, 2, 23.7803412, 90.4074343, 'off', NULL, '2025-01-22 19:16:20', '2025-03-04 15:15:35', NULL),
(73, 64, 58, 2, 23.8356813, 90.3731564, 'unlimited', NULL, '2025-01-26 13:04:05', '2025-03-20 10:17:41', NULL),
(81, 58, 127, 2, 23.835709, 90.373034, 'limited', '2025-01-26 22:30:35', '2025-01-26 19:26:27', '2025-01-27 15:48:17', '2025-01-27 15:48:17'),
(82, 65, 100, 1, NULL, NULL, 'unlimited', NULL, '2025-01-28 19:18:32', '2025-01-28 19:18:32', NULL),
(83, 65, 58, 2, 23.8356813, 90.3731564, 'unlimited', NULL, '2025-01-28 19:23:44', '2025-03-20 10:17:41', NULL),
(86, 65, 64, 2, 23.8357539, 90.3730508, 'off', NULL, '2025-02-08 15:01:28', '2025-02-08 15:01:43', NULL),
(87, 130, 43, 2, 13.6928058, 100.7505205, 'off', NULL, '2025-02-08 19:45:37', '2025-02-15 14:10:26', NULL),
(88, 45, 131, 2, 23.7513073, 90.3628097, 'limited', '2025-02-15 16:33:13', '2025-02-15 14:32:15', '2025-02-15 16:28:13', NULL),
(89, 132, 43, 2, 13.7202558, 100.4958475, 'limited', '2025-02-23 15:13:54', '2025-02-15 14:49:48', '2025-02-23 15:03:25', NULL),
(90, 43, 132, 2, 13.6928329, 100.7504859, 'off', NULL, '2025-02-15 14:51:21', '2025-02-15 14:51:41', NULL),
(91, 58, 65, 2, 23.7041, 90.4152, 'unlimited', NULL, '2025-02-17 18:00:26', '2025-03-19 16:11:32', NULL),
(92, 58, 64, 2, 23.8183562, 90.3537492, 'limited', '2025-02-20 23:53:38', '2025-02-20 19:52:53', '2025-02-20 23:52:25', NULL),
(93, 69, 65, 1, NULL, NULL, 'off', NULL, '2025-02-27 18:03:39', '2025-02-27 18:03:39', NULL),
(94, 58, 140, 2, 23.798679672181606, 90.36205597221851, 'unlimited', NULL, '2025-03-03 00:02:25', '2025-03-20 00:45:49', NULL),
(95, 58, 141, 2, 23.83576833333333, 90.37314833333333, 'unlimited', NULL, '2025-03-03 10:18:20', '2025-03-06 23:51:28', NULL),
(96, 149, 69, 2, 23.8357417, 90.37313, 'limited', '2025-03-12 16:20:24', '2025-03-12 15:19:16', '2025-03-12 15:40:01', NULL),
(97, 56, 57, 2, 23.7653813, 90.3637459, 'unlimited', NULL, '2025-03-14 13:52:06', '2025-03-20 10:47:07', NULL),
(98, 149, 58, 2, 23.8357741, 90.3730549, 'limited', '2025-03-17 11:20:05', '2025-03-17 10:16:24', '2025-03-17 10:53:12', NULL),
(99, 45, 43, 2, 23.7280278, 90.3970736, 'limited', '2025-03-18 09:13:27', '2025-03-18 08:12:54', '2025-03-18 09:02:18', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `incidents`
--

CREATE TABLE `incidents` (
  `id` int NOT NULL,
  `category_id` int NOT NULL,
  `incident_category_id` int DEFAULT NULL,
  `title_en` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_bn` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tags` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `incidents`
--

INSERT INTO `incidents` (`id`, `category_id`, `incident_category_id`, `title_en`, `title_bn`, `tags`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Theft', 'চুরি', 'churi,haria,chori,Thaft,chor,চরি,চর', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(2, 1, 1, 'Robbery', 'ডাকাতি', 'dakat,dokat,dakat,gunda,ডাকাত,ডকাত', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(3, 1, 1, 'Snatching', 'ছিনতাই', 'chintai,cintai,chinta,চিন্তাই,চিনতাই', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(4, 1, 1, 'Murder', 'খুন/হত্যা', 'khun,khon,lash,hotta,লাশ,মারা', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(5, 1, 1, 'Vandalism', 'ভাংচুর', 'Vanchur,Bhanghur,Vanghchur,Vanchor,Bhangchor,danga,akromon,ভাচুর,কিশোর', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(6, 1, 1, 'Gang Activity', 'গ্যাং কার্যক্রম', 'kishor,gang,কিশোর', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(7, 1, 1, 'Rape', 'ধর্ষণ', 'dhorson,darson,dorson', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(8, 1, 1, 'Fraud', 'প্রতারণা', 'protarok,protarona,প্রতারক', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(9, 1, 1, 'Kidnapping', 'অপহরণ', 'uthia,nari,nori,shishu,sishu,উঠিয়ে,নারী,নারি,শিশু,শিশ', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(10, 1, 1, 'Group Attack', 'দলবদ্ধ আক্রমণ', 'onek,akromon,Vanchur,Bhanghur,Vanchor,Bhangchor,danga,kishor,gang,akromon,ভাচুর,কিশোর', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(11, 1, 1, 'Road Rage', 'রাস্তায় মারামারি', 'Maramari,rasta,pitano,পিটানো', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(12, 1, 2, 'Eve Teasing', 'ইভ টিজিং', 'Evetease,Eve,hoirani,lompot,nari,লম্পোট,নারী,নারি', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(13, 1, 2, 'Stalking', 'স্টকিং', 'Eve,hoirani,lompot,nari,khali,rasta,Following,পিছন,পিছনে,লম্পোট,নারী,নারি,খালি রাস্তা,অনুসরণ', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(14, 1, 2, 'Women Abuse', 'মহিলা নির্যাতন', 'nirjaton,nirjatan,nirzatan,nirtazaton,Eve,hoirani,lompot,nari,লম্পোট,নারী,নারি', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(15, 3, 3, 'Fire Emergency', 'আগুন ইমার্জেন্সি', 'agun,electric,fare,biddut,gas,ইলেক্ট্রিক,বিদ্যুত,গ্যাস,গ্যাস', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(16, 3, 3, 'Short Circuit', 'শর্ট সার্কিট', 'agun,electric,fare,biddut,gas,Electricity,ইলেক্ট্রিক,বিদ্যুত,গ্যাস,গ্যাস,বৈদ্যুতিক', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(17, 1, 3, 'Gas outages', 'গ্যাস বিভ্রাট', 'agun,electric,fare,biddut,gas,ইলেক্ট্রিক,বিদ্যুত,গ্যাস,গ্যাস', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(18, 1, 4, 'Missing Person', 'হারিয়ে যাওয়া ব্যক্তি', 'haria,nari,nori,shishu,sishu,prani,নারী,নারি,শিশু,শিশ', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(19, 1, 4, 'Missing Pet', 'হারিয়ে যাওয়া প্রানী', 'haria,dog,cat,kukur,biral,pakhi,kobutor,কুকুর,বিড়াল,পাখি,কবুতর', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(20, 1, 5, 'Found Person', 'ব্যক্তি পাওয়া গেছে', 'haria,nari,nori,shishu,sishu,prani,bekti,purush,nari,নারী,নারি,শিশু,শিশ,পুরুষ', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(21, 1, 4, 'Missing items', 'হারানো জিনিস', 'haria,money,mobile,card,ID,taka,Documents,Equipment,হারিয়ে,মানি,মোবাইল,কার্ড,আইডি,ডকুমেন্ট,সামগ্রি,সামগ্রী', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(22, 1, 5, 'Found items', 'জিনিস পাওয়া গেছে', 'haria,money,mobile,card,ID,taka,Documents,Equipment,হারিয়ে,মানি,মোবাইল,কার্ড,আইডি,ডকুমেন্ট,সামগ্রি,সামগ্রী', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(23, 1, 6, 'Blood Needed', 'রক্ত প্রয়োজন', 'Rokto,balad,রকত', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(24, 1, 7, 'Child Abuse', 'শিশু নির্যাতন', 'nirjaton,nirjatan,nirzatan,nirtazaton,sishu,hoirani,lompot,শিশু,শিশ', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(25, 1, 7, 'Animal Attack', 'প্রাণীর আক্রমণ', 'dog,cat,snake,bisakto,kamor,কুকুর,বিড়াল,সাপ,বিষা,বিস', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(26, 1, 7, 'Pet Rescue', 'পোষা প্রাণী উদ্ধার', 'dog,cat,kukur,biral,pakhi,kobutor,emergency,কুকুর,বিড়াল,পাখি,কবুতর', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(27, 1, 7, 'Traffic Hazard', 'ট্রাফিক সমস্যা', 'zanzot,janjo,gari,rasta,road,যানযট,গারি,গাড়ি,গাড়ী,রাস্তা,রোড', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(28, 1, 7, 'Domestic Violence', 'বাসার ভিতর নির্যাতন', 'nari,nori,shishu,sishu,নারী,নারি,শিশু,শিশ', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(29, 1, 7, 'Accident', 'দুর্ঘটনা', 'durghotona,accident,durgha,risk,রিস্ক', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(30, 1, 7, 'Medical Emergency', 'জরুরি চিকিৎসা', 'imargency,osustho,heart,molom,ইমার্জেন্সি,অসুস্থ,হার্ট,মলম', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(31, 1, 7, 'Flood Incident', 'বন্যা', 'drain,moila,gondho,bonna,banna,Water Lodging,ড্রেন,দুর্গন্ধ,পানি জমে যাওয়া', '2025-03-10 11:12:19', '2025-03-10 11:12:19'),
(32, 1, 7, 'Donation Required', 'দান প্রয়োজন', 'Dan,gorib,osustho,গরিব,গরীব,অসুস্থ', '2025-03-10 11:12:19', '2025-03-10 11:12:19');

-- --------------------------------------------------------

--
-- Table structure for table `incident_categories`
--

CREATE TABLE `incident_categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name_en` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_bn` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `incident_categories`
--

INSERT INTO `incident_categories` (`id`, `name_en`, `name_bn`, `created_at`, `updated_at`) VALUES
(1, 'Violation', 'সহিংসতা', '2025-03-10 11:12:19', '2025-03-10 11:12:40'),
(2, 'Woman Insecurity', 'নারীর ঝুঁকি', '2025-03-10 11:12:23', '2025-03-10 11:12:45'),
(3, 'Fire', 'আগুন', '2025-03-10 11:12:26', '2025-03-10 11:12:48'),
(4, 'Missing', 'হারানো', '2025-03-10 11:12:29', '2025-03-10 11:12:50'),
(5, 'Found', 'খুজে পাওয়া', '2025-03-10 11:12:32', '2025-03-10 11:12:54'),
(6, 'Blood Needed', 'রক্ত প্রয়োজন', '2025-03-10 11:12:34', '2025-03-10 11:12:57'),
(7, 'Others', 'অন্যান্য', '2025-03-10 11:12:37', '2025-03-10 11:12:59');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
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
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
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
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2024_08_25_072209_create_personal_access_tokens_table', 1),
(5, '2024_08_25_082633_create_products_table', 1),
(6, '2024_08_27_051816_create_temps_table', 1),
(7, '2024_09_29_060615_create_police_table', 2),
(8, '2024_09_29_070552_create_user_types_table', 3),
(9, '2024_09_29_070647_create_thanas_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int NOT NULL,
  `amount` double NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `user_id`, `amount`, `status`, `currency`, `transaction_id`, `created_at`, `updated_at`) VALUES
(4, 2, 20, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 16:49:25', '2025-01-15 16:49:25'),
(5, 2, 20, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 16:53:05', '2025-01-15 16:53:05'),
(6, 2, 20, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 16:56:20', '2025-01-15 16:56:20'),
(7, 2, 20, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 16:57:30', '2025-01-15 16:57:30'),
(8, 27, 10, 'Pending', 'BDT', '65-1736946016838', '2025-01-15 19:15:31', '2025-01-15 19:15:31'),
(9, 27, 10, 'Pending', 'BDT', '65-1736946988928', '2025-01-15 19:31:45', '2025-01-15 19:31:45'),
(10, 2, 10, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 19:36:29', '2025-01-15 19:36:29'),
(11, 2, 10, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 19:38:27', '2025-01-15 19:38:27'),
(12, 2, 10, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 19:38:31', '2025-01-15 19:38:31'),
(13, 2, 10, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 20:43:57', '2025-01-15 20:43:57'),
(14, 2, 10, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 20:57:06', '2025-01-15 20:57:06'),
(15, 2, 10, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 21:01:30', '2025-01-15 21:01:30'),
(16, 2, 10, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 21:02:29', '2025-01-15 21:02:29'),
(17, 2, 10, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 21:04:28', '2025-01-15 21:04:28'),
(18, 2, 10, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 21:13:26', '2025-01-15 21:13:26'),
(19, 2, 10, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 21:19:24', '2025-01-15 21:19:24'),
(20, 2, 10, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 21:20:31', '2025-01-15 21:20:31'),
(21, 2, 10, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 21:23:36', '2025-01-15 21:23:36'),
(22, 2, 10, 'Pending', 'BDT', 'jhguyf56456', '2025-01-15 23:54:32', '2025-01-15 23:54:32'),
(23, 27, 10, 'Success', 'BDT', '64-1737031566238', '2025-01-16 18:46:46', '2025-01-16 18:46:46'),
(24, 45, 10, 'Success', 'BDT', '45-1737032303501', '2025-01-16 18:59:34', '2025-01-16 18:59:34'),
(25, 58, 10, 'Success', 'BDT', '58-1737033404217', '2025-01-16 19:18:04', '2025-01-16 19:18:04'),
(26, 58, 10, 'Success', 'BDT', '58-1737034393677', '2025-01-16 19:34:06', '2025-01-16 19:34:06'),
(27, 65, 10, 'Success', 'BDT', '65-1737034903412', '2025-01-16 19:42:35', '2025-01-16 19:42:35'),
(28, 43, 10, 'Success', 'BDT', '43-1737046657230', '2025-01-16 22:58:39', '2025-01-16 22:58:39'),
(29, 45, 10, 'Success', 'BDT', '45-1737052251999', '2025-01-17 00:31:31', '2025-01-17 00:31:31'),
(30, 93, 10, 'Success', 'BDT', '93-1737092387736', '2025-01-17 11:40:31', '2025-01-17 11:40:31'),
(31, 69, 35, 'Pending', 'BDT', '69-1737288591916', '2025-01-19 18:25:49', '2025-01-19 18:25:49'),
(32, 69, 35, 'Pending', 'BDT', '69-1737297714484', '2025-01-19 20:54:04', '2025-01-19 20:54:04'),
(33, 87, 35, 'Pending', 'BDT', '87-1737356823825', '2025-01-20 13:22:27', '2025-01-20 13:22:27'),
(34, 94, 35, 'Success', 'BDT', '94-1737376535161', '2025-01-20 18:36:24', '2025-01-20 18:36:24'),
(35, 56, 35, 'Success', 'BDT', '56-1737547912214', '2025-01-22 18:12:51', '2025-01-22 18:12:51'),
(36, 127, 35, 'Pending', 'BDT', '127-1737898105223', '2025-01-26 19:43:34', '2025-01-26 19:43:34'),
(37, 132, 35, 'Success', 'BDT', '132-1739609310763', '2025-02-15 14:49:27', '2025-02-15 14:49:27'),
(38, 58, 35, 'Pending', 'BDT', '58-1739766867697', '2025-02-17 10:49:44', '2025-02-17 10:49:44'),
(39, 58, 35, 'Pending', 'BDT', '58-1739766877019', '2025-02-17 10:49:47', '2025-02-17 10:49:47'),
(40, 45, 35, 'Pending', 'BDT', '45-1739868655770', '2025-02-18 15:00:04', '2025-02-18 15:00:04'),
(41, 45, 35, 'Success', 'BDT', '45-1739888005454', '2025-02-18 20:14:00', '2025-02-18 20:14:00'),
(42, 2, 10, 'Pending', 'BDT', '67b9b6ab9a095', '2025-02-22 17:36:11', '2025-02-22 17:36:11'),
(43, 64, 111, 'Pending', 'BDT', '64-1740302530416', '2025-02-23 15:22:51', '2025-02-23 15:22:51'),
(45, 64, 10, 'Success', 'BDT', '64-1740305355945', '2025-02-23 16:09:50', '2025-02-23 16:09:50'),
(46, 56, 35, 'Success', 'BDT', '56-1740316829653', '2025-02-23 19:21:55', '2025-02-23 19:21:55'),
(47, 65, 35, 'Pending', 'BDT', '65-1740317116011', '2025-02-23 19:41:24', '2025-02-23 19:41:24'),
(48, 92, 35, 'Pending', 'BDT', '92-1740398973504', '2025-02-24 18:25:13', '2025-02-24 18:25:13'),
(49, 93, 35, 'Success', 'BDT', '93-1740414797439', '2025-02-24 22:34:00', '2025-02-24 22:34:00'),
(50, 65, 35, 'Pending', 'BDT', '65-1740634636734', '2025-02-27 11:52:31', '2025-02-27 11:52:31'),
(51, 94, 35, 'Pending', 'BDT', '94-1740909047061', '2025-03-02 16:06:34', '2025-03-02 16:06:34'),
(52, 87, 35, 'Pending', 'BDT', '87-1740938134737', '2025-03-03 00:11:12', '2025-03-03 00:11:12'),
(53, 141, 35, 'Pending', 'BDT', '141-1740975664514', '2025-03-03 10:36:25', '2025-03-03 10:36:25'),
(54, 141, 35, 'Pending', 'BDT', '141-1741234532463', '2025-03-06 10:31:24', '2025-03-06 10:31:24'),
(55, 65, 35, 'Pending', 'BDT', '65-1741239766788', '2025-03-06 11:58:23', '2025-03-06 11:58:23'),
(56, 69, 35, 'Pending', 'BDT', '69-1741771028065', '2025-03-12 15:32:42', '2025-03-12 15:32:42'),
(57, 57, 35, 'Pending', 'BDT', '57-1741930569331', '2025-03-14 11:51:46', '2025-03-14 11:51:46'),
(58, 58, 35, 'Pending', 'BDT', '58-1742185493397', '2025-03-17 10:40:26', '2025-03-17 10:40:26'),
(59, 58, 35, 'Success', 'BDT', '58-1742187194992', '2025-03-17 10:54:28', '2025-03-17 10:54:28'),
(60, 45, 35, 'Success', 'BDT', '45-1742262262419', '2025-03-18 07:45:03', '2025-03-18 07:45:03'),
(61, 45, 35, 'Pending', 'BDT', '45-1742262227458', '2025-03-18 07:56:09', '2025-03-18 07:56:09');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(9, 'App\\Models\\Temp', 22, 'MyApp', 'dadc4ac8bd54419181b980d0f9cc3eaaa15102b2897c0122c06153e6e849bf50', '[\"*\"]', NULL, NULL, '2024-11-08 00:07:42', '2024-11-08 00:07:42'),
(54, 'App\\Models\\User', 7, 'MyApp', 'd6f35ae46150f12ca8b83dda8f6debd095ce407d40ad49313e49bfc1be752d0c', '[\"*\"]', '2024-11-09 20:02:33', NULL, '2024-11-09 19:49:15', '2024-11-09 20:02:33'),
(55, 'App\\Models\\User', 7, 'MyApp', 'c6dee347cb72873ae23676db91ea5cd3348fc0e9167ba70bfe27575716a1eff1', '[\"*\"]', '2024-11-09 20:37:58', NULL, '2024-11-09 20:05:29', '2024-11-09 20:37:58'),
(56, 'App\\Models\\User', 29, 'MyApp', 'a12c5c716bf554f1d50b681c7114c9b4c99ff9ab0edea18bc79a3016ceacef1d', '[\"*\"]', '2024-11-09 21:45:22', NULL, '2024-11-09 20:38:22', '2024-11-09 21:45:22'),
(58, 'App\\Models\\User', 67, 'MyApp', 'ed994c26ab4baf83a991cf67e0b1ccba2dfe260ff6c0fe4df6af46db75f83706', '[\"*\"]', '2024-11-09 22:22:36', NULL, '2024-11-09 22:20:47', '2024-11-09 22:22:36'),
(59, 'App\\Models\\User', 68, 'MyApp', '45b1e6533d5f0f4ea771bdc3c7aa83994a5ea34493b5834c3450d72712cb54ba', '[\"*\"]', '2024-11-09 22:22:52', NULL, '2024-11-09 22:22:51', '2024-11-09 22:22:52'),
(60, 'App\\Models\\User', 66, 'MyApp', '712f31fdf76a2fb98928d87d522386b452a3fdd5d8ca8b5bb798b05f8ed50d39', '[\"*\"]', '2024-11-10 00:31:53', NULL, '2024-11-09 22:23:59', '2024-11-10 00:31:53'),
(66, 'App\\Models\\User', 66, 'MyApp', '4102ed96defad8e64eefa23c1cdd1afb117df1ceb57c78f043e1bca9dc3bf3cb', '[\"*\"]', '2024-11-10 02:18:26', NULL, '2024-11-10 02:15:44', '2024-11-10 02:18:26'),
(68, 'App\\Models\\User', 66, 'MyApp', 'de15ba4a6039ea87a166ce56aa058373336f4f290515ae5587fd569a47bc6812', '[\"*\"]', '2024-11-10 02:20:23', NULL, '2024-11-10 02:20:21', '2024-11-10 02:20:23'),
(69, 'App\\Models\\User', 67, 'MyApp', '25bcf2ce94694cc9b6bbff734035392d58a6f8adf6c1dd4cc5d237c7dcc37b5d', '[\"*\"]', '2024-11-10 02:21:32', NULL, '2024-11-10 02:20:51', '2024-11-10 02:21:32'),
(70, 'App\\Models\\User', 68, 'MyApp', '39ad2ed0364af77daa1efe89cc03ed94da9e14551b26882044c120df386becac', '[\"*\"]', '2024-11-10 18:16:23', NULL, '2024-11-10 02:22:13', '2024-11-10 18:16:23'),
(80, 'App\\Models\\User', 66, 'MyApp', '27627483edb0fd145efccadf9c790be881623313bb69ca7ebaabc8d9cd1cf4c5', '[\"*\"]', '2024-11-11 00:05:28', NULL, '2024-11-10 23:59:17', '2024-11-11 00:05:28'),
(82, 'App\\Models\\User', 66, 'MyApp', '2395c1b8973a2ba6fb7a3b46bb1a664207c4b7372825ed4c453d5ae044d191cf', '[\"*\"]', '2024-11-11 00:43:53', NULL, '2024-11-11 00:10:07', '2024-11-11 00:43:53'),
(87, 'App\\Models\\User', 47, 'MyApp', '270a9d73f2c3800c4f19f0e5785cfa0bea591db09ac474a7953594efbd700dce', '[\"*\"]', '2024-12-14 19:05:31', NULL, '2024-11-11 01:21:26', '2024-12-14 19:05:31'),
(88, 'App\\Models\\User', 81, 'MyApp', '7c99090f38c082c49f19cbb8cc0f85fff513dc97becdde9731fb985bc624ccb0', '[\"*\"]', '2024-11-11 23:00:28', NULL, '2024-11-11 01:22:28', '2024-11-11 23:00:28'),
(91, 'App\\Models\\User', 48, 'MyApp', '4b80105eee134dd422c48aa519a29829e11a3ff8424874dccd5160a80e8ec824', '[\"*\"]', '2024-12-14 18:57:08', NULL, '2024-11-11 01:27:45', '2024-12-14 18:57:08'),
(97, 'App\\Models\\Temp', 41, 'MyApp', '4fb3c3ff1506715a55ca4166a9f93af7d9cb85368ec55bc930d64fdbbd2051f5', '[\"*\"]', NULL, NULL, '2024-11-11 01:35:48', '2024-11-11 01:35:48'),
(98, 'App\\Models\\Temp', 42, 'MyApp', 'cb4d3e07cd1eea6a66f9ddcb8deb51fc3ff30bd55dabab89b753fbb95707f734', '[\"*\"]', NULL, NULL, '2024-11-11 01:39:19', '2024-11-11 01:39:19'),
(99, 'App\\Models\\Temp', 43, 'MyApp', '1d9061444fec1e71515757c9ea5198e19c6f97e7a54bd85c218bb32a139ede70', '[\"*\"]', NULL, NULL, '2024-11-11 01:51:04', '2024-11-11 01:51:04'),
(102, 'App\\Models\\User', 7, 'MyApp', 'b9cb32c580e34f85b2df633c42b7566a01b2c90134874e2e3c0e51964ce0a713', '[\"*\"]', '2024-11-11 20:03:52', NULL, '2024-11-11 20:02:56', '2024-11-11 20:03:52'),
(103, 'App\\Models\\User', 7, 'MyApp', '094f2bd8b340f890d09316814c4f610d71e4db9c79c3b703f5a50c46c20810fb', '[\"*\"]', '2024-11-11 20:07:24', NULL, '2024-11-11 20:04:17', '2024-11-11 20:07:24'),
(104, 'App\\Models\\User', 7, 'MyApp', '9d7418833265d1f12fe108be0ef7ea361e261ec8584ff02ae955d48049333232', '[\"*\"]', NULL, NULL, '2024-11-11 20:04:55', '2024-11-11 20:04:55'),
(105, 'App\\Models\\User', 29, 'MyApp', 'de01825231e23c029070bd0d305b216b9db8f0d8ba93a5d9d220cf839d8e92ea', '[\"*\"]', '2024-11-11 20:07:37', NULL, '2024-11-11 20:07:36', '2024-11-11 20:07:37'),
(109, 'App\\Models\\User', 66, 'MyApp', '5c49fd77cf36154b988a9f87c41075013bc6200e237dbecad216f01aa0415ea7', '[\"*\"]', '2024-11-11 21:45:43', NULL, '2024-11-11 20:26:09', '2024-11-11 21:45:43'),
(111, 'App\\Models\\Temp', 44, 'MyApp', '5751a38a13372dab520ede4805b8e9351fa7580aa420e2e3177fcb83a4f0fe67', '[\"*\"]', NULL, NULL, '2024-11-11 21:44:11', '2024-11-11 21:44:11'),
(113, 'App\\Models\\User', 66, 'MyApp', '0bf0bde5659c81864812a4c4c5d8f71766156f9374e8115f6cf647d19e16f654', '[\"*\"]', '2024-11-11 22:40:22', NULL, '2024-11-11 21:46:17', '2024-11-11 22:40:22'),
(115, 'App\\Models\\User', 66, 'MyApp', '1cf34d2a9a10cd6bf3c14ba02f3e12a8e0762a30b2643b60fe7571dfcb2b993f', '[\"*\"]', '2024-11-11 22:27:32', NULL, '2024-11-11 21:52:14', '2024-11-11 22:27:32'),
(118, 'App\\Models\\Temp', 45, 'MyApp', 'c5df5494db377812ffefe18e8c3fecce169e349f08470a04a8111ef2a5266d86', '[\"*\"]', NULL, NULL, '2024-11-12 02:28:13', '2024-11-12 02:28:13'),
(119, 'App\\Models\\Temp', 45, 'MyApp', '941b34f791b41465483bcb985f85f8a276584c129a9b3378754f4db80df85753', '[\"*\"]', NULL, NULL, '2024-11-12 18:43:14', '2024-11-12 18:43:14'),
(123, 'App\\Models\\User', 66, 'MyApp', 'ac2ede0e5a395cfab3731d941c6e8f250e504337038178e443c6fb0f2bc31d36', '[\"*\"]', '2024-11-12 20:11:35', NULL, '2024-11-12 19:35:40', '2024-11-12 20:11:35'),
(126, 'App\\Models\\User', 66, 'MyApp', '8d887bed46277cb558324e2a3f482957dbc1505c7aac7a2917c349889ddb4833', '[\"*\"]', '2024-11-12 21:35:03', NULL, '2024-11-12 20:17:40', '2024-11-12 21:35:03'),
(135, 'App\\Models\\User', 7, 'MyApp', 'b862afba566e50b7d5d88d6f79c11088a73c1baf3ab8b39e827800782796c553', '[\"*\"]', '2024-11-13 18:28:58', NULL, '2024-11-13 18:16:40', '2024-11-13 18:28:58'),
(147, 'App\\Models\\User', 66, 'MyApp', '714daa8f2aa5ab663fb4d2b1f7194f3c4439cc99d2cbae58b52cdab7c493b152', '[\"*\"]', '2024-11-18 02:00:22', NULL, '2024-11-18 01:59:36', '2024-11-18 02:00:22'),
(149, 'App\\Models\\User', 66, 'MyApp', '7515a065dac106431239bd1789a44e8fc9dfc732a4be46e90a0bd95c1832ac6b', '[\"*\"]', '2024-11-18 02:01:07', NULL, '2024-11-18 02:01:01', '2024-11-18 02:01:07'),
(152, 'App\\Models\\User', 66, 'MyApp', '73c2e7519a2f1f38a0cc2364c0f8e0414ff6dd3cac40e5f37d2335ef2738df7e', '[\"*\"]', '2024-11-19 00:10:04', NULL, '2024-11-19 00:09:46', '2024-11-19 00:10:04'),
(160, 'App\\Models\\User', 66, 'MyApp', '4c052b5b79ade5c8fdd8d68ee22632b8d4c743468bc7e087e2b410fbdf29a4c4', '[\"*\"]', '2024-11-19 22:17:40', NULL, '2024-11-19 21:14:07', '2024-11-19 22:17:40'),
(163, 'App\\Models\\User', 66, 'MyApp', '5f23043cb16a6f22e393d39a5eeef49d4e90c598ce7fc43acc1c3738b0d5040b', '[\"*\"]', '2024-11-19 23:51:17', NULL, '2024-11-19 22:25:26', '2024-11-19 23:51:17'),
(169, 'App\\Models\\User', 67, 'MyApp', 'e36ba57fa4a5a65645c9eda99fe9dafc993a1e30d29db62a9f2f9e1f2ec39bc3', '[\"*\"]', '2024-11-21 00:17:14', NULL, '2024-11-20 23:53:38', '2024-11-21 00:17:14'),
(182, 'App\\Models\\User', 66, 'MyApp', '8f55a1450aff5b3b8956f438ecbf46ddb94858c167c284acb209593aab7eb52f', '[\"*\"]', '2024-11-21 03:25:56', NULL, '2024-11-21 03:22:27', '2024-11-21 03:25:56'),
(185, 'App\\Models\\User', 66, 'MyApp', 'f70ffd1a21696c8a8306c2bea3b6f5666dff85c4979d2714752b4085f021ea9e', '[\"*\"]', '2024-11-22 01:20:40', NULL, '2024-11-22 00:01:32', '2024-11-22 01:20:40'),
(186, 'App\\Models\\User', 66, 'MyApp', 'dfa60315f3e0d36e2085b970087d452aeff62fb70e4292e86498c35f0dfb24e2', '[\"*\"]', '2024-11-22 00:06:28', NULL, '2024-11-22 00:03:07', '2024-11-22 00:06:28'),
(201, 'App\\Models\\User', 7, 'MyApp', '1961fb90fe9a64a0593da760a7b756b72f0bbe7af614b2072d490e7896414793', '[\"*\"]', '2024-11-28 22:44:30', NULL, '2024-11-28 22:43:42', '2024-11-28 22:44:30'),
(221, 'App\\Models\\Temp', 46, 'MyApp', '7264cd1d9654f4ed7beaa62b872e8c26ca9ef379f347c646b9bb43d4a256fb06', '[\"*\"]', NULL, NULL, '2024-12-03 22:47:16', '2024-12-03 22:47:16'),
(246, 'App\\Models\\User', 7, 'MyApp', '56754beea204cdc37b521ff598e3996fb96ce5d7bf9f60a28987adc220dd92e0', '[\"*\"]', '2024-12-05 20:15:31', NULL, '2024-12-05 20:09:18', '2024-12-05 20:15:31'),
(247, 'App\\Models\\User', 7, 'MyApp', '2597fe10ade192e09b39afe866a36f3d6d8aeed6d4b10b11d463239be048c5d9', '[\"*\"]', '2024-12-05 20:16:36', NULL, '2024-12-05 20:16:35', '2024-12-05 20:16:36'),
(248, 'App\\Models\\User', 7, 'MyApp', 'a0594783627939bb848560b8c00c35b56a46917f7a1d047bb41e503645c5d1e6', '[\"*\"]', NULL, NULL, '2024-12-05 20:19:06', '2024-12-05 20:19:06'),
(249, 'App\\Models\\User', 7, 'MyApp', '17dea9bc7d4cbd106b4be1fe932127e5d8ea31e2a97fc7e06cf62e358c4badda', '[\"*\"]', NULL, NULL, '2024-12-05 20:19:18', '2024-12-05 20:19:18'),
(250, 'App\\Models\\User', 7, 'MyApp', 'b379160c4195fa12ac01deb6c24634070b9b598700baae2d81caa5fe00fc17ae', '[\"*\"]', '2024-12-05 21:17:17', NULL, '2024-12-05 20:19:44', '2024-12-05 21:17:17'),
(277, 'App\\Models\\User', 66, 'MyApp', 'b55d237d553f99f7ba2b407dab918143d027bb485a3b6bf5303a3e840a3be241', '[\"*\"]', '2024-12-13 00:29:52', NULL, '2024-12-13 00:27:53', '2024-12-13 00:29:52'),
(281, 'App\\Models\\User', 48, 'MyApp', '97869de62ecdf130c617392f8417146ae87cd54e12e8ed5a84436385f49e18cd', '[\"*\"]', '2024-12-19 19:56:44', NULL, '2024-12-14 18:58:53', '2024-12-19 19:56:44'),
(282, 'App\\Models\\User', 47, 'MyApp', '4d67a1aa48709e42769e009b538351d2de7a1e9949b1b531b7201a5e47cbb80c', '[\"*\"]', '2024-12-19 20:03:43', NULL, '2024-12-14 19:09:00', '2024-12-19 20:03:43'),
(305, 'App\\Models\\User', 66, 'MyApp', '9aa9b109547354b3b43326bdef4a281630cf7776d584bf6d18ea3b2efea4702e', '[\"*\"]', '2024-12-18 20:52:56', NULL, '2024-12-18 20:52:51', '2024-12-18 20:52:56'),
(335, 'App\\Models\\Temp', 48, 'MyApp', '18dc9b1e8b747bd2e71eb591028fec81efe0b1b894930cdde451679f9c2e1576', '[\"*\"]', NULL, NULL, '2024-12-29 19:12:08', '2024-12-29 19:12:08'),
(365, 'App\\Models\\Temp', 50, 'MyApp', 'f6294a26e61b9fbabae00f2338390385507b0a4a66c1d13292615f74cd7355c3', '[\"*\"]', NULL, NULL, '2025-01-02 18:31:47', '2025-01-02 18:31:47'),
(366, 'App\\Models\\Temp', 51, 'MyApp', '8ab17c15631772086c479cfcd68cdaa0106fc66498b2a33f6235aba4fa1a35ef', '[\"*\"]', NULL, NULL, '2025-01-02 18:33:36', '2025-01-02 18:33:36'),
(367, 'App\\Models\\User', 89, 'MyApp', 'c53c9fea12320eab447153ae1585388c4909ee26199ac14c870a6e9f81a3fecb', '[\"*\"]', '2025-01-02 18:42:46', NULL, '2025-01-02 18:34:25', '2025-01-02 18:42:46'),
(368, 'App\\Models\\Temp', 52, 'MyApp', '33fad5337b3493fa950a8053760ab1ecf9723c603edf9168dfbee2b41a3beab0', '[\"*\"]', NULL, NULL, '2025-01-02 18:39:39', '2025-01-02 18:39:39'),
(371, 'App\\Models\\User', 67, 'MyApp', '5c4d6344e1dfe1fb34de3fcc19da049a9743aba26c23480ae90145bd21f4dca1', '[\"*\"]', '2025-01-02 18:47:17', NULL, '2025-01-02 18:44:48', '2025-01-02 18:47:17'),
(386, 'App\\Models\\Temp', 53, 'MyApp', 'b49d171c7c352245eb7bd7a659f9df91db74e8a215fc8ef01b31f2d06a5eda04', '[\"*\"]', NULL, NULL, '2025-01-05 19:24:59', '2025-01-05 19:24:59'),
(395, 'App\\Models\\Temp', 54, 'MyApp', '44116d288f586e4cc82bbaa420bb9da191368fb2d97ec2b427956296f5f99dc4', '[\"*\"]', NULL, NULL, '2025-01-07 08:13:33', '2025-01-07 08:13:33'),
(396, 'App\\Models\\User', 92, 'MyApp', 'fa53498fd4553b69e02cfe42fcdf284504878890c2a1e4f89ece040c09fa8ffc', '[\"*\"]', '2025-01-07 21:10:02', NULL, '2025-01-07 08:13:52', '2025-01-07 21:10:02'),
(515, 'App\\Models\\Temp', 55, 'MyApp', '91831fc732418e72c3cb5bd35f8cde8722283378251a395c62a7dbf0d64e1f4d', '[\"*\"]', NULL, NULL, '2025-01-17 11:37:08', '2025-01-17 11:37:08'),
(548, 'App\\Models\\Temp', 57, 'MyApp', '1d4fdaa0766523a86065bcc75232ade70d63b429db7a6f2cb4c0732343424fd2', '[\"*\"]', NULL, NULL, '2025-01-20 18:34:30', '2025-01-20 18:34:30'),
(602, 'App\\Models\\User', 66, 'MyApp', '10074d8d338c4b6d8d8ad304ad39ca80a49e1c5dab877183311796e6a09c19ca', '[\"*\"]', '2025-01-25 16:16:40', NULL, '2025-01-25 14:32:55', '2025-01-25 16:16:40'),
(617, 'App\\Models\\Temp', 60, 'MyApp', '958417423e542d3392576d1d15123cc2931da0e4f51fd146e2bf160ef98a0e05', '[\"*\"]', NULL, NULL, '2025-01-26 14:42:50', '2025-01-26 14:42:50'),
(619, 'App\\Models\\User', 95, 'MyApp', 'e0b05f85ba624679265d5a088a4521f9fec381fe7507176746ae92c799ddb837', '[\"*\"]', '2025-01-26 14:43:33', NULL, '2025-01-26 14:43:22', '2025-01-26 14:43:33'),
(620, 'App\\Models\\Temp', 61, 'MyApp', '21fb1d3b9d3e502458c95f5e6bb9d1886496175959fc518a6b88e6a3d5258eea', '[\"*\"]', NULL, NULL, '2025-01-26 14:45:22', '2025-01-26 14:45:22'),
(622, 'App\\Models\\User', 96, 'MyApp', '7802fcc217de1ac48bd6b61d91812ca728d2ff4545c1f54b52708aeb5b1ff7cf', '[\"*\"]', '2025-01-26 14:59:30', NULL, '2025-01-26 14:45:43', '2025-01-26 14:59:30'),
(623, 'App\\Models\\Temp', 62, 'MyApp', 'fc66680f4b3e1fa942f4d01f52f8aabf340ce47cdac0c4cb2099ab123f1ae7e0', '[\"*\"]', NULL, NULL, '2025-01-26 15:00:21', '2025-01-26 15:00:21'),
(624, 'App\\Models\\User', 98, 'MyApp', '90f6c4a9720649b95a2c074ac192e3c36f6789012fc431071dac4dd00b8ea89a', '[\"*\"]', '2025-01-26 15:00:57', NULL, '2025-01-26 15:00:44', '2025-01-26 15:00:57'),
(629, 'App\\Models\\Temp', 63, 'MyApp', '5a236a6d386950ad2072755b43b94a501da840cc62d7b33e5bad2046fee2e197', '[\"*\"]', NULL, NULL, '2025-01-26 16:17:03', '2025-01-26 16:17:03'),
(630, 'App\\Models\\User', 100, 'MyApp', 'a4664623c034bc039e12a9999493c9d9256ed08ba68986bbb1ad124fea23e0de', '[\"*\"]', '2025-01-26 16:17:55', NULL, '2025-01-26 16:17:09', '2025-01-26 16:17:55'),
(631, 'App\\Models\\Temp', 64, 'MyApp', '00876c836e5c9e6f0ebf1c8f23eacc68daa24522d043a670ac3f60d159671405', '[\"*\"]', NULL, NULL, '2025-01-26 16:19:38', '2025-01-26 16:19:38'),
(632, 'App\\Models\\Temp', 64, 'MyApp', '898d24bb0ffc55830651ddaaf906b73034c7b8bd8debc7c4856c9426573d91b7', '[\"*\"]', NULL, NULL, '2025-01-26 16:22:19', '2025-01-26 16:22:19'),
(633, 'App\\Models\\Temp', 64, 'MyApp', '79091b38426397ed89c0e1639e662c3ce7c545966da59f4ad35307ba2737901b', '[\"*\"]', NULL, NULL, '2025-01-26 16:28:32', '2025-01-26 16:28:32'),
(634, 'App\\Models\\Temp', 64, 'MyApp', '98bfe16ff25aa7e5a47bd49694361f2de5d451ef80b803c8418a5da668537909', '[\"*\"]', NULL, NULL, '2025-01-26 16:42:23', '2025-01-26 16:42:23'),
(635, 'App\\Models\\Temp', 64, 'MyApp', 'cb3d99b07bef2acde43caecc22448dbb89741b7638562f09873eab5bfd69c9b1', '[\"*\"]', NULL, NULL, '2025-01-26 16:46:32', '2025-01-26 16:46:32'),
(641, 'App\\Models\\Temp', 64, 'MyApp', '244f30bca3567a1541180ca20c76f159db3385cc96680648d9b6d27284a0f13f', '[\"*\"]', NULL, NULL, '2025-01-26 18:14:52', '2025-01-26 18:14:52'),
(642, 'App\\Models\\Temp', 64, 'MyApp', '9942d34f764eeda9e0e47cc5ebd1108b9928f73a9bae2dedaac3022b5200520d', '[\"*\"]', NULL, NULL, '2025-01-26 18:17:33', '2025-01-26 18:17:33'),
(643, 'App\\Models\\Temp', 64, 'MyApp', '3da9f588957e65d2ed9e749671d74df45af5b34d3da8edda529768fd6bb2c8ae', '[\"*\"]', NULL, NULL, '2025-01-26 18:18:09', '2025-01-26 18:18:09'),
(645, 'App\\Models\\Temp', 65, 'MyApp', '7b3a250f845fe7d49d63871a45242799de4d7f3aea9d81c5a1e2379277bd4acc', '[\"*\"]', NULL, NULL, '2025-01-26 18:41:22', '2025-01-26 18:41:22'),
(648, 'App\\Models\\User', 126, 'MyApp', 'fe389974e6f2a3ad3fdfa18b94fa0ace01a8ca1c1c1dc18ff97021f58012d7e9', '[\"*\"]', NULL, NULL, '2025-01-26 18:43:13', '2025-01-26 18:43:13'),
(659, 'App\\Models\\Temp', 66, 'MyApp', 'f5d4f9ae719ed7e37d9bb6f26a6587dafad5475fc60f8d257f7e3a76ad209961', '[\"*\"]', NULL, NULL, '2025-01-26 19:24:02', '2025-01-26 19:24:02'),
(661, 'App\\Models\\User', 127, 'MyApp', 'd29ec0361b1311983a42f85ae5617c34b210303b8e023878fab10c64415a6ade', '[\"*\"]', '2025-01-26 19:32:04', NULL, '2025-01-26 19:31:30', '2025-01-26 19:32:04'),
(673, 'App\\Models\\User', 127, 'MyApp', '812853dfde9c3e78b5d08845b286f462226416a0778f8d4ff550fab24d6313ed', '[\"*\"]', '2025-01-27 15:48:17', NULL, '2025-01-27 15:46:40', '2025-01-27 15:48:17'),
(680, 'App\\Models\\User', 127, 'MyApp', '30c18f413b5a551f5c461df7cbfdd4ac8659b3483e1c633564735bd0bd6d8cfc', '[\"*\"]', '2025-01-27 18:56:08', NULL, '2025-01-27 18:27:28', '2025-01-27 18:56:08'),
(682, 'App\\Models\\User', 127, 'MyApp', 'ae08cdfad96b71c33d7003b547df4d49fe06fff04ca27a2d417fb10a49408caf', '[\"*\"]', '2025-01-27 19:05:57', NULL, '2025-01-27 19:05:34', '2025-01-27 19:05:57'),
(685, 'App\\Models\\Temp', 67, 'MyApp', 'abb8592ba67028247bfee2552c629d48e99ed8e848ccb84483279b9eac9a3b92', '[\"*\"]', NULL, NULL, '2025-01-27 19:16:45', '2025-01-27 19:16:45'),
(687, 'App\\Models\\User', 128, 'MyApp', 'df5362416e230818f260522158d8a3f2f3e32b6132007c8bf5cf7526b10a78eb', '[\"*\"]', '2025-01-27 19:22:05', NULL, '2025-01-27 19:21:48', '2025-01-27 19:22:05'),
(729, 'App\\Models\\Temp', 69, 'MyApp', '0bec3ec420a9f8341cfb876d7ae40f3f4eb875fb6e7bdcf6346b047f847d524e', '[\"*\"]', NULL, NULL, '2025-02-08 19:24:22', '2025-02-08 19:24:22'),
(733, 'App\\Models\\User', 130, 'MyApp', 'cf71860bf836407aa90f27ae4173e97a7b5173d0199feb8e618abe53f970f054', '[\"*\"]', '2025-02-08 19:47:44', NULL, '2025-02-08 19:44:33', '2025-02-08 19:47:44'),
(773, 'App\\Models\\User', 91, 'MyApp', 'b5e47fea9791129942343c821ec0aa4037691608d3f06194ba333296e4f5d470', '[\"*\"]', '2025-02-13 18:02:36', NULL, '2025-02-13 18:00:04', '2025-02-13 18:02:36'),
(778, 'App\\Models\\Temp', 71, 'MyApp', 'ffe675954f67e605ba6b57c8032839e9efd1016aec895942a55212ba5dd2ebed', '[\"*\"]', NULL, NULL, '2025-02-15 14:30:30', '2025-02-15 14:30:30'),
(779, 'App\\Models\\User', 131, 'MyApp', '3d79a3aa6d24e0d1ef01ddba13ce064eca21fdf3a40b521bb0ddef564abc1d31', '[\"*\"]', '2025-03-18 20:30:07', NULL, '2025-02-15 14:30:36', '2025-03-18 20:30:07'),
(780, 'App\\Models\\Temp', 72, 'MyApp', 'feaf437d224b22fc866063970c20bcc0d28023bc5551e6782226d013028f023e', '[\"*\"]', NULL, NULL, '2025-02-15 14:48:01', '2025-02-15 14:48:01'),
(781, 'App\\Models\\User', 132, 'MyApp', '2f19bdec88dc3fa51be8edd753575e548f84beb0e97a65dbdb3cee132a99f819', '[\"*\"]', '2025-02-20 20:22:53', NULL, '2025-02-15 14:48:20', '2025-02-20 20:22:53'),
(822, 'App\\Models\\User', 48, 'MyApp', 'bf7e5ae10d48f95d47d479b6d4e85f18de9ddf5ee3f7ac225f6471c475deef66', '[\"*\"]', '2025-02-20 11:59:45', NULL, '2025-02-20 11:58:59', '2025-02-20 11:59:45'),
(840, 'App\\Models\\User', 93, 'MyApp', 'cc066dfbe19c4dcb81ec6b12ea1e2eb7d022005d48298df61910e7e68c981f5c', '[\"*\"]', '2025-03-19 21:26:20', NULL, '2025-02-22 12:27:20', '2025-03-19 21:26:20'),
(869, 'App\\Models\\User', 92, 'MyApp', 'c73662dafde3bc0a637bb7e9ad0df51c94f06927d54a8fc56498cb8efb8c9671', '[\"*\"]', '2025-02-24 18:13:48', NULL, '2025-02-24 18:08:26', '2025-02-24 18:13:48'),
(910, 'App\\Models\\Temp', 78, 'MyApp', 'a839964724451e0f8d270529bb67dbbd3bfd905607fae4dea634dbd07656bc53', '[\"*\"]', NULL, NULL, '2025-03-01 00:00:31', '2025-03-01 00:00:31'),
(914, 'App\\Models\\Temp', 79, 'MyApp', '290a4014cb0ae89cf74b7151a98ea5de5a3fc95cac6150156a25d13e6ec68a7b', '[\"*\"]', NULL, NULL, '2025-03-02 11:04:39', '2025-03-02 11:04:39'),
(916, 'App\\Models\\Temp', 80, 'MyApp', 'd5c49249cc9610df8b6da0c75961f678f0d30b140a8922754e8c1d6ff1a31eed', '[\"*\"]', NULL, NULL, '2025-03-02 11:07:10', '2025-03-02 11:07:10'),
(918, 'App\\Models\\Temp', 81, 'MyApp', 'ca268ae8fcad6aa28de58c6135b6ebc8c85cf0cac042659a6e75af1b8c955f59', '[\"*\"]', NULL, NULL, '2025-03-02 12:00:33', '2025-03-02 12:00:33'),
(922, 'App\\Models\\Temp', 82, 'MyApp', 'd7623367aa50aff251c8e6b7e2b399a27ed1710256611c4148385b3da3623777', '[\"*\"]', NULL, NULL, '2025-03-02 12:02:29', '2025-03-02 12:02:29'),
(924, 'App\\Models\\Temp', 83, 'MyApp', 'b12cdb4095b59a7633e78118b1eb931470ee37ec1c5f3a7de288ba6daa8c57d5', '[\"*\"]', NULL, NULL, '2025-03-02 12:56:31', '2025-03-02 12:56:31'),
(926, 'App\\Models\\Temp', 84, 'MyApp', '79473e61ab73c2f6087ae3fd693242dfce5c9a537e3fbff3d1945fc15a4de4a2', '[\"*\"]', NULL, NULL, '2025-03-02 13:06:21', '2025-03-02 13:06:21'),
(927, 'App\\Models\\User', 139, 'RegLogin', 'f8ad21499b9c4fde129cbf28335afc1e86edd49e139c4e556b3067cc96b0cc14', '[\"*\"]', '2025-03-02 15:25:39', NULL, '2025-03-02 13:06:28', '2025-03-02 15:25:39'),
(937, 'App\\Models\\Temp', 78, 'Verify', 'c50c405ca97dfb1921aafb7e7830f8b7e1d8c2700239793c9bc08f8f99b71efe', '[\"*\"]', NULL, NULL, '2025-03-03 00:00:11', '2025-03-03 00:00:11'),
(938, 'App\\Models\\User', 140, 'RegLogin', '724ea9ccbf78cd26cc9969ae3a866f3a7b4069d0f91840db167387c23cda3e5a', '[\"*\"]', '2025-03-20 00:45:49', NULL, '2025-03-03 00:00:29', '2025-03-20 00:45:49'),
(939, 'App\\Models\\Temp', 85, 'Verify', '35037bef4f0db849339df6db4bcb59efb025df6a5ea7caf317e7c35ade94460d', '[\"*\"]', NULL, NULL, '2025-03-03 10:17:23', '2025-03-03 10:17:23'),
(953, 'App\\Models\\User', 141, 'ManualLogin', 'ef83e837c65fd24b3570beba435cb8b36c5a664db0a20621464a115c208964aa', '[\"*\"]', '2025-03-06 23:51:28', NULL, '2025-03-06 10:11:18', '2025-03-06 23:51:28'),
(976, 'App\\Models\\User', 57, 'ManualLogin', 'f0fbe6d8619254f0c887209b728b239f7cde9cc969538ed0e7d8ff7ed68ff14a', '[\"*\"]', '2025-03-20 10:47:07', NULL, '2025-03-11 01:32:19', '2025-03-20 10:47:07'),
(977, 'App\\Models\\Temp', 89, 'Verify', '36912daef43f7e798e09aed7bc02bc4a47eaaac49bba2282eeeef39a50fcc253', '[\"*\"]', NULL, NULL, '2025-03-12 10:44:59', '2025-03-12 10:44:59'),
(978, 'App\\Models\\Temp', 89, 'Verify', 'dc33f2de6bfd85e4e8f9593910d83808a408bc4514e04c1439a7a45a933c55e2', '[\"*\"]', NULL, NULL, '2025-03-12 10:53:18', '2025-03-12 10:53:18'),
(979, 'App\\Models\\Temp', 89, 'Verify', '8d329a11ca9f7815c10b5b5421c0d9dc1cba1855f40761c223c11c3915a5245a', '[\"*\"]', NULL, NULL, '2025-03-12 10:55:18', '2025-03-12 10:55:18'),
(980, 'App\\Models\\Temp', 89, 'Verify', '54580107666d2818e1d3c065b6b5fbb7128db15860883041f313dbe9400833ee', '[\"*\"]', NULL, NULL, '2025-03-12 11:02:10', '2025-03-12 11:02:10'),
(981, 'App\\Models\\User', 142, 'RegLogin', '4f5220775eaa653bb851c276bf2e77fc1f644969f1ca20e5a93db1c415ad10d1', '[\"*\"]', NULL, NULL, '2025-03-12 11:02:37', '2025-03-12 11:02:37'),
(982, 'App\\Models\\Temp', 90, 'Verify', '9bc9b54b5c488e2c58cdf902500d5084fffd1e7f8d6641d16334ace286ac1563', '[\"*\"]', NULL, NULL, '2025-03-12 11:05:03', '2025-03-12 11:05:03'),
(983, 'App\\Models\\User', 143, 'RegLogin', '95f96f4962d70184b12fab96d2526ce8011a1154b58f62ef4e5a9bfee70b2220', '[\"*\"]', NULL, NULL, '2025-03-12 11:05:14', '2025-03-12 11:05:14'),
(985, 'App\\Models\\Temp', 91, 'Verify', 'a85f4a763974b222c90f5cb713a68fd006b502f0ad999fcfb1151f15a9456bd1', '[\"*\"]', NULL, NULL, '2025-03-12 11:29:10', '2025-03-12 11:29:10'),
(986, 'App\\Models\\User', 144, 'RegLogin', '6a905158900529c974a9cc350cba6a7c2b34714bfc1311b20aa3d56f47cc32da', '[\"*\"]', NULL, NULL, '2025-03-12 11:29:34', '2025-03-12 11:29:34'),
(987, 'App\\Models\\Temp', 92, 'Verify', 'fce92bba206857edabd1206f5cd0e82e1709044f6b4da049f0eec1e194faa55e', '[\"*\"]', NULL, NULL, '2025-03-12 11:32:20', '2025-03-12 11:32:20'),
(988, 'App\\Models\\User', 145, 'RegLogin', 'd00e7953a44d872712e53d310aba07cb899bf384a6056f300342192bfa920dd1', '[\"*\"]', NULL, NULL, '2025-03-12 11:32:30', '2025-03-12 11:32:30'),
(989, 'App\\Models\\Temp', 93, 'Verify', '87098f4fdaea9a725e562ae8c2343427030592e3d83e8e04bc63d70e7a4a3729', '[\"*\"]', NULL, NULL, '2025-03-12 11:33:41', '2025-03-12 11:33:41'),
(993, 'App\\Models\\Temp', 94, 'Verify', '4d08277657861e195a878dcb328169974675d220ecac3c25c04d79296b0322c4', '[\"*\"]', NULL, NULL, '2025-03-12 12:34:08', '2025-03-12 12:34:08'),
(998, 'App\\Models\\Temp', 95, 'Verify', '0572ff8bc38a5d2c59e0521ad19b9762c2e39c7fdedf318ed16e83e2a7040ca0', '[\"*\"]', NULL, NULL, '2025-03-12 14:37:57', '2025-03-12 14:37:57'),
(1000, 'App\\Models\\Temp', 96, 'Verify', 'f895dfa784c97ea87c39524ea7eaff8eda320c353f34e9fae9ca6dfb521b79d7', '[\"*\"]', NULL, NULL, '2025-03-12 14:39:57', '2025-03-12 14:39:57'),
(1003, 'App\\Models\\Temp', 97, 'Verify', 'f24bbef7c8ba0d0b48960ab10bdeb2e11a5ba3cb3b8c890196d64cd4344e1d6d', '[\"*\"]', NULL, NULL, '2025-03-12 14:44:52', '2025-03-12 14:44:52'),
(1005, 'App\\Models\\Temp', 98, 'Verify', '62cf51f12b682289a0cc39154a6cc6f57efd0ce6b712964e8c2014d95f247283', '[\"*\"]', NULL, NULL, '2025-03-12 14:46:23', '2025-03-12 14:46:23'),
(1031, 'App\\Models\\Temp', 101, 'Verify', 'a7b6c5aa2d714b6cafb96bfab71a56a602f62cafa01b7978542bc126e559f4e9', '[\"*\"]', NULL, NULL, '2025-03-12 15:47:11', '2025-03-12 15:47:11'),
(1037, 'App\\Models\\User', 56, 'ManualLogin', '96b791ba4f97cb3e1951382e0a83803c14bead34158410456ff0a2988c6ec3b4', '[\"*\"]', '2025-03-18 18:32:03', NULL, '2025-03-13 18:57:09', '2025-03-18 18:32:03'),
(1060, 'App\\Models\\User', 55, 'ManualLogin', '32cab1933e7f66b4a845f621eaede84f596ca665975c090f0e2802fefd8c0a57', '[\"*\"]', '2025-03-19 14:02:15', NULL, '2025-03-17 23:55:38', '2025-03-19 14:02:15'),
(1067, 'App\\Models\\Temp', 103, 'Verify', 'ca3048ae5c32732a83f1c56674c43cf7498fa1feebd04ea5f5fcea69253f3fd6', '[\"*\"]', NULL, NULL, '2025-03-18 10:01:16', '2025-03-18 10:01:16'),
(1068, 'App\\Models\\User', 155, 'RegLogin', 'e86db2f069acaea2f0983b02d05f4923f4970edf673af540ab9d334345dbad26', '[\"*\"]', '2025-03-18 10:01:37', NULL, '2025-03-18 10:01:33', '2025-03-18 10:01:37'),
(1069, 'App\\Models\\Temp', 104, 'Verify', '60103ce46606b070b095cd48ccc303206e6b1ce61ef41386e8488ea127f83e40', '[\"*\"]', NULL, NULL, '2025-03-18 10:04:20', '2025-03-18 10:04:20'),
(1070, 'App\\Models\\Temp', 104, 'Verify', '3541b1af6f44db645eaf51f96017427fe8a9d867a1c976135d181eb6da81f4c4', '[\"*\"]', NULL, NULL, '2025-03-18 10:05:12', '2025-03-18 10:05:12'),
(1071, 'App\\Models\\User', 157, 'RegLogin', '6c1d57e85de03aee43bf4e8c5174d619d81635b5aa548c57b3cbf432e94738cc', '[\"*\"]', '2025-03-18 10:05:29', NULL, '2025-03-18 10:05:25', '2025-03-18 10:05:29'),
(1078, 'App\\Models\\User', 45, 'ManualLogin', '4272431ec252a525c1016207bacff97e4fe859c4fdd58b181b2cc237004b64e8', '[\"*\"]', '2025-03-20 10:50:30', NULL, '2025-03-18 13:57:54', '2025-03-20 10:50:30'),
(1079, 'App\\Models\\User', 90, 'ManualLogin', 'd99979b9fa9134749e8534e41c39b9848236b95608843a8107b56c7addae13b5', '[\"*\"]', '2025-03-18 15:01:03', NULL, '2025-03-18 14:37:16', '2025-03-18 15:01:03'),
(1081, 'App\\Models\\User', 43, 'ManualLogin', 'c7e102be30328387a769cd62d61166d1dfaa8f8304871373a657b122caafc4e1', '[\"*\"]', '2025-03-20 06:22:36', NULL, '2025-03-18 18:19:23', '2025-03-20 06:22:36'),
(1083, 'App\\Models\\User', 65, 'ManualLogin', '5255c3edd4907061cff75551f8078e5b3ca7dcc59ab7f8dfcc0d9446ec38630e', '[\"*\"]', '2025-03-19 16:13:05', NULL, '2025-03-19 10:04:20', '2025-03-19 16:13:05'),
(1091, 'App\\Models\\User', 94, 'ManualLogin', 'cb987cc06fc6e23807a11ffba9db94b338c88a490cde75a8df08773dd681c6a0', '[\"*\"]', '2025-03-19 15:20:00', NULL, '2025-03-19 15:15:00', '2025-03-19 15:20:00'),
(1092, 'App\\Models\\User', 58, 'ManualLogin', 'a59f9f43aff04128527de89b59c08c5898277ca38f2d8b1ea880ad29357f17af', '[\"*\"]', '2025-03-20 10:17:40', NULL, '2025-03-19 15:54:23', '2025-03-20 10:17:40'),
(1095, 'App\\Models\\User', 69, 'ManualLogin', 'c43875e04bf41d8cda19672587e7c19d3bbc795c16c958ef434117f54e29768b', '[\"*\"]', '2025-03-20 10:51:14', NULL, '2025-03-20 10:34:52', '2025-03-20 10:51:14'),
(1096, 'App\\Models\\User', 149, 'ManualLogin', 'f6cff48b440ce8a0c1a5e626c3c064389ecfef8d91f211b10c7c7199f4327d24', '[\"*\"]', '2025-03-20 10:53:55', NULL, '2025-03-20 10:48:55', '2025-03-20 10:53:55');

-- --------------------------------------------------------

--
-- Table structure for table `police`
--

CREATE TABLE `police` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int NOT NULL,
  `police_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `thana_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `police`
--

INSERT INTO `police` (`id`, `user_id`, `police_id`, `thana_id`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 26, 'D4564564', 1, '2024-10-02 00:27:31', '2024-10-02 00:27:31', NULL),
(2, 27, 'D4564564', 1, '2024-10-02 00:32:20', '2024-10-02 00:32:20', NULL),
(3, 28, 'poilic_id', 1, '2024-10-02 00:33:00', '2024-10-02 00:33:00', NULL),
(4, 34, 'poilic_id', 1, '2024-10-03 00:45:58', '2024-10-03 00:45:58', NULL),
(5, 35, '5865454', 0, '2024-10-03 00:47:21', '2024-10-03 00:47:21', NULL),
(6, 36, 'ii', 0, '2024-10-03 00:49:17', '2024-10-03 00:49:17', NULL),
(7, 37, 'poilic_id', 1, '2024-10-03 00:50:52', '2024-10-03 00:50:52', NULL),
(8, 38, 'poilic_id', 0, '2024-10-03 00:52:53', '2024-10-03 00:52:53', NULL),
(9, 39, '6546948', 1, '2024-10-03 00:53:56', '2024-10-03 00:53:56', NULL),
(10, 51, 'fff', 1, '2024-10-11 03:19:14', '2024-10-11 03:19:14', NULL),
(11, 55, '1234567', 1, '2024-10-16 11:21:06', '2024-10-16 11:21:06', NULL),
(12, 59, 'asif123', 1, '2024-10-27 02:28:39', '2024-10-27 02:28:39', NULL),
(13, 62, 'emp1', 1, '2024-10-31 09:02:55', '2024-10-31 09:02:55', NULL),
(14, 66, 'pol-00001', 2, '2024-11-05 04:25:29', '2024-11-05 04:25:29', NULL),
(15, 70, 'POL-12', 3, '2024-11-06 01:16:16', '2024-11-06 01:16:16', NULL),
(16, 81, 'EMP001', 1, '2024-11-07 09:15:18', '2024-11-07 09:15:18', NULL),
(17, 84, 'EMP005', 2, '2024-11-11 01:51:12', '2024-11-11 01:51:12', NULL),
(18, 85, 'EMP003', 4, '2024-11-11 21:44:19', '2024-11-11 21:44:19', NULL),
(19, 86, 'EMP003', 1, '2024-11-12 18:44:05', '2024-11-12 18:44:05', NULL),
(20, 88, 'EMP004', 1, '2024-12-29 19:18:18', '2024-12-29 19:18:18', NULL),
(21, 89, 'emp005', 2, '2025-01-02 18:34:25', '2025-01-02 18:34:25', NULL),
(22, 90, 'emp006', 16, '2025-01-02 18:40:09', '2025-01-02 18:40:09', NULL),
(24, 143, 'emP007', 1, '2025-03-12 11:05:14', '2025-03-12 11:05:14', NULL),
(27, 146, 'emP007', 1, '2025-03-12 11:34:03', '2025-03-12 11:34:03', NULL),
(29, 154, 'EMP007', 10, '2025-03-12 15:47:26', '2025-03-12 15:47:26', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `comment`, `created_at`, `updated_at`) VALUES
(2, 7, 'ijhf dfsdfhjsg dfkshjgdfg', '2025-01-14 18:19:10', '2025-01-14 18:19:10'),
(3, 7, 'ijhf dfsdfhjsg dfkshjgdfg', '2025-01-14 18:19:17', '2025-01-14 18:19:17'),
(4, 7, 'ijhf dfsdfhjsg dfkshjgdfg', '2025-01-14 18:19:26', '2025-01-14 18:19:26'),
(5, 7, 'ijhf dfsdfhjsg dfkshjgdfg', '2025-01-16 12:42:23', '2025-01-16 12:42:23'),
(6, 69, '000ff', '2025-01-16 13:12:34', '2025-01-16 13:12:34'),
(7, 69, 'fff', '2025-01-16 13:13:51', '2025-01-16 13:13:51'),
(8, 69, 'fff', '2025-01-16 13:14:53', '2025-01-16 13:14:53'),
(9, 69, 'fff', '2025-01-16 13:16:27', '2025-01-16 13:16:27'),
(10, 69, 'dddd', '2025-01-16 13:16:56', '2025-01-16 13:16:56'),
(11, 69, 'dddd', '2025-01-16 13:17:30', '2025-01-16 13:17:30'),
(12, 69, 'dddd', '2025-01-16 13:18:01', '2025-01-16 13:18:01'),
(13, 69, 'ssss', '2025-01-16 13:19:56', '2025-01-16 13:19:56'),
(14, 69, 'gugug', '2025-01-16 14:26:31', '2025-01-16 14:26:31'),
(15, 69, 'gugughcuf', '2025-01-16 14:27:28', '2025-01-16 14:27:28'),
(16, 69, 'fuf', '2025-01-16 14:29:01', '2025-01-16 14:29:01'),
(17, 69, 'hfuf', '2025-01-16 14:30:33', '2025-01-16 14:30:33'),
(18, 69, 'y', '2025-01-16 14:30:56', '2025-01-16 14:30:56'),
(19, 69, 'gihy', '2025-01-16 14:31:34', '2025-01-16 14:31:34'),
(20, 69, 'ydyft', '2025-01-16 14:31:58', '2025-01-16 14:31:58'),
(21, 69, 't', '2025-01-16 14:32:12', '2025-01-16 14:32:12'),
(22, 69, 'gxyf', '2025-01-16 14:32:30', '2025-01-16 14:32:30'),
(23, 65, 'uygggg', '2025-01-16 14:45:23', '2025-01-16 14:45:23'),
(24, 65, 'kkk', '2025-01-16 14:56:52', '2025-01-16 14:56:52'),
(25, 65, 'hh', '2025-01-16 14:58:42', '2025-01-16 14:58:42'),
(26, 65, 'sss', '2025-01-16 14:59:58', '2025-01-16 14:59:58'),
(27, 65, 'ssss', '2025-01-16 15:00:57', '2025-01-16 15:00:57'),
(28, 65, 'sssss', '2025-01-16 15:01:23', '2025-01-16 15:01:23'),
(29, 65, 'sssss20', '2025-01-16 15:01:40', '2025-01-16 15:01:40'),
(30, 58, 'fyff', '2025-01-17 20:49:11', '2025-01-17 20:49:11'),
(31, 94, '01234567890', '2025-01-21 14:33:32', '2025-01-21 14:33:32'),
(32, 94, '01234567890', '2025-02-06 20:19:33', '2025-02-06 20:19:33'),
(33, 94, '01234567890', '2025-02-06 20:46:06', '2025-02-06 20:46:06'),
(34, 64, 'nice', '2025-02-10 13:33:31', '2025-02-10 13:33:31'),
(35, 64, 'nice', '2025-02-10 13:33:49', '2025-02-10 13:33:49'),
(36, 58, 'hfhfutut', '2025-02-17 11:42:20', '2025-02-17 11:42:20'),
(37, 94, '01234567890', '2025-03-03 20:37:05', '2025-03-03 20:37:05'),
(38, 94, '01234567890', '2025-03-03 20:37:19', '2025-03-03 20:37:19'),
(39, 94, '01234567890', '2025-03-03 20:37:34', '2025-03-03 20:37:34'),
(40, 94, '01234567890', '2025-03-03 20:37:50', '2025-03-03 20:37:50'),
(41, 94, '01234567890', '2025-03-03 20:38:04', '2025-03-03 20:38:04'),
(42, 94, '01234567890', '2025-03-03 20:38:19', '2025-03-03 20:38:19'),
(43, 94, '01234567890', '2025-03-03 20:38:33', '2025-03-03 20:38:33'),
(44, 94, '01234567890', '2025-03-03 20:38:47', '2025-03-03 20:38:47'),
(45, 94, '01234567890', '2025-03-03 20:39:01', '2025-03-03 20:39:01'),
(46, 94, '01234567890', '2025-03-03 20:39:17', '2025-03-03 20:39:17'),
(47, 94, '01234567890', '2025-03-03 20:39:32', '2025-03-03 20:39:32'),
(48, 69, 'ghumao y', '2025-03-12 15:20:50', '2025-03-12 15:20:50'),
(49, 69, 'dd', '2025-03-12 15:21:07', '2025-03-12 15:21:07'),
(50, 94, '01234567890', '2025-03-12 16:01:59', '2025-03-12 16:01:59'),
(51, 94, '01234567890', '2025-03-12 16:02:13', '2025-03-12 16:02:13'),
(52, 94, '01234567890', '2025-03-12 16:02:27', '2025-03-12 16:02:27'),
(53, 94, '01234567890', '2025-03-12 16:02:41', '2025-03-12 16:02:41'),
(54, 94, '01234567890', '2025-03-12 16:02:54', '2025-03-12 16:02:54'),
(55, 94, '01234567890', '2025-03-12 16:03:08', '2025-03-12 16:03:08'),
(56, 94, '01234567890', '2025-03-12 16:03:22', '2025-03-12 16:03:22'),
(57, 94, '01234567890', '2025-03-12 16:03:37', '2025-03-12 16:03:37'),
(58, 94, '01234567890', '2025-03-12 16:03:50', '2025-03-12 16:03:50'),
(59, 94, '01234567890', '2025-03-12 16:04:04', '2025-03-12 16:04:04'),
(60, 94, '01234567890', '2025-03-12 16:04:20', '2025-03-12 16:04:20'),
(61, 94, '01234567890', '2025-03-12 16:04:33', '2025-03-12 16:04:33');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('0esuSjJUI9AHbKQtUia5MeSb6TI8e44wEEQIMPef', NULL, '47.251.13.59', 'Go-http-client/1.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblR4cXVhV1VFWGZ0MUJSYW5mdFE0OEhFMnhsRVFPM2lOQzNWMkQxZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDU6Imh0dHBzOi8vMy4xMDguMTAyLjMxLz9uYW1lPWV4YW1wbGUuY29tJnR5cGU9QSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742439543),
('1gqC3M3y5hqj57n9M0knebWyXzA81rhTSqkbPRWc', NULL, '43.159.138.217', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQTI0ajFhVE94VUdSdXlSN1lKbllOSjQ5V0piQ0k1Y0EwWkk1Q1RwMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742378222),
('1K8KdTut1AT9NL47zV1hGhACOxgQmG82RxNHEqr8', NULL, '103.199.84.254', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXA3dDVNSGZZaE9iSnBKMmhheGdzR1VDVzBsSlVMUlRhaEt2UUxHWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742374493),
('2kz05SeGomUT23BhtMqNT9wBnLrUZR2gwmqYaIlS', NULL, '43.155.195.141', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDZGODJNa0o5UnJIbERoeEd1ZzFJNHRqQ0dLNXJyNThhSXRRZnVHZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742424155),
('2PATghClho4hb1AXlYc3Gjf3LBpAE8ruLoW8yHNt', NULL, '120.71.59.24', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaXBzWVZkajFwSXVmT3VrakdMYmtWZkU3dExraG1nUUNMM0IyQmw3ViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742415345),
('2ZrSE7sZCw1kD9lo1Vf3iSoHzVVpCGg3swTUke5j', NULL, '66.249.66.76', 'Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieW5YSHRhcFRuZUczSjVDTnZpcVBwTXlXVEdqS2VjTmlVQlRuTUZUNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742371224),
('3lAkd6KP2iLKluInINfp7s5sd7tpnb5KCO0vhdKw', NULL, '54.196.247.85', 'Mozilla/5.0 (Linux; Android 9; Redmi Note 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/76.0.3809.89 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidU5MQ1hZYlFJZzV3aU14WWI2d2FDRWpVYnNNd21qNHZleWpqdHNOMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742392829),
('3wP07t9zxqKrCqXN1BKwX1xGbXxAAECWspiFDOO2', NULL, '34.219.13.36', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/81.0.4044.129 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYTVNOEs2MnZ1aURKT2Frb2VHTmZNeXhQbm1tOFdGV2hWS2p4UWhvaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742398827),
('4a2cWjZns56UCazvJJ8TuuoG3wFVA22DAaV8feG7', NULL, '179.43.175.250', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/90.0.4430.85 Safari/537.36 Edg/90.0.818.46', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiMTlGbUJNTmlEQmVhZ1FQcHpwM1pPT1E4SmJEcEE4YUlETEd3YktZcSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742407814),
('4DGTwotp74LjOAQBKpXN1YCry5YA9kBgmpfKYK9V', NULL, '64.62.197.240', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.2 Safari/605.1.15', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmhocDM2ajlVb2lSTHE0aXd3Q3JOdUVPT1BpbTNXNnl1MHpQczNIaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742385083),
('4eR8KYMqqNrEbZtsmn7jlwIuCrm0cUyzgAjef1Af', NULL, '185.147.125.18', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36 CCleaner/130.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlRNcDFEdExyNFV6emdBZW9ueXo4d2ZVRWZ5dm9GcXVHak5ZaFhxNCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742392603),
('4iok4CR0VVTrtMifCAVtbYotkl5jRHdOzg5T3AcD', NULL, '60.141.175.117', 'curl/7.88.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTlB3M1pyaDBFMFMyOUlHakE5OGdZTTRjREdnR3NhN1p6MWVCSEh2dSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742372447),
('4Onm4BoOOcoUnhILABDBQoWjwDzb8uDLWyAR2TVp', NULL, '74.125.215.201', 'Mozilla/5.0 (Linux; Android 11; OnePlus8Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/90.0.4430.210 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZEFmakd6c01ERHBvSGZHZndHZmoyT2pHTTd3Q0REWEx1Y0JMY3JSeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742375639),
('4UxT4jYCU2Bsqh59pStSJpQQqjN4e9LQttsFY8Ic', NULL, '74.125.210.69', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWEY0TVdRRnhRRXZ2Mlg2cmJxTEdUQU9jUGV6cUhjcm5maVRPQ29DbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742376807),
('4YXyUemDrXxpjCgB4BqU6boNk4OdgSPdEi2JPnhq', NULL, '134.209.253.167', 'Mozilla/5.0 (compatible)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidlpsb0ZuUHNsQlNBSkNJNXZqZE5FSHpvTXdsY2J0RFNsdTRBM1l4ViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742369416),
('6ch3GHLr24JgH4Jv1N6fsVLMIJOeYldJflyW5efn', NULL, '47.251.13.59', 'Go-http-client/1.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMlAxZ2VPNGxIa2pEMHRUREtmNmxlS3lJZG5rbmJsUmI4clNEalkwWSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDU6Imh0dHBzOi8vMy4xMDguMTAyLjMxLz9uYW1lPWV4YW1wbGUuY29tJnR5cGU9QSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742439538),
('6qfNnfbf9vH873euCCqQ00a4DaJon2AfUXjgIbSf', NULL, '66.249.66.70', 'Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNm5DaUxNYWVOd3F3TVcwQ0NlSlV5dHFvUVdtNkNhdXdzNXFCMjRlUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly93d3cuc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742370063),
('7CD7trRNN7jE6ODmboYKeXSh2ZguEKtE1c1JxAMV', NULL, '34.79.95.103', 'python-requests/2.32.3', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieEVWbkZhbFZMSUh0ZUtSVFVFU3dYaEtDUjBnMnRlaExKbGV5d1dMcSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742389282),
('8VWoOQxwFlrjOL4Uq46u0DJtx9qoYXZWuOL6cHgh', NULL, '154.212.141.169', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0hWRUQyVld2NXpabHlqdDI0ZVRUWWJJRjRsb3o4RGtSNlRhRjNuZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742415720),
('9aY0Wsoj0QfI2dbVt29t7bxVkpJIUNcweeozkxpY', NULL, '43.130.3.122', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlB2M3Y4SmFzTTR3cWJyQ0FMZUZzZTk2MUxEUEVYOHFINjJLSWdKSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly93d3cuc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742431064),
('9eZwD1bAIouINdllSatU5UqS2Z4JVGHeje3RP0lq', NULL, '54.196.247.85', 'Mozilla/5.0 (Linux; Android 9; ONEPLUS A6003) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/76.0.3809.111 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2c4RlNnNFkwelFScWU1cXh0SG5Da0dRSks2SE96Nzl2MjVYY2ZuQiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742383310),
('9i3ttJc3TAXUoMGlakNm3ECIJXgrtmn4timkoaOS', NULL, '206.168.34.215', 'Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia1J6VHJhOEwxSlpRNk1hTmV1VFF0WlZMMVg3WVdGeUtWZjZyQ2pYaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742434193),
('9kwz0ZCgm4qGbWuusiwzNNZnRyWqF6zApG1FOJct', NULL, '66.249.92.141', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzIzWVpaYzNJNmNVT1ZqdTdrbUx1SEJJZzRKc2R3cUpYRW9wajJrdyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742378365),
('9TqscgnWT1yqlQiwyJxOaSOLOlGDWP2Lky4Fsdne', NULL, '80.82.77.202', 'Mozilla/5.0 (Windows NT 6.2; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/59.0.3068.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWU8wTGFxb1R0RVU5eEVRSzc5ZUg2ZktaYXNjVHNCSEdqR0ZUeFFjTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly9pcC0xNzItMzEtMTItMzEuYXAtc291dGgtMS5jb21wdXRlLmludGVybmFsIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742418608),
('AKgtOASpoqf0LgQSLMFUFsYqCX3yMc5PjpytDfQD', NULL, '203.33.203.148', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjhHWGg4MTE5eHpLQUxUNnFKODFmbkpnZ3RaTkdPMU5JR1M5VkdFTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly93d3cuc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742397488),
('AlWayxowRXAtauq7lm49ONHExSOCz2GEebyZFKEE', NULL, '43.135.186.135', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFVpaDlBZUJsdElLaTV5Y3FnOGl3YzhSTkw3Q3dxRjNUSmhhZXNWZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly93d3cuc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742387044),
('aqGoxuoUEn9eids6JERKpjSjAqJlJg3tzijQiGxS', NULL, '66.249.92.140', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmRTeVpxNlVZaVdlbFdheUNoamI2Yk15WGhicnpmWDhkdnFqdlhoZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742370697),
('AQP8InqL7cf8G0tsE3RIiUxffFtlCDp9Eg3Bu3nf', NULL, '92.255.57.58', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/78.0.3904.108 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUZCWkF1SldKOUNWVUFDQVY3SGhranZRY3JHYjhSMXNURWJWT1VueCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTE6Imh0dHBzOi8vMy4xMDguMTAyLjMxLz9YREVCVUdfU0VTU0lPTl9TVEFSVD1waHBzdG9ybSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742389709),
('BwI4PocE0g8O4NLuXuKeu0Sp9yWfkZP1InpvYMym', NULL, '139.99.236.81', 'Mozilla/5.0 (Windows NT 10.0; WOW64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.5756.197 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmhwWmtrQmI0Z2sxOG1UZXdTZkNLRUlZeGZhYXp3djBHdTBjWVYyeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742418420),
('CnFW9gK7qZlowMs56UypEtHDwYeNA1ipMqOOZreA', NULL, '66.249.66.69', 'Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ05zU0lWdTdkVjNva3pwYzBIMDd1cGw1MWM3Z2FYeVJoa1Z4c21sayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly93d3cuc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742370062),
('cSWDICtfcxM6pxY6hkn9zTnL1o1qbtt6xuhWl06r', NULL, '20.171.207.208', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; GPTBot/1.2; +https://openai.com/gptbot)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicTd0RHpESnlVdWtYeG9McUdFUFZZWEFXcGpLTFdLSXhXMlgwWTdqWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742412490),
('czP3tcVOOuGKOtlCPGdoJ9kEOvVRsx6kI8cScCXa', NULL, '168.76.20.229', 'Mozilla/5.0 (Windows NT 6.1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/71.0.2623.112 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoielRXc2xZTGJPZ3dpMjFpaEIzMmpsUzdCemIwZGx2V05WeXFnNU9NNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742402736),
('dJAH6BVUShc9dTv47kF8XQNKkYEBwVggKqBxsb9m', NULL, '50.225.6.136', 'curl/7.88.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkVqVGZTMTdIWTh3dWRZR0U0RWtjeGVrbEw2dXdvcG5MWlBrVFA5cyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742435097),
('DL0WuGfhB9JImZoyCxe0XIUmJsDmMuMNAZ8atbwq', NULL, '35.216.247.85', 'abuse.xmco.fr', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMU0xRXE3THZ0Nm9hdlJraUdUTDZlbUhDSG9kZGpxUFIyaDB4bmxwayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742445382),
('dNE0w7CoNmX2cZtkHubQloIdbPXgM8GHoDCECQok', NULL, '43.131.253.14', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDlQeWdPbW5GUmJialVySjgwTUZoR1pKc1ozeEo3TEVWUVRJZTRDcyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742376844),
('DZFGVE7dQ4vUTOnq0YuCjZQmpiZJXOdzYsyQmF4M', NULL, '66.249.92.140', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/94.0.4606.81 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkUwNmpTUWxhSW9qR0NVeHNQOHJhRVlTbGRvZjE1V001V0IwVkNzQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742394560),
('EhYYnJ8PtEEjGJHTX2GJUXLfUrZ5EOoNNktbgtxO', NULL, '3.145.161.83', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) Chrome/126.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmZ5Z0h6NUNnbjc2S0tGakF4YkRSc2J0MHI2RTVsSU1hcVFLU0lJWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742393868),
('eqTY37Yd3HRgvwwMJojZTx4VHqwt5ybEQreDjt3I', NULL, '125.178.193.63', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEtlQjYyQ0E4SEFsVkdjVlB4TTdwb3RnaGFqUXRIU3VGbGxOOE1MSCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742382541),
('ETLAzkS05BuCzxxSvpNJpnwU7iMXMYhynLrjsWyJ', NULL, '87.236.176.22', 'Mozilla/5.0 (compatible; InternetMeasurement/1.0; +https://internet-measurement.com/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibm5ueWttUlB6Nkx6d21UOTBPNm1QZ2VrUVFtRHhOREp4dHFmM1k5ZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742405858),
('ExN1WTImRLIdVNl0u4ld2Yb1CR31hY5Cu7LwXdUA', NULL, '43.131.4.244', 'Mozilla/5.0 (Windows NT 10.0; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/101.0.4951.54 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidm8wbTB6QlNVSFpBR0Z6MjFyNHBwb0dZaHRFY2t2SjYxdWdsdW9VOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742390381),
('eynJPSSdXTchwzPz7jNWFpfant5vLDtb1GXRLKAz', NULL, '206.168.34.195', 'Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0VDUjRNTUhEOVZ5dkh6QzUxYzRkQ2FPOGQwbDQ2djFzQ0JUbExTeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742412149),
('F0lgN14G0pmyDTnsw3zwkAyA6EHS98Q6d80cHkzw', NULL, '78.153.140.203', 'Mozilla/5.0 (X11; U; Linux x86_64; en-US) AppleWebKit/534.16 (KHTML, like Gecko) Ubuntu/10.10 Chromium/10.0.642.0 Chrome/10.0.642.0 Safari/534.16', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0I3V1lqZWNYRU4wM3lDWThNYktyTEZ5dGpteTlMZ3JQYXJJY2FyVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEvP3VybD0uZW52Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742429003),
('f8qxRYv0Q81Vkyi1GGQfKylEomQamkvhov9gXOFq', NULL, '59.126.76.145', 'curl/7.88.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQU4yS3ZkbkcxQjRKdDNYUGJJeTc3d2tyNG1BWURJempZN0ZNbUdIMiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742384681),
('fONS1ZFagSxtHlWn0J7Ga78paHakkY0sKjBp1DwV', NULL, '35.203.210.228', 'Expanse, a Palo Alto Networks company, searches across the global IPv4 space multiple times per day to identify customers&#39; presences on the Internet. If you would like to be excluded from our scans, please send IP addresses/domains to: scaninfo@paloaltonetworks.com', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWZwVFc4bkg2dlBGd2ZPbWxoSmE1Y0ZSSjVURjB1MnBRdmNSZ3c4ViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742432680),
('FvDye3XemUkQIVEVnwJW5SnLWoXt4Lgk15nitjBa', NULL, '47.82.11.102', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Safari/537.36 Edg/114.0.1823.43', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieE1CU0VxRWExQUVyaHlBM0RVdTAxcUxZZnA5M2JyanpqYVczT0xJRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742372221),
('GBaB9RO6addXb4UapzSa1vRIiT6qkq3acdUbLqPw', NULL, '66.249.92.141', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRno5NjNyQ240VGhmUHFIOGdIdTlWcE1HTm1VNnE0SFpCNWl2VFdqViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742394522),
('GeiPda4qYKkoI60jrmC2TMrHqmU5iBzitmtukFHb', NULL, '20.65.194.143', 'Mozilla/5.0 zgrab/0.x', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWVRlYWlXQ1laZTdrTWpGYjZDOWxGR0ZOazE5ZHR6WFNRazFnZTBqQyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHBzOi8vMy4xMDguMTAyLjMxL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742403632),
('GEJsCx2Yzmpq8c59I57LE7Vr7fLuDpreAtLCi0Z3', NULL, '107.23.240.191', 'Mozilla/5.0 (Windows NT 10.0; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/74.0.3729.157 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaEdGNEFhbjR2ME9aN3RROXdTZ1htOUlIQ2MzS1BJQ1hyNDZrWm0xSSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742439711),
('gGIR5uFyB6Twoy5dMyVzOyeByImBwiDAdZc9f6qb', NULL, '43.159.138.217', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSWc4V2RRRG1CUzB3UXM2dFZJZXFZb09TeXBvaU15VjhoOWR6dTJiUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742377617),
('GLCJ129M6ANE8HTO5mpI09njitqTNIMnEtSBu122', NULL, '125.75.66.97', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2V6VjEwNFVTaHFTVFgycVY3OXNJUmg2czNIQ0xoOVdvMDg5UDhQUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly93d3cuc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742432535),
('gqoUGwxqTtCjuqWlgb58om3yQTNSi1oscfAbSSgp', NULL, '66.249.92.139', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTU1VR3FNbTFVelRJdVZyekxJSTRWa0dSa1A2YXlGeFN1S3V6eWV5RCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742370696),
('gXHKw6zN0B79PBuh9i0VWHjQywWUZ3V1SZMKg70M', NULL, '66.249.92.141', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicnVpVmVITFhGQ1VlTmdGY3dNV1BDNXVnSGROV2xKcTU5YVZOZVlDdyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742394846),
('H2X9mSsaJNeln8IToFSvYTTZQrrVuumB7dwyDts0', NULL, '20.29.33.166', 'Mozilla/5.0 zgrab/0.x', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQmlsRjZTajVscEJiazY2ZEgxb3I4dGNWVGRNekJEWVlBc0Z3WUVEQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742399110),
('H71cw1skDm6ZapLRHbpejSQ3fDjMX35LNPSab02d', NULL, '74.125.210.69', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicWd2QXpGYThvWDlGcW5RcHF4bk1tY0FGQ2lvaEttRUt2UnNPdHFxQyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742376807),
('h7T2o1saeqm0b6KXZiAtpZksyTOknha4o0rBczFX', NULL, '74.125.210.67', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1RiUGVTSG9Vd0l1OVR4QmxxYlJYakVQSWtEcmRLN0J0SWYzdHA0WSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742376807),
('hDqWNTHOGK3DQd0dZshbzhp8I6nqxYKPSEOo1Kxz', NULL, '167.94.146.49', 'Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEtoME43WFZxRGQwVjlIeHJ3QW82cWVFOEJXRGNDa1ZTcnlXOGlNciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742372282),
('hjaY9r1Xy9GHjX8VcOuRrFj4BhLIUVV4f7BfE5E1', NULL, '170.64.177.80', 'Mozilla/5.0 zgrab/0.x', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3RCTkkxUVdHZDE4UHp1bkZhVDc3MHlVZGtTV1BReW5udFhCOWJqdiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742440218),
('hlRrU7IZuVT46czGwLtWiNEea1Bbuo6SEtt8Y7WU', NULL, '204.76.203.15', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/90.0.4430.85 Safari/537.36 Edg/90.0.818.46', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiM0RLT0ZLQUZzYzB4WmR2eEd0TlY2THZJYnpjMTFDcnRpcXl4WHozViI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742391895),
('hPGdY3CEICnTG0fwsrgy0QXGFykMtC12uzgqN06k', NULL, '101.36.121.22', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36 Edg/120.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDlEV2lSaTZGTjBLYWZ2WEpTZHJrMzFuUVhXZzdIbml4RmFOT2kxViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742432466),
('hYV1wBc2Ejvm9fzr3j2dnXDz2VcPWzSX1uslaARx', NULL, '144.91.110.164', 'python-requests/2.32.3', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGFEWDFZN0JXNUc0R3JnNzdWREd4Y3JGbGozTEhaVkZiNlE0Nk5iYSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742378234),
('hzMac0BdXASIQEJlcKWI0aYDe6c6IkaHAm262NQG', NULL, '66.249.83.76', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzJOT1ZYdUNVTnJ4aVNjcnU4YWRpV0lIdDY0RmQ3VW1YRlU3cHNLQyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742375063),
('I2fp341BvVnDvHNWa28umtn1gjTCWRnOFC7YJLMa', NULL, '185.247.137.227', 'Mozilla/5.0 (compatible; InternetMeasurement/1.0; +https://internet-measurement.com/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicTNJNzJtYTZiUnZlU3lndG1YSlNIT3V4bVppSUhnbnZpcGRra0tLZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjI6Imh0dHBzOi8vd3d3LnNob2phZy5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742415734),
('IzbE3fAyDRqyHueVJTQEytQgD9CaTnBaMi5oyt5h', NULL, '121.187.47.225', 'curl/7.88.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekd5VnVJd2loVDBCNG5Bam5ySmxXejlVT01GMk05RTFFbjM3NDZrVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742373984),
('jaHpRmqCWXFfNhk5k46MCs1UeX5xpEOrCbvi7reu', NULL, '4.246.228.176', 'Mozilla/5.0 zgrab/0.x', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0xJaTFGSGJaeTNhWWxubHJvRG52eHV1UlNTUUY0aGFnMUxERDJNeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742417591),
('jdhNZaIvljrXUxnDl6MnAhvoHN8RQ4K0jFEjC62e', NULL, '51.79.147.164', 'Mozilla/5.0 (Windows NT 10.0; WOW64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.5756.197 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMm44dXlQamFWU25ycTM1RDhZOTlHclFzdE9PQjRZZUZZbmhtY3lJZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742415247),
('KehZ9aCrf8fTyaB3U0WxIM4UsbVV0684ve9xz8PX', NULL, '74.125.210.67', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZEZKNHVMZ0JQeDdYUEcwZ3hWc3BTWjJkbTM5bkxUSEJYY2MyTW1PaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742376807),
('kkojbUybLw5F6t1ti5TK7XRJa0bfklLFnaI5KmVT', NULL, '134.199.223.242', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRExiSEtqcDRYOWNNQ2VOSWpsdXpyNEtIY2JnNWxPZnk5WEZxWjM3aSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742442274),
('KKsTExFLCy8a5ZDbBbUzBKkX9lLY4yuZlQY9Msc0', NULL, '43.152.72.247', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3ZEaHk5WWx6c1ZXTlA4OU44dFZ2N1FHTmZJMThvdU5Hd3RKdkxlRCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742403721),
('KlBhKHhgyszV178OUJJQvrslfOxTFRqJRl7AMEkS', NULL, '43.135.142.7', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUU9oOHdHZHRvSk1SS0I5OGpDeHFpNWdCN3k4aVI1RGJETXVpZVRlcyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742376569),
('lenDMCQ82vzjgswHmN9Vsr0BR8vwdyqqg3VnRrZP', NULL, '93.174.93.12', 'Mozilla/5.0 (Linux; Android 9; POT-LX1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.101 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQk43U2VZT0QwMVNsbG1xNnd2UnNZVEZZV2xtVWJXeDBqTXFYMEVzVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly9pcC0xNzItMzEtMTItMzEuYXAtc291dGgtMS5jb21wdXRlLmludGVybmFsIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742391135),
('LgutA04HS4MuoxaCGOObgM2SQuazGVk0CZvEZUPO', NULL, '198.235.24.6', 'Expanse, a Palo Alto Networks company, searches across the global IPv4 space multiple times per day to identify customers&#39; presences on the Internet. If you would like to be excluded from our scans, please send IP addresses/domains to: scaninfo@paloaltonetworks.com', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidEJTR2ZSZjR6c0dwcmxpQ0hLN0xhREU0Z3AySXZtMDM2b1pNNXNjUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742437473),
('lHbwzN8vdQnCzT9ZI8WHUoJHzjDMeTcI9M77mxeQ', NULL, '59.187.201.25', 'curl/7.88.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMEhBMW5UV0JtT3paVkIyb0FjRVRTQ3BlVm1Mdm5iekl2OWpVTzY1YSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742387534),
('LYyn2sEPdyjnpP6Zivj9UXM6IHNyfp7JhG68FvEq', NULL, '40.71.207.122', 'Mozilla/5.0 (Windows NT 6.1; WOW64; rv:77.0; Mandajanganpergi) Gecko/20190101 Firefox/77.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0EzSk9DWnFlTVIzbUs4VEh4cko0VDIzTDZUUkdNa2pWbXRkNzFmMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTY6Imh0dHA6Ly9lYzItMy0xMDgtMTAyLTMxLmFwLXNvdXRoLTEuY29tcHV0ZS5hbWF6b25hd3MuY29tIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742408657),
('McihvnOAsG49APl6omGxjEodqUGBJWYjfPf0900p', NULL, '43.153.113.127', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWNYamVxbmwzT0xoWEgxVjNTNzRaaFF6alJMbHJUWkI4dlB0dFNWZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly93d3cuc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742390847),
('MFQHXyMaA3j8OK8rnOoRXAEgyGPZ2bcRTDvCQQxr', NULL, '198.235.24.128', 'Expanse, a Palo Alto Networks company, searches across the global IPv4 space multiple times per day to identify customers&#39; presences on the Internet. If you would like to be excluded from our scans, please send IP addresses/domains to: scaninfo@paloaltonetworks.com', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWmozRFVRc29KSkl1ZDJRMFlDMUpBTWxFZ242Y3hGTVNKamcxTFFrUyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742425762),
('N5NJQZ3WQQ9xPfS9HHA1sKSRJ01ff0ETyO0oCIeR', NULL, '66.249.92.141', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNVh0WUJ0Rkl1Q1FUZ0tlVzNPOFlycUFDY01zbUFQV0NWczA3TVdTayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742378363),
('n6K9nARztx9nNJn4RKblan2wYhHHoZ9P7gHHF5lC', NULL, '162.216.150.104', 'Expanse, a Palo Alto Networks company, searches across the global IPv4 space multiple times per day to identify customers&#39; presences on the Internet. If you would like to be excluded from our scans, please send IP addresses/domains to: scaninfo@paloaltonetworks.com', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWFFSjhQQTdKdzBxZE9PbVBpUWdmQVV1NU5wQ3V0YXdoa2tVd1Z5YyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742377667),
('NFtKpvv31raFv2zFYtpzcLNnKxJ5NkGodJO2eGDu', NULL, '66.249.92.140', 'Mozilla/5.0 (X11; Linux i686; rv:93.0) Gecko/20100101 Firefox/93.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZE5DWTFKOVZ3MWRMU3pmU3RKNHFKcXBsbHk2d21yOUVMWHFhU2JBRSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742394821),
('NidRn0cOG9IY2kgqtPwlfJ53MRmhH0N3TQ6roCaG', NULL, '103.93.33.63', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZkhaZHJFdWlaZWZoek1xeUh2THM3UDRDeFNwUUc3TU85WklxdzRWeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzY6Imh0dHBzOi8vc2hvamFnLmNvbS9wb2xpY2VhZG1pbi9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742443913),
('nmK04fcA3gYCH2NudU51kop8G6420m7GHVRx3zjx', NULL, '206.168.34.195', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVnZEQnB0U0Z1WnFZWEluc3U0MlZJNnFtcWpQSUNIN0R1MmRremRwYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742412140),
('NPQex3RTUWFQcgeDQkA6E3BC0OM1Lcn73vMuiOZ2', NULL, '66.249.92.139', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/133.0.6943.141 Safari/537.36 PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSkt2UVVNa2h3TGNXenp6VldyektQQU1jdDNPSExYOXdkUG1LT3BsSSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742430634),
('NzFck5QmuJd3Kgyid1hgRJDHL78uGXr31M4dnK0g', NULL, '66.249.92.140', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3d4bDMzTkVjZlVuaURXUkJxS1pTZTJRSUVNQmFoVEE2ZWozQnVVMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742438168),
('ogHCk6onXZvdg8wY2CuzkLepxPuvf3um3ZKGlZPl', NULL, '57.154.175.8', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko); compatible; ChatGPT-User/1.0; +https://openai.com/bot', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHAxQjV0QmQzQUhLdVNjMnc2aGhEZkRISWNPVFVabHJpdktIdFBNRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742383273),
('Olgch4nBMPIU5zincX7Kohz1aoFJOWx8r5PjBbPJ', NULL, '170.64.205.191', 'python-requests/2.32.3', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2NIWjRiZTB2SFBXOVB5cFBBTHp6T2ptNHNmUDRvaTVwT1NxM2pEMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742424350),
('OLo09EHOOgR4eA3N279dlkCDgPwUSexSAThRDaLV', NULL, '182.32.50.191', 'Mozilla/5.0 (Windows NT 6.1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/49.0.2623.112 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjYzNEt4VmNmdlFTb25jbjRVTnRESG5Ib09XaXF0SGxKc0dtazRYeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742395266),
('oS8cV4lJOfvnhwHa78nWhMVKYv6SRbYrju4bSSaQ', NULL, '52.169.95.105', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUpZSUh0eTFPdXlYV052Y011eGxxVGo3aXNMckgyN2ZYUWh5cnpHQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vc2hvamFnLmNvbS9pbmRleC5waHAiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742395208),
('OyLsCYhRnSJZeygwpo8Ek6XYGf1RuoM6rRSAEtrC', NULL, '47.79.123.148', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Safari/537.36 Edg/114.0.1823.43', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2wwcjIzNEpxM2N6NU80czBYVWtMRXJTVG5rQzMzYXpES1JYS29jNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly93d3cuc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742374667),
('p0yQetUej1YJjvanOEF8JpFNBUFJj0CaXsyyFfZ9', NULL, '47.251.13.59', 'Go-http-client/1.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidzgyNUlLOUNjM0l1WUlOZDJSUTZjWENDMVp4ZHlnRGY1VGNPQWNOcyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NjU6Imh0dHBzOi8vMy4xMDguMTAyLjMxLz9kbnM9N0tJQkFBQUJBQUFBQUFBQUIyVjRZVzF3YkdVRFkyOXRBQUFCQUFFIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742439541),
('p5N7nopfv22m8npA5909oZF2zZjmhV2w2n1IgYK8', NULL, '147.185.133.166', 'Expanse, a Palo Alto Networks company, searches across the global IPv4 space multiple times per day to identify customers&#39; presences on the Internet. If you would like to be excluded from our scans, please send IP addresses/domains to: scaninfo@paloaltonetworks.com', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRGJibTQzRldJWU92MXJPeUNLZWJSTEFSbmZxOEhCeDRGUzYwMzJCdyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742384206),
('PbKIORviA75RnMeqWesGxDBP60Hx8MmlrKOcV82b', NULL, '49.51.73.183', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1gwbk96MUd2ejhLeHRZRUh2MzdrZEpER0t1V1huSDFlbTlxYlRUdCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742437006),
('pexBEyLFFPejdXs8wrmBypFU7UM2CjGtRXGpoeIO', NULL, '74.125.210.69', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3BxTzFaVTZCZDRKdklwWU1FZ3Q2eEtxZmhSeEdKMkVmZGQ1NlBTUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742376807),
('pnPILZY4imLRvDlQB0ZF1m525GyvnVbIqx58blCZ', NULL, '66.249.92.140', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 11_6) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/15.0 Safari/605.1.15', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibVFjNGRFNHh5c013MlV4MWxlQlp4ajB5TnVESW9ISDZlcnFBNUM2VCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742394883),
('PQyYfM9GkoZLc4tuY92H1AiN35eZJDc7HHqVBAVk', NULL, '206.168.34.213', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEVDbjVWNWUyNWhSWmViQnZvVVU2STNrQXczQVlzS0R3QUdaWnU4ZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742430144),
('Q39XRqVSNqS4UrGxDKZbRUeuC1qkOQ6caw7PjchS', NULL, '104.234.115.89', '\'Mozilla/5.0 (compatible; GenomeCrawlerd/1.0; +https://www.nokia.com/genomecrawler)\'', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNk04b01INmkxMHBxd0RiMTd5T1FwQmZFbHNBRFZ3eHFTMjd5cTY3USI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly9pcC0xNzItMzEtMTItMzEuYXAtc291dGgtMS5jb21wdXRlLmludGVybmFsIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742440710),
('QaNtMpjaHNciNXfMH0lhgwjGRMZOMrnsQqbcILFN', NULL, '47.251.13.59', 'Go-http-client/1.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVG91OXhNUlA3a1E3RlVFcjR2RlplOVlIbUphR2dyRUV2OGZTUVM4diI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NjU6Imh0dHBzOi8vMy4xMDguMTAyLjMxLz9kbnM9aEprQkFBQUJBQUFBQUFBQUIyVjRZVzF3YkdVRFkyOXRBQUFCQUFFIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742439535),
('qDSSOlXouErT0pD0WbksHzDjpttC4NmM5aC7t6ht', NULL, '34.219.13.36', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/81.0.4044.129 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZlZBSjZ4aWhJdnFzRFpWNVNLeEdQakE3cjcxem1TN3kxaER0S2NMMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTY6Imh0dHA6Ly9lYzItMy0xMDgtMTAyLTMxLmFwLXNvdXRoLTEuY29tcHV0ZS5hbWF6b25hd3MuY29tIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742392191),
('qgrbEjtNz2Zf4ptacHtrBFYy5GmXIIaAMmCNgLkP', NULL, '34.79.7.83', 'python-requests/2.32.3', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHpjM2JnQk84c2EwbXlFUTlDSWxvVE5nM0xHVm8wbDNzY0Nad2lHbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742403778),
('qNRpDFaR7fXlCze07dyhXuZ0XQzTNkjOnanPk6yy', NULL, '154.212.141.215', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2t3TWtPQVpBMmN6dzVPbDZKM0tIRzR5bVFVZVRaVEpMcTNYd0x3NCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742430202),
('qWvnmKHdLWfwGmAzfa6Lmqp0GYF1TIVk8kkEzCcC', NULL, '66.249.92.140', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkNCOGVPQTFrNEFRWndYbFZFOVFCejM5VDRER0dYU28xaUV6MlVUdiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742370698),
('RiYrMZXBBCDGGSIvWt6o6Os6LyCoxwYzHLaTtBCL', NULL, '43.166.247.82', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidElUa1p1cVgzN0NNMWZGd0JCSklzZWxNV2p4RWcxUlZWUktQTHdDNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly93d3cuc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742410666),
('RKPLHKyAfRGWi43YiGMVOhRZcgo40uzClQQCOq12', NULL, '185.213.175.171', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/94.0.4606.61 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicElJSUVHV2JUclZWaDBKdVk0cHNsdVNlYmp6V0lxWU5BUktnU250MiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742413328),
('rNFGvaYxEjD0DhS1I7m218rL08guXoRXrMeanI3l', NULL, '104.234.115.89', '\'Mozilla/5.0 (compatible; GenomeCrawlerd/1.0; +https://www.nokia.com/genomecrawler)\'', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidE5RaEM4a3lzNHNMWUU4WmdOM0RnS0VxZHd0Z1M4YjJmZ292NGhHcSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742440815),
('RnKYE29JC9VkGSEfwdxKxep9HYDQhiR9LPQdIUXt', NULL, '43.128.149.102', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic3c1dDVFZlFXM0wzQTRrc0dUUjJiWXFnaVhKanIxRExRdVo1eFZZUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742374904),
('rPxAbVzrAz8XHAIlsW1XKfmhxizG7tUIhm9rhebb', NULL, '103.199.84.254', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmwwWHIwcjRoVTVzMkkxMmJrTFZ2Z1REMUJicGhjRWlsbWl4T0lYciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly93d3cuc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742379204),
('rweu0cWaR9bCR9EpTMQuYVZ1XnlnF9PNDPtkadPx', NULL, '66.249.83.76', 'Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiREcwZnFpU2RCTjExSmY0MGNDWTRaSVlvUElRZlpFeDBxbHpSQzFYUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742375063),
('s4kyv9QCo2KT9s6Pf0jexIMhRdgsanQ6NtX8OBQu', NULL, '74.125.210.67', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmxudXhLUVptSzF1QkU0VGhoanZTaXU0bDh5ZHJTS09ZOVB6ZGoyNSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742376807),
('S57yGgknrtq5BzvWFrtCyzWP5IA5qX5BpfEavcxc', NULL, '170.106.161.78', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUJnelZ1QUpkQjFlYzRCOGFuYVdkVGpEc1ltZlR3MHJ5TG00NFU3ciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742397009),
('SaK1TIiIkh9chyzr6PPAaSxZMEErhasSRiLTNvL3', NULL, '66.249.92.140', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 11_6) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/15.0 Safari/605.1.15', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTFc0ZHByVHZQckVhWlVPRThMOTVGUGhjQXlNdFl5bUlMUVRqbkZUcSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742437932),
('SNZLkQ5jSeRafr4hN8e4mxmcus3i56E0SShgRfmS', NULL, '66.249.66.71', 'Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYnNnd1hvbGVZTmZWUUp6eVpjY2xla3A5Rk10U0VuS2YwdWVLNmwxRCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly93d3cuc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742370751),
('sVdDlKXPZTUnIj9aCrvntb3ugAVkLruo9HIo6cNI', NULL, '64.62.156.59', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVnl0akZPYkxTbjdmSE9GU2lHbGZTTno2RnpSWUVwYjIzOTF6Zk02ViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742379138),
('sYJGqj4PeOo0I4VNZhzLlhG5QMtBj1DmNq0hcKxI', NULL, '18.246.63.210', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/58.0.3029.110 Safari/537.3', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoialVONE1XQnJKMFB4YXNHVkN4bGRuRXBkRjN3OFFxM2hCd1VVZWtFZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742394758),
('sze8l5dvvjZaCJk7aHqSAhTd2LZP82jeTGu9lrRc', NULL, '35.202.9.133', 'Mozilla/5.0 (compatible; tchelebi/1.0; +http://tchelebi.io)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTlVZUlBLWWFocVpPME5Dd1RsSmduOVRaakZOY2R1WHM2WnZtSnpwaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742382014),
('SZoY6tr2gHikmoF4UpreYgtuNReIpiZ1oGNvDnGJ', NULL, '167.94.146.49', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNEhEY3pwMGVveGR4d01mcmtyV2p0N052S1NQNVhJRXNWSEVRWVlhTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742372279),
('t5CcsLJ9TW7cxrHKHXgqgQsWULa6Evxm1IkZVtmz', NULL, '66.249.92.140', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejVrYnNBSm9mWnZ4a2Q4NWs1UUhXbE9Kc2lXQ0xhVkdYS1QxZmcwRiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742370698),
('TbWGDSyM2zLhVVGinFtzGg4x2vF2nobnJAXM1fjv', NULL, '66.249.92.141', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOWloeExUbWN5U3RTTzhFWmlJNXdkVEhmbEgzMHkxNjBDak5nSDBvMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742433324),
('tqVjy9OMGHtUNffdKltidfZVDIz8KQaqbHmmiAWq', NULL, '114.33.108.101', 'curl/7.88.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYk9iMk9rbTVUcFUwdFUwVk8zTXhCdno5ZzVYa2lDMTZFZ0JGVGxGQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742443623),
('tSG7ItlCp5ECWCb63QpgXQMnWAKhZZGg3cvv3VFM', NULL, '43.130.57.46', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTm9MUUprbjhyTHExUkpYaUh2VjN2ZEd4TzVoTElhNkl6cHZaTHR2RiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742375828),
('u0Z35fk187XJizZUaZt2fVDU8X6vO6TKpvv1y5Ag', NULL, '205.210.31.146', 'Expanse, a Palo Alto Networks company, searches across the global IPv4 space multiple times per day to identify customers&#39; presences on the Internet. If you would like to be excluded from our scans, please send IP addresses/domains to: scaninfo@paloaltonetworks.com', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWE16VHNuejVZaG16SVMzT1NYbUdWSG43T3YzUjFaRlVzWjF0SlZoQyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742374398),
('UwSDmlc2Fo9GG2AY8hl2182U0tK5aRDgWhuayXpS', NULL, '134.199.223.242', 'Mozilla/4.0 (compatible; MSIE 9.0; Windows NT 10.0; .NET4.0C; .NET4.0E; .NET CLR 2.0.50727; .NET CLR 3.0.30729; .NET CLR 3.5.30729)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOE1vdkZkMDRQYVVDMldtdHZEQUx6Z2NHUzhUSUJDM3IwdDNQM3UySSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742442278),
('vDlEDZv1VjmpyDfaPpChmpNtq6sIaV2eRC7JFm27', NULL, '125.178.193.63', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSXZxMXhQSkc0S3NJclQzYVhCUG9sYVlxZ0ZWcGY0SE14RjhWYVROaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742382542);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('vhgpPCeJIh2ANdqFPpd4ccZtYOLrJ8QoysOEyIle', NULL, '185.242.226.117', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/88.0.4324.190 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakpldm9CZ0xIcGVKRkhtMXhKT2JrYVRuTzBpY3FBZkFuMGJmSDY2SCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742430301),
('vk0NMLBNfIaYOHAnqIHxIBVgpGlOMUvZWeh4AHhU', NULL, '66.249.92.141', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVnRmWXNjYWRYOGwwaU95WEtibU93UlJ4Q1lXMHc4NXQ5UU1BR3FuZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742370699),
('WIpDeI04azcLkj0CsKgTusAroQbOufd8GOg5XtyR', NULL, '66.249.92.140', 'Mozilla/5.0 (X11; Linux i686; rv:93.0) Gecko/20100101 Firefox/93.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkNHNnBwQW14S1Z3ZTU5S285cHNjREtGclROdVdacDFoWGdHZFVLQiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742438340),
('WPWXA8fOsK3DNkiM4SFzXxhUFJMkMHGYptWqiWQo', NULL, '183.160.194.48', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUG5vTVY3c1ZTRUR5SEN3aU9DNDNsWkFndnQzbW1DRGlSSTduSGppUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742395219),
('wsoqKk1KOBHOdndownfB9lQeg2XMbo6Zu0H4YMvF', NULL, '35.95.106.115', 'Mozilla/5.0 (Linux; Android 12; Pixel 6) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjFHcWtoV3c4eVVXNjZsY1VmYU5HMHl5WWZjQkFHa251cHhtQ0lnUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742391229),
('wyYvXTMpjqdz1Z51FjK7WM5m43i9Pk8mvjyluOBG', NULL, '66.249.92.140', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/94.0.4606.81 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3djS3dQY1MzTEd5bk9Kd09OajNmWm9SZDZvMU1zTGRMYVVvd0swZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2hvamFnLmNvbS9wcml2YWN5LXBvbGljeSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742438046),
('xIsDWGZPzLSnQIUW4U6Rupcl1O4vbGxHk28fJYcn', NULL, '54.36.148.51', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYjFvdHZKdk9aaDI1U0xaWTlmdjhWZTFIQkdhWDJ0NVNLVFJ4OGRBaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742384842),
('XJy34GD55oOtzEGg0cGKs4UaQm0vFDlwMNGB8Lnf', NULL, '45.156.130.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSXZqajNMS0dPTGpxeGZmb0lMWU4xQ1RyZVNQMGFxOXVSTjRTcmJ6QSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742445375),
('XQz26XTKqXOMTSKyml3SU2Dcp7IR4Z9AZXfLsp18', NULL, '134.199.165.84', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZkFLZ0pRT0NldnZNVHlSYWhXZTIycU12ZEkxempNZFV6Nk5tTjE0biI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742393954),
('xRDQzE07OrbwZVtXtdbEUPirmNxCVrlQKp7AashI', NULL, '179.43.175.250', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/90.0.4430.85 Safari/537.36 Edg/90.0.818.46', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiMU1SS0VwM05uaEROOFRaUzl2dm9wamlETnlmWDFNd3lIbjl5dEo4cSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742376051),
('xVqMA3wSZC95b1QtXP9TF3XeQzRlNhnQQQMXQ1pX', NULL, '54.198.157.93', 'Mozilla/5.0 (Linux; Android 9; SM-G960U1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/76.0.3809.111 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS090SVVVdERmYzFCYmRmMDBwd1RNeTdZRGh4SjVObnhRSEtlZlpHZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742440769),
('XVWZJyoz9WZnvMjoUqmpJj57Rd9ohTgwnrxO0LV8', NULL, '74.125.210.69', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/133.0.6943.141 Safari/537.36 PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0pKY0V4ZzJWdWxaY093bHREb2JPOXZtRlViekdxdmVnRGR5VmZjcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742376811),
('xYmZXsji53nIlp87znrQNKwbKRENdDLgwAqS5lop', NULL, '170.106.84.136', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZmVlNVplV3djY3lDWkVtaHB2Y3ZLcVo4WVBoSXNzckZiMWl1eXdhMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vc2hvamFnLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1742417893),
('y83K4pv7soM5o5LzTyuQrRlA5txxv08WhxltIJGZ', NULL, '206.168.34.213', 'Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRnJwc2hzUHNIM3ZHTVh3MWlRcW5ROUVLOE1nU00zdVBCM1FrZVBSZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742430150),
('yQtqoEX8r25HAKSRRhUELjEh51AUJPX3DvhFK4N8', NULL, '122.96.28.120', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGJZWkNmSlgyc3ptMlVuUElRWUlleGNLZVZkbmF6NXJwZUZaUllxbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742395223),
('ysxWANQUq3MfJK2NbxO0LOyV6QaOQV8oZKeYLYBU', NULL, '43.157.180.116', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVlpqa0tKRERPRmVCam05NHNmOGhuRXpncTNMSWpJY1lPSFBhbnVsTiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHA6Ly8zLjEwOC4xMDIuMzEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1742444207),
('zKJkZAHOkfVkjL97mPAd5x5RmSKZeyHjYS9GKVh3', NULL, '64.62.197.234', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.2 Safari/605.1.15', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3lxS1dwQ0RGbFVISnJ4NEFTY2xyVDNmME82MG5oT000T3VjUTJDeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHBzOi8vMy4xMDguMTAyLjMxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1742385586);

-- --------------------------------------------------------

--
-- Table structure for table `temps`
--

CREATE TABLE `temps` (
  `id` int UNSIGNED NOT NULL,
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `otp` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expires_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `temps`
--

INSERT INTO `temps` (`id`, `phone`, `otp`, `token`, `expires_at`, `created_at`, `updated_at`) VALUES
(22, '01735861700', '9391', NULL, '2024-11-08 00:09:21', '2024-11-08 00:06:21', '2024-11-08 00:06:21'),
(50, '01516137837', '9578', NULL, '2025-01-02 18:34:42', '2025-01-02 18:31:42', '2025-01-02 18:31:42'),
(64, '00000000050', '5284', NULL, '2025-01-26 18:21:05', '2025-01-26 16:19:32', '2025-01-26 18:18:05'),
(73, '01776053861', '1178', NULL, '2025-02-21 00:59:52', '2025-02-21 00:56:52', '2025-02-21 00:56:52'),
(76, '01758445486', '6372', NULL, '2025-02-27 12:16:41', '2025-02-27 12:07:35', '2025-02-27 12:13:41'),
(77, '01516137838', '2104', '898|W3wrSKwPm3DSQ6Y11fphc4EcI60zE8FXEe3pT4NQa9a3a7c7', '2025-02-27 09:37:16', '2025-02-27 15:37:09', '2025-02-27 15:37:16'),
(105, '01681193409', '6223', NULL, '2025-03-18 10:44:51', '2025-03-18 10:39:30', '2025-03-18 10:41:51');

-- --------------------------------------------------------

--
-- Table structure for table `thanas`
--

CREATE TABLE `thanas` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `thanas`
--

INSERT INTO `thanas` (`id`, `name`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Mirpur Thana', '2024-09-29 08:18:32', '2024-09-29 08:18:32', NULL),
(2, 'Pallabi Thana', '2024-09-29 08:18:32', '2024-09-29 08:18:32', NULL),
(3, 'Kotwali Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(4, 'Mohammadpur Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(5, 'Lalbagh Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(6, 'Sutrapur Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(7, 'Motijgil Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(8, 'Demra Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(9, 'Sabujbagh Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(10, 'Gulshan Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(11, 'Uttara Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(12, 'Cantonment Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(13, 'Rup Nagar Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(14, 'Rampura Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(15, 'Dhanmondi Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(16, 'Tejgaon Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL),
(17, 'Ramna Thana', '2024-09-29 08:19:43', '2024-06-26 07:12:40', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `types`
--

CREATE TABLE `types` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `types`
--

INSERT INTO `types` (`id`, `name`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Citizen', '2024-09-29 08:09:59', '2024-09-29 08:10:10', NULL),
(2, 'Police', '2024-09-29 08:10:06', '2024-09-29 08:10:14', NULL),
(3, 'Fire Service', '2024-09-29 08:12:37', '2024-09-29 08:12:42', NULL),
(4, 'Ambulance', '2024-09-29 08:12:44', '2024-09-29 08:12:47', NULL),
(5, 'Admin', '2024-09-29 08:12:44', '2024-09-29 08:12:47', NULL),
(6, 'Police Admin', '2024-09-29 08:12:44', '2024-09-29 08:12:47', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `premium_expire_at` datetime DEFAULT NULL,
  `first_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dob` datetime DEFAULT NULL,
  `nid` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `profile_pic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `area_limit` int DEFAULT '5',
  `type_id` int DEFAULT NULL,
  `hospital_agency` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fire_station` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `otp` int DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `premium_expire_at`, `first_name`, `last_name`, `email`, `phone`, `dob`, `nid`, `profile_pic`, `address`, `area_limit`, `type_id`, `hospital_agency`, `fire_station`, `gender`, `email_verified_at`, `otp`, `password`, `remember_token`, `device_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(7, NULL, 'Atiquir ', 'Rahman', 'shojagapp@gmail.com', NULL, '2024-09-04 00:00:00', '1234', 'profile/1731308632_image_cropper_1731308623797.jpg', 'ad', 2, 5, NULL, NULL, 'Male', NULL, NULL, '$2y$12$q4U/SfCXoNjVbof/Hadm/e7PS/QE9cFbXDNHk/WGMdm10plwtu98q', 'cG3lB5sAJuQ2nr4DOK8KZR7X5r2CfrS7B9ymqNf0c0CTJuzwzX9vDGDXd7r2', NULL, '2024-09-15 20:39:34', '2024-12-05 20:20:04', NULL),
(8, NULL, 'Police', 'Admin', 'contact@supreox.com', NULL, NULL, NULL, NULL, NULL, 5, 6, NULL, NULL, NULL, NULL, NULL, '$2y$12$9qHaLb/qy3WTVHL4M4WBXuvYIVZxZJGBaWS5dvvHyBDbAdj/cj3Uq', 'rMwNpYCbfdI3xT1U6NBD2GTS2YGxBZE9HJXJ1VKPbOPTQhFbUk6C5GL1bP9N', NULL, '2024-09-18 00:22:34', '2024-09-26 05:19:30', NULL),
(23, NULL, 'Test new', 'regsfd sdf', NULL, NULL, NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'male', NULL, NULL, '$2y$12$q0Ljf5y8F74wfdGY2cHoAO39KQYz84LaEj4WNPFyc0ilJQ5UGURpa', NULL, NULL, '2024-10-01 14:12:30', '2024-10-01 14:12:30', NULL),
(24, NULL, 'Test', 'User', 'wedevnurul@gmail.com', NULL, NULL, NULL, NULL, NULL, 5, 2, NULL, NULL, 'male', NULL, NULL, '$2y$12$8bj.Ydueg2RTPN2dLCKDVuYJTEygAfeUV16xvU068QropGHigR.Gq', NULL, NULL, '2024-10-01 17:06:07', '2024-10-16 20:16:53', NULL),
(27, NULL, 'Nurul', 'Islam', NULL, '0173303', NULL, NULL, 'profile/1729087268_image_cropper_1729087247394.jpg', NULL, 5, 1, NULL, NULL, NULL, NULL, NULL, '$2y$12$5xW9h.OAedl.4A2xzNtvEuOHXb6/1d6V79iVoa5IvfuMARv9mxzva', NULL, 'fcopEO17QGKCyFbWSWLwO3:APA91bFkjvTH2e38JWlSsB5LVu1TP-PlhD63GnxDExlHnXK8nFEs1mu8nnZ5WXfvDTfYwUtekReFkp5lKX698wWOOXflLMuDabDrVLFWmYzkOkaeq0_5_RgkB2n8xGpl8U6YEHU7KNkf', '2024-10-01 17:32:20', '2024-11-06 01:09:10', NULL),
(28, NULL, 'Test new', 'regsfd sdf', NULL, '01735861762', NULL, NULL, NULL, NULL, 5, 2, NULL, NULL, 'male', NULL, NULL, '$2y$12$AUEWspURL/iwjzy4Be0.zeYVdJ2ES3xXBRr4GCP2Ds5SzFL038FDq', NULL, NULL, '2024-10-01 17:33:00', '2024-10-01 17:33:00', NULL),
(29, NULL, 'first namem', 'last namem', 'email@polular.com', '01516137840', NULL, NULL, 'profile/1727790070_image_cropper_1727790054867.jpg', NULL, 5, 4, NULL, NULL, NULL, NULL, NULL, '$2y$12$IgwWED.JMuFYoZk/agYgEu.yFCyiPEhAi3jVNiL1zXn3fT3ang2US', NULL, NULL, '2024-10-01 20:40:36', '2024-11-11 20:07:37', NULL),
(30, NULL, 'a', 'a', NULL, '01735865561', NULL, NULL, NULL, NULL, 5, 4, NULL, NULL, NULL, NULL, NULL, '$2y$12$ndAODuEqk.5rjJ8b82HX0O4/3nQnCOjXiicJUA1PsPPDlEv1MXWH6', NULL, NULL, '2024-10-01 20:48:58', '2024-10-01 20:48:58', NULL),
(31, NULL, 'first', 'last', NULL, '01516137888', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$y8v6xS8wQuCKNNi/QcD4jOZTugrRz9bGj3/4fcZuKgA2wGsWNxCZS', NULL, 'dmPR4D_HTuqtEHmdwdQ42g:APA91bFY_DXMDmh7_kED_XVHwgGqLiCnAOH8MdR35CFjvfK26De0I9P6i8HMDRNF2s5C7RfPPxKqnaD4SaEaIvG0lUA206UCHTgYjEIPvuEVThsUUKnWx1cwzsxOzwhY_LVfGOucLdAT', '2024-10-02 17:09:20', '2024-10-02 17:09:21', NULL),
(32, NULL, 'ambu1', 'ambulast', NULL, '01735861770', NULL, NULL, NULL, NULL, 5, 4, NULL, NULL, NULL, NULL, NULL, '$2y$12$GUQF2uyTD7gi.ulQEvHNYuY22nUM22ckSvrZLnMyWkoKK02ohUREK', NULL, 'eQ7Wd7c3QG6zUtPrjC4PQj:APA91bFMkt9GMEK_dnioIyHrAGncTtR28PHvOdGSB1EjIAKRIw4MB9RS9AmtkGIffPqPt08SKdTdQMzFhqCXoZDaPKcLT5IZZeiuNEBPHcxWvb7njap2wQcl3kUFf__UwE6OjvmKL964', '2024-10-02 17:25:24', '2024-10-15 00:33:28', NULL),
(33, NULL, 'Test new333', 'regsfd sdf33', NULL, '01735861763', NULL, NULL, NULL, NULL, 5, 4, NULL, NULL, 'male', NULL, NULL, '$2y$12$UssOfVylAeqrfddwXPUzJetXKmTMQDAjaSFjxBX1AMjJuFY2euk5u', NULL, NULL, '2024-10-02 17:44:24', '2024-10-02 17:44:24', NULL),
(34, NULL, 'Test new333', 'regsfd sdf33', NULL, '01735861764', NULL, NULL, NULL, NULL, 5, 2, NULL, NULL, 'male', NULL, NULL, '$2y$12$Gd.34oq1yfKf4HrkjuwYTe5rQ0Ib8Kl.czrQfY1kgVQ6zSmltLNqK', NULL, NULL, '2024-10-02 17:45:58', '2024-10-02 17:45:58', NULL),
(35, NULL, 'pli', 'lice', 'emaild@gja.com', '01735861765', NULL, NULL, NULL, NULL, 5, 2, NULL, NULL, NULL, NULL, NULL, '$2y$12$Y542sCQXOuZAvVTUAy9OVe22Cx7WKbLFyVtT/XoPFvYTbIzZWhTRK', NULL, NULL, '2024-10-02 17:47:21', '2024-10-02 17:47:21', NULL),
(36, NULL, 'iiii', 'iii', NULL, '01735861766', NULL, NULL, NULL, NULL, 5, 2, NULL, NULL, NULL, NULL, NULL, '$2y$12$oIRtR7skmLU3wH/6tmbnwuAe4/nHLGUEafouuDCOPcDk.UeMQ/Ltu', NULL, NULL, '2024-10-02 17:49:17', '2024-10-02 17:49:17', NULL),
(37, NULL, 'Test new333', 'regsfd sdf33', NULL, '01735861767', NULL, NULL, 'profile/1728539123_image_cropper_1728539118887.jpg', NULL, 5, 2, NULL, NULL, 'male', NULL, NULL, '$2y$12$gsXLYadI4.pb2Vhyc3LAAuRc5lBZDP04TIwxMF.QUkMEAyQm/TzTW', NULL, 'cyNBFwPzQhK2c79YA3YdCS:APA91bG8Z-NlYBhI9KQn-XKsg57TFQDPHidVdJjeLL0vuyhOJPS9ciTjq64-VPat6k66cbAEYilfjPkL7wyggh9NJDDBIJ2u8GMhjn-pivqIKeneaRjlV-xcZIODTgg8_L9vNWuQwN6f', '2024-10-02 17:50:52', '2024-10-10 12:45:23', NULL),
(38, NULL, 'Test new333', 'regsfd sdf33', NULL, '01735861750', NULL, NULL, NULL, NULL, 5, 2, NULL, NULL, 'male', NULL, NULL, '$2y$12$T6l53TxJxvHLtdSLyl1qkeFYhWHqJVenaBWQ5QZ2gw5QtIMjcxs7y', NULL, NULL, '2024-10-02 17:52:53', '2024-10-02 17:52:53', NULL),
(39, NULL, 'first name', 'last name', NULL, '01735861751', NULL, '635464', NULL, '54541', 5, 2, NULL, NULL, 'Other', NULL, NULL, '$2y$12$obV72lq76E/iAbpWi0QdWeNQnEyNU3GOf5gl5VHi5gUu932lcRL1u', NULL, 'dmPR4D_HTuqtEHmdwdQ42g:APA91bFY_DXMDmh7_kED_XVHwgGqLiCnAOH8MdR35CFjvfK26De0I9P6i8HMDRNF2s5C7RfPPxKqnaD4SaEaIvG0lUA206UCHTgYjEIPvuEVThsUUKnWx1cwzsxOzwhY_LVfGOucLdAT', '2024-10-02 17:53:56', '2024-10-02 17:55:45', NULL),
(41, NULL, 'amubla', 'amubla2', 'em@hospi.com', '01735861740', NULL, NULL, NULL, NULL, 5, 4, 'Mirpur Dhaka', 'Mirpur Dhaka', NULL, NULL, NULL, '$2y$12$Ef.EpD7tPXW/TXu8u8tpT.4YBzNSqhcpTPdURoJyfUpxB9M6/mieu', NULL, 'dmPR4D_HTuqtEHmdwdQ42g:APA91bFY_DXMDmh7_kED_XVHwgGqLiCnAOH8MdR35CFjvfK26De0I9P6i8HMDRNF2s5C7RfPPxKqnaD4SaEaIvG0lUA206UCHTgYjEIPvuEVThsUUKnWx1cwzsxOzwhY_LVfGOucLdAT', '2024-10-02 17:56:49', '2024-10-02 17:56:50', NULL),
(43, '2025-03-31 00:00:00', 'Atiqur', 'Rahman', 'atiqsau@gmail.com', '01776053861', '1989-04-05 00:00:00', '12345578', 'profile/1735498568_image_cropper_1735498562489.jpg', '250, Amtola Bazar', 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$S1eEiuLWX4YcWaHTY0NPVuuw5zJBUjkCuoHQioVB.qmypqs/BinIu', NULL, 'e08XUI5QSnmlpvxN21nzLk:APA91bHcKIFOVYldwRLyY3y45XHoj4lEKPiB8KdB31oO3AZmyatrouoW2D91ZW7n9NmDsIdBb1hA1L3R8MpdwnWr0vdSaRGt0fzfkUDEfXkgk30-Qoagocw', '2024-10-02 19:30:21', '2025-03-18 13:22:16', NULL),
(44, NULL, 'Abul', 'Haidar', NULL, '01735866060', NULL, NULL, NULL, NULL, 5, 4, 'Mirpur Ambulance Service', 'Mirpur Ambulance Service', NULL, NULL, NULL, '$2y$12$uuGBNL/wtF5mZvWamGv4KOqIiUO6cc2YFcADhhErPTzWb812CZIAu', NULL, 'dmPR4D_HTuqtEHmdwdQ42g:APA91bFY_DXMDmh7_kED_XVHwgGqLiCnAOH8MdR35CFjvfK26De0I9P6i8HMDRNF2s5C7RfPPxKqnaD4SaEaIvG0lUA206UCHTgYjEIPvuEVThsUUKnWx1cwzsxOzwhY_LVfGOucLdAT', '2024-10-02 19:46:33', '2024-10-02 19:46:34', NULL),
(45, '2025-04-18 23:59:59', 'Rasidul', 'Abedin', 'plabon.abedin@gmail.com', '01672441112', '1989-10-04 00:00:00', NULL, 'profile/1737109903_image_cropper_1737109899693.jpg', 'Shyamol Dhaka', 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$6QJlMCs31DI9C3yTNbMFOOdjkzwXsQ.zGGs7YmVPYo0uJGOB8OM5K', NULL, 'fSNf5DgoQLeWqh7P0Xr5RD:APA91bHKsSCjAarsj1e5No8TtXQBcf8_Dg09xQciGFrQ1ek9WtbhFcNRdHEvxIvuQsEuji06nb0u0hZHYt7kmuPBQxaHOyPb1dsVGH-lHOCwdVM0irJuyVw', '2024-10-04 22:22:43', '2025-03-18 13:57:56', NULL),
(47, NULL, 'Ashiqur Rahman', 'Rana', 'idolrana8@gmail.com', '01985682620', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$ZVn6CN2lTMlSARVzdGiAxegsw/1pLYcZkzcQrTU6NG9A1NaNCf8oC', NULL, 'd3Rq1LOVTu6LeZGo0luKxb:APA91bHpt_HAE0rFHuVNzSVINCXUW3nrrClCCW6oUXe6TVEiFZAoIflEYBBImo60Aq6jQVm3ZLd_AAB-irOKWBcCBVGt-n5hCG4yfBZPUK-yoHjiaiMEFd4', '2024-10-05 17:15:30', '2024-12-14 19:10:03', NULL),
(48, NULL, 'Atikur', 'Rhaman', 'hellorejon@gmail.com', '01316581464', NULL, NULL, 'profile/1733214553_image_cropper_1733214549529.jpg', NULL, 5, 1, NULL, NULL, 'Male', NULL, 9288, '$2y$12$yrd2R2zWZmGtdm9VfQWYGe3v7/BlJz/wBMPIOnnuqVtpUwmxbiMAG', NULL, 'dPjbDHNsRWC4p0EyPG-IlH:APA91bGYTz8VGNCuEvxRoeGgzIQR0O74Ij2UQy7ngI2-TSbVTgq-74XPZVApt6eoQ88meBR7hb-1euwYp8J4OzBEmFaqmr7ErnwoU7_E_GZe-GOiz2-SvXE', '2024-10-05 17:27:04', '2025-02-20 11:59:02', NULL),
(50, NULL, 'cus', 'mer', NULL, '01516137000', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$K7p/6w4HIf40f8EatrvVjOgFNN9bAsD1t5UeGYEAsUcKQ48ZOlF8O', NULL, 'cyNBFwPzQhK2c79YA3YdCS:APA91bG8Z-NlYBhI9KQn-XKsg57TFQDPHidVdJjeLL0vuyhOJPS9ciTjq64-VPat6k66cbAEYilfjPkL7wyggh9NJDDBIJ2u8GMhjn-pivqIKeneaRjlV-xcZIODTgg8_L9vNWuQwN6f', '2024-10-10 20:17:55', '2024-10-10 20:17:56', NULL),
(51, NULL, 'fff', 'ffff', NULL, '01516137830', NULL, NULL, NULL, NULL, 5, 2, 'ffff', 'ffff', NULL, NULL, NULL, '$2y$12$SOK8ndj2cafjrgoEdfPsLOqIWTNA9Dtsi18aweLyLgNr3uD6wUdka', NULL, 'cyNBFwPzQhK2c79YA3YdCS:APA91bG8Z-NlYBhI9KQn-XKsg57TFQDPHidVdJjeLL0vuyhOJPS9ciTjq64-VPat6k66cbAEYilfjPkL7wyggh9NJDDBIJ2u8GMhjn-pivqIKeneaRjlV-xcZIODTgg8_L9vNWuQwN6f', '2024-10-10 20:19:14', '2024-10-10 20:19:15', NULL),
(53, NULL, 'new citi', 'sdf', NULL, '01735861755', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$dQv41bH2hUY0RG5L6lUGL.tlmwz.Nz.MjdeCFl6q1qnw25XX5IjlG', NULL, 'eQ7Wd7c3QG6zUtPrjC4PQj:APA91bFMkt9GMEK_dnioIyHrAGncTtR28PHvOdGSB1EjIAKRIw4MB9RS9AmtkGIffPqPt08SKdTdQMzFhqCXoZDaPKcLT5IZZeiuNEBPHcxWvb7njap2wQcl3kUFf__UwE6OjvmKL964', '2024-10-16 02:44:07', '2024-10-16 02:44:08', NULL),
(54, NULL, 'ff', 'fff', NULL, '01516137889', NULL, NULL, NULL, NULL, 5, 3, 'ffff', 'ffff', NULL, NULL, NULL, '$2y$12$HJUVgCI7Jckce88DV.Tl.OHtf6h7l1QHnr8UrzoT0cAwHpTOh9tMK', NULL, 'eQ7Wd7c3QG6zUtPrjC4PQj:APA91bFMkt9GMEK_dnioIyHrAGncTtR28PHvOdGSB1EjIAKRIw4MB9RS9AmtkGIffPqPt08SKdTdQMzFhqCXoZDaPKcLT5IZZeiuNEBPHcxWvb7njap2wQcl3kUFf__UwE6OjvmKL964', '2024-10-16 02:44:57', '2024-10-16 02:44:58', NULL),
(55, NULL, 'Atiqur', 'police', NULL, '01873358787', NULL, NULL, NULL, NULL, 5, 2, 'Mirpur', 'Mirpur', NULL, NULL, NULL, '$2y$12$4AULwJpv0DX.s.cX8r8R8OXy0SlmsX9RbkCRk4LPgPRnBfgNZwIha', NULL, 'fkm7__T-QLus2q9T31xtCn:APA91bFBXBgJJdpYoCANbdkNePub68ru1vl1XKN_-HOIry86d_pCOeDUOMo8m-APMPPdpLeSRdsTNTW7gBju-7xnxkRlc7MI1qTnEgadUrb4_pvD9qBDtG4', '2024-10-16 04:21:06', '2025-03-17 23:55:40', NULL),
(56, '2025-03-23 00:00:00', 'alvi', 'Monzur', NULL, '01726042345', NULL, NULL, NULL, NULL, 2, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$vQ5HaIU88yeG90rVDbLVyu.MUGSgxVubQgpN7xd11xOjvFZrcVbq6', NULL, 'fPf3C1iESeiOcAy1JnD-SH:APA91bF9u0SuIk-Zkp1Vj0e3vGnqlpQfhvNWwvi_TD6ixncdBA3PRenhXQMVZU6GItBh4fH6EdoBFMvqI7O9J7Ry2-baiU3oi8dEBy-vIle3f6oOh94QTRE', '2024-10-17 02:35:32', '2025-03-18 01:12:09', NULL),
(57, NULL, 'monzur', 'rahman', NULL, '01747732887', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$/608eaOdclhelDtBoyGnxem/tEocIyWH4JdXu4cCfUQ3GC1576./W', NULL, 'erHhD6O_RHy4nvzXaMIaVq:APA91bFRH-I8XNTSYt1AUw5uYTE-hQmAiNXnNQ5g25YHfHYguF-M-JyF8qDLBIfYWhMbEsziCYfbQGy-jgcCEnouHqB9h-QLGd-o8oU0v4f-JNwO9_9NRn4', '2024-10-17 02:59:22', '2025-03-11 01:32:35', NULL),
(58, '2025-04-17 23:59:59', 'Samrat', 'Al Shahriar', NULL, '01735861768', '1995-03-05 00:00:00', '725372', 'profile/1737905749_image_cropper_1737905746704.jpg', 'vxchই', 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$2HnGkHnSYKCcfWPUxcdpi.9FaESlBZCeOpaa7d3sx4o0NMFspEJM6', NULL, 'eMfSIpGiRzq8uWpDM38NhQ:APA91bH3Y6PoxqE03yfC0N9uhfFUPYUhOr3zX5UNJx6n4AsVOr1oE_GzHRP2OCjgsFDYFfXW8QlTNXJtLJLc00Jki8bSqODEpFtu4i9tZxM41J06HHzpmB8', '2024-10-22 19:23:54', '2025-03-19 15:54:23', NULL),
(60, NULL, 'Mahmud', 'Rakib', NULL, '01741715265', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$xUUJJSBvFE/qIGwn7ecv2OilqN1t9gjT/K2n2xCRbFWepZsIewj9a', NULL, 'cuatCfl6S8WphOBdwOtZ3n:APA91bHQB1WbOdOW1Dakc5OZh-W9KVpD--QZEThn9ztzVri4vYQyE_DX3RFt2KhlRLFt1xrZnvCFqf9UcWhA424QF6Z2y5np1b82qQDvnKrfuCgv72qPm5IwyIE5uZwgihJfdp8Yzwu2', '2024-10-26 22:54:53', '2024-10-27 18:24:42', NULL),
(61, NULL, 'Jannatul', 'Ferdous', NULL, '01304296199', NULL, NULL, NULL, NULL, 5, 4, 'Ibnsena', 'Ibnsena', NULL, NULL, NULL, '$2y$12$xLWCDFB.Bn492mb5bi77GOq6Spz2OfOrPIx4P7p2Q8atqEuED/vD6', NULL, 'dnM403eATzaoTErUKh7k02:APA91bFsgiNwmD2GJgNf9U_VHf-JEBiqfhG4FOMS03mVXxjGRADf9bPmfCJIa6n_QvBAkVbczRr7Z8BTTW5UYXKtslCPfgYmVirs-wwFMeYer1Rwp1yi311123k7TR7L_ZIIylIf0W1w', '2024-10-28 04:40:43', '2024-10-28 04:40:44', NULL),
(62, NULL, 'p', 'p', NULL, '01700000000', NULL, NULL, NULL, NULL, 5, 2, NULL, NULL, NULL, NULL, NULL, '$2y$12$JU.lvIPllq35d/3LDWfzJeaMQ6jp54yPI.pAJ.rDZ4Em0rf/QV7CW', NULL, NULL, '2024-10-31 02:02:55', '2024-10-31 02:02:57', NULL),
(63, NULL, '123', '456', NULL, '12345678901', NULL, NULL, NULL, NULL, 5, 4, 'poi', 'poi', NULL, NULL, NULL, '$2y$12$1MJmDXqi0mwqBH5mNzRPl.mLmT6P7DmfJS1VsVvZajpve86WG0meK', NULL, 'eBd9z6ynSk6NGlvEXqnqCT:APA91bGuHn3RDBE-8HazAI8miHZ1Up8RM-6ibkez9kQhRCMpxL70M-5vt9HqeT_KadOXG0E3EIrKgwV47blqDlciQosx3VEJJH7HytZP4AAo5k0Tkw12-eg', '2024-11-03 19:33:37', '2024-11-04 01:55:08', NULL),
(64, '2025-03-23 00:00:00', 'Nurul', 'Islam', 'rul1@gmail.com', '0182', NULL, NULL, 'profile/1735454536_image_cropper_1735454529103.jpg', NULL, 5, 1, NULL, NULL, 'Other', NULL, NULL, '$2y$12$.cgEoJZisoAJD6mrCkqnPu.bnAVBvPAU19lgrpLSgbNLGEH/N8ubO', NULL, 'fftVJ5OcSyOpEqsF60bvIi:APA91bFg9QZUD_PeFidPRT-mR7De42A8gv8yZ5EYoKo4pd5WcCGbiJCVq5AaxULMde6hSEXGdcvH-OX5D6vN89PBRWKkDnSeSLgblf7ilBfOOv99pslJIY8', '2024-09-03 23:36:19', '2025-03-12 14:35:48', NULL),
(65, '2025-03-16 00:00:00', 'Abid', 'Hasan', 'abidh@gmail.com', '00000000001', '2005-11-01 00:00:00', '102456464', 'profile/1735474871_image_cropper_1735474847852.jpg', 'aar', 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$ZmkKD3QexQWUlRQaDMsLXe2COQG/KfJ0AVMlX8WvtXIDC5/dkHdZe', NULL, 'crAJv3d5qkbtkJNAtpq8jo:APA91bEFjmzLdhcs3BFLtfKrFLTK3qQWddBMQQvU9i3I6xjBQ9K_A-L8vWX-K-5Sj1Gl48bCkjjC6e62X-OVyYVBkINOmYwL96EkJArF7nJKqnPGr0mr3sU', '2024-11-04 20:19:18', '2025-03-19 10:22:40', NULL),
(66, NULL, 'Police', 'One', 'p1@emeil.com', '00000000002', NULL, NULL, 'profile/1730962156_image_cropper_1730962148568.jpg', NULL, 1, 2, NULL, NULL, NULL, NULL, NULL, '$2y$12$ZXQFDohOgDM9NEtyNg446OjnKk6Objo8jW/iHopvtwc2bhsi2hjKm', NULL, 'c6lNGFn8TU2YNbtd9iqa2O:APA91bFDgdmSBErUfquhGOVB1Om_PSa3xBli3awzJQyaS5MZ51KY98LwkDuhHIW6FufTz-W9VKrpMbPXmFugiHX8smngqAa7FO5DLFQv94lDHqF6lQbXVP8', '2024-11-04 21:25:29', '2025-02-13 13:12:10', NULL),
(67, NULL, 'Fire Service', 'One', 'test@tmail.com', '00000000003', NULL, NULL, 'profile/1731144142_image_cropper_1731144119225.jpg', NULL, 5, 3, NULL, 'Fireee Station', NULL, NULL, NULL, '$2y$12$Ly6KlC456iE.uNXmWELV2.7E5KSKmxRAt7rLR/hxlZzhEme8j2Efy', NULL, 'dPVL7n_mQLaOo70ZNkbU3F:APA91bGBNGKXYMJv9aXzaeQtjiHwu53IsvCxuuo4Tx7ijRt_mRDtiAqRxliWeXQqbB_ePxq4yAbe4Q1lMDDGb0YOAG_7LKxytRTrG6qSx7cIbPc15_FxZPg', '2024-11-04 21:34:50', '2025-01-25 14:37:09', NULL),
(68, NULL, 'Ambulance', 'One', NULL, '00000000004', NULL, NULL, NULL, NULL, 5, 4, 'Hospital Name  Or Agency', NULL, NULL, NULL, NULL, '$2y$12$XVJiItjYDQLkXWK1ri7T8uj5oGZuPcFSNIDBMNbqIpUG.KLqjlzk2', NULL, 'ebOV4mrgSuqwvO_kEJi-QR:APA91bEWAce5fi9LITHLfpTaP7vLxpvQdURwNwHwXTnEniis4L-1yPc6bE7k0usHKKmVOC45D--QWOz0f3XgpzjA4oE-4zyS-NE_h6Ijz2W7W30S7ej__WU', '2024-11-04 21:42:05', '2025-01-26 19:19:46', NULL),
(69, '2025-04-30 00:00:00', 'citizen', '1', 'ci@gmail.com', '00000000011', '2006-11-15 00:00:00', '1010112233', 'profile/1736836859_image_cropper_1736836852118.jpg', 'dhakag', 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$7avCs4/yXnORWKz8F1GKnefxguyiJKbp5atLqdUPrUQ5qGoJyloRu', NULL, 'cSJYuwFPT-OFafP-o04Tn5:APA91bG4sbDqZLakRytGqZF85E5xfXiQT3pMidjv7XqUfaLOHZr3W5KyBp1dPkpLpb5Jql0pkpVxd4OnUBHMI3hk07bPWxpIAVQWqTmqeu6kYTcBAi8JuUE', '2024-11-05 18:13:20', '2025-03-20 10:34:54', NULL),
(70, NULL, 'Police', '12', 'po@gm.com', '00000000012', NULL, NULL, 'profile/1741770507_image_cropper_1741770501383.jpg', NULL, 5, 2, 'kot', 'kot', NULL, NULL, NULL, '$2y$12$dS2nyMKA/iisKPCFRjxsLODvdgjq/W.RCQnKvddi7V/trneuRan86', NULL, 'cZreWHWhRmyHWSOG5QF8ch:APA91bElOzUfVl9U_bbz25ceyZLCSq8k0PJW3E1_MC8M6IXMe6p8VCpmgGkIAQJSVbRAEc3bJF5zgzlOgpJ1dkn_AHuA9EBRKEESvZPJQPVwqveSsAC7dZI', '2024-11-05 18:16:16', '2025-03-19 12:00:05', NULL),
(71, NULL, 'Fire', '3', 'fire@gmail.com', '00000000013', NULL, NULL, NULL, NULL, 5, 3, 'Mirpur 12', 'Mirpur 12', NULL, NULL, NULL, '$2y$12$I5Zii8wt/imwguS0RgAshu6iEm9709YUHgDBmQDxY2nhFkD9b1lLi', NULL, 'ebOV4mrgSuqwvO_kEJi-QR:APA91bEQ-roHGXkXfmg1B_j4uBY2HlgxqZzF8R1pFKf_eC0ObS7zONBHy2jalMVjNIWKZ3I6K80Jdg9EgCBZHB4IyO6l1yWu68ag8lIQGmQ6sWj3cQ6BXEw', '2024-11-05 18:18:19', '2025-01-26 19:18:33', NULL),
(84, NULL, 'Plabon', 'Abedin', 'rasidul.abedin@gmail.com', '01788750578', NULL, NULL, NULL, NULL, 5, 2, NULL, NULL, NULL, NULL, NULL, '$2y$12$kliSl.3GMxqd36O9Uk/gMeRHCr6.yaNNnQxdUnqtjELAfaStd0T0q', NULL, 'fSNf5DgoQLeWqh7P0Xr5RD:APA91bH4G9cUbBkxyf89GCowjRC7wzh-jie-e0vZMEBpGkuIxb4mXleSQlQSU2iWqyH5oUeNk2rGVh5fB-IjFOUrw5Kt4j_zSUhHzdwdp1YuoDhPRNYmXNo', '2024-11-11 01:51:12', '2025-03-18 13:21:41', NULL),
(85, NULL, 'Abir', 'Shahamat', NULL, '01772034916', NULL, NULL, NULL, NULL, 5, 2, NULL, NULL, NULL, NULL, NULL, '$2y$12$IMof8CnmpEPI/z96zX2h6uwVCBEi7YO/GNI5NBy86NMMA/HNOf8Z6', NULL, 'fftVJ5OcSyOpEqsF60bvIi:APA91bGhUg6Wh8bCASLMDXo3ZzWXB_gJaeXMf11Y_QzUAin-Cs8tuhGPVMWUfmGLswxNMkhRjeqXF7nJ9vkyToF9zq-yzH0yimPVrExPl6LUynZ90SgVgvk', '2024-11-11 21:44:19', '2025-03-18 09:54:09', NULL),
(86, NULL, 'Asif', 'Hossain', NULL, '01745707789', NULL, NULL, 'profile/1736216456_image_cropper_1736216444438.jpg', NULL, 5, 2, NULL, NULL, NULL, NULL, NULL, '$2y$12$osfde0z9958BnH/dULRcPOMY2/ZIi5CqOcwTMQI4Q.HjiYIMY3r/.', NULL, 'fftVJ5OcSyOpEqsF60bvIi:APA91bEruId66rSB62dEfyTuNvzBe8QtkW_eNVBVdTluJWGy8BF3mqcKaXM05QnCuTQmmqGM9GbkTrIEGZD0iFnvkWE9LgLgJ22ruLEoG7QpW0_AkfEayFc', '2024-11-12 18:44:05', '2025-03-18 09:51:13', NULL),
(87, NULL, 'comm', '21', NULL, '00000000021', '2024-12-02 00:00:00', '456456', 'profile/1737356359_image_cropper_1737356343032.jpg', '122111', 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$oHZWXFytqvLwbZH3eZT8YeiMIEmX.j6GqxQjFwgxURcx9Bh6MZJIG', NULL, 'd2ByNuI8Qr2rxdErLaRWal:APA91bFuVWfUY3m4rThogtkVVUWrSX86wRuc4FwBHnpMKv22fBdupWMSYyr0KEc4SALrhvZPCk-xE2hg4tGnxOjBXr6Zyd8M1jY4Doyd3jOzv5Jgadt90Mg', '2024-12-03 22:47:19', '2025-03-12 14:52:42', NULL),
(88, NULL, 'Police', 'Test', NULL, '01733033117', NULL, NULL, NULL, NULL, 5, 2, NULL, NULL, NULL, NULL, NULL, '$2y$12$T36GO/YNaPCrP.EwtESHR.rR/5YQPV6jdQOiRQWIirRt77YICtseO', NULL, 'fftVJ5OcSyOpEqsF60bvIi:APA91bE6lofDZiFHpDlwILvHSch8yj6KphPrTZgWCPgH0xNsPQYq09ybYDb5HEg9txCmZLpuohNco-k5rK2LMzGoVAZrF87d_3uunhghZ45N87hGM2YzlLg', '2024-12-29 19:18:18', '2025-03-17 10:11:33', NULL),
(89, NULL, 'Samrat', 'Shahriar', NULL, '0151613783888', NULL, NULL, NULL, NULL, 5, 2, 'pallabi', 'pallabi', NULL, NULL, NULL, '$2y$12$wC0eUmZW6BqbQQWxKYSJzOHooveQ1jCQJ1gZi5s/twYxDFxHc/CCG', NULL, 'cqDhYdrvQwGwcv6BRfE-TU:APA91bFc8dYrWUXx_tMHZa0hYwbmAnbZdFlgs0Jw4NEhAvo2Hj2zHPj1RUwDrIwkAcuS7uzM7OvIFbSnDDnGIW0igBTTjdKk8tKAIJxsKEw6VSqpqYcczj0', '2025-01-02 18:34:25', '2025-01-02 18:34:27', NULL),
(90, NULL, 'Shahriar', '(SI)', NULL, '01516137838', NULL, NULL, 'profile/1736768830_image_cropper_1736768819266.jpg', NULL, 5, 2, NULL, NULL, NULL, NULL, NULL, '$2y$12$yPPgSRDnpci5xadtSSqoseVNVYEuTbPzmiS6b0VNBTn6sC/Y355Jq', NULL, 'fftVJ5OcSyOpEqsF60bvIi:APA91bFaSmZ5nTi9OtyytCJ4Sl1BaUHcBXc6EgD-aOpJV5YA_v4zD5utxKRDdSe9MO_wehg7-7-e-d1leT_m6yRdD06s0FUKB9k7uNIPRc4sCVTVNbeFdtY', '2025-01-02 18:40:09', '2025-03-18 14:37:18', NULL),
(91, NULL, 'Mr', 'Citizen', NULL, '01984673465', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$5xsw2PHmkNA4SqHAhWoX5OcSxHSS/efot0ESQWCDIX3UzRAzxiHyu', NULL, 'dDtgdTLZRsSO_H7RV6y0Ym:APA91bG56g6TAAAjsWX47wdFQngTWhcpp_o9IcvIcDISTIntOX5izTeCK5rzrCl5ad3352wLYdCRbirMlHGQChgHBR7k9kIqdH-2LOUxeND7H1OyLTJEhbg', '2025-01-05 19:25:22', '2025-02-13 18:00:07', NULL),
(92, NULL, 'Md Abul', 'Bashar', 'hmbashar@gmail.com', '01713566533', NULL, NULL, 'profile/1736216307_image_cropper_1736216304160.jpg', NULL, 1, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$iDVzGMoVW904FCah7IojjuTgUMOqYH/KJa0Z9MdsXOkuV6cGY783K', NULL, 'dNcB-IrcSI-3E9ANZpTsem:APA91bEnPjzzlNJTpOEzIzf4jcy2_CWaNz9dec0ixvrxZ7vWOZ2b6pTM_3OACytDVNsEpK4SkeXkcRAqRJsHoNLPDCuBb-R3YCRfIetvjnmj6pEC_D4YqRk', '2025-01-07 08:13:52', '2025-02-24 18:08:27', NULL),
(93, '2025-03-24 00:00:00', 'Sahana', 'Sultana', 'sultana.sahana41@gmail.com', '01681536140', '1994-01-01 00:00:00', NULL, 'profile/1740636446_image_cropper_1740636441823.jpg', NULL, 5, 1, NULL, NULL, 'Female', NULL, NULL, '$2y$12$Y4Qs9FDUM77Pnb2DZ.BLO.Iq57flfga5.LxC.T4e4EuoAXpVOZyly', NULL, 'f4S4Few3TbGpRTQro0tF0m:APA91bHan51UjymC7UHk9L70pZE0tetobQ82DhBEFZ6Z1SHvBTtOtaqbbKpy2kZ9LhFK33MYHobnIPLT_cMjxjEZCKXdCN9I3P-UZdW8M-Hl-JpqWXElQI8', '2025-01-17 11:37:51', '2025-02-27 12:08:13', NULL),
(94, '2025-02-20 00:00:00', 'jgkbuy', 'Account', NULL, '01234567890', NULL, 'bamgta', NULL, 'fnsxgt', 5, 1, NULL, NULL, 'Other', NULL, NULL, '$2y$12$S3jjeiSkvCGJSuPQ0vbY/O28/KRjfIIFhz3LNwLjYb1fZJWGKPLqy', NULL, 'cQiOsiUISiuLJtM2H5Fg8g:APA91bE7KlhUT64dyLTjmLpmCkV58IPylP8wKlfhD9GCf1anoMVME5dSVEVOxcXCqo-1As4IT8uAOjfmawhD0VziUSCxba30t-nAVDk7KY3ERXrfRo7dNaE', '2025-01-20 18:34:34', '2025-02-12 18:51:32', NULL),
(100, NULL, 'bzbsbhd', 'xhxhhd', NULL, '00000000050', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$ws.bx/ZewIbb8UaOCPOSDOlpCbRCTqU8aCgSeyfBJF3Gg9c1YdyaC', NULL, 'dPVL7n_mQLaOo70ZNkbU3F:APA91bGZ6pkeXJPJcgNFlS5NWKvLZwN9qr8fcr4w-LhVzX-6xODQOpO_hp8U9inm0N9ZFPRHdPHfXUMnYz2kvKpOSFHNN6vZgnsmXSLouu8TZxCKixnLoZM', '2025-01-26 16:17:09', '2025-01-26 16:17:56', NULL),
(126, NULL, 'test user', 'Islam', NULL, '00000000077', NULL, NULL, NULL, NULL, 5, 1, NULL, 'Mirpur 10 Fire Station', 'male', NULL, NULL, '$2y$12$hj9U00c4Ll4unEAs7kMwsugkxpEDq5lcd3AjYU7uV8nx8Rcdry5qu', NULL, NULL, '2025-01-26 18:43:13', '2025-01-26 18:43:13', NULL),
(127, NULL, 'Nurul', 'Islam', NULL, '00000000088', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$68uTmTL2jjQ/CDZxf0nwSu9BYm/uyy5TWVQmGx0jHhpAByAIAUZqi', NULL, 'et8zuMmJQq2QXAHWErrxf7:APA91bElXq9iHTauTG2kPPk9QYTfFbvJv_l95caAcmUX7R8_P4cCtDFxSuByHLL7OThf-W0mpARqyyO879VoDUAXhL_jYelKlQR98srdasMdotnleX9dWxw', '2025-01-26 19:25:29', '2025-01-27 19:05:58', '2025-01-27 19:05:58'),
(128, NULL, 'new', 'citizen', NULL, '00000000100', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$F9I7Q8ChRFzWkLqlBpFs5uhYi1PFbClv8w3oeCcPQsW.j9VADZx22', NULL, 'ftNpBh1XS72ogH7JHin9on:APA91bFd94N9e8DL5x3xlNqqevlZ52cS8vJbDH8N1c6JnKyTaUA32MV_N6VCmrs9UWE2iegZYMPQHf4jjPC4oJYfZ08U-RXw3MRvnJ7wqqipYGWNsO1tuug', '2025-01-27 19:16:52', '2025-01-27 19:22:05', '2025-01-27 19:22:05'),
(130, '2025-03-31 00:00:00', 'SupreoX', 'Ltd', NULL, '01704788999', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$JQFerXPMaEDIB4KORI7GFuykj4qSRIyEg79uHU6NXKoSeBQEjv6yK', NULL, 'da36EiZcT-2B1GXHqiQDtp:APA91bH3J4s5YwbmhzJ_U1M2ScaviYnnoV-_ugdPNBPeHXv1C50D-K1CGpqDz9jOzOBgICqIOGILz8875QoSGmHVpLEcB8bp5V6lEjQWDOKA0vt2Mj6gHvk', '2025-02-08 19:24:38', '2025-02-08 19:44:36', NULL),
(131, NULL, 'Zainal', 'Abedin', 'reaz4002@gmail.com', '01648862323', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$g2X6l8RtBPJaUpIOhrvm/em6Ey2CgtQCYkFKx.E9gJkdWmIpX7wwa', NULL, 'd1DQKGWqTyi-Xva52RTojt:APA91bFLR7X2-IfTiYiXrAjOfFhJYcK0QW15TOhP9kvPsqY32hFQEoSBdTNjUtTtWbwmeFa2uiVj7vDdguamouihGmpBXzOx0lXtaHDQq-1iO7CpRRjZmeE', '2025-02-15 14:30:36', '2025-02-17 07:30:37', NULL),
(132, '2025-03-15 00:00:00', 'Rashed', 'Nishan', 'engr.rashed.nishan@gmail.com', '01612403021', NULL, NULL, 'profile/1739609539_image_cropper_1739609526992.jpg', NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$s1SQRlAqIJYmLiLdZa5areTix3r5eMZPkYTMLBdlMn4.VP9DPe6Ai', NULL, 'fGKId8qyRV6cy8DwkHb3Hz:APA91bFb44q6t4eo8EKFRaDMw2-vzbJL_gDzuAgnzhw6fLcoc_EdD40BUBPT7xRE039ajZUNlMiFkcTMZGARjhGehHBTrGiFAcgFHm7yifXlxMbPNMAJKVA', '2025-02-15 14:48:20', '2025-02-18 15:18:44', NULL),
(133, NULL, 'Mr', '99', '00000000099', '00000000099', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$tomgwoU9ZZ3Fwy4vog5Nse3M95kUuqZj3KpKXmO.HrTx2Wef6VwbK', NULL, NULL, '2025-03-02 11:04:59', '2025-03-02 11:04:59', NULL),
(134, NULL, 'test user', 'Islam', '00000000078', '00000000078', NULL, NULL, NULL, NULL, 5, 1, NULL, 'Mirpur 10 Fire Station', 'male', NULL, NULL, '$2y$12$jOsRcJwGhgfDadznaEqHjO7ISv2127AH1eWfeF7sjTOXm1DPpCUQ.', NULL, NULL, '2025-03-02 11:07:33', '2025-03-02 11:07:33', NULL),
(135, NULL, 'Mrs', '101', '00000000101', '00000000101', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Female', NULL, NULL, '$2y$12$cgSilgmyX5Gd/xat3M4hqezAxlZYJ6DhnkN2ZWYkmuksLV.LQj1v2', NULL, 'duwGRaYcRH-ktbz5aTcj3D:APA91bHHGyoHIWDeVYpYm0Mk_txmzN8m1aqp6EEwnyDRKK5i6VvoV1n4V_hLy6rB3S3ZrRf7QT32zaGDv2FKNbgSiJNsnh8Iw9JlrjDY9iHSZfSgeZwsdIc', '2025-03-02 12:00:37', '2025-03-02 12:01:12', NULL),
(136, NULL, 'Nurul', 'test 10325', '00000000080', '00000000080', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$oz1NCwTiKf3cQGoyQ8MDpObwNguR7.oYv.mfgddaWlQcbI8Cf09Ra', NULL, NULL, '2025-03-02 12:03:02', '2025-03-02 12:03:02', NULL),
(138, NULL, 'sdff', 'dddd', '00000000090', '00000000090', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$LPvh0JemLUaV4iTSssWORew1jcD03ebIAMXPx4pjsMEsh7tVTGtUS', NULL, NULL, '2025-03-02 12:56:39', '2025-03-02 12:56:39', NULL),
(139, NULL, 'moha test', 'sjflsjg', '00000000044', '00000000044', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Female', NULL, NULL, '$2y$12$TmQZIGrYby90/tDxuj/ZRO7ljB0oSRum5xjxU0hgNiOQFeQzG.BNi', NULL, 'cWCC3E3gSXaQ4gGarT1b16:APA91bFG8mseFwofE_EkKScgDaPRaXhDl_s00RHq4tOGQXYKSV-ZpkREDSt0EGQ2nZC9wdHSkoO1VGWjlRJEiLWziWmKGatDYBb_BW_ySPnThnH15N2Lw3I', '2025-03-02 13:06:28', '2025-03-02 13:06:29', NULL),
(140, NULL, 'Md. Nazmul', 'Hossain', '01743886186', '01743886186', NULL, NULL, 'profile/1740938513_image_cropper_1740938495076.jpg', NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$K9.PCY0/xWPxyg4qvMrqzOrF/JMubXBMYBp4ylK8/0qlXjHPnbwDK', NULL, 'fN3PE6tPSoy4ikzHiAIBC9:APA91bF2amhiwHypQvWPQ226pnXjFBdy7SoEJnsRmAl_D6yfllr_O7gAkKZacJcnEUQFb4vYq06RaAONZ6SZd-GFa2MHmHCW4snVa06p7GM5_STCngzaVrU', '2025-03-03 00:00:29', '2025-03-03 00:01:53', NULL),
(141, NULL, 'Asif', 'Hossen', '01581649275', '01581649275', NULL, NULL, 'profile/1740975640_image_cropper_1740975626816.jpg', NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$PujNvBPmcxV9o1pMFgwwLeOFB4cEGjMuPvID5ar3CsbKNwUHC6FJe', NULL, 'e2EDrW5lThCsKbQEPzIUIa:APA91bHzUUhxghxd3CTDXRJP0jMcDxADNyb4xiO3e4KhudfpftGXXQW7zOGwU-hoOkqp7D5jiRlFl3KfO-WClrfb4tRoXL_nhwPFMpuY9364GSi6C1OS0nA', '2025-03-03 10:17:46', '2025-03-06 10:11:19', NULL),
(148, NULL, 'fire', 'fighter', NULL, '00000000023', NULL, NULL, NULL, NULL, 4, 3, 'fire startion kallayanour', 'fire startion kallayanour', NULL, NULL, NULL, '$2y$12$w982pA0dRFkq0qZuIiF3zONZuLge8aa.EbVvvmUPi4FjaZ0zgrsD2', NULL, 'd2ByNuI8Qr2rxdErLaRWal:APA91bF6hd7sotH7C4Kmp5xmbqK8mV2uSXSiUwTDvG7G6xMOwKubNCbz6-XBUMD9KQ1DOLgNcXkLw9vi_rnJZelzlftYzUMqXYpMLqMAKq0JLx6yHXnjxTY', '2025-03-12 14:38:07', '2025-03-12 14:53:46', NULL),
(149, '2025-04-30 15:17:36', 'Nurul', 'Islam', NULL, '01821554477', NULL, NULL, NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$JnAuL0OAUT.Pamce/QY2XOM6NcnoeNQaAIKUh0QS8UQfY01EoqoQi', NULL, 'fftVJ5OcSyOpEqsF60bvIi:APA91bEUdehRNrhuMGhoFixkqFLLiOtvyaRHLOYtxBtJ4YN0HKve6c7vRaj2Nq41G61H_Tlh7ziAeK593WXBqdyF84EubmFNg-lE--YeQQ5mYQ8AGP8lJmo', '2025-03-12 14:40:03', '2025-03-20 10:48:55', NULL),
(150, NULL, 'first', 'amilab', NULL, '00000000024', NULL, NULL, 'profile/1741769123_image_cropper_1741769120207.jpg', NULL, 5, 4, 'dhaka hoapilak', 'dhaka hoapilak', NULL, NULL, NULL, '$2y$12$/6xIJsrZZtZk0pj4xcZFXu023Za6LEZH3BirgPsSOSnEgNo/V3j.m', NULL, 'd2ByNuI8Qr2rxdErLaRWal:APA91bEDvMRDxkMnjP3z6ZcpA0SuMIZ1IOm3SYejeNbheWCNxFt9aTc8uW0tcX02ov860LiMAFgyszsrIFxe3QdwsRc34IkDCor2SUwelAuOr8A8ZgZ6i08', '2025-03-12 14:45:03', '2025-03-12 14:45:23', NULL),
(152, NULL, 'fishs citugs', 'hsbsbs', NULL, '00000000031', '2025-03-11 00:00:00', 'sgshs', NULL, NULL, 5, 1, NULL, NULL, 'Male', NULL, NULL, '$2y$12$rtKwF4G3WMSh4Nxned9fDuAFS3T1ldCCH2oMTAmZgg1LuaxHm3C1K', NULL, 'd2ByNuI8Qr2rxdErLaRWal:APA91bGgXAZwg6NH0eOKC9xP1zYCAI_lTgqH63uDsTdOnrr8MokY7Sad5GXoHLITHTfgC3aMJczgulJr87AsEChmePBnaqro-m0xIvt1LdKMOrIMPksvtJM', '2025-03-12 14:46:38', '2025-03-12 14:47:05', NULL),
(154, NULL, 'police', '420', NULL, '00000000420', NULL, NULL, NULL, NULL, 5, 2, NULL, NULL, NULL, NULL, NULL, '$2y$12$yJwfnpqH000F/0GSfCk.YOEH8bBG2dJf45F2RtFV6ZaWdsSkh1BzC', NULL, 'dRPag2C5Qg62FJXUvF5MYX:APA91bGqXN0o_yEhVWvZwY0_xYWeEtrmUjl4VoZ5_On4nnoz8J6h-X5V0PCNhb14CixRP0zZM5aF_6xrh9G-A6CmJus9LyxooP7s0Cmm57QAc7zRtVgMQkg', '2025-03-12 15:47:26', '2025-03-12 15:47:26', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_locations`
--

CREATE TABLE `user_locations` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_locations`
--

INSERT INTO `user_locations` (`id`, `user_id`, `latitude`, `longitude`, `created_at`, `updated_at`) VALUES
(1, 7, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(2, 8, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(3, 23, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(4, 24, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(5, 27, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(6, 28, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(7, 29, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(8, 30, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(9, 31, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(10, 32, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(11, 33, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(12, 34, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(13, 35, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(14, 36, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(15, 37, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(16, 38, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(17, 39, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(18, 41, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(19, 43, 23.7857699, 90.3673263, '2025-02-20 15:30:50', '2025-03-20 06:22:36'),
(20, 44, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(21, 45, 23.7511111, 90.3623949, '2025-02-20 15:30:50', '2025-03-20 10:45:23'),
(22, 47, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(23, 48, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(24, 50, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(25, 51, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(26, 53, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(27, 54, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(28, 55, 23.7859188, 90.3675937, '2025-02-20 15:30:50', '2025-03-17 23:54:16'),
(29, 56, 23.7654419, 90.3637195, '2025-02-20 15:30:50', '2025-03-18 18:32:03'),
(30, 57, 23.7653813, 90.3637459, '2025-02-20 15:30:50', '2025-03-20 10:47:07'),
(31, 58, 23.8356813, 90.3731564, '2025-02-20 15:30:50', '2025-03-20 10:17:40'),
(32, 60, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(33, 61, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(34, 62, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(35, 63, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(36, 64, 23.8357759, 90.3730536, '2025-02-20 15:30:50', '2025-03-12 14:36:38'),
(37, 65, 23.7041, 90.4152, '2025-02-20 15:30:50', '2025-03-19 16:11:32'),
(38, 66, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(39, 67, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(40, 68, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(41, 69, 23.8359467, 90.3731917, '2025-02-20 15:30:50', '2025-03-20 10:46:14'),
(42, 70, 23.8359467, 90.3731917, '2025-02-20 15:30:50', '2025-03-19 12:00:08'),
(43, 71, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(44, 84, 23.7445636, 90.3820211, '2025-02-20 15:30:50', '2025-03-18 13:57:11'),
(45, 85, 23.835702, 90.3730945, '2025-02-20 15:30:50', '2025-03-18 09:54:10'),
(46, 86, 23.8357065, 90.3730676, '2025-02-20 15:30:50', '2025-03-18 09:51:14'),
(47, 87, 23.8356789, 90.3731498, '2025-02-20 15:30:50', '2025-03-12 14:52:42'),
(48, 88, 23.8356819, 90.3731352, '2025-02-20 15:30:50', '2025-03-17 10:11:36'),
(49, 89, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(50, 90, 23.835734, 90.3730999, '2025-02-20 15:30:50', '2025-03-18 14:45:09'),
(51, 91, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(52, 92, 23.835662, 90.3730275, '2025-02-20 15:30:50', '2025-02-24 18:08:28'),
(53, 93, 23.751333, 90.362752, '2025-02-20 15:30:50', '2025-03-19 19:53:31'),
(54, 94, 34.05, -118.25, '2025-02-20 15:30:50', '2025-03-19 15:15:01'),
(55, 100, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(56, 126, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(57, 130, 23.83567, 90.3730709, '2025-02-20 15:30:50', '2025-02-20 15:30:50'),
(58, 131, 23.9241485, 90.3902943, '2025-02-20 15:30:50', '2025-03-18 20:30:07'),
(59, 132, 14.5347474, 120.9828203, '2025-02-20 15:30:50', '2025-02-20 20:22:53'),
(60, 133, 23.8357449, 90.3730541, '2025-03-02 11:04:59', '2025-03-02 11:04:59'),
(61, 134, 23.72239, 90.412966, '2025-03-02 11:07:33', '2025-03-02 11:07:33'),
(62, 135, 23.8356953, 90.3730092, '2025-03-02 12:00:37', '2025-03-02 14:23:49'),
(63, 136, 23.8356872, 90.3730131, '2025-03-02 12:03:02', '2025-03-02 12:03:02'),
(64, 138, 23.8359467, 90.3731917, '2025-03-02 12:56:39', '2025-03-02 12:56:39'),
(65, 139, 23.8359467, 90.3731917, '2025-03-02 13:06:28', '2025-03-02 15:15:45'),
(66, 140, 23.798679672181606, 90.36205597221851, '2025-03-03 00:00:29', '2025-03-20 00:45:49'),
(67, 141, 23.83576833333333, 90.37314833333333, '2025-03-03 10:17:46', '2025-03-06 23:51:28'),
(73, 147, 23.8359467, 90.3731917, '2025-03-12 12:34:27', '2025-03-12 14:19:31'),
(74, 148, 23.8357606, 90.3730865, '2025-03-12 14:38:07', '2025-03-12 14:53:47'),
(75, 149, 23.835725, 90.3730922, '2025-03-12 14:40:03', '2025-03-20 10:48:59'),
(76, 150, 23.835764, 90.3730702, '2025-03-12 14:45:03', '2025-03-12 14:45:05'),
(77, 152, 23.8357356, 90.3731116, '2025-03-12 14:46:38', '2025-03-12 14:46:41'),
(78, 154, 23.79851, 90.3616632, '2025-03-12 15:47:26', '2025-03-12 17:53:25');

-- --------------------------------------------------------

--
-- Table structure for table `validations`
--

CREATE TABLE `validations` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employee_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `validations`
--

INSERT INTO `validations` (`id`, `name`, `employee_id`, `phone`, `created_at`, `updated_at`) VALUES
(1, 'John', 'EMP001', '01500000000', '2024-11-12 02:26:17', '2024-11-12 02:26:17'),
(2, 'Jane', 'EMP002', '01500000001', '2024-11-12 02:26:17', '2024-11-12 02:26:17'),
(3, 'Alice', 'EMP003', '01500000002', '2024-11-12 02:26:17', '2024-11-12 02:26:17'),
(4, 'Nurul', 'EMP004', '01500000003', '2024-11-12 02:26:17', '2024-11-12 02:26:17'),
(6, 'samrat', 'EMP005', '01500000004', '2024-11-12 02:26:17', '2024-11-12 02:26:17'),
(7, 'samrat', 'EMP006', '01500000005', '2024-11-12 02:26:17', '2024-11-12 02:26:17'),
(9, 'samrat', 'EMP007', '01500000006', '2024-11-12 02:26:17', '2024-11-12 02:26:17'),
(10, 'John Doe ni', 'EMP008', '01500000007', '2025-03-16 10:39:09', '2025-03-16 10:39:09'),
(11, 'Jane Smith', 'EMP009', '01500000008', '2025-03-16 10:39:09', '2025-03-16 10:39:09'),
(13, 'Alice Johnson', 'EMP010', '01500000009', '2025-03-16 11:49:34', '2025-03-16 11:49:34');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`),
  ADD UNIQUE KEY `admins_phone_unique` (`phone`);

--
-- Indexes for table `admin_password_reset_tokens`
--
ALTER TABLE `admin_password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `alertreports`
--
ALTER TABLE `alertreports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `alerts`
--
ALTER TABLE `alerts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `alert_responses`
--
ALTER TABLE `alert_responses`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `fnflocations`
--
ALTER TABLE `fnflocations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fnfs`
--
ALTER TABLE `fnfs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `incidents`
--
ALTER TABLE `incidents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `incident_categories`
--
ALTER TABLE `incident_categories`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `police`
--
ALTER TABLE `police`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `temps`
--
ALTER TABLE `temps`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `temps_otp_unique` (`otp`);

--
-- Indexes for table `thanas`
--
ALTER TABLE `thanas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `types`
--
ALTER TABLE `types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_phone_unique` (`phone`);

--
-- Indexes for table `user_locations`
--
ALTER TABLE `user_locations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `validations`
--
ALTER TABLE `validations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `validations_employee_id_unique` (`employee_id`),
  ADD UNIQUE KEY `validations_phone_unique` (`phone`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `alertreports`
--
ALTER TABLE `alertreports`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `alerts`
--
ALTER TABLE `alerts`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=221;

--
-- AUTO_INCREMENT for table `alert_responses`
--
ALTER TABLE `alert_responses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=166;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fnflocations`
--
ALTER TABLE `fnflocations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=169;

--
-- AUTO_INCREMENT for table `fnfs`
--
ALTER TABLE `fnfs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT for table `incidents`
--
ALTER TABLE `incidents`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `incident_categories`
--
ALTER TABLE `incident_categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=131;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1097;

--
-- AUTO_INCREMENT for table `police`
--
ALTER TABLE `police`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `temps`
--
ALTER TABLE `temps`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=106;

--
-- AUTO_INCREMENT for table `thanas`
--
ALTER TABLE `thanas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `types`
--
ALTER TABLE `types`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=159;

--
-- AUTO_INCREMENT for table `user_locations`
--
ALTER TABLE `user_locations`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `validations`
--
ALTER TABLE `validations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
