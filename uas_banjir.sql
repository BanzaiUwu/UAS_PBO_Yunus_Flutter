-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 20, 2026 at 07:47 PM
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
-- Database: `uas_banjir`
--

-- --------------------------------------------------------

--
-- Table structure for table `titik`
--

CREATE TABLE `titik` (
  `no` int(12) NOT NULL,
  `alamat` text NOT NULL,
  `kabupaten` varchar(50) NOT NULL,
  `kacamatan` varchar(50) NOT NULL,
  `kelurahan` varchar(50) NOT NULL,
  `link_sherloc` varchar(50) NOT NULL,
  `tingkat_bahaya` varchar(50) NOT NULL,
  `total_posko` int(12) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `titik`
--

INSERT INTO `titik` (`no`, `alamat`, `kabupaten`, `kacamatan`, `kelurahan`, `link_sherloc`, `tingkat_bahaya`, `total_posko`) VALUES
(3, 'xxxx', 'xxx', 'xxx', 'xxx', 'xxx', 'Evakuasi', 2),
(5, 'xx', 'zzz', 'zz', 'zz', 'aw', 'Bahaya', 21);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `titik`
--
ALTER TABLE `titik`
  ADD PRIMARY KEY (`no`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `titik`
--
ALTER TABLE `titik`
  MODIFY `no` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
