-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 18, 2025 at 02:49 AM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `inventaris`
--

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id_barang` int(11) NOT NULL,
  `nama_barang` varchar(255) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `jumlah_stok` int(11) DEFAULT 0,
  `harga_barang` int(11) NOT NULL,
  `tanggal_barang` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `barang`
--

INSERT INTO `barang` (`id_barang`, `nama_barang`, `id_kategori`, `jumlah_stok`, `harga_barang`, `tanggal_barang`) VALUES
(1, 'Laptop Lenovo ThinkPad X260', 1, 12, 6500000, '2025-01-10 09:20:00'),
(2, 'Smartphone Samsung A54', 1, 20, 4700000, '2025-01-12 10:30:00'),
(3, 'Kursi Kantor Ergonomis', 2, 15, 850000, '2025-01-15 08:00:00'),
(4, 'Meja Belajar Minimalis', 2, 8, 1200000, '2025-01-18 13:45:00'),
(5, 'Bor Listrik Makita', 3, 5, 1500000, '2025-01-20 14:10:00'),
(6, 'Set Obeng 24 in 1', 3, 30, 75000, '2025-01-22 11:15:00'),
(7, 'Rice Cooker Philips', 4, 10, 450000, '2025-01-25 09:00:00'),
(8, 'Blender Miyako 3in1', 4, 12, 390000, '2025-01-28 16:20:00'),
(9, 'Printer Epson L3110', 5, 6, 2200000, '2025-02-01 10:25:00'),
(10, 'Kertas A4 70gsm', 5, 40, 45000, '2025-02-03 14:45:00'),
(11, 'Mouse Logitech Wireless', 6, 25, 175000, '2025-02-05 08:30:00'),
(12, 'Keyboard Mechanical RGB', 6, 7, 550000, '2025-02-07 09:30:00'),
(13, 'Kursi Gaming Rexus', 7, 4, 1850000, '2025-02-08 17:00:00'),
(14, 'Headset Gaming HyperX', 7, 9, 750000, '2025-02-10 12:10:00'),
(15, 'Jaket Hoodie Pria', 8, 18, 185000, '2025-02-11 10:50:00'),
(16, 'Celana Jeans Wanita', 8, 15, 220000, '2025-02-12 11:15:00'),
(17, 'Oli Mesin 10W-40', 9, 22, 95000, '2025-02-13 09:00:00'),
(18, 'Klakson Motor Keong', 9, 14, 85000, '2025-02-14 15:20:00'),
(19, 'Masker Medis 50 pcs', 10, 50, 18000, '2025-02-15 16:00:00'),
(20, 'Termometer Digital', 10, 13, 55000, '2025-02-16 13:30:00'),
(21, 'TV LED 32 Inch LG', 1, 7, 2300000, '2025-02-18 09:10:00'),
(22, 'Speaker Bluetooth JBL', 1, 11, 650000, '2025-02-19 15:40:00'),
(23, 'Rak Buku Kayu Jati', 2, 3, 1450000, '2025-02-20 10:00:00'),
(24, 'Obeng Kembang Besar', 3, 25, 25000, '2025-02-21 14:10:00'),
(25, 'Kompor Gas Rinai 2 Tungku', 4, 8, 480000, '2025-02-22 12:45:00'),
(26, 'Stapler Joyko No.10', 5, 35, 15000, '2025-02-23 08:15:00'),
(27, 'Casing HP Softcase', 6, 40, 20000, '2025-12-12 09:25:00'),
(28, 'Mousepad XXL Gaming', 7, 14, 75000, '2025-11-17 11:40:00'),
(29, 'Topi Baseball Polos', 8, 19, 35000, '2025-11-17 10:50:00'),
(30, 'Sarung Tangan Motor', 9, 16, 30000, '2025-11-18 10:30:00'),
(32, 'jasuke', 1, 2, 1500, '2025-11-17 14:02:00');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `tanggal_dibuat` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`, `deskripsi`, `tanggal_dibuat`) VALUES
(1, 'Elektronik', NULL, '2025-11-14 10:13:30'),
(2, 'Furniture', NULL, '2025-11-14 10:13:30'),
(3, 'Perkakas', NULL, '2025-11-14 10:13:30'),
(4, 'Dapur', NULL, '2025-11-14 10:13:30'),
(5, 'Kantor', NULL, '2025-11-14 10:13:30'),
(6, 'Aksesoris', NULL, '2025-11-14 10:13:30'),
(7, 'Gaming', NULL, '2025-11-14 10:13:30'),
(8, 'Fashion', NULL, '2025-11-14 10:13:30'),
(9, 'Otomotif', NULL, '2025-11-14 10:13:30'),
(10, 'Kesehatan', NULL, '2025-11-14 10:13:30');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id_barang`),
  ADD KEY `id_kategori` (`id_kategori`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `id_barang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `barang`
--
ALTER TABLE `barang`
  ADD CONSTRAINT `barang_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
