<?php
// Supaya error PHP tidak ikut tercetak ke output dan merusak JSON,
// tapi tetap kita tangkap dan kirim sebagai JSON yang rapi.
error_reporting(E_ALL);
ini_set('display_errors', '0');

// Matikan mode exception mysqli (default di PHP 8.1+) supaya
// error SQL cukup me-return false, bukan melempar exception/HTML error.
mysqli_report(MYSQLI_REPORT_OFF);

include 'koneksi.php';

header('Content-Type: application/json');

// Tangkap fatal error apa pun di file ini dan ubah jadi JSON,
// supaya fetch() di index.html tidak gagal parse.
function kirimError($pesan) {
    http_response_code(500);
    echo json_encode(["status" => false, "message" => $pesan]);
    exit;
}

register_shutdown_function(function () {
    $err = error_get_last();
    if ($err && in_array($err['type'], [E_ERROR, E_PARSE, E_CORE_ERROR, E_COMPILE_ERROR])) {
        if (!headers_sent()) {
            header('Content-Type: application/json');
        }
        echo json_encode([
            "status"  => false,
            "message" => "PHP Error: " . $err['message'] . " (baris " . $err['line'] . ")"
        ]);
    }
});

$method = $_SERVER['REQUEST_METHOD'];

$namaBulan = [
    1 => "Januari", 2 => "Februari", 3 => "Maret", 4 => "April",
    5 => "Mei", 6 => "Juni", 7 => "Juli", 8 => "Agustus",
    9 => "September", 10 => "Oktober", 11 => "November", 12 => "Desember"
];

// ==========================================================
// GET → ambil semua data (dipakai untuk mengisi dashboard & tabel)
// ==========================================================
if ($method === 'GET') {
    $query = mysqli_query($conn, "SELECT * FROM penjualan ORDER BY tanggal ASC");

    if (!$query) {
        kirimError("Gagal mengambil data: " . mysqli_error($conn));
    }

    $data = [];
    while ($row = mysqli_fetch_assoc($query)) {
        $data[] = $row;
    }

    echo json_encode($data);
    exit;
}

// ==========================================================
// POST → tambah / ubah / hapus data
// Body dikirim sebagai JSON dari index.html: { action: "...", ... }
// ==========================================================
if ($method === 'POST') {
    $input = json_decode(file_get_contents("php://input"), true);

    if ($input === null) {
        kirimError("Data yang dikirim bukan JSON yang valid.");
    }

    $action = $input['action'] ?? '';

    if ($action === 'tambah' || $action === 'ubah') {
        // Validasi field wajib
        foreach (['tanggal', 'nilai', 'supplier', 'delivery'] as $field) {
            if (!isset($input[$field]) || $input[$field] === '') {
                kirimError("Field '$field' wajib diisi.");
            }
        }

        $tanggal  = $input['tanggal'];
        $nilai    = (float) $input['nilai'];
        $supplier = trim($input['supplier']);
        $delivery = trim($input['delivery']);

        $ts = strtotime($tanggal);
        if ($ts === false) {
            kirimError("Format tanggal tidak valid: $tanggal");
        }
        $tahun = (int) date('Y', $ts);
        $bulan = $namaBulan[(int) date('n', $ts)];

        if ($action === 'tambah') {
            $stmt = mysqli_prepare($conn, "INSERT INTO penjualan (tahun, bulan, tanggal, nilai, supplier, delivery) VALUES (?,?,?,?,?,?)");
            if (!$stmt) {
                kirimError("Gagal menyiapkan query INSERT: " . mysqli_error($conn));
            }
            mysqli_stmt_bind_param($stmt, "issdss", $tahun, $bulan, $tanggal, $nilai, $supplier, $delivery);
        } else {
            if (!isset($input['id']) || $input['id'] === '') {
                kirimError("ID data yang akan diubah tidak ditemukan.");
            }
            $id = (int) $input['id'];

            $stmt = mysqli_prepare($conn, "UPDATE penjualan SET tahun=?, bulan=?, tanggal=?, nilai=?, supplier=?, delivery=? WHERE id=?");
            if (!$stmt) {
                kirimError("Gagal menyiapkan query UPDATE: " . mysqli_error($conn));
            }
            mysqli_stmt_bind_param($stmt, "issdssi", $tahun, $bulan, $tanggal, $nilai, $supplier, $delivery, $id);
        }

        $ok = mysqli_stmt_execute($stmt);
        if (!$ok) {
            kirimError("Gagal menyimpan data: " . mysqli_stmt_error($stmt));
        }

        echo json_encode(["status" => true, "message" => $action === 'tambah' ? "Data berhasil ditambahkan" : "Data berhasil diubah"]);
        exit;
    }

    if ($action === 'hapus') {
        if (!isset($input['id']) || $input['id'] === '') {
            kirimError("ID data yang akan dihapus tidak ditemukan.");
        }
        $id = (int) $input['id'];

        $stmt = mysqli_prepare($conn, "DELETE FROM penjualan WHERE id=?");
        if (!$stmt) {
            kirimError("Gagal menyiapkan query DELETE: " . mysqli_error($conn));
        }
        mysqli_stmt_bind_param($stmt, "i", $id);
        $ok = mysqli_stmt_execute($stmt);

        if (!$ok) {
            kirimError("Gagal menghapus data: " . mysqli_stmt_error($stmt));
        }

        echo json_encode(["status" => true, "message" => "Data berhasil dihapus"]);
        exit;
    }

    kirimError("Aksi tidak dikenali: '$action'");
}

kirimError("Metode tidak didukung: $method");