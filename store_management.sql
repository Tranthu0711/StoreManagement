-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 26, 2025 lúc 09:20 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `store_management`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `is_active`) VALUES
(1, 'Đồ uống', 1),
(2, 'Bánh kẹo', 1),
(3, 'Gia vị', 1),
(4, 'Đồ gia dụng', 1),
(5, 'Mỹ phẩm', 1),
(6, 'Mì, bún', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `customers`
--

INSERT INTO `customers` (`customer_id`, `customer_name`, `phone`, `email`, `address`, `created_at`, `is_active`) VALUES
(1, 'Khách hàng 1', '0909000001', 'kh1@mail.com', 'Địa chỉ 1', '2025-10-31 03:19:59', 1),
(2, 'Khách hàng 2', '0909000002', 'kh2@mail.com', 'Địa chỉ 2', '2025-10-31 03:19:59', 0),
(3, 'Khách hàng 3', '0909000003', 'kh3@mail.com', 'Địa chỉ 3', '2025-10-31 03:19:59', 1),
(4, 'Khách hàng 4', '0909000004', 'kh4@mail.com', 'Địa chỉ 4', '2025-10-31 03:19:59', 1),
(5, 'Khách hàng 5', '0909000005', 'kh5@mail.com', 'Địa chỉ 5', '2025-10-31 03:19:59', 1),
(6, 'Khách hàng 6', '0909000006', 'kh6@mail.com', 'Địa chỉ 6', '2025-10-31 03:19:59', 1),
(7, 'Khách hàng 7', '0909000007', 'kh7@mail.com', 'Địa chỉ 7', '2025-10-31 03:19:59', 1),
(8, 'Khách hàng 8', '0909000008', 'kh8@mail.com', 'Địa chỉ 8', '2025-10-31 03:19:59', 1),
(9, 'Khách hàng 9', '0909000009', 'kh9@mail.com', 'Địa chỉ 9', '2025-10-31 03:19:59', 1),
(10, 'Khách hàng 10', '0909000010', 'kh10@mail.com', 'Địa chỉ 10', '2025-10-31 03:19:59', 1),
(11, 'Khách hàng 11', '0909000011', 'kh11@mail.com', 'Địa chỉ 11', '2025-10-31 03:19:59', 1),
(12, 'Khách hàng 12', '0909000012', 'kh12@mail.com', 'Địa chỉ 12', '2025-10-31 03:19:59', 1),
(13, 'Khách hàng 13', '0909000013', 'kh13@mail.com', 'Địa chỉ 13', '2025-10-31 03:19:59', 1),
(14, 'Khách hàng 14', '0909000014', 'kh14@mail.com', 'Địa chỉ 14', '2025-10-31 03:19:59', 1),
(15, 'Khách hàng 15', '0909000015', 'kh15@mail.com', 'Địa chỉ 15', '2025-10-31 03:19:59', 1),
(16, 'Khách hàng 16', '0909000016', 'kh16@mail.com', 'Địa chỉ 16', '2025-10-31 03:19:59', 1),
(17, 'Khách hàng 17', '0909000017', 'kh17@mail.com', 'Địa chỉ 17', '2025-10-31 03:19:59', 1),
(18, 'Khách hàng 18', '0909000018', 'kh18@mail.com', 'Địa chỉ 18', '2025-10-31 03:19:59', 1),
(19, 'Khách hàng 19', '0909000019', 'kh19@mail.com', 'Địa chỉ 19', '2025-10-31 03:19:59', 1),
(20, 'Khách hàng 20', '0909000020', 'kh20@mail.com', 'Địa chỉ 20', '2025-10-31 03:19:59', 1),
(21, 'KH_0975378525', '0975378525', NULL, NULL, '2025-12-26 08:00:44', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `inventory`
--

CREATE TABLE `inventory` (
  `inventory_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `inventory`
--

INSERT INTO `inventory` (`inventory_id`, `product_id`, `quantity`, `updated_at`) VALUES
(1, 1, 24, '2025-12-26 07:59:05'),
(2, 2, 169, '2025-12-25 08:20:29'),
(3, 3, 75, '2025-12-26 08:03:03'),
(4, 4, 164, '2025-12-26 08:03:59'),
(5, 5, 90, '2025-12-25 08:20:29'),
(6, 6, 105, '2025-12-25 08:20:29'),
(7, 7, 125, '2025-12-25 08:20:29'),
(8, 8, 37, '2025-12-25 08:20:29'),
(9, 9, 74, '2025-12-25 08:20:29'),
(10, 10, 149, '2025-12-25 08:20:29'),
(11, 11, 69, '2025-12-25 08:20:29'),
(12, 12, 23, '2025-12-25 08:20:29'),
(13, 13, 46, '2025-12-25 08:20:29'),
(14, 14, 144, '2025-12-25 08:20:29'),
(15, 15, 134, '2025-12-25 08:20:29'),
(16, 16, 182, '2025-12-25 08:20:29'),
(17, 17, 99, '2025-12-25 08:20:29'),
(18, 18, 72, '2025-12-25 08:20:29'),
(19, 19, 128, '2025-12-25 08:20:29'),
(20, 20, 123, '2025-12-25 08:20:29'),
(21, 21, 155, '2025-12-25 08:20:29'),
(22, 22, 78, '2025-12-25 08:20:29'),
(23, 23, 166, '2025-12-25 08:20:29'),
(24, 24, 117, '2025-12-25 08:20:29'),
(25, 25, 168, '2025-12-25 08:20:29'),
(26, 26, 197, '2025-12-25 08:20:29'),
(27, 27, 36, '2025-12-25 08:20:29'),
(28, 28, 145, '2025-12-25 08:20:29'),
(29, 29, 61, '2025-12-25 08:20:29'),
(30, 30, 139, '2025-12-25 08:20:29'),
(31, 31, 47, '2025-12-25 08:20:29'),
(32, 32, 154, '2025-12-25 08:20:29'),
(33, 33, 194, '2025-12-25 08:20:29'),
(34, 34, 41, '2025-12-25 08:20:29'),
(35, 35, 154, '2025-12-25 08:20:29'),
(36, 36, 71, '2025-12-25 08:20:29'),
(37, 37, 49, '2025-12-25 08:20:29'),
(38, 38, 165, '2025-12-25 08:20:29'),
(39, 39, 73, '2025-12-25 08:20:29'),
(40, 40, 176, '2025-12-25 08:20:29'),
(41, 41, 41, '2025-12-25 08:20:29'),
(42, 42, 34, '2025-12-25 08:20:29'),
(43, 43, 175, '2025-12-25 08:20:29'),
(44, 44, 59, '2025-12-25 08:20:29'),
(45, 45, 198, '2025-12-25 08:20:29'),
(46, 46, 106, '2025-12-25 08:20:29'),
(47, 47, 99, '2025-12-25 08:20:29'),
(48, 48, 55, '2025-12-25 08:20:29'),
(49, 49, 62, '2025-12-25 08:20:29'),
(50, 50, 33, '2025-12-25 08:20:29');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `promo_id` int(11) DEFAULT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('pending','paid','canceled') DEFAULT 'pending',
  `total_amount` decimal(10,2) DEFAULT 0.00,
  `discount_amount` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`order_id`, `customer_id`, `user_id`, `promo_id`, `order_date`, `status`, `total_amount`, `discount_amount`) VALUES
(1, 5, 3, 5, '2025-12-25 08:20:29', 'paid', 1292330.00, 100000.00),
(2, 17, 3, NULL, '2025-12-25 08:20:29', 'paid', 1731608.00, 0.00),
(3, 8, 3, NULL, '2025-12-25 08:20:29', 'paid', 720782.00, 0.00),
(4, 20, 3, 5, '2025-12-25 08:20:29', 'paid', 21686.00, 21686.00),
(5, 1, 2, NULL, '2025-12-25 08:20:29', 'paid', 94180.00, 0.00),
(6, 5, 3, 2, '2025-12-25 08:20:29', 'paid', 3888671.00, 100000.00),
(7, 9, 3, 4, '2025-12-25 08:20:29', 'paid', 512594.00, 102518.80),
(8, 11, 3, 3, '2025-12-25 08:20:29', 'paid', 1715029.00, 171502.90),
(9, 11, 3, NULL, '2025-12-25 08:20:29', 'paid', 2484051.00, 0.00),
(10, 11, 3, 2, '2025-12-25 08:20:29', 'paid', 1070239.00, 100000.00),
(11, 20, 3, NULL, '2025-12-25 08:20:29', 'paid', 1532741.00, 0.00),
(12, 10, 2, NULL, '2025-12-25 08:20:29', 'paid', 1785354.00, 0.00),
(13, 10, 3, 2, '2025-12-25 08:20:29', 'paid', 1588276.00, 100000.00),
(14, 6, 2, 2, '2025-12-25 08:20:29', 'paid', 2896096.00, 50000.00),
(15, 10, 2, 3, '2025-12-25 08:20:29', 'paid', 186000.00, 27900.00),
(16, 10, 2, 5, '2025-12-25 08:20:29', 'paid', 1024090.00, 50000.00),
(17, 19, 3, NULL, '2025-12-25 08:20:29', 'paid', 467148.00, 0.00),
(18, 10, 2, NULL, '2025-12-25 08:20:29', 'paid', 394342.00, 0.00),
(19, 8, 3, 4, '2025-12-25 08:20:29', 'paid', 1965637.00, 294845.55),
(20, 3, 3, NULL, '2025-12-25 08:20:29', 'paid', 2889813.00, 0.00),
(21, 9, 2, NULL, '2025-12-25 08:20:29', 'paid', 2288406.00, 0.00),
(22, 17, 3, NULL, '2025-12-25 08:20:29', 'paid', 331008.00, 0.00),
(23, 6, 3, 1, '2025-12-25 08:20:29', 'paid', 2154851.00, 323227.65),
(24, 1, 3, 1, '2025-12-25 08:20:29', 'paid', 1138686.00, 170802.90),
(25, 2, 2, 5, '2025-12-25 08:20:29', 'paid', 393847.00, 100000.00),
(26, 15, 3, 1, '2025-12-25 08:20:29', 'paid', 260658.00, 52131.60),
(27, 4, 2, NULL, '2025-12-25 08:20:29', 'paid', 933199.00, 0.00),
(28, 16, 2, NULL, '2025-12-25 08:20:29', 'paid', 2609123.00, 0.00),
(29, 4, 3, 4, '2025-12-25 08:20:29', 'paid', 2406292.00, 481258.40),
(30, 1, 3, NULL, '2025-12-25 08:20:29', 'paid', 2912134.00, 0.00),
(31, 1, 2, 2, '2025-12-26 07:59:04', 'paid', 264838.00, 50000.00),
(32, 21, 2, NULL, '2025-12-26 08:00:46', 'paid', 767395.00, 0.00),
(33, 5, 2, 2, '2025-12-26 08:03:03', 'paid', 365725.00, 50000.00),
(34, 7, 2, 5, '2025-12-26 08:03:59', 'paid', 1306680.00, 100000.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `order_id`, `product_id`, `quantity`, `price`, `subtotal`) VALUES
(1, 1, 23, 2, 31265.00, 62530.00),
(2, 1, 5, 2, 205683.00, 411366.00),
(3, 1, 47, 1, 477948.00, 477948.00),
(4, 1, 25, 2, 170243.00, 340486.00),
(5, 2, 39, 1, 447059.00, 447059.00),
(6, 2, 14, 1, 51108.00, 51108.00),
(7, 2, 46, 3, 411147.00, 1233441.00),
(8, 3, 18, 3, 202167.00, 606501.00),
(9, 3, 34, 1, 44219.00, 44219.00),
(10, 3, 26, 3, 23354.00, 70062.00),
(11, 4, 24, 2, 10843.00, 21686.00),
(12, 5, 9, 1, 94180.00, 94180.00),
(13, 6, 18, 3, 186886.00, 560658.00),
(14, 6, 22, 2, 199267.00, 398534.00),
(15, 6, 42, 3, 215726.00, 647178.00),
(16, 6, 17, 3, 474268.00, 1422804.00),
(17, 6, 20, 3, 286499.00, 859497.00),
(18, 7, 8, 2, 256297.00, 512594.00),
(19, 8, 42, 1, 355116.00, 355116.00),
(20, 8, 43, 2, 129224.00, 258448.00),
(21, 8, 31, 3, 367155.00, 1101465.00),
(22, 9, 17, 2, 48755.00, 97510.00),
(23, 9, 12, 2, 381904.00, 763808.00),
(24, 9, 43, 2, 167445.00, 334890.00),
(25, 9, 19, 3, 429281.00, 1287843.00),
(26, 10, 25, 1, 232635.00, 232635.00),
(27, 10, 1, 2, 245362.00, 490724.00),
(28, 10, 23, 2, 127233.00, 254466.00),
(29, 10, 49, 2, 46207.00, 92414.00),
(30, 11, 3, 2, 347879.00, 695758.00),
(31, 11, 23, 3, 130215.00, 390645.00),
(32, 11, 4, 1, 64761.00, 64761.00),
(33, 11, 33, 1, 240159.00, 240159.00),
(34, 11, 7, 1, 141418.00, 141418.00),
(35, 12, 40, 2, 455428.00, 910856.00),
(36, 12, 46, 2, 75412.00, 150824.00),
(37, 12, 34, 2, 189856.00, 379712.00),
(38, 12, 25, 3, 114654.00, 343962.00),
(39, 13, 24, 2, 143251.00, 286502.00),
(40, 13, 23, 2, 381347.00, 762694.00),
(41, 13, 18, 2, 179146.00, 358292.00),
(42, 13, 9, 2, 90394.00, 180788.00),
(43, 14, 24, 2, 327016.00, 654032.00),
(44, 14, 2, 1, 403478.00, 403478.00),
(45, 14, 27, 3, 404474.00, 1213422.00),
(46, 14, 4, 2, 312582.00, 625164.00),
(47, 15, 18, 1, 105328.00, 105328.00),
(48, 15, 27, 2, 17303.00, 34606.00),
(49, 15, 50, 2, 23033.00, 46066.00),
(50, 16, 15, 1, 43160.00, 43160.00),
(51, 16, 16, 2, 18541.00, 37082.00),
(52, 16, 44, 1, 492698.00, 492698.00),
(53, 16, 41, 1, 451150.00, 451150.00),
(54, 17, 42, 1, 467148.00, 467148.00),
(55, 18, 30, 1, 64334.00, 64334.00),
(56, 18, 11, 1, 178454.00, 178454.00),
(57, 18, 20, 3, 50518.00, 151554.00),
(58, 19, 16, 1, 89280.00, 89280.00),
(59, 19, 23, 3, 404655.00, 1213965.00),
(60, 19, 11, 2, 331196.00, 662392.00),
(61, 20, 49, 1, 367325.00, 367325.00),
(62, 20, 32, 2, 264392.00, 528784.00),
(63, 20, 19, 3, 345903.00, 1037709.00),
(64, 20, 17, 2, 392028.00, 784056.00),
(65, 20, 19, 1, 171939.00, 171939.00),
(66, 21, 11, 3, 227666.00, 682998.00),
(67, 21, 25, 2, 436122.00, 872244.00),
(68, 21, 48, 1, 340400.00, 340400.00),
(69, 21, 10, 2, 58482.00, 116964.00),
(70, 21, 4, 2, 137900.00, 275800.00),
(71, 22, 40, 2, 165504.00, 331008.00),
(72, 23, 1, 2, 296698.00, 593396.00),
(73, 23, 16, 3, 384657.00, 1153971.00),
(74, 23, 40, 3, 135828.00, 407484.00),
(75, 24, 3, 3, 379562.00, 1138686.00),
(76, 25, 9, 1, 22063.00, 22063.00),
(77, 25, 16, 2, 185892.00, 371784.00),
(78, 26, 47, 2, 130329.00, 260658.00),
(79, 27, 37, 1, 448581.00, 448581.00),
(80, 27, 23, 1, 484618.00, 484618.00),
(81, 28, 20, 3, 357837.00, 1073511.00),
(82, 28, 34, 1, 161219.00, 161219.00),
(83, 28, 1, 3, 458131.00, 1374393.00),
(84, 29, 28, 1, 485514.00, 485514.00),
(85, 29, 7, 3, 487044.00, 1461132.00),
(86, 29, 42, 1, 235885.00, 235885.00),
(87, 29, 38, 1, 223761.00, 223761.00),
(88, 30, 25, 1, 426943.00, 426943.00),
(89, 30, 11, 3, 130209.00, 390627.00),
(90, 30, 5, 2, 73116.00, 146232.00),
(91, 30, 46, 2, 272220.00, 544440.00),
(92, 30, 23, 3, 467964.00, 1403892.00),
(93, 31, 1, 1, 314838.00, 314838.00),
(94, 32, 3, 1, 415725.00, 415725.00),
(95, 32, 4, 1, 351670.00, 351670.00),
(96, 33, 3, 1, 415725.00, 415725.00),
(97, 34, 4, 4, 351670.00, 1406680.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` enum('cash','card','bank_transfer','e-wallet') DEFAULT 'cash',
  `payment_date` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `payments`
--

INSERT INTO `payments` (`payment_id`, `order_id`, `amount`, `payment_method`, `payment_date`) VALUES
(1, 1, 1192330.00, 'cash', '2025-12-25 08:20:29'),
(2, 2, 1731608.00, 'e-wallet', '2025-12-25 08:20:29'),
(3, 3, 720782.00, 'e-wallet', '2025-12-25 08:20:29'),
(4, 4, 0.00, 'card', '2025-12-25 08:20:29'),
(5, 5, 94180.00, 'cash', '2025-12-25 08:20:29'),
(6, 6, 3788671.00, 'cash', '2025-12-25 08:20:29'),
(7, 7, 410075.20, 'e-wallet', '2025-12-25 08:20:29'),
(8, 8, 1543526.10, 'cash', '2025-12-25 08:20:29'),
(9, 9, 2484051.00, 'cash', '2025-12-25 08:20:29'),
(10, 10, 970239.00, 'card', '2025-12-25 08:20:29'),
(11, 11, 1532741.00, 'e-wallet', '2025-12-25 08:20:29'),
(12, 12, 1785354.00, 'card', '2025-12-25 08:20:29'),
(13, 13, 1488276.00, 'card', '2025-12-25 08:20:29'),
(14, 14, 2846096.00, 'cash', '2025-12-25 08:20:29'),
(15, 15, 158100.00, 'card', '2025-12-25 08:20:29'),
(16, 16, 974090.00, 'cash', '2025-12-25 08:20:29'),
(17, 17, 467148.00, 'cash', '2025-12-25 08:20:29'),
(18, 18, 394342.00, 'e-wallet', '2025-12-25 08:20:29'),
(19, 19, 1670791.45, 'card', '2025-12-25 08:20:29'),
(20, 20, 2889813.00, 'card', '2025-12-25 08:20:29'),
(21, 21, 2288406.00, 'cash', '2025-12-25 08:20:29'),
(22, 22, 331008.00, 'e-wallet', '2025-12-25 08:20:29'),
(23, 23, 1831623.35, 'cash', '2025-12-25 08:20:29'),
(24, 24, 967883.10, 'e-wallet', '2025-12-25 08:20:29'),
(25, 25, 293847.00, 'cash', '2025-12-25 08:20:29'),
(26, 26, 208526.40, 'cash', '2025-12-25 08:20:29'),
(27, 27, 933199.00, 'cash', '2025-12-25 08:20:29'),
(28, 28, 2609123.00, 'card', '2025-12-25 08:20:29'),
(29, 29, 1925033.60, 'cash', '2025-12-25 08:20:29'),
(30, 30, 2912134.00, 'card', '2025-12-25 08:20:29');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `product_name` varchar(100) NOT NULL,
  `image_url` mediumtext DEFAULT NULL,
  `barcode` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `unit` varchar(20) DEFAULT 'pcs',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`product_id`, `category_id`, `supplier_id`, `product_name`, `image_url`, `barcode`, `price`, `unit`, `created_at`, `is_active`) VALUES
(1, 1, 1, 'Coca Cola lon', '/images/products/1.png', '8900000000001', 314838.00, 'lon', '2025-10-31 03:19:59', 1),
(2, 1, 3, 'Pepsi lon', '/images/products/2.png', '8900000000002', 114807.00, 'lon', '2025-10-31 03:19:59', 1),
(3, 1, 3, 'Trà Xanh 0 độ', '/images/products/3.png', '8900000000003', 415725.00, 'chai', '2025-10-31 03:19:59', 1),
(4, 1, 1, 'Sting dâu', '/images/products/4.png', '8900000000004', 351670.00, 'lon', '2025-10-31 03:19:59', 1),
(5, 1, 2, 'Red Bull', '/images/products/5.png', '8900000000005', 402179.00, 'lon', '2025-10-31 03:19:59', 1),
(6, 2, 2, 'Bánh Oreo', '/images/products/6.png', '8900000000006', 209283.00, 'cái', '2025-10-31 03:19:59', 1),
(7, 2, 3, 'Bánh Chocopie', '/images/products/7.png', '8900000000007', 212528.00, 'hộp', '2025-10-31 03:19:59', 1),
(8, 2, 2, 'Kẹo Alpenliebe', '/images/products/8.png', '8900000000008', 34313.00, 'bịch', '2025-10-31 03:19:59', 1),
(9, 2, 1, 'Kẹo bạc hà', '/images/products/9.png', '8900000000009', 316289.00, 'bịch', '2025-10-31 03:19:59', 1),
(10, 2, 2, 'Socola KitKat', '/images/products/10.png', '8900000000010', 139959.00, 'cái', '2025-10-31 03:19:59', 1),
(11, 3, 1, 'Nước mắm Nam Ngư', '/images/products/11.png', '8900000000011', 51792.00, 'chai', '2025-10-31 03:19:59', 1),
(12, 3, 2, 'Nước tương Maggi', '/images/products/12.png', '8900000000012', 462539.00, 'chai', '2025-10-31 03:19:59', 1),
(13, 3, 3, 'Muối i-ốt', '/images/products/13.png', '8900000000013', 173302.00, 'bịch', '2025-10-31 03:19:59', 1),
(14, 3, 1, 'Bột ngọt Ajinomoto', '/images/products/14.png', '8900000000014', 443069.00, 'bịch', '2025-10-31 03:19:59', 1),
(15, 3, 2, 'Dầu ăn Tường An', '/images/products/15.png', '8900000000015', 281354.00, 'chai', '2025-10-31 03:19:59', 1),
(16, 4, 1, 'Nồi cơm điện', '/images/products/16.png', '8900000000016', 405347.00, 'cái', '2025-10-31 03:19:59', 1),
(17, 4, 3, 'Ấm siêu tốc', '/images/products/17.png', '8900000000017', 113087.00, 'cái', '2025-10-31 03:19:59', 1),
(18, 4, 2, 'Quạt máy', '/images/products/18.png', '8900000000018', 69968.00, 'cái', '2025-10-31 03:19:59', 1),
(19, 4, 1, 'Bếp gas mini', '/images/products/19.png', '8900000000019', 416845.00, 'cái', '2025-10-31 03:19:59', 1),
(20, 4, 3, 'Máy xay sinh tố', '/images/products/20.png', '8900000000020', 334564.00, 'cái', '2025-10-31 03:19:59', 1),
(21, 5, 1, 'Sữa rửa mặt Hazeline', '/images/products/21.png', '8900000000021', 188475.00, 'tuýp', '2025-10-31 03:19:59', 1),
(22, 5, 1, 'Kem dưỡng da Pond\'s', '/images/products/22.png', '8900000000022', 413840.00, 'hộp', '2025-10-31 03:19:59', 1),
(23, 5, 3, 'Dầu gội Sunsilk', '/images/products/23.png', '8900000000023', 158950.00, 'chai', '2025-10-31 03:19:59', 1),
(24, 5, 2, 'Sữa tắm Dove', '/images/products/24.png', '8900000000024', 336928.00, 'chai', '2025-10-31 03:19:59', 1),
(25, 5, 1, 'Nước hoa Romano', '/images/products/25.png', '8900000000025', 352508.00, 'chai', '2025-10-31 03:19:59', 1),
(26, 1, 1, 'Cà phê G7', '/images/products/26.png', '8900000000026', 201228.00, 'hộp', '2025-10-31 03:19:59', 1),
(27, 1, 1, 'Trà Lipton', '/images/products/27.png', '8900000000027', 38039.00, 'hộp', '2025-10-31 03:19:59', 1),
(28, 1, 3, 'Sữa Vinamilk', '/images/products/28.png', '8900000000028', 252845.00, 'bịch', '2025-10-31 03:19:59', 1),
(29, 1, 1, 'Sữa TH True Milk', '/images/products/29.png', '8900000000029', 35278.00, 'hộp', '2025-10-31 03:19:59', 1),
(30, 1, 2, 'Nước suối Lavie', '/images/products/30.png', '8900000000030', 331637.00, 'chai', '2025-10-31 03:19:59', 1),
(31, 5, 3, 'Khăn giấy Tempo', '/images/products/31.png', '8900000000031', 102525.00, 'cái', '2025-10-31 03:19:59', 1),
(32, 5, 3, 'Giấy vệ sinh Pulppy', '/images/products/32.png', '8900000000032', 495429.00, 'cái', '2025-10-31 03:19:59', 1),
(33, 4, 2, 'Bình nước Lock&Lock', '/images/products/33.png', '8900000000033', 354771.00, 'cái', '2025-10-31 03:19:59', 1),
(34, 4, 1, 'Hộp nhựa Tupperware', '/images/products/34.png', '8900000000034', 297415.00, 'cái', '2025-10-31 03:19:59', 1),
(35, 4, 3, 'Dao Inox', '/images/products/35.png', '8900000000035', 47523.00, 'cái', '2025-10-31 03:19:59', 1),
(36, 5, 1, 'Bàn chải Colgate', '/images/products/36.png', '8900000000036', 136417.00, 'hộp', '2025-10-31 03:19:59', 1),
(37, 5, 2, 'Kem đánh răng P/S', '/images/products/37.png', '8900000000037', 93713.00, 'hộp', '2025-10-31 03:19:59', 1),
(38, 5, 3, 'Nước súc miệng Listerine', '/images/products/38.png', '8900000000038', 223906.00, 'chai', '2025-10-31 03:19:59', 1),
(39, 5, 2, 'Bông tẩy trang', '/images/products/39.png', '8900000000039', 317819.00, 'bịch', '2025-10-31 03:19:59', 1),
(40, 5, 1, 'Khẩu trang 3M', '/images/products/40.png', '8900000000040', 464252.00, 'hộp', '2025-10-31 03:19:59', 1),
(41, 2, 1, 'Bánh mì sandwich', '/images/products/41.png', '8900000000041', 279350.00, 'bịch', '2025-10-31 03:19:59', 1),
(42, 6, 2, 'Mì gói Hảo Hảo', '/images/products/42.png', '8900000000042', 9413.00, 'gói', '2025-10-31 03:19:59', 1),
(43, 6, 2, 'Mì Omachi', '/images/products/43.png', '8900000000043', 26616.00, 'gói', '2025-10-31 03:19:59', 1),
(44, 6, 2, 'Bún khô', '/images/products/44.png', '8900000000044', 350911.00, 'gói', '2025-10-31 03:19:59', 1),
(45, 6, 1, 'Phở ăn liền', '/images/products/45.png', '8900000000045', 407779.00, 'gói', '2025-10-31 03:19:59', 1),
(46, 1, 1, 'Nước ngọt Sprite', '/images/products/46.png', '8900000000046', 230083.00, 'lon', '2025-10-31 03:19:59', 1),
(47, 1, 3, 'Trà sữa đóng chai', '/images/products/47.png', '8900000000047', 15130.00, 'chai', '2025-10-31 03:19:59', 1),
(48, 2, 3, 'Snack Oishi', '/images/products/48.png', '8900000000048', 43415.00, 'bịch', '2025-10-31 03:19:59', 1),
(49, 2, 2, 'Snack Lay\'s', '/images/products/49.png', '8900000000049', 83536.00, 'bịch', '2025-10-31 03:19:59', 1),
(50, 2, 2, 'Kẹo dẻo Haribo', '/images/products/50.png', '8900000000050', 328680.00, 'bịch', '2025-10-31 03:19:59', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `promotions`
--

CREATE TABLE `promotions` (
  `promo_id` int(11) NOT NULL,
  `promo_code` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `discount_type` enum('percent','fixed') NOT NULL,
  `discount_value` decimal(10,2) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `min_order_amount` decimal(10,2) DEFAULT 0.00,
  `usage_limit` int(11) DEFAULT 0,
  `used_count` int(11) DEFAULT 0,
  `status` enum('active','inactive') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `promotions`
--

INSERT INTO `promotions` (`promo_id`, `promo_code`, `description`, `discount_type`, `discount_value`, `start_date`, `end_date`, `min_order_amount`, `usage_limit`, `used_count`, `status`) VALUES
(1, 'SALE10', 'Giảm 10% cho mọi đơn hàng', 'percent', 10.00, '2025-01-01', '2025-12-31', 0.00, 0, 0, 'active'),
(2, 'FREESHIP50K', 'Giảm 50,000 cho đơn từ 300,000 trở lên', 'fixed', 50000.00, '2025-03-01', '2025-12-31', 300000.00, 500, 2, 'active'),
(3, 'NEWUSER', 'Giảm 20% cho khách hàng mới', 'percent', 20.00, '2025-01-01', '2025-06-30', 0.00, 1, 0, 'active'),
(4, 'SUMMER15', 'Giảm 15% mùa hè', 'percent', 15.00, '2025-06-01', '2025-08-31', 50000.00, 1000, 0, 'active'),
(5, 'VIP100K', 'Giảm 100,000 cho đơn từ 1 triệu', 'fixed', 100000.00, '2025-01-01', '2025-12-31', 1000000.00, 200, 1, 'active');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `suppliers`
--

CREATE TABLE `suppliers` (
  `supplier_id` int(11) NOT NULL,
  `supplier_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `suppliers`
--

INSERT INTO `suppliers` (`supplier_id`, `supplier_name`, `phone`, `email`, `address`, `is_active`) VALUES
(1, 'Công ty ABC', '0909123456', 'abc@gmail.com', 'Hà Nội', 1),
(2, 'Công ty XYZ', '0912123456', 'xyz@gmail.com', 'TP HCM', 1),
(3, 'Công ty 123', '0933123456', '123@gmail.com', 'Đà Nẵng', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `role` enum('admin','staff') DEFAULT 'staff',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `full_name`, `role`, `created_at`, `is_active`) VALUES
(1, 'admin', '$2a$11$vW9AFTYHjKXVd1O2Ob8GqucF6EcVPHjaD.Vl1e33p6SoZ0/i9cidC', 'Quản trị viên', 'admin', '2025-10-31 03:19:59', 1),
(2, 'staff01', '$2a$11$uwTYEcyB5VRzr/Xi0RiQoO3DEsQJEssbZ5CQuuLaKNlWrdJ3HxPK6', 'Nguyễn Văn A', 'staff', '2025-10-31 03:19:59', 1),
(3, 'staff02', '$2a$11$9t0Ak5M9uOKxg6nbnqNaeupM..5bW71KkNIe0zMF/Qa9K2M4q2K.a', 'Lê Thị Ba', 'staff', '2025-10-31 03:19:59', 1),
(4, 'admin2', '$2a$11$GHY4P5uPapevHaS4V5Iare5SHwPbQctjRa2KlSp8x4S301O1nhz7u', 'Michael Jackson', 'admin', '2025-11-09 07:54:09', 1),
(5, 'staff03', '$2a$11$NB2.29BQLiMhhYf1NhcFb.WslDM62PIP.lECMr/4dBeq272JmBL0K', 'Tran Van Ca', 'staff', '2025-11-09 21:34:36', 1),
(6, 'staff04', '$2a$11$OFvgA/c6UTSB0P2hraRPJuzQSW3gxNrlO63UvawOh.jL7h9vLztuC', 'Le Van D', 'staff', '2025-11-09 22:20:43', 1);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Chỉ mục cho bảng `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`);

--
-- Chỉ mục cho bảng `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`inventory_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `promo_id` (`promo_id`);

--
-- Chỉ mục cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Chỉ mục cho bảng `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD UNIQUE KEY `barcode` (`barcode`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Chỉ mục cho bảng `promotions`
--
ALTER TABLE `promotions`
  ADD PRIMARY KEY (`promo_id`),
  ADD UNIQUE KEY `promo_code` (`promo_code`);

--
-- Chỉ mục cho bảng `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`supplier_id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT cho bảng `inventory`
--
ALTER TABLE `inventory`
  MODIFY `inventory_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT cho bảng `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT cho bảng `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT cho bảng `promotions`
--
ALTER TABLE `promotions`
  MODIFY `promo_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `supplier_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `inventory`
--
ALTER TABLE `inventory`
  ADD CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`promo_id`) REFERENCES `promotions` (`promo_id`);

--
-- Các ràng buộc cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Các ràng buộc cho bảng `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
