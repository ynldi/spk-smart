<?php
// Koneksi
$conn = mysqli_connect("localhost", "root", "", "smart_db");
// Cek
if (!$conn) {
    die("Gagal terkoneksi : " . mysqli_connect_error());
}
