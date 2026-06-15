-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 15, 2026 at 12:45 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `im102_lab2`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `categoryID` int(11) NOT NULL,
  `categoryName` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`categoryID`, `categoryName`) VALUES
(1, 'Accessories'),
(2, 'Beauty Cosmetics'),
(3, 'Electronics'),
(4, 'Pet Supplies'),
(5, 'Toys and Games');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `productID` int(11) NOT NULL,
  `productName` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` double DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `categoryID` int(11) NOT NULL,
  `supplierID` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`productID`, `productName`, `description`, `price`, `stock`, `categoryID`, `supplierID`, `created_at`) VALUES
(1, 'Face Cleanser', 'Wash for clean skin', 1200, 100, 2, 1, '2026-06-15 10:35:43'),
(2, 'Lipstick', 'Red lipstick for daily use', 350, 50, 2, 1, '2026-06-15 10:35:43'),
(3, 'Body Lotion', 'Keeps skin soft and smooth', 1100, 120, 2, 1, '2026-06-15 10:35:43'),
(4, 'Face Powder', 'Light powder for the face', 800, 130, 2, 1, '2026-06-15 10:35:43'),
(5, 'Wireless Earbuds', 'Wireless earbuds for music', 6800, 200, 3, 2, '2026-06-15 10:35:43'),
(6, 'Portable Power Bank', 'Power bank for charging devices', 4600, 150, 3, 2, '2026-06-15 10:35:43'),
(7, 'Smart Watch', 'Watch that tracks daily activity', 7500, 180, 3, 2, '2026-06-15 10:35:43'),
(8, 'Bluetooth Speaker', 'Portable speaker with clear sound', 5200, 300, 3, 2, '2026-06-15 10:35:43'),
(9, 'Building Blocks Set', 'Blocks for building and playing', 4000, 75, 5, 3, '2026-06-15 10:35:43'),
(10, 'Strategy Board Game', 'Fun game for family and friends', 1000, 55, 5, 3, '2026-06-15 10:35:43'),
(11, 'Remote Control Car', 'Toy car controlled by remote', 5000, 95, 5, 3, '2026-06-15 10:35:43'),
(12, 'Puzzle Set', 'Puzzle game with many pieces', 2200, 175, 5, 3, '2026-06-15 10:35:43');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `supplierID` int(11) NOT NULL,
  `supplierName` varchar(50) DEFAULT NULL,
  `contact_person` varchar(50) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`supplierID`, `supplierName`, `contact_person`, `phone`) VALUES
(1, 'Glam Store', 'Rayhana Saripada', '09123456789'),
(2, 'Techie Store', 'Valerie Dimple Telmoso', '09987654321'),
(3, 'Strix Collection', 'Hazel Joyce Carzon', '09112233445');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`categoryID`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`productID`),
  ADD KEY `categoryID` (`categoryID`),
  ADD KEY `supplierID` (`supplierID`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`supplierID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `categoryID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `productID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `supplierID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`categoryID`) REFERENCES `categories` (`categoryID`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`supplierID`) REFERENCES `suppliers` (`supplierID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
