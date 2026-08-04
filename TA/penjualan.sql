CREATE DATABASE selugrace;

USE selugrace;

CREATE TABLE penjualan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tahun YEAR NOT NULL,
    bulan VARCHAR(20) NOT NULL,
    tanggal DATE NOT NULL,
    nilai DECIMAL(15,2) NOT NULL,
    supplier VARCHAR(100) NOT NULL,
    delivery VARCHAR(100) NOT NULL
);