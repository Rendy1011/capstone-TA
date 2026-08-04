<?php

$host = "127.0.0.1";
$username = "root";
$password = "";
$database = "selugrace";
$port = 3307;

$conn = mysqli_connect($host, $username, $password, $database, $port);

if (!$conn) {
    die("Koneksi database gagal: " . mysqli_connect_error());
}

// Mengatur karakter agar mendukung UTF-8
mysqli_set_charset($conn, "utf8");

?>
