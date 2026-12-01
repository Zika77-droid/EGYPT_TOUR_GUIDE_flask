-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 22, 2026 at 03:34 PM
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
-- Database: `egypt_tour_guide`
--

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `favorite_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `place_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `governorates`
--

CREATE TABLE `governorates` (
  `governorate_id` int(11) NOT NULL,
  `name_ar` varchar(120) NOT NULL,
  `name_en` varchar(120) NOT NULL,
  `description_ar` text DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `governorates`
--

INSERT INTO `governorates` (`governorate_id`, `name_ar`, `name_en`, `description_ar`, `description_en`, `image`) VALUES
(1, 'القاهرة', 'Cairo', NULL, 'Historic landmarks, museums and vibrant city life.', NULL),
(2, 'الجيزة', 'Giza', NULL, 'Home to the Giza Plateau and ancient wonders.', NULL),
(3, 'الإسكندرية', 'Alexandria', NULL, 'Mediterranean heritage, beaches and cultural sites.', NULL),
(4, 'الفيوم', 'Fayoum', NULL, 'Lakes, waterfalls, nature reserves and traditional villages.', NULL),
(5, 'الأقصر', 'Luxor', NULL, 'One of the world’s richest open-air museums.', NULL),
(6, 'أسوان', 'Aswan', NULL, 'Nile scenery, Nubian culture and ancient temples.', NULL),
(7, 'جنوب سيناء', 'South Sinai', NULL, 'Coastal destinations, mountains and diving.', NULL),
(8, 'البحر الأحمر', 'Red Sea', NULL, 'Resorts, coral reefs and marine activities.', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `opening_hours`
--

CREATE TABLE `opening_hours` (
  `hours_id` int(11) NOT NULL,
  `place_id` int(11) NOT NULL,
  `day_of_week` varchar(15) NOT NULL,
  `opening_time` time DEFAULT NULL,
  `closing_time` time DEFAULT NULL,
  `is_closed` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `opening_hours`
--

INSERT INTO `opening_hours` (`hours_id`, `place_id`, `day_of_week`, `opening_time`, `closing_time`, `is_closed`) VALUES
(1, 1, 'Saturday', '09:00:00', '17:00:00', 0),
(2, 1, 'Sunday', '09:00:00', '17:00:00', 0),
(3, 1, 'Monday', '09:00:00', '17:00:00', 0),
(4, 1, 'Tuesday', '09:00:00', '17:00:00', 0),
(5, 1, 'Wednesday', '09:00:00', '17:00:00', 0),
(6, 1, 'Thursday', '09:00:00', '17:00:00', 0),
(7, 1, 'Friday', '09:00:00', '17:00:00', 0),
(8, 2, 'Saturday', '09:00:00', '17:00:00', 0),
(9, 2, 'Sunday', '09:00:00', '17:00:00', 0),
(10, 2, 'Monday', '09:00:00', '17:00:00', 0),
(11, 2, 'Tuesday', '09:00:00', '17:00:00', 0),
(12, 2, 'Wednesday', '09:00:00', '17:00:00', 0),
(13, 2, 'Thursday', '09:00:00', '17:00:00', 0),
(14, 2, 'Friday', '09:00:00', '17:00:00', 0),
(15, 3, 'Saturday', '09:00:00', '17:00:00', 0),
(16, 3, 'Sunday', '09:00:00', '17:00:00', 0),
(17, 3, 'Monday', '09:00:00', '17:00:00', 0),
(18, 3, 'Tuesday', '09:00:00', '17:00:00', 0),
(19, 3, 'Wednesday', '09:00:00', '17:00:00', 0),
(20, 3, 'Thursday', '09:00:00', '17:00:00', 0),
(21, 3, 'Friday', '09:00:00', '17:00:00', 0),
(22, 4, 'Saturday', '09:00:00', '17:00:00', 0),
(23, 4, 'Sunday', '09:00:00', '17:00:00', 0),
(24, 4, 'Monday', '09:00:00', '17:00:00', 0),
(25, 4, 'Tuesday', '09:00:00', '17:00:00', 0),
(26, 4, 'Wednesday', '09:00:00', '17:00:00', 0),
(27, 4, 'Thursday', '09:00:00', '17:00:00', 0),
(28, 4, 'Friday', '09:00:00', '17:00:00', 0),
(29, 5, 'Saturday', '09:00:00', '17:00:00', 0),
(30, 5, 'Sunday', '09:00:00', '17:00:00', 0),
(31, 5, 'Monday', '09:00:00', '17:00:00', 0),
(32, 5, 'Tuesday', '09:00:00', '17:00:00', 0),
(33, 5, 'Wednesday', '09:00:00', '17:00:00', 0),
(34, 5, 'Thursday', '09:00:00', '17:00:00', 0),
(35, 5, 'Friday', '09:00:00', '17:00:00', 0),
(36, 6, 'Saturday', '09:00:00', '17:00:00', 0),
(37, 6, 'Sunday', '09:00:00', '17:00:00', 0),
(38, 6, 'Monday', '09:00:00', '17:00:00', 0),
(39, 6, 'Tuesday', '09:00:00', '17:00:00', 0),
(40, 6, 'Wednesday', '09:00:00', '17:00:00', 0),
(41, 6, 'Thursday', '09:00:00', '17:00:00', 0),
(42, 6, 'Friday', '09:00:00', '17:00:00', 0),
(43, 7, 'Saturday', '09:00:00', '17:00:00', 0),
(44, 7, 'Sunday', '09:00:00', '17:00:00', 0),
(45, 7, 'Monday', '09:00:00', '17:00:00', 0),
(46, 7, 'Tuesday', '09:00:00', '17:00:00', 0),
(47, 7, 'Wednesday', '09:00:00', '17:00:00', 0),
(48, 7, 'Thursday', '09:00:00', '17:00:00', 0),
(49, 7, 'Friday', '09:00:00', '17:00:00', 0),
(50, 8, 'Saturday', '09:00:00', '17:00:00', 0),
(51, 8, 'Sunday', '09:00:00', '17:00:00', 0),
(52, 8, 'Monday', '09:00:00', '17:00:00', 0),
(53, 8, 'Tuesday', '09:00:00', '17:00:00', 0),
(54, 8, 'Wednesday', '09:00:00', '17:00:00', 0),
(55, 8, 'Thursday', '09:00:00', '17:00:00', 0),
(56, 8, 'Friday', '09:00:00', '17:00:00', 0),
(57, 9, 'Saturday', '10:00:00', '22:00:00', 0),
(58, 9, 'Sunday', '10:00:00', '22:00:00', 0),
(59, 9, 'Monday', '10:00:00', '22:00:00', 0),
(60, 9, 'Tuesday', '10:00:00', '22:00:00', 0),
(61, 9, 'Wednesday', '10:00:00', '22:00:00', 0),
(62, 9, 'Thursday', '10:00:00', '22:00:00', 0),
(63, 9, 'Friday', '10:00:00', '22:00:00', 0),
(64, 10, 'Saturday', '09:00:00', '17:00:00', 0),
(65, 10, 'Sunday', '09:00:00', '17:00:00', 0),
(66, 10, 'Monday', '09:00:00', '17:00:00', 0),
(67, 10, 'Tuesday', '09:00:00', '17:00:00', 0),
(68, 10, 'Wednesday', '09:00:00', '17:00:00', 0),
(69, 10, 'Thursday', '09:00:00', '17:00:00', 0),
(70, 10, 'Friday', '09:00:00', '17:00:00', 0),
(71, 11, 'Saturday', '09:00:00', '17:00:00', 0),
(72, 11, 'Sunday', '09:00:00', '17:00:00', 0),
(73, 11, 'Monday', '09:00:00', '17:00:00', 0),
(74, 11, 'Tuesday', '09:00:00', '17:00:00', 0),
(75, 11, 'Wednesday', '09:00:00', '17:00:00', 0),
(76, 11, 'Thursday', '09:00:00', '17:00:00', 0),
(77, 11, 'Friday', '09:00:00', '17:00:00', 0),
(78, 12, 'Saturday', '09:00:00', '17:00:00', 0),
(79, 12, 'Sunday', '09:00:00', '17:00:00', 0),
(80, 12, 'Monday', '09:00:00', '17:00:00', 0),
(81, 12, 'Tuesday', '09:00:00', '17:00:00', 0),
(82, 12, 'Wednesday', '09:00:00', '17:00:00', 0),
(83, 12, 'Thursday', '09:00:00', '17:00:00', 0),
(84, 12, 'Friday', '09:00:00', '17:00:00', 0),
(85, 13, 'Saturday', '09:00:00', '17:00:00', 0),
(86, 13, 'Sunday', '09:00:00', '17:00:00', 0),
(87, 13, 'Monday', '09:00:00', '17:00:00', 0),
(88, 13, 'Tuesday', '09:00:00', '17:00:00', 0),
(89, 13, 'Wednesday', '09:00:00', '17:00:00', 0),
(90, 13, 'Thursday', '09:00:00', '17:00:00', 0),
(91, 13, 'Friday', '09:00:00', '17:00:00', 0),
(92, 14, 'Saturday', '09:00:00', '17:00:00', 0),
(93, 14, 'Sunday', '09:00:00', '17:00:00', 0),
(94, 14, 'Monday', '09:00:00', '17:00:00', 0),
(95, 14, 'Tuesday', '09:00:00', '17:00:00', 0),
(96, 14, 'Wednesday', '09:00:00', '17:00:00', 0),
(97, 14, 'Thursday', '09:00:00', '17:00:00', 0),
(98, 14, 'Friday', '09:00:00', '17:00:00', 0),
(99, 15, 'Saturday', '10:00:00', '22:00:00', 0),
(100, 15, 'Sunday', '10:00:00', '22:00:00', 0),
(101, 15, 'Monday', '10:00:00', '22:00:00', 0),
(102, 15, 'Tuesday', '10:00:00', '22:00:00', 0),
(103, 15, 'Wednesday', '10:00:00', '22:00:00', 0),
(104, 15, 'Thursday', '10:00:00', '22:00:00', 0),
(105, 15, 'Friday', '10:00:00', '22:00:00', 0),
(106, 16, 'Saturday', '10:00:00', '22:00:00', 0),
(107, 16, 'Sunday', '10:00:00', '22:00:00', 0),
(108, 16, 'Monday', '10:00:00', '22:00:00', 0),
(109, 16, 'Tuesday', '10:00:00', '22:00:00', 0),
(110, 16, 'Wednesday', '10:00:00', '22:00:00', 0),
(111, 16, 'Thursday', '10:00:00', '22:00:00', 0),
(112, 16, 'Friday', '10:00:00', '22:00:00', 0),
(113, 17, 'Saturday', '09:00:00', '17:00:00', 0),
(114, 17, 'Sunday', '09:00:00', '17:00:00', 0),
(115, 17, 'Monday', '09:00:00', '17:00:00', 0),
(116, 17, 'Tuesday', '09:00:00', '17:00:00', 0),
(117, 17, 'Wednesday', '09:00:00', '17:00:00', 0),
(118, 17, 'Thursday', '09:00:00', '17:00:00', 0),
(119, 17, 'Friday', '09:00:00', '17:00:00', 0),
(120, 18, 'Saturday', '10:00:00', '22:00:00', 0),
(121, 18, 'Sunday', '10:00:00', '22:00:00', 0),
(122, 18, 'Monday', '10:00:00', '22:00:00', 0),
(123, 18, 'Tuesday', '10:00:00', '22:00:00', 0),
(124, 18, 'Wednesday', '10:00:00', '22:00:00', 0),
(125, 18, 'Thursday', '10:00:00', '22:00:00', 0),
(126, 18, 'Friday', '10:00:00', '22:00:00', 0),
(127, 19, 'Saturday', '09:00:00', '17:00:00', 0),
(128, 19, 'Sunday', '09:00:00', '17:00:00', 0),
(129, 19, 'Monday', '09:00:00', '17:00:00', 0),
(130, 19, 'Tuesday', '09:00:00', '17:00:00', 0),
(131, 19, 'Wednesday', '09:00:00', '17:00:00', 0),
(132, 19, 'Thursday', '09:00:00', '17:00:00', 0),
(133, 19, 'Friday', '09:00:00', '17:00:00', 0),
(134, 20, 'Saturday', '10:00:00', '22:00:00', 0),
(135, 20, 'Sunday', '10:00:00', '22:00:00', 0),
(136, 20, 'Monday', '10:00:00', '22:00:00', 0),
(137, 20, 'Tuesday', '10:00:00', '22:00:00', 0),
(138, 20, 'Wednesday', '10:00:00', '22:00:00', 0),
(139, 20, 'Thursday', '10:00:00', '22:00:00', 0),
(140, 20, 'Friday', '10:00:00', '22:00:00', 0),
(141, 21, 'Saturday', '09:00:00', '17:00:00', 0),
(142, 21, 'Sunday', '09:00:00', '17:00:00', 0),
(143, 21, 'Monday', '09:00:00', '17:00:00', 0),
(144, 21, 'Tuesday', '09:00:00', '17:00:00', 0),
(145, 21, 'Wednesday', '09:00:00', '17:00:00', 0),
(146, 21, 'Thursday', '09:00:00', '17:00:00', 0),
(147, 21, 'Friday', '09:00:00', '17:00:00', 0),
(148, 22, 'Saturday', '10:00:00', '22:00:00', 0),
(149, 22, 'Sunday', '10:00:00', '22:00:00', 0),
(150, 22, 'Monday', '10:00:00', '22:00:00', 0),
(151, 22, 'Tuesday', '10:00:00', '22:00:00', 0),
(152, 22, 'Wednesday', '10:00:00', '22:00:00', 0),
(153, 22, 'Thursday', '10:00:00', '22:00:00', 0),
(154, 22, 'Friday', '10:00:00', '22:00:00', 0),
(155, 23, 'Saturday', '09:00:00', '17:00:00', 0),
(156, 23, 'Sunday', '09:00:00', '17:00:00', 0),
(157, 23, 'Monday', '09:00:00', '17:00:00', 0),
(158, 23, 'Tuesday', '09:00:00', '17:00:00', 0),
(159, 23, 'Wednesday', '09:00:00', '17:00:00', 0),
(160, 23, 'Thursday', '09:00:00', '17:00:00', 0),
(161, 23, 'Friday', '09:00:00', '17:00:00', 0),
(162, 24, 'Saturday', '09:00:00', '17:00:00', 0),
(163, 24, 'Sunday', '09:00:00', '17:00:00', 0),
(164, 24, 'Monday', '09:00:00', '17:00:00', 0),
(165, 24, 'Tuesday', '09:00:00', '17:00:00', 0),
(166, 24, 'Wednesday', '09:00:00', '17:00:00', 0),
(167, 24, 'Thursday', '09:00:00', '17:00:00', 0),
(168, 24, 'Friday', '09:00:00', '17:00:00', 0),
(169, 25, 'Saturday', '09:00:00', '17:00:00', 0),
(170, 25, 'Sunday', '09:00:00', '17:00:00', 0),
(171, 25, 'Monday', '09:00:00', '17:00:00', 0),
(172, 25, 'Tuesday', '09:00:00', '17:00:00', 0),
(173, 25, 'Wednesday', '09:00:00', '17:00:00', 0),
(174, 25, 'Thursday', '09:00:00', '17:00:00', 0),
(175, 25, 'Friday', '09:00:00', '17:00:00', 0),
(176, 26, 'Saturday', '09:00:00', '17:00:00', 0),
(177, 26, 'Sunday', '09:00:00', '17:00:00', 0),
(178, 26, 'Monday', '09:00:00', '17:00:00', 0),
(179, 26, 'Tuesday', '09:00:00', '17:00:00', 0),
(180, 26, 'Wednesday', '09:00:00', '17:00:00', 0),
(181, 26, 'Thursday', '09:00:00', '17:00:00', 0),
(182, 26, 'Friday', '09:00:00', '17:00:00', 0),
(183, 27, 'Saturday', '09:00:00', '17:00:00', 0),
(184, 27, 'Sunday', '09:00:00', '17:00:00', 0),
(185, 27, 'Monday', '09:00:00', '17:00:00', 0),
(186, 27, 'Tuesday', '09:00:00', '17:00:00', 0),
(187, 27, 'Wednesday', '09:00:00', '17:00:00', 0),
(188, 27, 'Thursday', '09:00:00', '17:00:00', 0),
(189, 27, 'Friday', '09:00:00', '17:00:00', 0),
(190, 28, 'Saturday', '09:00:00', '17:00:00', 0),
(191, 28, 'Sunday', '09:00:00', '17:00:00', 0),
(192, 28, 'Monday', '09:00:00', '17:00:00', 0),
(193, 28, 'Tuesday', '09:00:00', '17:00:00', 0),
(194, 28, 'Wednesday', '09:00:00', '17:00:00', 0),
(195, 28, 'Thursday', '09:00:00', '17:00:00', 0),
(196, 28, 'Friday', '09:00:00', '17:00:00', 0),
(197, 29, 'Saturday', '09:00:00', '17:00:00', 0),
(198, 29, 'Sunday', '09:00:00', '17:00:00', 0),
(199, 29, 'Monday', '09:00:00', '17:00:00', 0),
(200, 29, 'Tuesday', '09:00:00', '17:00:00', 0),
(201, 29, 'Wednesday', '09:00:00', '17:00:00', 0),
(202, 29, 'Thursday', '09:00:00', '17:00:00', 0),
(203, 29, 'Friday', '09:00:00', '17:00:00', 0),
(204, 30, 'Saturday', '09:00:00', '17:00:00', 0),
(205, 30, 'Sunday', '09:00:00', '17:00:00', 0),
(206, 30, 'Monday', '09:00:00', '17:00:00', 0),
(207, 30, 'Tuesday', '09:00:00', '17:00:00', 0),
(208, 30, 'Wednesday', '09:00:00', '17:00:00', 0),
(209, 30, 'Thursday', '09:00:00', '17:00:00', 0),
(210, 30, 'Friday', '09:00:00', '17:00:00', 0),
(211, 31, 'Saturday', '09:00:00', '17:00:00', 0),
(212, 31, 'Sunday', '09:00:00', '17:00:00', 0),
(213, 31, 'Monday', '09:00:00', '17:00:00', 0),
(214, 31, 'Tuesday', '09:00:00', '17:00:00', 0),
(215, 31, 'Wednesday', '09:00:00', '17:00:00', 0),
(216, 31, 'Thursday', '09:00:00', '17:00:00', 0),
(217, 31, 'Friday', '09:00:00', '17:00:00', 0),
(218, 32, 'Saturday', '10:00:00', '22:00:00', 0),
(219, 32, 'Sunday', '10:00:00', '22:00:00', 0),
(220, 32, 'Monday', '10:00:00', '22:00:00', 0),
(221, 32, 'Tuesday', '10:00:00', '22:00:00', 0),
(222, 32, 'Wednesday', '10:00:00', '22:00:00', 0),
(223, 32, 'Thursday', '10:00:00', '22:00:00', 0),
(224, 32, 'Friday', '10:00:00', '22:00:00', 0),
(225, 33, 'Saturday', '09:00:00', '17:00:00', 0),
(226, 33, 'Sunday', '09:00:00', '17:00:00', 0),
(227, 33, 'Monday', '09:00:00', '17:00:00', 0),
(228, 33, 'Tuesday', '09:00:00', '17:00:00', 0),
(229, 33, 'Wednesday', '09:00:00', '17:00:00', 0),
(230, 33, 'Thursday', '09:00:00', '17:00:00', 0),
(231, 33, 'Friday', '09:00:00', '17:00:00', 0),
(232, 34, 'Saturday', '09:00:00', '17:00:00', 0),
(233, 34, 'Sunday', '09:00:00', '17:00:00', 0),
(234, 34, 'Monday', '09:00:00', '17:00:00', 0),
(235, 34, 'Tuesday', '09:00:00', '17:00:00', 0),
(236, 34, 'Wednesday', '09:00:00', '17:00:00', 0),
(237, 34, 'Thursday', '09:00:00', '17:00:00', 0),
(238, 34, 'Friday', '09:00:00', '17:00:00', 0),
(239, 35, 'Saturday', '10:00:00', '22:00:00', 0),
(240, 35, 'Sunday', '10:00:00', '22:00:00', 0),
(241, 35, 'Monday', '10:00:00', '22:00:00', 0),
(242, 35, 'Tuesday', '10:00:00', '22:00:00', 0),
(243, 35, 'Wednesday', '10:00:00', '22:00:00', 0),
(244, 35, 'Thursday', '10:00:00', '22:00:00', 0),
(245, 35, 'Friday', '10:00:00', '22:00:00', 0),
(246, 36, 'Saturday', '10:00:00', '22:00:00', 0),
(247, 36, 'Sunday', '10:00:00', '22:00:00', 0),
(248, 36, 'Monday', '10:00:00', '22:00:00', 0),
(249, 36, 'Tuesday', '10:00:00', '22:00:00', 0),
(250, 36, 'Wednesday', '10:00:00', '22:00:00', 0),
(251, 36, 'Thursday', '10:00:00', '22:00:00', 0),
(252, 36, 'Friday', '10:00:00', '22:00:00', 0),
(253, 37, 'Saturday', '10:00:00', '22:00:00', 0),
(254, 37, 'Sunday', '10:00:00', '22:00:00', 0),
(255, 37, 'Monday', '10:00:00', '22:00:00', 0),
(256, 37, 'Tuesday', '10:00:00', '22:00:00', 0),
(257, 37, 'Wednesday', '10:00:00', '22:00:00', 0),
(258, 37, 'Thursday', '10:00:00', '22:00:00', 0),
(259, 37, 'Friday', '10:00:00', '22:00:00', 0),
(260, 38, 'Saturday', '09:00:00', '17:00:00', 0),
(261, 38, 'Sunday', '09:00:00', '17:00:00', 0),
(262, 38, 'Monday', '09:00:00', '17:00:00', 0),
(263, 38, 'Tuesday', '09:00:00', '17:00:00', 0),
(264, 38, 'Wednesday', '09:00:00', '17:00:00', 0),
(265, 38, 'Thursday', '09:00:00', '17:00:00', 0),
(266, 38, 'Friday', '09:00:00', '17:00:00', 0),
(267, 39, 'Saturday', '10:00:00', '22:00:00', 0),
(268, 39, 'Sunday', '10:00:00', '22:00:00', 0),
(269, 39, 'Monday', '10:00:00', '22:00:00', 0),
(270, 39, 'Tuesday', '10:00:00', '22:00:00', 0),
(271, 39, 'Wednesday', '10:00:00', '22:00:00', 0),
(272, 39, 'Thursday', '10:00:00', '22:00:00', 0),
(273, 39, 'Friday', '10:00:00', '22:00:00', 0);

-- --------------------------------------------------------

--
-- Table structure for table `place_images`
--

CREATE TABLE `place_images` (
  `image_id` int(11) NOT NULL,
  `place_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `alt_text` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `review_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `place_id` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Table structure for table `tourist_places`
--

CREATE TABLE `tourist_places` (
  `place_id` int(11) NOT NULL,
  `governorate_id` int(11) NOT NULL,
  `name_ar` varchar(180) NOT NULL,
  `name_en` varchar(180) NOT NULL,
  `description_ar` text DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `category` varchar(80) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `estimated_visit_minutes` int(11) DEFAULT 60,
  `ticket_price` decimal(10,2) DEFAULT NULL,
  `currency` varchar(10) DEFAULT 'EGP',
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tourist_places`
--

INSERT INTO `tourist_places` (`place_id`, `governorate_id`, `name_ar`, `name_en`, `description_ar`, `description_en`, `category`, `latitude`, `longitude`, `address`, `estimated_visit_minutes`, `ticket_price`, `currency`, `is_active`) VALUES
(1, 1, 'المتحف المصري', 'The Egyptian Museum', 'يضم المتحف المصري بميدان التحرير مجموعة مهمة من آثار الحضارة المصرية القديمة.', 'A major museum displaying ancient Egyptian artefacts.', 'Museum', 30.0478000, 31.2336000, 'Tahrir Square, Cairo', 120, NULL, 'EGP', 1),
(2, 2, 'أهرامات الجيزة', 'Giza Pyramids', 'يضم هضبة الجيزة أهرامات خوفو وخفرع ومنقرع وتمثال أبو الهول، وهي من أشهر المعالم الأثرية في العالم.', 'The iconic pyramid complex on the Giza Plateau.', 'Historic', 29.9792000, 31.1342000, 'Giza Plateau, Giza', 150, NULL, 'EGP', 1),
(3, 3, 'قلعة قايتباي', 'Qaitbay Citadel', 'قلعة قايتباي حصن تاريخي يقع عند مدخل الميناء الشرقي بالإسكندرية، ويطل على البحر المتوسط.', 'A historic fortress on Alexandria’s Mediterranean coast.', 'Historic', 31.2139000, 29.8856000, 'Eastern Harbour, Alexandria', 75, NULL, 'EGP', 1),
(4, 4, 'وادي الريان', 'Wadi El Rayan', 'محمية وادي الريان منطقة طبيعية تضم بحيرتين وشلالات وكثباناً رملية ومناظر صحراوية مميزة.', 'A protected natural area known for its lakes and waterfalls.', 'Nature', 29.2050000, 30.3500000, 'Fayoum Governorate', 120, NULL, 'EGP', 1),
(5, 4, 'بحيرة قارون', 'Lake Qarun', 'بحيرة قارون من أقدم البحيرات الطبيعية في مصر، وتشتهر بالمناظر الهادئة ومراقبة الطيور والأنشطة الساحلية.', 'A large natural lake and an important Fayoum landmark.', 'Nature', 29.4667000, 30.6500000, 'Fayoum Governorate', 60, NULL, 'EGP', 1),
(6, 4, 'قرية تونس', 'Tunis Village', 'قرية تونس قرية ريفية تشتهر بصناعة الفخار والحرف اليدوية وإطلالاتها على بحيرة قارون.', 'A village known for pottery workshops and views over Lake Qarun.', 'Village', 29.4060000, 30.5200000, 'Youssef El Seddiq, Fayoum', 90, NULL, 'EGP', 1),
(7, 5, 'معبد الكرنك', 'Karnak Temple', 'معبد الكرنك مجمع أثري ضخم يضم معابد وصروحاً ومسلات تعكس عظمة العمارة المصرية القديمة.', 'A vast temple complex on the east bank of the Nile.', 'Historic', 25.7188000, 32.6573000, 'Karnak, Luxor', 120, NULL, 'EGP', 1),
(8, 6, 'معبد فيلة', 'Philae Temple', 'معبد فيلة معبد أثري مخصص للإلهة إيزيس، يقع على جزيرة أجيليكا بالقرب من أسوان.', 'A temple complex on Agilkia Island near Aswan.', 'Historic', 24.0259000, 32.8841000, 'Agilkia Island, Aswan', 90, NULL, 'EGP', 1),
(9, 1, 'برج القاهرة', 'Cairo Tower', 'برج مرتفع في جزيرة الزمالك يوفر إطلالة بانورامية على القاهرة ونهر النيل.', 'A landmark tower in Zamalek offering panoramic views of Cairo and the Nile.', 'Entertainment', 30.0459000, 31.2243000, 'Zamalek, Cairo', 90, NULL, 'EGP', 1),
(10, 1, 'حديقة الأزهر', 'Al-Azhar Park', 'حديقة واسعة تضم مساحات خضراء وممرات للمشي وإطلالات على القاهرة التاريخية.', 'A landscaped public park with green spaces, walking paths and views of Historic Cairo.', 'Park', 30.0394000, 31.2620000, 'Al-Darb Al-Ahmar, Cairo', 120, NULL, 'EGP', 1),
(11, 1, 'محمية وادي دجلة', 'Wadi Degla Protectorate', 'وادٍ صحراوي يتميز بالتكوينات الصخرية ومسارات المشي والرحلات الطبيعية.', 'A desert valley known for limestone formations, hiking trails and nature outings.', 'Nature', 29.9610000, 31.3120000, 'Maadi, Cairo', 150, NULL, 'EGP', 1),
(12, 1, 'المتحف القومي للحضارة المصرية', 'National Museum of Egyptian Civilization', 'متحف يعرض جوانب متعددة من تاريخ الحضارة المصرية عبر العصور.', 'A museum presenting the many stages of Egyptian civilization throughout history.', 'Museum', 29.9300000, 31.2509000, 'Fustat, Old Cairo', 150, NULL, 'EGP', 1),
(13, 2, 'المتحف المصري الكبير', 'Grand Egyptian Museum', 'متحف كبير بالقرب من أهرامات الجيزة يضم مجموعات أثرية ومعارض عن مصر القديمة.', 'A major museum near the Giza Pyramids featuring collections and exhibitions on ancient Egypt.', 'Museum', 29.9934000, 31.1190000, 'Giza Plateau, Giza', 180, NULL, 'EGP', 1),
(14, 2, 'منطقة سقارة الأثرية', 'Saqqara Archaeological Site', 'منطقة أثرية تضم هرم زوسر المدرج ومقابر ومعالم من عصور مصر القديمة.', 'An archaeological area featuring the Step Pyramid of Djoser, tombs and ancient monuments.', 'Historic', 29.8713000, 31.2165000, 'Saqqara, Giza', 180, NULL, 'EGP', 1),
(15, 2, 'دريم بارك', 'Dream Park', 'مدينة ترفيهية تضم ألعاباً ومناطق للأنشطة العائلية ومختلف الأعمار.', 'An amusement park with rides and entertainment areas for families and visitors of different ages.', 'Entertainment', 29.9770000, 31.0550000, '6th of October City, Giza', 240, NULL, 'EGP', 1),
(16, 2, 'القرية الفرعونية', 'The Pharaonic Village', 'وجهة ثقافية وترفيهية تقدم عروضاً وتجارب للتعرف على الحياة في مصر القديمة.', 'A cultural and leisure attraction offering presentations and experiences about life in ancient Egypt.', 'Entertainment', 30.0060000, 31.2180000, 'Giza, near the Nile', 150, NULL, 'EGP', 1),
(17, 3, 'مكتبة الإسكندرية', 'Bibliotheca Alexandrina', 'مركز ثقافي ومعرفي بارز يضم مكتبة ومتاحف ومعارض ومساحات للفعاليات.', 'A major cultural and knowledge center with a library, museums, exhibitions and event spaces.', 'Cultural', 31.2089000, 29.9092000, 'Al Shatby, Alexandria', 150, NULL, 'EGP', 1),
(18, 3, 'حدائق المنتزه', 'Montaza Gardens', 'حدائق تاريخية واسعة تطل على البحر المتوسط وتضم مساحات للتنزه والاسترخاء.', 'Historic gardens overlooking the Mediterranean, with spaces for walking and relaxation.', 'Park', 31.2867000, 30.0175000, 'Montaza, Alexandria', 150, NULL, 'EGP', 1),
(19, 3, 'متحف الإسكندرية القومي', 'Alexandria National Museum', 'متحف يعرض قطعاً أثرية تروي تاريخ الإسكندرية ومصر عبر فترات مختلفة.', 'A museum displaying artifacts that tell the story of Alexandria and Egypt across different eras.', 'Museum', 31.2001000, 29.9187000, 'Latin Quarter, Alexandria', 90, NULL, 'EGP', 1),
(20, 3, 'كوبري ستانلي', 'Stanley Bridge', 'أحد معالم الإسكندرية الساحلية، ويشتهر بإطلالاته على البحر وممشى الكورنيش.', 'A well-known coastal landmark with sea views along Alexandria’s Corniche.', 'Entertainment', 31.2380000, 29.9660000, 'Stanley, Alexandria', 45, NULL, 'EGP', 1),
(21, 4, 'محمية وادي الحيتان', 'Wadi Al-Hitan (Whale Valley)', 'موقع تراث عالمي يضم حفريات حيتان قديمة تكشف مراحل مهمة من تطور الحيتان.', 'A UNESCO World Heritage Site containing fossil remains that document important stages in whale evolution.', 'Nature', 29.3260000, 30.1800000, 'Wadi El Rayan Protected Area, Fayoum', 180, NULL, 'EGP', 1),
(22, 4, 'بحيرة قارون السحرية', 'Magic Lake', 'بحيرة صحراوية تشتهر بتغير ألوان مياهها مع ضوء الشمس وتحيط بها الكثبان الرملية.', 'A desert lake known for changing water colors in the sunlight and surrounding sand dunes.', 'Nature', 29.2450000, 30.3450000, 'Near Wadi El Rayan, Fayoum', 90, NULL, 'EGP', 1),
(23, 4, 'قصر قارون', 'Qasr Qarun Temple', 'معبد أثري من العصر اليوناني الروماني يقع بالقرب من الطرف الجنوبي الغربي لبحيرة قارون.', 'A Greco-Roman period temple near the southwestern end of Lake Qarun.', 'Historic', 29.4140000, 30.3900000, 'Qasr Qarun, Fayoum', 75, NULL, 'EGP', 1),
(24, 4, 'مدينة كرانيس الأثرية', 'Karanis Archaeological Site', 'بقايا مدينة يونانية رومانية قديمة تضم آثاراً ومبانٍ تعكس الحياة اليومية قديماً.', 'Remains of an ancient Greco-Roman town, with structures reflecting everyday life in the past.', 'Historic', 29.5200000, 30.9000000, 'Kom Aushim, Fayoum', 90, NULL, 'EGP', 1),
(25, 4, 'هرم هوارة', 'Hawara Pyramid', 'هرم أثري بناه الملك أمنمحات الثالث ويعد من أبرز المواقع الأثرية في الفيوم.', 'An archaeological pyramid built by Amenemhat III and one of Fayoum’s notable ancient sites.', 'Historic', 29.2670000, 30.8990000, 'Hawara, Fayoum', 60, NULL, 'EGP', 1),
(26, 4, 'سواقي الهدير', 'Fayoum Waterwheels', 'سواقي مائية تاريخية أصبحت من رموز الفيوم وتعكس أساليب الري التقليدية بالمحافظة.', 'Historic waterwheels that have become a symbol of Fayoum and reflect traditional irrigation methods.', 'Heritage', 29.3090000, 30.8420000, 'Fayoum City', 45, NULL, 'EGP', 1),
(27, 5, 'معبد الأقصر', 'Luxor Temple', 'معبد أثري في قلب مدينة الأقصر يشتهر بأعمدته وتماثيله وطريق الكباش الذي يربطه بالكرنك.', 'An ancient temple in central Luxor, known for its columns, statues and the Avenue of Sphinxes connection.', 'Historic', 25.6995000, 32.6391000, 'Luxor City, Luxor', 120, NULL, 'EGP', 1),
(28, 5, 'وادي الملوك', 'Valley of the Kings', 'مقبرة ملكية تضم مقابر لعدد من ملوك مصر القديمة، وتشتهر بالنقوش والرسوم الجدارية.', 'A royal necropolis containing tombs of ancient Egyptian kings, famous for decorated walls and inscriptions.', 'Historic', 25.7402000, 32.6014000, 'West Bank, Luxor', 180, NULL, 'EGP', 1),
(29, 5, 'متحف الأقصر', 'Luxor Museum', 'متحف يضم مجموعة مختارة من الآثار المصرية القديمة المكتشفة في منطقة الأقصر.', 'A museum displaying a selected collection of ancient Egyptian artifacts discovered in the Luxor area.', 'Museum', 25.7010000, 32.6397000, 'Corniche El Nile, Luxor', 90, NULL, 'EGP', 1),
(30, 6, 'متحف النوبة', 'Nubian Museum', 'متحف يعرض تاريخ النوبة وتراثها وثقافتها من خلال مقتنيات ومعروضات متنوعة.', 'A museum presenting Nubian history, heritage and culture through varied collections and exhibits.', 'Museum', 24.0810000, 32.8880000, 'Aswan City', 120, NULL, 'EGP', 1),
(31, 6, 'السد العالي', 'Aswan High Dam', 'منشأة هندسية كبرى على نهر النيل ساهمت في تنظيم المياه وتوليد الطاقة الكهربائية.', 'A major engineering structure on the Nile that helps regulate water and generate electricity.', 'Landmark', 23.9700000, 32.8770000, 'South of Aswan, Aswan', 60, NULL, 'EGP', 1),
(32, 6, 'القرية النوبية', 'Nubian Village', 'قرية على ضفاف النيل تشتهر بالبيوت الملونة والحرف اليدوية والثقافة النوبية.', 'A Nile-side village known for colorful houses, handicrafts and Nubian culture.', 'Cultural', 24.0900000, 32.8870000, 'West Bank, Aswan', 120, NULL, 'EGP', 1),
(33, 7, 'محمية رأس محمد', 'Ras Mohammed National Park', 'محمية بحرية تشتهر بالشعاب المرجانية والحياة البحرية ومواقع الغوص والغطس.', 'A marine national park renowned for coral reefs, marine life and diving and snorkeling sites.', 'Nature', 27.7290000, 34.2500000, 'South of Sharm El Sheikh, South Sinai', 240, NULL, 'EGP', 1),
(34, 7, 'دير سانت كاترين', 'Saint Catherine Monastery', 'دير تاريخي يقع عند سفح جبل سيناء ويعد من أبرز المواقع التراثية والدينية في المنطقة.', 'A historic monastery at the foot of Mount Sinai and one of the region’s important heritage sites.', 'Historic', 28.5560000, 33.9750000, 'Saint Catherine, South Sinai', 120, NULL, 'EGP', 1),
(35, 7, 'خليج نعمة', 'Naama Bay', 'منطقة ساحلية في شرم الشيخ تضم ممشى ومطاعم ومقاهي وأنشطة ترفيهية وبحرية.', 'A coastal district in Sharm El Sheikh with a promenade, restaurants, cafes and marine leisure activities.', 'Entertainment', 27.9158000, 34.3300000, 'Sharm El Sheikh, South Sinai', 150, NULL, 'EGP', 1),
(36, 8, 'جزر الجفتون', 'Giftun Islands', 'مجموعة جزر قبالة الغردقة تشتهر بالشواطئ والرحلات البحرية والغطس بين الشعاب المرجانية.', 'A group of islands off Hurghada known for beaches, boat trips and snorkeling around coral reefs.', 'Beach', 27.2000000, 33.9800000, 'Off the coast of Hurghada, Red Sea', 240, NULL, 'EGP', 1),
(37, 8, 'مارينا الغردقة', 'Hurghada Marina', 'ممشى ومارينا سياحية تضم مطاعم ومقاهي ومراسي للقوارب وأماكن للتنزه.', 'A tourist marina and promenade with restaurants, cafes, boat berths and walking areas.', 'Entertainment', 27.2200000, 33.8410000, 'Hurghada, Red Sea', 120, NULL, 'EGP', 1),
(38, 8, 'محمية وادي الجمال', 'Wadi El Gemal National Park', 'محمية تجمع بين الجبال والصحراء والشواطئ والجزر، وتتميز بتنوعها الطبيعي والبحري.', 'A protected area combining mountains, desert, beaches and islands with rich terrestrial and marine biodiversity.', 'Nature', 24.6500000, 35.0700000, 'South of Marsa Alam, Red Sea', 240, NULL, 'EGP', 1),
(39, 8, 'متحف الرمال بالغردقة', 'Sand City Hurghada', 'متحف مفتوح يضم منحوتات فنية مصنوعة من الرمال ويقدم تجربة ترفيهية مناسبة للزوار.', 'An open-air museum featuring artistic sand sculptures and a leisure experience for visitors.', 'Entertainment', 27.1050000, 33.8220000, 'Hurghada, Red Sea', 90, NULL, 'EGP', 1);

-- --------------------------------------------------------

--
-- Table structure for table `trip_plans`
--

CREATE TABLE `trip_plans` (
  `trip_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `governorate_id` int(11) NOT NULL,
  `available_minutes` int(11) NOT NULL,
  `transport_mode` varchar(30) DEFAULT 'driving',
  `trip_style` varchar(30) DEFAULT 'balanced',
  `start_time` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `trip_plans`
--

INSERT INTO `trip_plans` (`trip_id`, `user_id`, `governorate_id`, `available_minutes`, `transport_mode`, `trip_style`, `start_time`, `created_at`) VALUES
(1, NULL, 1, 360, 'driving', 'balanced', NULL, '2026-11-22 14:24:51'),
(2, NULL, 2, 420, 'driving', 'adventure', NULL, '2026-11-22 14:24:51'),
(3, NULL, 3, 300, 'driving', 'balanced', NULL, '2026-11-22 14:24:51'),
(4, NULL, 4, 480, 'driving', 'nature', NULL, '2026-11-22 14:24:51'),
(5, NULL, 5, 360, 'driving', 'history', NULL, '2026-11-22 14:24:51'),
(6, NULL, 6, 300, 'driving', 'culture', NULL, '2026-11-22 14:24:51'),
(7, NULL, 7, 360, 'driving', 'nature', NULL, '2026-11-22 14:24:51'),
(8, NULL, 8, 360, 'driving', 'leisure', NULL, '2026-11-22 14:24:51');

-- --------------------------------------------------------

--
-- Table structure for table `trip_stops`
--

CREATE TABLE `trip_stops` (
  `stop_id` int(11) NOT NULL,
  `trip_id` int(11) NOT NULL,
  `place_id` int(11) NOT NULL,
  `stop_order` int(11) NOT NULL,
  `planned_arrival` datetime DEFAULT NULL,
  `planned_departure` datetime DEFAULT NULL,
  `travel_minutes_from_previous` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `trip_stops`
--

INSERT INTO `trip_stops` (`stop_id`, `trip_id`, `place_id`, `stop_order`, `planned_arrival`, `planned_departure`, `travel_minutes_from_previous`) VALUES
(1, 1, 1, 1, NULL, NULL, 0),
(2, 1, 12, 2, NULL, NULL, 15),
(3, 1, 9, 3, NULL, NULL, 15),
(4, 1, 10, 4, NULL, NULL, 15),
(5, 1, 11, 5, NULL, NULL, 15),
(6, 2, 2, 1, NULL, NULL, 0),
(7, 2, 13, 2, NULL, NULL, 15),
(8, 2, 14, 3, NULL, NULL, 15),
(9, 2, 15, 4, NULL, NULL, 15),
(10, 2, 16, 5, NULL, NULL, 15),
(11, 3, 17, 1, NULL, NULL, 0),
(12, 3, 19, 2, NULL, NULL, 15),
(13, 3, 3, 3, NULL, NULL, 15),
(14, 3, 18, 4, NULL, NULL, 15),
(15, 3, 20, 5, NULL, NULL, 15),
(16, 4, 4, 1, NULL, NULL, 0),
(17, 4, 21, 2, NULL, NULL, 25),
(18, 4, 22, 3, NULL, NULL, 25),
(19, 4, 5, 4, NULL, NULL, 25),
(20, 4, 6, 5, NULL, NULL, 25),
(21, 4, 23, 6, NULL, NULL, 25),
(22, 4, 24, 7, NULL, NULL, 25),
(23, 4, 25, 8, NULL, NULL, 25),
(24, 4, 26, 9, NULL, NULL, 25),
(25, 5, 7, 1, NULL, NULL, 0),
(26, 5, 27, 2, NULL, NULL, 25),
(27, 5, 29, 3, NULL, NULL, 25),
(28, 5, 28, 4, NULL, NULL, 25),
(29, 6, 8, 1, NULL, NULL, 0),
(30, 6, 30, 2, NULL, NULL, 25),
(31, 6, 31, 3, NULL, NULL, 25),
(32, 6, 32, 4, NULL, NULL, 25),
(33, 7, 33, 1, NULL, NULL, 0),
(34, 7, 34, 2, NULL, NULL, 25),
(35, 7, 35, 3, NULL, NULL, 25),
(36, 8, 36, 1, NULL, NULL, 0),
(37, 8, 37, 2, NULL, NULL, 25),
(38, 8, 38, 3, NULL, NULL, 25),
(39, 8, 39, 4, NULL, NULL, 25);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `email` varchar(190) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `preferred_language` varchar(5) DEFAULT 'en',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`favorite_id`),
  ADD UNIQUE KEY `unique_favorite` (`user_id`,`place_id`),
  ADD KEY `place_id` (`place_id`);

--
-- Indexes for table `governorates`
--
ALTER TABLE `governorates`
  ADD PRIMARY KEY (`governorate_id`);

--
-- Indexes for table `opening_hours`
--
ALTER TABLE `opening_hours`
  ADD PRIMARY KEY (`hours_id`),
  ADD KEY `place_id` (`place_id`);

--
-- Indexes for table `place_images`
--
ALTER TABLE `place_images`
  ADD PRIMARY KEY (`image_id`),
  ADD KEY `place_id` (`place_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `place_id` (`place_id`);

--
-- Indexes for table `tourist_places`
--
ALTER TABLE `tourist_places`
  ADD PRIMARY KEY (`place_id`),
  ADD KEY `governorate_id` (`governorate_id`);

--
-- Indexes for table `trip_plans`
--
ALTER TABLE `trip_plans`
  ADD PRIMARY KEY (`trip_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `governorate_id` (`governorate_id`);

--
-- Indexes for table `trip_stops`
--
ALTER TABLE `trip_stops`
  ADD PRIMARY KEY (`stop_id`),
  ADD KEY `trip_id` (`trip_id`),
  ADD KEY `place_id` (`place_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `favorites`
--
ALTER TABLE `favorites`
  MODIFY `favorite_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `governorates`
--
ALTER TABLE `governorates`
  MODIFY `governorate_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `opening_hours`
--
ALTER TABLE `opening_hours`
  MODIFY `hours_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=274;

--
-- AUTO_INCREMENT for table `place_images`
--
ALTER TABLE `place_images`
  MODIFY `image_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tourist_places`
--
ALTER TABLE `tourist_places`
  MODIFY `place_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `trip_plans`
--
ALTER TABLE `trip_plans`
  MODIFY `trip_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `trip_stops`
--
ALTER TABLE `trip_stops`
  MODIFY `stop_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`place_id`) REFERENCES `tourist_places` (`place_id`) ON DELETE CASCADE;

--
-- Constraints for table `opening_hours`
--
ALTER TABLE `opening_hours`
  ADD CONSTRAINT `opening_hours_ibfk_1` FOREIGN KEY (`place_id`) REFERENCES `tourist_places` (`place_id`) ON DELETE CASCADE;

--
-- Constraints for table `place_images`
--
ALTER TABLE `place_images`
  ADD CONSTRAINT `place_images_ibfk_1` FOREIGN KEY (`place_id`) REFERENCES `tourist_places` (`place_id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`place_id`) REFERENCES `tourist_places` (`place_id`) ON DELETE CASCADE;

--
-- Constraints for table `tourist_places`
--
ALTER TABLE `tourist_places`
  ADD CONSTRAINT `tourist_places_ibfk_1` FOREIGN KEY (`governorate_id`) REFERENCES `governorates` (`governorate_id`);

--
-- Constraints for table `trip_plans`
--
ALTER TABLE `trip_plans`
  ADD CONSTRAINT `trip_plans_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `trip_plans_ibfk_2` FOREIGN KEY (`governorate_id`) REFERENCES `governorates` (`governorate_id`);

--
-- Constraints for table `trip_stops`
--
ALTER TABLE `trip_stops`
  ADD CONSTRAINT `trip_stops_ibfk_1` FOREIGN KEY (`trip_id`) REFERENCES `trip_plans` (`trip_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `trip_stops_ibfk_2` FOREIGN KEY (`place_id`) REFERENCES `tourist_places` (`place_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
