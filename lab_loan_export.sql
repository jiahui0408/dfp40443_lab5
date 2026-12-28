-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- 主机： 127.0.0.1
-- 生成日期： 2026-12-28 01:41:55
-- 服务器版本： 10.11.20-MariaDB
-- PHP 版本： 8.2.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- 数据库： `lab_loan`
--

-- --------------------------------------------------------

--
-- 表的结构 `categories`
--

CREATE TABLE `categories` (
  `category_id` int(10) UNSIGNED NOT NULL,
  `category_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 转存表中的数据 `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`) VALUES
(3, 'Audio Visual'),
(1, 'Laptop & Tablet'),
(2, 'Networking');

-- --------------------------------------------------------

--
-- 表的结构 `equipment`
--

CREATE TABLE `equipment` (
  `equipment_id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `asset_code` varchar(30) NOT NULL,
  `equipment_name` varchar(120) NOT NULL,
  `total_qty` int(11) NOT NULL DEFAULT 1,
  `available_qty` int(11) NOT NULL DEFAULT 1,
  `status` varchar(30) NOT NULL DEFAULT 'available'
) ;

--
-- 转存表中的数据 `equipment`
--

INSERT INTO `equipment` (`equipment_id`, `category_id`, `asset_code`, `equipment_name`, `total_qty`, `available_qty`, `status`) VALUES
(1, 1, 'EQP-001', 'ThinkPad E14', 5, 4, 'available'),
(2, 2, 'EQP-002', 'TP-Link Router', 3, 3, 'available'),
(3, 3, 'EQP-003', 'HDMI Projector', 2, 1, 'available');

-- --------------------------------------------------------

--
-- 表的结构 `loans`
--

CREATE TABLE `loans` (
  `loan_id` int(10) UNSIGNED NOT NULL,
  `borrower_name` varchar(120) NOT NULL,
  `staff_no` varchar(30) NOT NULL,
  `loan_date` date NOT NULL,
  `due_date` date NOT NULL,
  `return_date` date DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'borrowed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 转存表中的数据 `loans`
--

INSERT INTO `loans` (`loan_id`, `borrower_name`, `staff_no`, `loan_date`, `due_date`, `return_date`, `status`) VALUES
(1, 'Aisyah Rahman', 'STF001', '2026-12-20', '2026-12-27', NULL, 'borrowed'),
(2, 'Luqman Hakim', 'STF002', '2026-12-18', '2026-12-25', '2026-12-25', 'returned');

-- --------------------------------------------------------

--
-- 表的结构 `loan_items`
--

CREATE TABLE `loan_items` (
  `loan_id` int(10) UNSIGNED NOT NULL,
  `equipment_id` int(10) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1
) ;

--
-- 转存表中的数据 `loan_items`
--

INSERT INTO `loan_items` (`loan_id`, `equipment_id`, `quantity`) VALUES
(1, 1, 1),
(2, 3, 1);

-- --------------------------------------------------------

--
-- 表的结构 `maintenance`
--

CREATE TABLE `maintenance` (
  `maintenance_id` int(10) UNSIGNED NOT NULL,
  `equipment_id` int(10) UNSIGNED NOT NULL,
  `maintenance_date` date NOT NULL,
  `issue_desc` varchar(255) NOT NULL,
  `cost` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` varchar(30) NOT NULL DEFAULT 'completed'
) ;

--
-- 转存表中的数据 `maintenance`
--

INSERT INTO `maintenance` (`maintenance_id`, `equipment_id`, `maintenance_date`, `issue_desc`, `cost`, `status`) VALUES
(1, 1, '2026-12-10', 'Battery calibration and thermal paste check', 85.00, 'completed'),
(2, 3, '2026-12-15', 'Lamp filter cleaning and lens alignment', 120.00, 'completed');

--
-- 转储表的索引
--

--
-- 表的索引 `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `uq_categories_name` (`category_name`);

--
-- 表的索引 `equipment`
--
ALTER TABLE `equipment`
  ADD PRIMARY KEY (`equipment_id`),
  ADD UNIQUE KEY `uq_equipment_asset_code` (`asset_code`),
  ADD KEY `idx_equipment_category` (`category_id`);

--
-- 表的索引 `loans`
--
ALTER TABLE `loans`
  ADD PRIMARY KEY (`loan_id`);

--
-- 表的索引 `loan_items`
--
ALTER TABLE `loan_items`
  ADD PRIMARY KEY (`loan_id`,`equipment_id`),
  ADD KEY `idx_loan_items_equipment` (`equipment_id`);

--
-- 表的索引 `maintenance`
--
ALTER TABLE `maintenance`
  ADD PRIMARY KEY (`maintenance_id`),
  ADD KEY `idx_maintenance_equipment` (`equipment_id`);

--
-- 在导出的表使用AUTO_INCREMENT
--

--
-- 使用表AUTO_INCREMENT `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- 使用表AUTO_INCREMENT `equipment`
--
ALTER TABLE `equipment`
  MODIFY `equipment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `loans`
--
ALTER TABLE `loans`
  MODIFY `loan_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- 使用表AUTO_INCREMENT `maintenance`
--
ALTER TABLE `maintenance`
  MODIFY `maintenance_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 限制导出的表
--

--
-- 限制表 `equipment`
--
ALTER TABLE `equipment`
  ADD CONSTRAINT `fk_equipment_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON UPDATE CASCADE;

--
-- 限制表 `loan_items`
--
ALTER TABLE `loan_items`
  ADD CONSTRAINT `fk_loan_items_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_loan_items_loan` FOREIGN KEY (`loan_id`) REFERENCES `loans` (`loan_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- 限制表 `maintenance`
--
ALTER TABLE `maintenance`
  ADD CONSTRAINT `fk_maintenance_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
