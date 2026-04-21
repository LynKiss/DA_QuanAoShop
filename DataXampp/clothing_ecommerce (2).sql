-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th4 21, 2026 lúc 08:43 AM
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
-- Cơ sở dữ liệu: `clothing_ecommerce`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `banners`
--

CREATE TABLE `banners` (
  `banner_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `link_url` varchar(500) DEFAULT NULL,
  `position` varchar(50) NOT NULL DEFAULT 'homepage',
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `banners`
--

INSERT INTO `banners` (`banner_id`, `title`, `image_url`, `link_url`, `position`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Summer Collection', 'https://example.com/banners/summer.jpg', '/collections/summer', 'homepage', 1, 1, '2026-04-15 01:42:29', '2026-04-15 01:42:29'),
(2, 'New Arrival Women Shirt', 'https://example.com/banners/women-shirt.jpg', '/products/ao-so-mi-nu-tay-dai-form-suong', 'homepage', 2, 1, '2026-04-15 01:42:29', '2026-04-15 01:42:29'),
(3, 'Sale Up To 30%', 'https://example.com/banners/sale30.jpg', '/sale', 'homepage', 3, 1, '2026-04-15 01:42:29', '2026-04-15 01:42:29'),
(4, 'Denim Collection', 'https://example.com/banners/denim.jpg', '/categories/quan-nam', 'category', 1, 1, '2026-04-15 01:42:29', '2026-04-15 01:42:29'),
(5, 'Hoodie Streetwear', 'https://example.com/banners/hoodie.jpg', '/products/hoodie-unisex-ni-bong', 'homepage', 4, 1, '2026-04-15 01:42:29', '2026-04-15 01:42:29');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `brands`
--

CREATE TABLE `brands` (
  `brand_id` bigint(20) UNSIGNED NOT NULL,
  `brand_name` varchar(150) NOT NULL,
  `brand_slug` varchar(180) NOT NULL,
  `logo_url` varchar(500) DEFAULT NULL,
  `brand_description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `brands`
--

INSERT INTO `brands` (`brand_id`, `brand_name`, `brand_slug`, `logo_url`, `brand_description`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Routine', 'routine', 'https://example.com/brands/routine.png', 'Thương hiệu thời trang thường ngày.', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, 'Coolmate', 'coolmate', 'https://example.com/brands/coolmate.png', 'Thời trang nam tối giản.', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, 'YODY', 'yody', 'https://example.com/brands/yody.png', 'Thời trang gia đình và basic.', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, 'SSStutter', 'ssstutter', 'https://example.com/brands/ssstutter.png', 'Phong cách hiện đại, smart casual.', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, 'Degrey', 'degrey', 'https://example.com/brands/degrey.png', 'Streetwear nội địa.', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cart_items`
--

CREATE TABLE `cart_items` (
  `cart_item_id` bigint(20) UNSIGNED NOT NULL,
  `cart_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` char(36) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price_at_added` decimal(15,2) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `cart_items`
--

INSERT INTO `cart_items` (`cart_item_id`, `cart_id`, `variant_id`, `quantity`, `price_at_added`, `created_at`, `updated_at`) VALUES
(1, 1, 'var-0001-1111-1111-1111111111111111', 1, 199000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, 2, 'var-0002-2222-2222-2222222222222222', 2, 329000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, 3, 'var-0003-3333-3333-3333333333333333', 1, 479000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, 4, 'var-0004-4444-4444-4444444444444444', 1, 350000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, 5, 'var-0005-5555-5555-5555-555555555555', 1, 430000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `category_name` varchar(150) NOT NULL,
  `category_description` text DEFAULT NULL,
  `category_slug` varchar(180) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `category_description`, `category_slug`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Áo nam', 'Các dòng áo thời trang nam.', 'ao-nam', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, 'Áo nữ', 'Các dòng áo thời trang nữ.', 'ao-nu', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, 'Quần nam', 'Các dòng quần dành cho nam.', 'quan-nam', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, 'Quần nữ', 'Các dòng quần và chân váy nữ.', 'quan-nu', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, 'Áo khoác', 'Áo khoác, blazer, hoodie, cardigan.', 'ao-khoac', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `colors`
--

CREATE TABLE `colors` (
  `color_id` bigint(20) UNSIGNED NOT NULL,
  `color_name` varchar(80) NOT NULL,
  `color_code` varchar(20) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `colors`
--

INSERT INTO `colors` (`color_id`, `color_name`, `color_code`, `created_at`, `updated_at`) VALUES
(1, 'Đen', '#000000', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, 'Trắng', '#FFFFFF', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, 'Xanh navy', '#1F2A44', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, 'Be', '#D8C3A5', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, 'Xám', '#808080', '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `comments`
--

CREATE TABLE `comments` (
  `comment_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` char(36) NOT NULL,
  `product_id` char(36) NOT NULL,
  `content` text NOT NULL,
  `rating` tinyint(4) DEFAULT NULL,
  `like_count` int(11) NOT NULL DEFAULT 0,
  `dislike_count` int(11) NOT NULL DEFAULT 0,
  `is_verified_purchase` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('visible','hidden','deleted') NOT NULL DEFAULT 'visible',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `comments`
--

INSERT INTO `comments` (`comment_id`, `user_id`, `product_id`, `content`, `rating`, `like_count`, `dislike_count`, `is_verified_purchase`, `status`, `created_at`, `updated_at`) VALUES
(1, '33333333-3333-3333-3333-333333333333', 'prd-0001-1111-1111-1111111111111111', 'Áo mặc mát, form vừa đẹp.', 5, 8, 0, 1, 'visible', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, '44444444-4444-4444-4444-444444444444', 'prd-0002-2222-2222-2222222222222222', 'Chất vải ổn, mặc đi làm phù hợp.', 4, 5, 0, 1, 'visible', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, '55555555-5555-5555-5555-555555555555', 'prd-0003-3333-3333-3333333333333333', 'Quần co giãn nhẹ, lên form ổn.', 5, 9, 1, 1, 'visible', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, '33333333-3333-3333-3333-333333333333', 'prd-0004-4444-4444-4444444444444444', 'Chân váy rủ đẹp, màu dễ phối.', 4, 4, 0, 1, 'visible', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, '44444444-4444-4444-4444-444444444444', 'prd-0005-5555-5555-5555-555555555555', 'Hoodie dày dặn, mặc rất ấm.', 5, 11, 0, 0, 'visible', '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `contacts`
--

CREATE TABLE `contacts` (
  `contact_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` char(36) DEFAULT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` enum('pending','processing','resolved','closed') NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `contacts`
--

INSERT INTO `contacts` (`contact_id`, `user_id`, `subject`, `message`, `status`, `created_at`, `updated_at`) VALUES
(1, '33333333-3333-3333-3333-333333333333', 'Tư vấn chọn size', 'Cần tư vấn chọn size áo thun cho người 65kg.', 'resolved', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, '44444444-4444-4444-4444-444444444444', 'Hỏi về phí giao hàng', 'Đơn nội thành có được miễn phí ship không?', 'processing', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, '55555555-5555-5555-5555-555555555555', 'Yêu cầu đổi size', 'Muốn đổi quần jean từ size M sang size L.', 'pending', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, '33333333-3333-3333-3333-333333333333', 'Tình trạng hoodie', 'Hoodie màu xám size L còn hàng không?', 'closed', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, '44444444-4444-4444-4444-444444444444', 'Đổi địa chỉ nhận hàng', 'Muốn cập nhật địa chỉ nhận hàng mặc định.', 'resolved', '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `coupons_usage`
--

CREATE TABLE `coupons_usage` (
  `usage_id` bigint(20) UNSIGNED NOT NULL,
  `discount_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` char(36) NOT NULL,
  `order_id` char(36) NOT NULL,
  `used_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `coupons_usage`
--

INSERT INTO `coupons_usage` (`usage_id`, `discount_id`, `user_id`, `order_id`, `used_at`) VALUES
(1, 1, '33333333-3333-3333-3333-333333333333', 'ord-0001-1111-1111-1111111111111111', '2026-02-10 08:00:00'),
(2, 4, '44444444-4444-4444-4444-444444444444', 'ord-0002-2222-2222-2222222222222222', '2026-02-11 09:00:00'),
(3, 3, '33333333-3333-3333-3333-333333333333', 'ord-0004-4444-4444-4444444444444444', '2026-02-13 11:00:00');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `delivery_methods`
--

CREATE TABLE `delivery_methods` (
  `delivery_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `base_price` decimal(15,2) NOT NULL DEFAULT 0.00,
  `min_order_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `region` varchar(150) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `delivery_methods`
--

INSERT INTO `delivery_methods` (`delivery_id`, `name`, `description`, `base_price`, `min_order_amount`, `region`, `is_active`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 'Giao hàng tiêu chuẩn', 'Giao hàng trong 2-4 ngày.', 30000.00, 0.00, 'Toàn quốc', 1, 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, 'Giao hàng nhanh', 'Giao trong 24h nội thành.', 45000.00, 0.00, 'TP Hồ Chí Minh', 1, 0, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, 'Giao liên tỉnh', 'Giao qua đơn vị vận chuyển liên tỉnh.', 35000.00, 0.00, 'Toàn quốc', 1, 0, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, 'Miễn phí đơn từ 799K', 'Miễn phí vận chuyển cho đơn hàng từ 799.000đ.', 0.00, 799000.00, 'Toàn quốc', 1, 0, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, 'Nhận tại cửa hàng', 'Đến trực tiếp cửa hàng để nhận.', 0.00, 0.00, 'Cửa hàng', 1, 0, '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `discounts`
--

CREATE TABLE `discounts` (
  `discount_id` bigint(20) UNSIGNED NOT NULL,
  `discount_code` varchar(50) NOT NULL,
  `discount_name` varchar(255) NOT NULL,
  `discount_type` enum('percent','fixed') NOT NULL DEFAULT 'percent',
  `applies_to` enum('order','category','product','brand') NOT NULL DEFAULT 'order',
  `start_at` datetime NOT NULL,
  `user_id` char(36) DEFAULT NULL,
  `discount_description` text DEFAULT NULL,
  `discount_value` decimal(15,2) NOT NULL,
  `expire_date` datetime NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `usage_limit` int(11) DEFAULT NULL,
  `used_count` int(11) NOT NULL DEFAULT 0,
  `min_order_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `max_discount_amount` decimal(15,2) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `discounts`
--

INSERT INTO `discounts` (`discount_id`, `discount_code`, `discount_name`, `discount_type`, `applies_to`, `start_at`, `user_id`, `discount_description`, `discount_value`, `expire_date`, `is_active`, `usage_limit`, `used_count`, `min_order_value`, `max_discount_amount`, `created_at`, `updated_at`) VALUES
(1, 'WELCOME10', 'Giảm 10% cho khách mới', 'percent', 'order', '2026-01-12 08:00:00', NULL, 'Giảm giá cho khách hàng lần đầu mua sắm.', 10.00, '2026-12-31 23:59:59', 1, 500, 25, 300000.00, 100000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, 'TSHIRT15', 'Giảm 15% áo thun nam', 'percent', 'category', '2026-01-12 08:05:00', NULL, 'Áp dụng cho danh mục áo nam.', 15.00, '2026-12-31 23:59:59', 1, 300, 18, 200000.00, 120000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, 'VIPFASHION', 'Giảm riêng cho khách thân thiết', 'percent', 'order', '2026-01-12 08:10:00', '33333333-3333-3333-3333-333333333333', 'Mã riêng cho khách hàng thân thiết.', 12.00, '2026-11-30 23:59:59', 1, 20, 2, 400000.00, 150000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, 'HOODIE50K', 'Giảm 50K hoodie', 'fixed', 'product', '2026-01-12 08:15:00', NULL, 'Giảm trực tiếp 50.000đ cho sản phẩm hoodie.', 50000.00, '2026-05-31 23:59:59', 1, 200, 40, 0.00, NULL, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, 'DEGREY10', 'Giảm 10% theo thương hiệu Degrey', 'percent', 'brand', '2026-01-12 08:20:00', NULL, 'Khuyến mãi cho sản phẩm thuộc thương hiệu Degrey.', 10.00, '2026-12-31 23:59:59', 1, 100, 5, 250000.00, 80000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `discount_brands`
--

CREATE TABLE `discount_brands` (
  `discount_id` bigint(20) UNSIGNED NOT NULL,
  `brand_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `discount_brands`
--

INSERT INTO `discount_brands` (`discount_id`, `brand_id`, `created_at`) VALUES
(5, 5, '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `discount_categories`
--

CREATE TABLE `discount_categories` (
  `discount_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `discount_categories`
--

INSERT INTO `discount_categories` (`discount_id`, `category_id`, `created_at`) VALUES
(2, 1, '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `discount_products`
--

CREATE TABLE `discount_products` (
  `discount_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` char(36) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `discount_products`
--

INSERT INTO `discount_products` (`discount_id`, `product_id`, `created_at`) VALUES
(4, 'prd-0005-5555-5555-5555-555555555555', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `inventory_transactions`
--

CREATE TABLE `inventory_transactions` (
  `transaction_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` char(36) NOT NULL,
  `performed_by` char(36) DEFAULT NULL,
  `transaction_type` enum('import','export','adjustment','return_in','return_out','damage') NOT NULL,
  `quantity_change` int(11) NOT NULL,
  `note` varchar(500) DEFAULT NULL,
  `related_order_id` char(36) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `inventory_transactions`
--

INSERT INTO `inventory_transactions` (`transaction_id`, `variant_id`, `performed_by`, `transaction_type`, `quantity_change`, `note`, `related_order_id`, `created_at`, `updated_at`) VALUES
(1, 'var-0001-1111-1111-1111111111111111', '22222222-2222-2222-2222-222222222222', 'import', 60, 'Nhập hàng áo thun đợt đầu.', NULL, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, 'var-0002-2222-2222-2222222222222222', '22222222-2222-2222-2222-222222222222', 'import', 40, 'Nhập hàng sơ mi nữ.', NULL, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, 'var-0003-3333-3333-3333333333333333', '22222222-2222-2222-2222-222222222222', 'export', -1, 'Xuất bán theo đơn hàng.', 'ord-0003-3333-3333-3333333333333333', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, 'var-0004-4444-4444-4444444444444444', '22222222-2222-2222-2222-222222222222', 'adjustment', 5, 'Điều chỉnh sau kiểm kho.', NULL, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, 'var-0005-5555-5555-5555-555555555555', '22222222-2222-2222-2222-222222222222', 'export', -2, 'Xuất bán theo đơn hàng.', 'ord-0004-4444-4444-4444444444444444', '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `news`
--

CREATE TABLE `news` (
  `news_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` char(36) NOT NULL,
  `title` varchar(255) NOT NULL,
  `title_image_url` varchar(500) DEFAULT NULL,
  `sub_title` varchar(255) DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `content` longtext DEFAULT NULL,
  `is_draft` tinyint(1) NOT NULL DEFAULT 1,
  `is_published` tinyint(1) NOT NULL DEFAULT 0,
  `published_at` datetime DEFAULT NULL,
  `views` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `news`
--

INSERT INTO `news` (`news_id`, `user_id`, `title`, `title_image_url`, `sub_title`, `slug`, `content`, `is_draft`, `is_published`, `published_at`, `views`, `created_at`, `updated_at`) VALUES
(1, '11111111-1111-1111-1111-111111111111', 'Cách chọn size áo thun nam chuẩn', 'https://example.com/news/news1.jpg', 'Hướng dẫn chọn size theo chiều cao và cân nặng.', 'cach-chon-size-ao-thun-nam-chuan', 'Bài viết hướng dẫn khách hàng chọn size phù hợp với vóc dáng.', 0, 1, '2026-02-01 08:00:00', 150, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, '11111111-1111-1111-1111-111111111111', '5 cách phối áo sơ mi nữ công sở', 'https://example.com/news/news2.jpg', 'Gợi ý phối đồ thanh lịch cho môi trường làm việc.', '5-cach-phoi-ao-so-mi-nu-cong-so', 'Nội dung chia sẻ các set đồ công sở dễ áp dụng.', 0, 1, '2026-02-03 08:00:00', 132, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, '22222222-2222-2222-2222-222222222222', 'Mẹo bảo quản quần jean bền màu', 'https://example.com/news/news3.jpg', 'Các lưu ý giặt và phơi quần jean đúng cách.', 'meo-bao-quan-quan-jean-ben-mau', 'Bài viết tổng hợp mẹo bảo quản denim lâu phai.', 0, 1, '2026-02-05 08:00:00', 120, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, '22222222-2222-2222-2222-222222222222', 'Xu hướng chân váy midi năm nay', 'https://example.com/news/news4.jpg', 'Những mẫu chân váy dễ mặc và đang được ưa chuộng.', 'xu-huong-chan-vay-midi-nam-nay', 'Giới thiệu các xu hướng chân váy phù hợp thời trang hiện đại.', 0, 1, '2026-02-07 08:00:00', 98, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, '11111111-1111-1111-1111-111111111111', 'Top hoodie unisex bán chạy tháng 2', 'https://example.com/news/news5.jpg', 'Thống kê các mẫu hoodie được mua nhiều nhất.', 'top-hoodie-unisex-ban-chay-thang-2', 'Bài tổng hợp hoodie bán chạy trong tháng.', 0, 1, '2026-02-10 08:00:00', 176, '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `news_comments`
--

CREATE TABLE `news_comments` (
  `comment_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` char(36) NOT NULL,
  `news_id` bigint(20) UNSIGNED NOT NULL,
  `content` text NOT NULL,
  `like_count` int(11) NOT NULL DEFAULT 0,
  `dislike_count` int(11) NOT NULL DEFAULT 0,
  `status` enum('visible','hidden','deleted') NOT NULL DEFAULT 'visible',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `news_comments`
--

INSERT INTO `news_comments` (`comment_id`, `user_id`, `news_id`, `content`, `like_count`, `dislike_count`, `status`, `created_at`, `updated_at`) VALUES
(1, '33333333-3333-3333-3333-333333333333', 1, 'Bài viết dễ hiểu, chọn size thuận tiện hơn.', 6, 0, 'visible', '2026-04-14 18:34:23', '2026-04-14 18:34:23'),
(2, '44444444-4444-4444-4444-444444444444', 2, 'Tips phối áo sơ mi khá thực tế.', 5, 0, 'visible', '2026-04-14 18:34:23', '2026-04-14 18:34:23'),
(3, '55555555-5555-5555-5555-555555555555', 3, 'Mẹo bảo quản jean hữu ích.', 4, 0, 'visible', '2026-04-14 18:34:23', '2026-04-14 18:34:23'),
(4, '33333333-3333-3333-3333-333333333333', 4, 'Xu hướng midi năm nay đẹp thật.', 7, 0, 'visible', '2026-04-14 18:34:23', '2026-04-14 18:34:23'),
(5, '44444444-4444-4444-4444-444444444444', 5, 'Danh sách hoodie bán chạy khá đúng nhu cầu.', 8, 0, 'visible', '2026-04-14 18:34:23', '2026-04-14 18:34:23');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `news_images`
--

CREATE TABLE `news_images` (
  `news_image_id` bigint(20) UNSIGNED NOT NULL,
  `news_id` bigint(20) UNSIGNED NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `news_images`
--

INSERT INTO `news_images` (`news_image_id`, `news_id`, `image_url`, `sort_order`, `created_at`) VALUES
(1, 1, 'https://example.com/news/news1-body.jpg', 1, '2026-04-14 18:34:22'),
(2, 2, 'https://example.com/news/news2-body.jpg', 1, '2026-04-14 18:34:22'),
(3, 3, 'https://example.com/news/news3-body.jpg', 1, '2026-04-14 18:34:22'),
(4, 4, 'https://example.com/news/news4-body.jpg', 1, '2026-04-14 18:34:22'),
(5, 5, 'https://example.com/news/news5-body.jpg', 1, '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `news_tags`
--

CREATE TABLE `news_tags` (
  `news_tag_id` bigint(20) UNSIGNED NOT NULL,
  `tag_name` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `news_tags`
--

INSERT INTO `news_tags` (`news_tag_id`, `tag_name`, `created_at`, `updated_at`) VALUES
(1, 'Hướng dẫn chọn size', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, 'Phối đồ', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, 'Bảo quản quần áo', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, 'Xu hướng thời trang', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, 'Tin cửa hàng', '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `news_tag_of_news`
--

CREATE TABLE `news_tag_of_news` (
  `news_id` bigint(20) UNSIGNED NOT NULL,
  `news_tag_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `news_tag_of_news`
--

INSERT INTO `news_tag_of_news` (`news_id`, `news_tag_id`, `created_at`) VALUES
(1, 1, '2026-04-14 18:34:23'),
(2, 2, '2026-04-14 18:34:23'),
(3, 3, '2026-04-14 18:34:23'),
(4, 4, '2026-04-14 18:34:23'),
(5, 5, '2026-04-14 18:34:23');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `order_id` char(36) NOT NULL,
  `user_id` char(36) NOT NULL,
  `shipping_address_id` bigint(20) UNSIGNED DEFAULT NULL,
  `delivery_id` bigint(20) UNSIGNED DEFAULT NULL,
  `discount_id` bigint(20) UNSIGNED DEFAULT NULL,
  `order_status` enum('pending','confirmed','processing','shipping','delivered','cancelled','returned') NOT NULL DEFAULT 'pending',
  `payment_method` enum('cod','bank_transfer','momo','vnpay','zalopay','paypal') NOT NULL,
  `payment_status` enum('unpaid','paid','failed','refunded') NOT NULL DEFAULT 'unpaid',
  `subtotal_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `delivery_cost` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_payment` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_quantity` int(11) NOT NULL DEFAULT 0,
  `note` varchar(1000) DEFAULT NULL,
  `full_name` varchar(150) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` varchar(500) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`order_id`, `user_id`, `shipping_address_id`, `delivery_id`, `discount_id`, `order_status`, `payment_method`, `payment_status`, `subtotal_amount`, `discount_amount`, `delivery_cost`, `total_payment`, `total_quantity`, `note`, `full_name`, `phone`, `address`, `created_at`, `updated_at`) VALUES
('ord-0001-1111-1111-1111111111111111', '33333333-3333-3333-3333-333333333333', 3, 1, 1, 'delivered', 'cod', 'paid', 199000.00, 0.00, 30000.00, 229000.00, 1, 'Giao giờ hành chính.', 'Nguyễn Minh', '0901000003', '78 Phan Xích Long, Phú Nhuận, TP Hồ Chí Minh', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('ord-0002-2222-2222-2222222222222222', '44444444-4444-4444-4444-444444444444', 4, 2, 4, 'shipping', 'momo', 'paid', 350000.00, 50000.00, 45000.00, 345000.00, 1, 'Liên hệ trước khi giao.', 'Trần Lan', '0901000004', '22 Nguyễn Thị Minh Khai, Quận 1, TP Hồ Chí Minh', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('ord-0003-3333-3333-3333333333333333', '55555555-5555-5555-5555-555555555555', 5, 3, NULL, 'confirmed', 'bank_transfer', 'paid', 479000.00, 0.00, 35000.00, 514000.00, 1, 'Đóng gói kỹ.', 'Lê Hoàng', '0901000005', '09 Cách Mạng Tháng 8, Quận 3, TP Hồ Chí Minh', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('ord-0004-4444-4444-4444444444444444', '33333333-3333-3333-3333-333333333333', 3, 4, 3, 'processing', 'vnpay', 'paid', 759000.00, 91080.00, 0.00, 667920.00, 2, 'Xuất hóa đơn điện tử.', 'Nguyễn Minh', '0901000003', '78 Phan Xích Long, Phú Nhuận, TP Hồ Chí Minh', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('ord-0005-5555-5555-5555-555555555555', '44444444-4444-4444-4444-444444444444', 4, 5, NULL, 'pending', 'cod', 'unpaid', 329000.00, 0.00, 0.00, 329000.00, 1, 'Nhận tại cửa hàng sau 17h.', 'Trần Lan', '0901000004', '22 Nguyễn Thị Minh Khai, Quận 1, TP Hồ Chí Minh', '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` char(36) NOT NULL,
  `variant_id` char(36) NOT NULL,
  `product_id` char(36) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `sku` varchar(100) NOT NULL,
  `color_name` varchar(80) NOT NULL,
  `size_name` varchar(50) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(15,2) NOT NULL,
  `line_total` decimal(15,2) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `order_id`, `variant_id`, `product_id`, `product_name`, `sku`, `color_name`, `size_name`, `quantity`, `unit_price`, `line_total`, `created_at`, `updated_at`) VALUES
(1, 'ord-0001-1111-1111-1111111111111111', 'var-0001-1111-1111-1111111111111111', 'prd-0001-1111-1111-1111111111111111', 'Áo thun basic cotton nam', 'TSHIRT-BASIC-BLK-M', 'Đen', 'M', 1, 199000.00, 199000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, 'ord-0002-2222-2222-2222222222222222', 'var-0004-4444-4444-4444444444444444', 'prd-0004-4444-4444-4444444444444444', 'Chân váy midi nữ xếp ly', 'SKIRT-MIDI-BE-FS', 'Be', 'Free Size', 1, 350000.00, 350000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, 'ord-0003-3333-3333-3333333333333333', 'var-0003-3333-3333-3333333333333333', 'prd-0003-3333-3333-3333333333333333', 'Quần jean nam slim fit xanh đậm', 'JEAN-M-SLIM-NAVY-L', 'Xanh navy', 'L', 1, 479000.00, 479000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, 'ord-0004-4444-4444-4444444444444444', 'var-0001-1111-1111-1111111111111111', 'prd-0001-1111-1111-1111111111111111', 'Áo thun basic cotton nam', 'TSHIRT-BASIC-BLK-M', 'Đen', 'M', 1, 199000.00, 199000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, 'ord-0005-5555-5555-5555-555555555555', 'var-0002-2222-2222-2222222222222222', 'prd-0002-2222-2222-2222222222222222', 'Áo sơ mi nữ tay dài form suông', 'SHIRT-W-LONG-WHT-M', 'Trắng', 'M', 1, 329000.00, 329000.00, '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_status_history`
--

CREATE TABLE `order_status_history` (
  `history_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` char(36) NOT NULL,
  `old_status` enum('pending','confirmed','processing','shipping','delivered','cancelled','returned') DEFAULT NULL,
  `new_status` enum('pending','confirmed','processing','shipping','delivered','cancelled','returned') NOT NULL,
  `changed_by` char(36) DEFAULT NULL,
  `note` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `order_status_history`
--

INSERT INTO `order_status_history` (`history_id`, `order_id`, `old_status`, `new_status`, `changed_by`, `note`, `created_at`) VALUES
(1, 'ord-0001-1111-1111-1111111111111111', NULL, 'pending', '22222222-2222-2222-2222-222222222222', 'Đơn mới tạo', '2026-02-10 08:00:00'),
(2, 'ord-0001-1111-1111-1111111111111111', 'pending', 'delivered', '22222222-2222-2222-2222-222222222222', 'Giao thành công', '2026-02-13 16:00:00'),
(3, 'ord-0002-2222-2222-2222222222222222', NULL, 'shipping', '22222222-2222-2222-2222-222222222222', 'Đang giao hàng', '2026-02-12 14:00:00'),
(4, 'ord-0003-3333-3333-3333333333333333', NULL, 'confirmed', '22222222-2222-2222-2222-222222222222', 'Đã xác nhận chuyển khoản', '2026-02-12 10:30:00'),
(5, 'ord-0004-4444-4444-4444444444444444', NULL, 'processing', '22222222-2222-2222-2222-222222222222', 'Đang xử lý đóng gói', '2026-02-13 11:15:00');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `permissions`
--

CREATE TABLE `permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `permission_key` varchar(100) NOT NULL,
  `permission_name` varchar(150) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `permissions`
--

INSERT INTO `permissions` (`permission_id`, `permission_key`, `permission_name`, `created_at`, `updated_at`) VALUES
(1, 'manage_users', 'Quản lý người dùng', '2026-04-15 01:47:25', '2026-04-15 01:47:25'),
(2, 'manage_products', 'Quản lý sản phẩm', '2026-04-15 01:47:25', '2026-04-15 01:47:25'),
(3, 'manage_orders', 'Quản lý đơn hàng', '2026-04-15 01:47:25', '2026-04-15 01:47:25'),
(4, 'manage_inventory', 'Quản lý tồn kho', '2026-04-15 01:47:25', '2026-04-15 01:47:25'),
(5, 'manage_discounts', 'Quản lý khuyến mãi', '2026-04-15 01:47:25', '2026-04-15 01:47:25'),
(6, 'manage_news', 'Quản lý bài viết', '2026-04-15 01:47:25', '2026-04-15 01:47:25'),
(7, 'manage_banners', 'Quản lý banner', '2026-04-15 01:47:25', '2026-04-15 01:47:25'),
(8, 'manage_returns', 'Quản lý đổi trả', '2026-04-15 01:47:25', '2026-04-15 01:47:25'),
(9, 'view_reports', 'Xem báo cáo', '2026-04-15 01:47:25', '2026-04-15 01:47:25'),
(10, 'manage_permissions', 'Quản lý phân quyền', '2026-04-15 01:47:25', '2026-04-15 01:47:25');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `product_id` char(36) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_slug` varchar(255) NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `subcategory_id` bigint(20) UNSIGNED DEFAULT NULL,
  `brand_id` bigint(20) UNSIGNED DEFAULT NULL,
  `gender` enum('men','women','unisex','kids') NOT NULL DEFAULT 'unisex',
  `material` varchar(100) DEFAULT NULL,
  `fit_type` varchar(50) DEFAULT NULL,
  `style` varchar(50) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `rating_average` decimal(3,2) NOT NULL DEFAULT 0.00,
  `rating_count` int(11) NOT NULL DEFAULT 0,
  `is_show` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `product_slug`, `category_id`, `subcategory_id`, `brand_id`, `gender`, `material`, `fit_type`, `style`, `description`, `rating_average`, `rating_count`, `is_show`, `created_at`, `updated_at`) VALUES
('prd-0001-1111-1111-1111111111111111', 'Áo thun basic cotton nam', 'ao-thun-basic-cotton-nam', 1, 1, 2, 'men', 'Cotton 100%', 'regular', 'casual', 'Áo thun cổ tròn, chất cotton mềm, phù hợp mặc hàng ngày.', 4.80, 36, 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('prd-0002-2222-2222-2222222222222222', 'Áo sơ mi nữ tay dài form suông', 'ao-so-mi-nu-tay-dai-form-suong', 2, 2, 1, 'women', 'Cotton blend', 'loose', 'office', 'Áo sơ mi nữ tay dài, form suông, phù hợp đi làm.', 4.70, 22, 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('prd-0003-3333-3333-3333333333333333', 'Quần jean nam slim fit xanh đậm', 'quan-jean-nam-slim-fit-xanh-dam', 3, 3, 4, 'men', 'Denim', 'slim', 'smart-casual', 'Quần jean nam co giãn nhẹ, ôm vừa phải.', 4.60, 18, 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('prd-0004-4444-4444-4444444444444444', 'Chân váy midi nữ xếp ly', 'chan-vay-midi-nu-xep-ly', 4, 4, 3, 'women', 'Polyester', 'regular', 'feminine', 'Chân váy midi xếp ly, dễ phối áo sơ mi hoặc áo thun.', 4.75, 19, 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('prd-0005-5555-5555-5555-555555555555', 'Hoodie unisex nỉ bông', 'hoodie-unisex-ni-bong', 5, 5, 5, 'unisex', 'Fleece', 'oversize', 'streetwear', 'Hoodie nỉ bông form rộng, thích hợp thời tiết se lạnh.', 4.90, 41, 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_description_images`
--

CREATE TABLE `product_description_images` (
  `product_description_image_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` char(36) NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product_description_images`
--

INSERT INTO `product_description_images` (`product_description_image_id`, `product_id`, `image_url`, `sort_order`, `created_at`) VALUES
(1, 'prd-0001-1111-1111-1111111111111111', 'https://example.com/products/ao-thun-basic-desc.jpg', 1, '2026-04-14 18:34:22'),
(2, 'prd-0002-2222-2222-2222222222222222', 'https://example.com/products/so-mi-nu-desc.jpg', 1, '2026-04-14 18:34:22'),
(3, 'prd-0003-3333-3333-3333333333333333', 'https://example.com/products/jean-nam-desc.jpg', 1, '2026-04-14 18:34:22'),
(4, 'prd-0004-4444-4444-4444444444444444', 'https://example.com/products/chan-vay-desc.jpg', 1, '2026-04-14 18:34:22'),
(5, 'prd-0005-5555-5555-5555-555555555555', 'https://example.com/products/hoodie-desc.jpg', 1, '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_images`
--

CREATE TABLE `product_images` (
  `product_image_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` char(36) NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product_images`
--

INSERT INTO `product_images` (`product_image_id`, `product_id`, `image_url`, `is_primary`, `sort_order`, `created_at`) VALUES
(1, 'prd-0001-1111-1111-1111111111111111', 'https://example.com/products/ao-thun-basic-main.jpg', 1, 1, '2026-04-14 18:34:22'),
(2, 'prd-0002-2222-2222-2222222222222222', 'https://example.com/products/so-mi-nu-main.jpg', 1, 1, '2026-04-14 18:34:22'),
(3, 'prd-0003-3333-3333-3333333333333333', 'https://example.com/products/jean-nam-main.jpg', 1, 1, '2026-04-14 18:34:22'),
(4, 'prd-0004-4444-4444-4444444444444444', 'https://example.com/products/chan-vay-main.jpg', 1, 1, '2026-04-14 18:34:22'),
(5, 'prd-0005-5555-5555-5555-555555555555', 'https://example.com/products/hoodie-main.jpg', 1, 1, '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_tags`
--

CREATE TABLE `product_tags` (
  `product_id` char(36) NOT NULL,
  `tag_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product_tags`
--

INSERT INTO `product_tags` (`product_id`, `tag_id`, `created_at`) VALUES
('prd-0001-1111-1111-1111111111111111', 1, '2026-04-14 18:34:22'),
('prd-0002-2222-2222-2222222222222222', 4, '2026-04-14 18:34:22'),
('prd-0003-3333-3333-3333333333333333', 3, '2026-04-14 18:34:22'),
('prd-0004-4444-4444-4444444444444444', 5, '2026-04-14 18:34:22'),
('prd-0005-5555-5555-5555-555555555555', 2, '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_variants`
--

CREATE TABLE `product_variants` (
  `variant_id` char(36) NOT NULL,
  `product_id` char(36) NOT NULL,
  `size_id` bigint(20) UNSIGNED NOT NULL,
  `color_id` bigint(20) UNSIGNED NOT NULL,
  `sku` varchar(100) NOT NULL,
  `barcode` varchar(100) DEFAULT NULL,
  `price` decimal(15,2) NOT NULL,
  `sale_price` decimal(15,2) DEFAULT NULL,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `weight_grams` int(11) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product_variants`
--

INSERT INTO `product_variants` (`variant_id`, `product_id`, `size_id`, `color_id`, `sku`, `barcode`, `price`, `sale_price`, `stock_quantity`, `weight_grams`, `is_active`, `created_at`, `updated_at`) VALUES
('var-0001-1111-1111-1111111111111111', 'prd-0001-1111-1111-1111111111111111', 2, 1, 'TSHIRT-BASIC-BLK-M', '880000000001', 220000.00, 199000.00, 50, 250, 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('var-0002-2222-2222-2222222222222222', 'prd-0002-2222-2222-2222222222222222', 2, 2, 'SHIRT-W-LONG-WHT-M', '880000000002', 350000.00, 329000.00, 35, 300, 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('var-0003-3333-3333-3333333333333333', 'prd-0003-3333-3333-3333333333333333', 3, 3, 'JEAN-M-SLIM-NAVY-L', '880000000003', 520000.00, 479000.00, 28, 500, 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('var-0004-4444-4444-4444444444444444', 'prd-0004-4444-4444-4444444444444444', 5, 4, 'SKIRT-MIDI-BE-FS', '880000000004', 390000.00, 350000.00, 40, 280, 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('var-0005-5555-5555-5555-555555555555', 'prd-0005-5555-5555-5555-555555555555', 3, 5, 'HOODIE-UNI-GREY-L', '880000000005', 480000.00, 430000.00, 32, 650, 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `returns`
--

CREATE TABLE `returns` (
  `return_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` char(36) NOT NULL,
  `order_item_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` char(36) NOT NULL,
  `reason` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `return_status` enum('requested','approved','rejected','received','refunded') NOT NULL DEFAULT 'requested',
  `refund_amount` decimal(15,2) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `returns`
--

INSERT INTO `returns` (`return_id`, `order_id`, `order_item_id`, `user_id`, `reason`, `description`, `return_status`, `refund_amount`, `created_at`, `updated_at`) VALUES
(1, 'ord-0002-2222-2222-2222222222222222', 2, '44444444-4444-4444-4444-444444444444', 'Không vừa size', 'Muốn đổi sang size khác.', 'requested', 350000.00, '2026-02-20 09:00:00', '2026-02-20 09:00:00'),
(2, 'ord-0003-3333-3333-3333333333333333', 3, '55555555-5555-5555-5555-555555555555', 'Sản phẩm lỗi', 'Đường may có vấn đề nhỏ.', 'approved', 479000.00, '2026-02-21 10:00:00', '2026-02-21 10:30:00');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `role_permissions`
--

CREATE TABLE `role_permissions` (
  `role` varchar(30) NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `role_permissions`
--

INSERT INTO `role_permissions` (`role`, `permission_id`, `created_at`) VALUES
('admin', 1, '2026-04-15 01:47:25'),
('admin', 2, '2026-04-15 01:47:25'),
('admin', 3, '2026-04-15 01:47:25'),
('admin', 4, '2026-04-15 01:47:25'),
('admin', 5, '2026-04-15 01:47:25'),
('admin', 6, '2026-04-15 01:47:25'),
('admin', 7, '2026-04-15 01:47:25'),
('admin', 8, '2026-04-15 01:47:25'),
('admin', 9, '2026-04-15 01:47:25'),
('admin', 10, '2026-04-15 01:47:25'),
('staff', 2, '2026-04-15 01:47:25'),
('staff', 3, '2026-04-15 01:47:25'),
('staff', 4, '2026-04-15 01:47:25'),
('staff', 6, '2026-04-15 01:47:25'),
('staff', 7, '2026-04-15 01:47:25'),
('staff', 8, '2026-04-15 01:47:25'),
('staff', 9, '2026-04-15 01:47:25');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `shipping_addresses`
--

CREATE TABLE `shipping_addresses` (
  `shipping_address_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` char(36) NOT NULL,
  `recipient_name` varchar(150) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address_line` varchar(255) NOT NULL,
  `ward` varchar(120) DEFAULT NULL,
  `district` varchar(120) DEFAULT NULL,
  `province` varchar(120) DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `shipping_addresses`
--

INSERT INTO `shipping_addresses` (`shipping_address_id`, `user_id`, `recipient_name`, `phone`, `address_line`, `ward`, `district`, `province`, `is_default`, `created_at`, `updated_at`) VALUES
(1, '11111111-1111-1111-1111-111111111111', 'Admin Fashion', '0901000001', '12 Nguyễn Văn Trỗi', 'Phường 8', 'Phú Nhuận', 'TP Hồ Chí Minh', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, '22222222-2222-2222-2222-222222222222', 'Nhân viên đơn hàng', '0901000002', '45 Lê Văn Sỹ', 'Phường 13', 'Phú Nhuận', 'TP Hồ Chí Minh', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, '33333333-3333-3333-3333-333333333333', 'Nguyễn Minh', '0901000003', '78 Phan Xích Long', 'Phường 2', 'Phú Nhuận', 'TP Hồ Chí Minh', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, '44444444-4444-4444-4444-444444444444', 'Trần Lan', '0901000004', '22 Nguyễn Thị Minh Khai', 'Bến Nghé', 'Quận 1', 'TP Hồ Chí Minh', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, '55555555-5555-5555-5555-555555555555', 'Lê Hoàng', '0901000005', '09 Cách Mạng Tháng 8', 'Phường 6', 'Quận 3', 'TP Hồ Chí Minh', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `shopping_carts`
--

CREATE TABLE `shopping_carts` (
  `cart_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` char(36) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `shopping_carts`
--

INSERT INTO `shopping_carts` (`cart_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, '11111111-1111-1111-1111-111111111111', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, '22222222-2222-2222-2222-222222222222', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, '33333333-3333-3333-3333-333333333333', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, '44444444-4444-4444-4444-444444444444', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, '55555555-5555-5555-5555-555555555555', '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sizes`
--

CREATE TABLE `sizes` (
  `size_id` bigint(20) UNSIGNED NOT NULL,
  `size_name` varchar(50) NOT NULL,
  `size_code` varchar(30) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `sizes`
--

INSERT INTO `sizes` (`size_id`, `size_name`, `size_code`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'S', 'S', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, 'M', 'M', 2, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, 'L', 'L', 3, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, 'XL', 'XL', 4, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, 'Free Size', 'FS', 5, '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `subcategories`
--

CREATE TABLE `subcategories` (
  `subcategory_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `subcategory_name` varchar(150) NOT NULL,
  `subcategory_slug` varchar(180) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `subcategories`
--

INSERT INTO `subcategories` (`subcategory_id`, `category_id`, `subcategory_name`, `subcategory_slug`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Áo thun nam', 'ao-thun-nam', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, 2, 'Áo sơ mi nữ', 'ao-so-mi-nu', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, 3, 'Quần jean nam', 'quan-jean-nam', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, 4, 'Chân váy nữ', 'chan-vay-nu', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, 5, 'Hoodie unisex', 'hoodie-unisex', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tags`
--

CREATE TABLE `tags` (
  `tag_id` bigint(20) UNSIGNED NOT NULL,
  `tag_name` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tags`
--

INSERT INTO `tags` (`tag_id`, `tag_name`, `created_at`, `updated_at`) VALUES
(1, 'Bán chạy', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(2, 'Khuyến mãi', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(3, 'Basic', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(4, 'New Arrival', '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
(5, 'Hot Trend', '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `user_id` char(36) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `avatar_url` varchar(500) DEFAULT NULL,
  `role` enum('admin','staff','customer') NOT NULL DEFAULT 'customer',
  `password_hash` varchar(255) DEFAULT NULL,
  `provider` varchar(50) DEFAULT NULL,
  `provider_id` varchar(191) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `avatar_url`, `role`, `password_hash`, `provider`, `provider_id`, `is_active`, `created_at`, `updated_at`) VALUES
('11111111-1111-1111-1111-111111111111', 'admin_fashion', 'admin@fashionshop.vn', NULL, 'admin', NULL, 'local', 'local-admin-001', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('22222222-2222-2222-2222-222222222222', 'staff_order', 'order@fashionshop.vn', NULL, 'staff', NULL, 'local', 'local-staff-001', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('33333333-3333-3333-3333-333333333333', 'minhnguyen', 'minh@gmail.com', NULL, 'customer', NULL, 'local', 'local-customer-001', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('44444444-4444-4444-4444-444444444444', 'lantran', 'lan@gmail.com', NULL, 'customer', NULL, 'google', 'google-lan-001', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22'),
('55555555-5555-5555-5555-555555555555', 'hoangle', 'hoang@gmail.com', NULL, 'customer', NULL, 'facebook', 'fb-hoang-001', 1, '2026-04-14 18:34:22', '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `variant_images`
--

CREATE TABLE `variant_images` (
  `variant_image_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` char(36) NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `variant_images`
--

INSERT INTO `variant_images` (`variant_image_id`, `variant_id`, `image_url`, `sort_order`, `created_at`) VALUES
(1, 'var-0001-1111-1111-1111111111111111', 'https://example.com/variants/tshirt-black-m.jpg', 1, '2026-04-14 18:34:22'),
(2, 'var-0002-2222-2222-2222222222222222', 'https://example.com/variants/shirt-white-m.jpg', 1, '2026-04-14 18:34:22'),
(3, 'var-0003-3333-3333-3333333333333333', 'https://example.com/variants/jean-navy-l.jpg', 1, '2026-04-14 18:34:22'),
(4, 'var-0004-4444-4444-4444444444444444', 'https://example.com/variants/skirt-beige-fs.jpg', 1, '2026-04-14 18:34:22'),
(5, 'var-0005-5555-5555-5555-555555555555', 'https://example.com/variants/hoodie-grey-l.jpg', 1, '2026-04-14 18:34:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `wishlists`
--

CREATE TABLE `wishlists` (
  `user_id` char(36) NOT NULL,
  `product_id` char(36) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `wishlists`
--

INSERT INTO `wishlists` (`user_id`, `product_id`, `created_at`) VALUES
('11111111-1111-1111-1111-111111111111', 'prd-0003-3333-3333-3333333333333333', '2026-04-14 18:34:22'),
('22222222-2222-2222-2222-222222222222', 'prd-0001-1111-1111-1111111111111111', '2026-04-14 18:34:22'),
('33333333-3333-3333-3333-333333333333', 'prd-0005-5555-5555-5555-555555555555', '2026-04-14 18:34:22'),
('44444444-4444-4444-4444-444444444444', 'prd-0002-2222-2222-2222222222222222', '2026-04-14 18:34:22'),
('55555555-5555-5555-5555-555555555555', 'prd-0004-4444-4444-4444444444444444', '2026-04-14 18:34:22');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`banner_id`);

--
-- Chỉ mục cho bảng `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`brand_id`),
  ADD UNIQUE KEY `uq_brands_name` (`brand_name`),
  ADD UNIQUE KEY `uq_brands_slug` (`brand_slug`);

--
-- Chỉ mục cho bảng `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`cart_item_id`),
  ADD UNIQUE KEY `uq_cart_variant` (`cart_id`,`variant_id`),
  ADD KEY `idx_cart_items_variant` (`variant_id`);

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `uq_categories_name` (`category_name`),
  ADD UNIQUE KEY `uq_categories_slug` (`category_slug`);

--
-- Chỉ mục cho bảng `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`color_id`),
  ADD UNIQUE KEY `uq_colors_name` (`color_name`);

--
-- Chỉ mục cho bảng `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`comment_id`),
  ADD KEY `idx_comments_user` (`user_id`),
  ADD KEY `idx_comments_product` (`product_id`);

--
-- Chỉ mục cho bảng `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`contact_id`),
  ADD KEY `idx_contacts_user` (`user_id`);

--
-- Chỉ mục cho bảng `coupons_usage`
--
ALTER TABLE `coupons_usage`
  ADD PRIMARY KEY (`usage_id`),
  ADD UNIQUE KEY `uq_coupons_usage_order_discount` (`order_id`,`discount_id`),
  ADD KEY `idx_coupons_usage_discount` (`discount_id`),
  ADD KEY `idx_coupons_usage_user` (`user_id`);

--
-- Chỉ mục cho bảng `delivery_methods`
--
ALTER TABLE `delivery_methods`
  ADD PRIMARY KEY (`delivery_id`),
  ADD UNIQUE KEY `uq_delivery_methods_name_region` (`name`,`region`);

--
-- Chỉ mục cho bảng `discounts`
--
ALTER TABLE `discounts`
  ADD PRIMARY KEY (`discount_id`),
  ADD UNIQUE KEY `uq_discounts_code` (`discount_code`),
  ADD KEY `idx_discounts_user` (`user_id`);

--
-- Chỉ mục cho bảng `discount_brands`
--
ALTER TABLE `discount_brands`
  ADD PRIMARY KEY (`discount_id`,`brand_id`),
  ADD KEY `idx_discount_brands_brand` (`brand_id`);

--
-- Chỉ mục cho bảng `discount_categories`
--
ALTER TABLE `discount_categories`
  ADD PRIMARY KEY (`discount_id`,`category_id`),
  ADD KEY `idx_discount_categories_category` (`category_id`);

--
-- Chỉ mục cho bảng `discount_products`
--
ALTER TABLE `discount_products`
  ADD PRIMARY KEY (`discount_id`,`product_id`),
  ADD KEY `idx_discount_products_product` (`product_id`);

--
-- Chỉ mục cho bảng `inventory_transactions`
--
ALTER TABLE `inventory_transactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `idx_inventory_transactions_variant` (`variant_id`),
  ADD KEY `idx_inventory_transactions_user` (`performed_by`),
  ADD KEY `idx_inventory_transactions_type` (`transaction_type`),
  ADD KEY `idx_inventory_transactions_order` (`related_order_id`);

--
-- Chỉ mục cho bảng `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`news_id`),
  ADD UNIQUE KEY `uq_news_slug` (`slug`),
  ADD KEY `idx_news_user` (`user_id`);

--
-- Chỉ mục cho bảng `news_comments`
--
ALTER TABLE `news_comments`
  ADD PRIMARY KEY (`comment_id`),
  ADD KEY `idx_news_comments_user` (`user_id`),
  ADD KEY `idx_news_comments_news` (`news_id`);

--
-- Chỉ mục cho bảng `news_images`
--
ALTER TABLE `news_images`
  ADD PRIMARY KEY (`news_image_id`),
  ADD UNIQUE KEY `uq_news_images` (`news_id`,`image_url`);

--
-- Chỉ mục cho bảng `news_tags`
--
ALTER TABLE `news_tags`
  ADD PRIMARY KEY (`news_tag_id`),
  ADD UNIQUE KEY `uq_news_tags_name` (`tag_name`);

--
-- Chỉ mục cho bảng `news_tag_of_news`
--
ALTER TABLE `news_tag_of_news`
  ADD PRIMARY KEY (`news_id`,`news_tag_id`),
  ADD KEY `idx_news_tag_of_news_tag` (`news_tag_id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `idx_orders_user` (`user_id`),
  ADD KEY `idx_orders_status` (`order_status`),
  ADD KEY `idx_orders_created_at` (`created_at`),
  ADD KEY `idx_orders_discount_id` (`discount_id`),
  ADD KEY `fk_orders_shipping_address` (`shipping_address_id`),
  ADD KEY `fk_orders_delivery_method` (`delivery_id`);

--
-- Chỉ mục cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD UNIQUE KEY `uq_order_items_order_variant` (`order_id`,`variant_id`),
  ADD KEY `idx_order_items_variant` (`variant_id`),
  ADD KEY `idx_order_items_product` (`product_id`);

--
-- Chỉ mục cho bảng `order_status_history`
--
ALTER TABLE `order_status_history`
  ADD PRIMARY KEY (`history_id`),
  ADD KEY `idx_order_status_history_order` (`order_id`),
  ADD KEY `idx_order_status_history_changed_by` (`changed_by`);

--
-- Chỉ mục cho bảng `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`permission_id`),
  ADD UNIQUE KEY `uq_permissions_key` (`permission_key`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD UNIQUE KEY `uq_products_slug` (`product_slug`),
  ADD KEY `idx_products_category` (`category_id`),
  ADD KEY `idx_products_subcategory` (`subcategory_id`),
  ADD KEY `idx_products_brand` (`brand_id`);

--
-- Chỉ mục cho bảng `product_description_images`
--
ALTER TABLE `product_description_images`
  ADD PRIMARY KEY (`product_description_image_id`),
  ADD UNIQUE KEY `uq_product_description_images` (`product_id`,`image_url`);

--
-- Chỉ mục cho bảng `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`product_image_id`),
  ADD UNIQUE KEY `uq_product_images` (`product_id`,`image_url`);

--
-- Chỉ mục cho bảng `product_tags`
--
ALTER TABLE `product_tags`
  ADD PRIMARY KEY (`product_id`,`tag_id`),
  ADD KEY `idx_product_tags_tag` (`tag_id`);

--
-- Chỉ mục cho bảng `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`variant_id`),
  ADD UNIQUE KEY `uq_product_variants_sku` (`sku`),
  ADD UNIQUE KEY `uq_product_variant_combination` (`product_id`,`size_id`,`color_id`),
  ADD UNIQUE KEY `uq_product_variants_barcode` (`barcode`),
  ADD KEY `idx_product_variants_product` (`product_id`),
  ADD KEY `idx_product_variants_size` (`size_id`),
  ADD KEY `idx_product_variants_color` (`color_id`);

--
-- Chỉ mục cho bảng `returns`
--
ALTER TABLE `returns`
  ADD PRIMARY KEY (`return_id`),
  ADD KEY `idx_returns_order` (`order_id`),
  ADD KEY `idx_returns_order_item` (`order_item_id`),
  ADD KEY `idx_returns_user` (`user_id`);

--
-- Chỉ mục cho bảng `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`role`,`permission_id`),
  ADD KEY `idx_role_permissions_permission` (`permission_id`);

--
-- Chỉ mục cho bảng `shipping_addresses`
--
ALTER TABLE `shipping_addresses`
  ADD PRIMARY KEY (`shipping_address_id`),
  ADD KEY `idx_shipping_addresses_user` (`user_id`);

--
-- Chỉ mục cho bảng `shopping_carts`
--
ALTER TABLE `shopping_carts`
  ADD PRIMARY KEY (`cart_id`),
  ADD UNIQUE KEY `uq_shopping_carts_user` (`user_id`);

--
-- Chỉ mục cho bảng `sizes`
--
ALTER TABLE `sizes`
  ADD PRIMARY KEY (`size_id`),
  ADD UNIQUE KEY `uq_sizes_name` (`size_name`),
  ADD UNIQUE KEY `uq_sizes_code` (`size_code`);

--
-- Chỉ mục cho bảng `subcategories`
--
ALTER TABLE `subcategories`
  ADD PRIMARY KEY (`subcategory_id`),
  ADD UNIQUE KEY `uq_subcategories_slug` (`subcategory_slug`),
  ADD UNIQUE KEY `uq_subcategories_name_in_category` (`category_id`,`subcategory_name`);

--
-- Chỉ mục cho bảng `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`tag_id`),
  ADD UNIQUE KEY `uq_tags_name` (`tag_name`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `uq_users_username` (`username`),
  ADD UNIQUE KEY `uq_users_email` (`email`),
  ADD UNIQUE KEY `uq_users_provider` (`provider`,`provider_id`);

--
-- Chỉ mục cho bảng `variant_images`
--
ALTER TABLE `variant_images`
  ADD PRIMARY KEY (`variant_image_id`),
  ADD UNIQUE KEY `uq_variant_images` (`variant_id`,`image_url`);

--
-- Chỉ mục cho bảng `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`user_id`,`product_id`),
  ADD KEY `idx_wishlists_product` (`product_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `banners`
--
ALTER TABLE `banners`
  MODIFY `banner_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `brands`
--
ALTER TABLE `brands`
  MODIFY `brand_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `cart_item_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `colors`
--
ALTER TABLE `colors`
  MODIFY `color_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `comments`
--
ALTER TABLE `comments`
  MODIFY `comment_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `contacts`
--
ALTER TABLE `contacts`
  MODIFY `contact_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `coupons_usage`
--
ALTER TABLE `coupons_usage`
  MODIFY `usage_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `delivery_methods`
--
ALTER TABLE `delivery_methods`
  MODIFY `delivery_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `discounts`
--
ALTER TABLE `discounts`
  MODIFY `discount_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `inventory_transactions`
--
ALTER TABLE `inventory_transactions`
  MODIFY `transaction_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `news`
--
ALTER TABLE `news`
  MODIFY `news_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `news_comments`
--
ALTER TABLE `news_comments`
  MODIFY `comment_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `news_images`
--
ALTER TABLE `news_images`
  MODIFY `news_image_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `news_tags`
--
ALTER TABLE `news_tags`
  MODIFY `news_tag_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `order_status_history`
--
ALTER TABLE `order_status_history`
  MODIFY `history_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `permissions`
--
ALTER TABLE `permissions`
  MODIFY `permission_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `product_description_images`
--
ALTER TABLE `product_description_images`
  MODIFY `product_description_image_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `product_images`
--
ALTER TABLE `product_images`
  MODIFY `product_image_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `returns`
--
ALTER TABLE `returns`
  MODIFY `return_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `shipping_addresses`
--
ALTER TABLE `shipping_addresses`
  MODIFY `shipping_address_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `shopping_carts`
--
ALTER TABLE `shopping_carts`
  MODIFY `cart_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `sizes`
--
ALTER TABLE `sizes`
  MODIFY `size_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `subcategories`
--
ALTER TABLE `subcategories`
  MODIFY `subcategory_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `tags`
--
ALTER TABLE `tags`
  MODIFY `tag_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `variant_images`
--
ALTER TABLE `variant_images`
  MODIFY `variant_image_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `fk_cart_items_cart` FOREIGN KEY (`cart_id`) REFERENCES `shopping_carts` (`cart_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_cart_items_variant` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`variant_id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `fk_comments_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_comments_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `contacts`
--
ALTER TABLE `contacts`
  ADD CONSTRAINT `fk_contacts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `coupons_usage`
--
ALTER TABLE `coupons_usage`
  ADD CONSTRAINT `fk_coupons_usage_discount` FOREIGN KEY (`discount_id`) REFERENCES `discounts` (`discount_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_coupons_usage_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_coupons_usage_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `discounts`
--
ALTER TABLE `discounts`
  ADD CONSTRAINT `fk_discounts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `discount_brands`
--
ALTER TABLE `discount_brands`
  ADD CONSTRAINT `fk_discount_brands_brand` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`brand_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_discount_brands_discount` FOREIGN KEY (`discount_id`) REFERENCES `discounts` (`discount_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `discount_categories`
--
ALTER TABLE `discount_categories`
  ADD CONSTRAINT `fk_discount_categories_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_discount_categories_discount` FOREIGN KEY (`discount_id`) REFERENCES `discounts` (`discount_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `discount_products`
--
ALTER TABLE `discount_products`
  ADD CONSTRAINT `fk_discount_products_discount` FOREIGN KEY (`discount_id`) REFERENCES `discounts` (`discount_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_discount_products_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `inventory_transactions`
--
ALTER TABLE `inventory_transactions`
  ADD CONSTRAINT `fk_inventory_transactions_order` FOREIGN KEY (`related_order_id`) REFERENCES `orders` (`order_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_inventory_transactions_user` FOREIGN KEY (`performed_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_inventory_transactions_variant` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`variant_id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `news`
--
ALTER TABLE `news`
  ADD CONSTRAINT `fk_news_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `news_comments`
--
ALTER TABLE `news_comments`
  ADD CONSTRAINT `fk_news_comments_news` FOREIGN KEY (`news_id`) REFERENCES `news` (`news_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_news_comments_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `news_images`
--
ALTER TABLE `news_images`
  ADD CONSTRAINT `fk_news_images_news` FOREIGN KEY (`news_id`) REFERENCES `news` (`news_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `news_tag_of_news`
--
ALTER TABLE `news_tag_of_news`
  ADD CONSTRAINT `fk_news_tag_of_news_news` FOREIGN KEY (`news_id`) REFERENCES `news` (`news_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_news_tag_of_news_tag` FOREIGN KEY (`news_tag_id`) REFERENCES `news_tags` (`news_tag_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_delivery_method` FOREIGN KEY (`delivery_id`) REFERENCES `delivery_methods` (`delivery_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_orders_discount` FOREIGN KEY (`discount_id`) REFERENCES `discounts` (`discount_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_orders_shipping_address` FOREIGN KEY (`shipping_address_id`) REFERENCES `shipping_addresses` (`shipping_address_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_order_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_order_items_variant` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`variant_id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `order_status_history`
--
ALTER TABLE `order_status_history`
  ADD CONSTRAINT `fk_order_status_history_changed_by` FOREIGN KEY (`changed_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_order_status_history_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_brand` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`brand_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_products_subcategory` FOREIGN KEY (`subcategory_id`) REFERENCES `subcategories` (`subcategory_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `product_description_images`
--
ALTER TABLE `product_description_images`
  ADD CONSTRAINT `fk_product_description_images_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `fk_product_images_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `product_tags`
--
ALTER TABLE `product_tags`
  ADD CONSTRAINT `fk_product_tags_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_product_tags_tag` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`tag_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `fk_product_variants_color` FOREIGN KEY (`color_id`) REFERENCES `colors` (`color_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_product_variants_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_product_variants_size` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`size_id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `returns`
--
ALTER TABLE `returns`
  ADD CONSTRAINT `fk_returns_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_returns_order_item` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`order_item_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_returns_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `fk_role_permissions_permission` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`permission_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `shipping_addresses`
--
ALTER TABLE `shipping_addresses`
  ADD CONSTRAINT `fk_shipping_addresses_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `shopping_carts`
--
ALTER TABLE `shopping_carts`
  ADD CONSTRAINT `fk_shopping_carts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `subcategories`
--
ALTER TABLE `subcategories`
  ADD CONSTRAINT `fk_subcategories_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `variant_images`
--
ALTER TABLE `variant_images`
  ADD CONSTRAINT `fk_variant_images_variant` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`variant_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `fk_wishlists_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_wishlists_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
