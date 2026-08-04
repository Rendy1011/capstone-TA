-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3307
-- Waktu pembuatan: 04 Agu 2026 pada 03.19
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `selugrace`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `penjualan`
--

CREATE TABLE `penjualan` (
  `id` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `tahun` year(4) NOT NULL,
  `bulan` varchar(20) NOT NULL,
  `nilai` decimal(15,2) NOT NULL,
  `supplier` varchar(100) NOT NULL,
  `delivery` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `penjualan`
--

INSERT INTO `penjualan` (`id`, `tanggal`, `tahun`, `bulan`, `nilai`, `supplier`, `delivery`) VALUES
(4, '2023-03-27', '2023', 'Maret', 271500000.00, 'CV. Joslih Jaya Mandiri', 'PT. Badak LNG'),
(5, '2023-04-24', '2023', 'April', 27500000.00, 'CV. Joslih Jaya Mandiri', 'PT. Badak LNG'),
(8, '2023-06-05', '2023', 'Juni', 450345000.00, 'CV. Joslih Mandiri Jaya', 'PT Badak LNG'),
(9, '2023-06-21', '2023', 'Juni', 28900000.00, 'CV. Joslih Jaya Mandiri', 'PT. Badak LNG'),
(10, '2023-07-12', '2023', 'Juli', 71369000.00, 'CV. Joslih Mandiri Jaya', 'PT. Badak LNG'),
(11, '2023-08-08', '2023', 'Agustus', 69150000.00, 'CV. Joslih Jaya Mandiri', 'PT. Badak LNG'),
(12, '2023-08-29', '2023', 'Agustus', 132019000.00, 'CV. Selugrace', 'PT. Badak LNG'),
(13, '2023-09-18', '2023', 'September', 286660000.00, 'CV. Selugrace', 'PT. Badak LNG'),
(14, '2023-11-21', '2023', 'November', 91628000.00, 'CV. Selugrace', 'PT. Badak LNG'),
(15, '2024-01-03', '2024', 'Januari', 17550000.00, 'CV. Selugrace', 'PSF Warehouse'),
(16, '2024-01-12', '2024', 'Januari', 28922585.00, 'CV. Selugrace', 'PSF Warehouse'),
(17, '2024-01-23', '2024', 'Januari', 23220000.00, 'CV. Selugrace', 'PSF Balikpapan'),
(18, '2024-01-24', '2024', 'Januari', 447604654.00, 'CV. Selugrace', 'Badak Warehouse'),
(19, '2024-02-09', '2024', 'Februari', 1017455.00, 'CV. Selugrace', 'PSF Hasanuddin'),
(20, '2024-03-25', '2024', 'Maret', 20550000.00, 'CV. Selugrace', 'PSF Warehouse'),
(21, '2024-05-13', '2024', 'Mei', 372655900.00, 'CV. Selugrace', 'PT. Badak LNG'),
(22, '2024-06-10', '2024', 'Juni', 146574000.00, 'CV. Selugrace', 'PT. Badak LNG'),
(23, '2024-08-25', '2024', 'Agustus', 23000000.00, 'CV. Selugrace', 'PT. Borneo Indobara'),
(24, '2024-09-24', '2024', 'September', 79356000.00, 'CV. Selugrace', 'PT. Badak LNG'),
(25, '2024-11-29', '2024', 'November', 495468800.00, 'CV. Selugrace', 'PT. Badak LNG'),
(26, '2025-04-24', '2025', 'April', 22054800.00, 'CV. Selugrace', 'PT. Badak LNG'),
(27, '2025-05-05', '2025', 'Mei', 53880000.00, 'CV. Selugrace', 'PT. Badak LNG'),
(28, '2025-06-30', '2025', 'Juni', 93374800.00, 'CV. Selugrace', 'PT. Badak LNG');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `penjualan`
--
ALTER TABLE `penjualan`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `penjualan`
--
ALTER TABLE `penjualan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
