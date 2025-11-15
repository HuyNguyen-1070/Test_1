-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 15, 2025 at 03:42 AM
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
-- Database: `qlsv_tn`
--

-- --------------------------------------------------------

--
-- Table structure for table `cong_viec`
--

CREATE TABLE `cong_viec` (
  `SoCMND` varchar(20) NOT NULL,
  `NgayVaoCongTy` date NOT NULL,
  `MaNganh` varchar(10) DEFAULT NULL,
  `TenCongViec` varchar(255) DEFAULT NULL,
  `TenCongTy` varchar(255) DEFAULT NULL,
  `DiaChiCongTy` varchar(255) DEFAULT NULL,
  `ThoiGianLamViec` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `nghanh`
--

CREATE TABLE `nghanh` (
  `MaNganh` varchar(10) NOT NULL,
  `TenNganh` varchar(255) NOT NULL,
  `LoaiNganh` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nghanh`
--

INSERT INTO `nghanh` (`MaNganh`, `TenNganh`, `LoaiNganh`) VALUES
('IT', 'Công nghệ Thông tin', 'Kỹ thuật'),
('QLKD', 'Quản lý Kinh doanh', 'Kinh tế'),
('TKĐH', 'Thiết kế Đồ hoạ', 'Nghệ thuật');

-- --------------------------------------------------------

--
-- Table structure for table `sinhvien`
--

CREATE TABLE `sinhvien` (
  `SoCMND` varchar(20) NOT NULL,
  `HoTen` varchar(150) NOT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `SoDT` varchar(15) DEFAULT NULL,
  `DiaChi` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tot_nghiep`
--

CREATE TABLE `tot_nghiep` (
  `SoCMND` varchar(20) NOT NULL,
  `MaTruong` varchar(10) NOT NULL,
  `MaNganh` varchar(10) NOT NULL,
  `HeTN` varchar(50) DEFAULT NULL,
  `NgayTN` date NOT NULL,
  `LoaiTN` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `truong`
--

CREATE TABLE `truong` (
  `MaTruong` varchar(10) NOT NULL,
  `TenTruong` varchar(255) NOT NULL,
  `DiaChi` varchar(255) DEFAULT NULL,
  `SoDT` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `truong`
--

INSERT INTO `truong` (`MaTruong`, `TenTruong`, `DiaChi`, `SoDT`) VALUES
('BK', 'Đại học Bách Khoa Hà Nội', 'Hà Nội', '02438680076'),
('DHQG', 'Đại học Quốc gia Hà Nội', 'Hà Nội', '02437547700'),
('KTQD', 'Đại học Kinh tế Quốc dân', 'Hà Nội', '02436280280');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cong_viec`
--
ALTER TABLE `cong_viec`
  ADD PRIMARY KEY (`SoCMND`,`NgayVaoCongTy`),
  ADD KEY `MaNganh` (`MaNganh`);

--
-- Indexes for table `nghanh`
--
ALTER TABLE `nghanh`
  ADD PRIMARY KEY (`MaNganh`);

--
-- Indexes for table `sinhvien`
--
ALTER TABLE `sinhvien`
  ADD PRIMARY KEY (`SoCMND`);

--
-- Indexes for table `tot_nghiep`
--
ALTER TABLE `tot_nghiep`
  ADD PRIMARY KEY (`SoCMND`,`MaTruong`,`MaNganh`),
  ADD KEY `MaTruong` (`MaTruong`),
  ADD KEY `MaNganh` (`MaNganh`);

--
-- Indexes for table `truong`
--
ALTER TABLE `truong`
  ADD PRIMARY KEY (`MaTruong`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cong_viec`
--
ALTER TABLE `cong_viec`
  ADD CONSTRAINT `cong_viec_ibfk_1` FOREIGN KEY (`SoCMND`) REFERENCES `sinhvien` (`SoCMND`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `cong_viec_ibfk_2` FOREIGN KEY (`MaNganh`) REFERENCES `nghanh` (`MaNganh`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `tot_nghiep`
--
ALTER TABLE `tot_nghiep`
  ADD CONSTRAINT `tot_nghiep_ibfk_1` FOREIGN KEY (`SoCMND`) REFERENCES `sinhvien` (`SoCMND`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tot_nghiep_ibfk_2` FOREIGN KEY (`MaTruong`) REFERENCES `truong` (`MaTruong`) ON UPDATE CASCADE,
  ADD CONSTRAINT `tot_nghiep_ibfk_3` FOREIGN KEY (`MaNganh`) REFERENCES `nghanh` (`MaNganh`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
