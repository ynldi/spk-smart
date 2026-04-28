-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 06, 2026 at 12:01 PM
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
-- Database: `smart_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `ta_admin`
--

CREATE TABLE `ta_admin` (
  `id_admin` int(11) NOT NULL,
  `admin_nama` varchar(30) NOT NULL,
  `admin_password` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ta_admin`
--

INSERT INTO `ta_admin` (`id_admin`, `admin_nama`, `admin_password`) VALUES
(1, 'kel5', 'kelompok');

-- --------------------------------------------------------

--
-- Table structure for table `ta_alternatif`
--

CREATE TABLE `ta_alternatif` (
  `alternatif_id` int(11) NOT NULL,
  `alternatif_kode` varchar(15) NOT NULL,
  `alternatif_nama` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ta_alternatif`
--

INSERT INTO `ta_alternatif` (`alternatif_id`, `alternatif_kode`, `alternatif_nama`) VALUES
(1, 'A001', 'Malihatul Mariam'),
(2, 'A002', 'Anto Sipayung'),
(3, 'A003', 'Dut Mukti'),
(4, 'A004', 'Bejo Suyatimun'),
(5, 'A005', 'Muji Utomo'),
(6, 'A006', 'Suryant'),
(7, 'A007', 'Jonas Barus'),
(8, 'A008', 'Neng Fatimah'),
(9, 'A009', 'Nunung Yasanah'),
(10, 'A010', 'Syahroni'),
(11, 'A011', 'Dedeh Winingsih'),
(12, 'A012', 'Jahuri'),
(13, 'A013', 'Luluk Handayani'),
(14, 'A014', 'Boksan Basri'),
(15, 'A015', 'Balil Sutomo');

-- --------------------------------------------------------

--
-- Table structure for table `ta_kriteria`
--

CREATE TABLE `ta_kriteria` (
  `kriteria_id` int(11) NOT NULL,
  `kriteria_kode` varchar(15) NOT NULL,
  `kriteria_nama` varchar(30) NOT NULL,
  `kriteria_bobot` int(11) NOT NULL,
  `kriteria_kategori` enum('benefit','cost') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ta_kriteria`
--

INSERT INTO `ta_kriteria` (`kriteria_id`, `kriteria_kode`, `kriteria_nama`, `kriteria_bobot`, `kriteria_kategori`) VALUES
(1, 'K001', 'Penghasilan', 30, 'cost'),
(2, 'K002', 'Jumlah Tanggungan Keluarga', 25, 'benefit'),
(3, 'K003', 'Kondisi Rumah', 20, 'benefit'),
(4, 'K004', 'Status Pekerjaan', 15, 'cost'),
(5, 'K005', 'Riwayat Bantuan', 10, 'cost');

-- --------------------------------------------------------

--
-- Table structure for table `ta_subkriteria`
--

CREATE TABLE `ta_subkriteria` (
  `subkriteria_id` int(11) NOT NULL,
  `subkriteria_kode` varchar(15) NOT NULL,
  `kriteria_kode` varchar(15) NOT NULL,
  `subkriteria_bobot` int(11) NOT NULL,
  `subkriteria_keterangan` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ta_subkriteria`
--

INSERT INTO `ta_subkriteria` (`subkriteria_id`, `subkriteria_kode`, `kriteria_kode`, `subkriteria_bobot`, `subkriteria_keterangan`) VALUES
(1, 'SK001', 'K001', 5, '0 –1.4 Juta'),
(2, 'SK002', 'K001', 4, '1.5– 1.9 Juta'),
(3, 'SK003', 'K001', 3, '2 – 2.4 Juta'),
(4, 'SK004', 'K001', 2, '2.5 – 2.9 Juta'),
(5, 'SK005', 'K001', 1, '3 – 3.5 Juta'),
(6, 'SK006', 'K002', 5, '9 – 10 anggota keluarga'),
(7, 'SK007', 'K002', 4, '7 – 8 anggota keluarga'),
(8, 'SK008', 'K002', 3, '5 – 6 anggota keluarga'),
(9, 'SK009', 'K002', 2, '3 – 4 anggota keluarga'),
(10, 'SK010', 'K002', 1, '1 – 2 anggota keluarga'),
(11, 'SK011', 'K003', 5, 'Tidak Layak'),
(12, 'SK012', 'K003', 4, 'Kurang Layak'),
(13, 'SK013', 'K003', 3, 'Cukup Layak'),
(14, 'SK014', 'K003', 2, 'Layak '),
(15, 'SK015', 'K003', 1, 'Sangat Layak'),
(16, 'SK016', 'K004', 3, 'Tidak Bekerja'),
(17, 'SK017', 'K004', 2, 'Pekerja Tidak Tetap'),
(18, 'SK018', 'K004', 1, 'Bekerja'),
(19, 'SK019', 'K005', 4, 'Tidak Pernah Menerima Bantuan'),
(20, 'SK020', 'K005', 3, 'Pernah Menerima Satu Bantuan'),
(21, 'SK021', 'K005', 2, 'Pernah Menerima Dua Bantuan'),
(22, 'SK022', 'K005', 1, 'Sering Menerima Bantuan');

-- --------------------------------------------------------

--
-- Table structure for table `ta_user`
--

CREATE TABLE `ta_user` (
  `user_id` int(11) NOT NULL,
  `user_kode` varchar(15) NOT NULL,
  `user_nama` varchar(30) NOT NULL,
  `user_password` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ta_user`
--

INSERT INTO `ta_user` (`user_id`, `user_kode`, `user_nama`, `user_password`) VALUES
(1, 'U001', 'rila', 'rilaa'),
(2, 'U002', 'ajril', 'ajrill'),
(3, 'U002', 'ajril', 'ajrill');

-- --------------------------------------------------------

--
-- Table structure for table `tb_nilai`
--

CREATE TABLE `tb_nilai` (
  `nilai_id` int(11) NOT NULL,
  `alternatif_kode` varchar(15) NOT NULL,
  `kriteria_kode` varchar(15) NOT NULL,
  `nilai_faktor` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_nilai`
--

INSERT INTO `tb_nilai` (`nilai_id`, `alternatif_kode`, `kriteria_kode`, `nilai_faktor`) VALUES
(1, 'A001', 'K001', 4),
(2, 'A001', 'K002', 2),
(3, 'A001', 'K003', 4),
(4, 'A001', 'K004', 2),
(5, 'A001', 'K005', 2),
(6, 'A002', 'K001', 5),
(7, 'A002', 'K002', 3),
(8, 'A002', 'K003', 5),
(9, 'A002', 'K004', 3),
(10, 'A002', 'K005', 2),
(11, 'A003', 'K001', 1),
(12, 'A003', 'K002', 2),
(13, 'A003', 'K003', 2),
(14, 'A003', 'K004', 1),
(15, 'A003', 'K005', 4),
(16, 'A004', 'K001', 1),
(17, 'A004', 'K002', 1),
(18, 'A004', 'K003', 1),
(19, 'A004', 'K004', 1),
(20, 'A004', 'K005', 4),
(21, 'A005', 'K001', 3),
(22, 'A005', 'K002', 2),
(23, 'A005', 'K003', 3),
(24, 'A005', 'K004', 2),
(25, 'A005', 'K005', 3),
(26, 'A006', 'K001', 5),
(27, 'A006', 'K002', 2),
(28, 'A006', 'K003', 5),
(29, 'A006', 'K004', 3),
(30, 'A006', 'K005', 1),
(31, 'A007', 'K001', 5),
(32, 'A007', 'K002', 3),
(33, 'A007', 'K003', 4),
(34, 'A007', 'K004', 2),
(35, 'A007', 'K005', 2),
(36, 'A008', 'K001', 4),
(37, 'A008', 'K002', 3),
(38, 'A008', 'K003', 3),
(39, 'A008', 'K004', 2),
(40, 'A008', 'K005', 3),
(41, 'A009', 'K001', 3),
(42, 'A009', 'K002', 1),
(43, 'A009', 'K003', 3),
(44, 'A009', 'K004', 1),
(45, 'A009', 'K005', 4),
(46, 'A010', 'K001', 4),
(47, 'A010', 'K002', 2),
(48, 'A010', 'K003', 4),
(49, 'A010', 'K004', 2),
(50, 'A010', 'K005', 1),
(51, 'A011', 'K001', 2),
(52, 'A011', 'K002', 1),
(53, 'A011', 'K003', 2),
(54, 'A011', 'K004', 1),
(55, 'A011', 'K005', 4),
(56, 'A012', 'K001', 1),
(57, 'A012', 'K002', 1),
(58, 'A012', 'K003', 1),
(59, 'A012', 'K004', 1),
(60, 'A012', 'K005', 4),
(61, 'A013', 'K001', 3),
(62, 'A013', 'K002', 2),
(63, 'A013', 'K003', 3),
(64, 'A013', 'K004', 2),
(65, 'A013', 'K005', 4),
(66, 'A014', 'K001', 5),
(67, 'A014', 'K002', 4),
(68, 'A014', 'K003', 5),
(69, 'A014', 'K004', 3),
(70, 'A014', 'K005', 1),
(71, 'A015', 'K001', 4),
(72, 'A015', 'K002', 5),
(73, 'A015', 'K003', 4),
(74, 'A015', 'K004', 2),
(75, 'A015', 'K005', 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ta_admin`
--
ALTER TABLE `ta_admin`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indexes for table `ta_alternatif`
--
ALTER TABLE `ta_alternatif`
  ADD PRIMARY KEY (`alternatif_id`);

--
-- Indexes for table `ta_kriteria`
--
ALTER TABLE `ta_kriteria`
  ADD PRIMARY KEY (`kriteria_id`);

--
-- Indexes for table `ta_subkriteria`
--
ALTER TABLE `ta_subkriteria`
  ADD PRIMARY KEY (`subkriteria_id`);

--
-- Indexes for table `ta_user`
--
ALTER TABLE `ta_user`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `tb_nilai`
--
ALTER TABLE `tb_nilai`
  ADD PRIMARY KEY (`nilai_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ta_admin`
--
ALTER TABLE `ta_admin`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ta_alternatif`
--
ALTER TABLE `ta_alternatif`
  MODIFY `alternatif_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `ta_kriteria`
--
ALTER TABLE `ta_kriteria`
  MODIFY `kriteria_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `ta_subkriteria`
--
ALTER TABLE `ta_subkriteria`
  MODIFY `subkriteria_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `ta_user`
--
ALTER TABLE `ta_user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tb_nilai`
--
ALTER TABLE `tb_nilai`
  MODIFY `nilai_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
