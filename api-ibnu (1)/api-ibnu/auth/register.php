<?php
require_once("../config/cors.php");
require_once("../config/db.php");
require_once("../config/response.php");

$username = trim($_POST["username"] ?? "");
$email    = trim($_POST["email"] ?? "");
$password = trim($_POST["password"] ?? "");

if ($username=="" || $email=="" || $password=="") {
  json_response(false, "Username, Gmail, dan password wajib diisi");
}

if (strlen($username) < 3) {
  json_response(false, "Username minimal 3 karakter");
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
  json_response(false, "Format email tidak valid");
}

if (!preg_match('/@gmail\.com$/i', $email)) {
  json_response(false, "Harus menggunakan email Gmail (@gmail.com)");
}

// cek username sudah dipakai
$checkU = $conn->prepare("SELECT id FROM users WHERE username=?");
$checkU->bind_param("s", $username);
$checkU->execute();
$resU = $checkU->get_result();
if ($resU && $resU->num_rows > 0) {
  json_response(false, "Username sudah digunakan");
}

// cek email sudah dipakai
$checkE = $conn->prepare("SELECT id FROM users WHERE email=?");
$checkE->bind_param("s", $email);
$checkE->execute();
$resE = $checkE->get_result();
if ($resE && $resE->num_rows > 0) {
  json_response(false, "Email sudah terdaftar");
}

$hash = password_hash($password, PASSWORD_BCRYPT);
$stmt = $conn->prepare("INSERT INTO users(username,email,password_hash) VALUES(?,?,?)");
$stmt->bind_param("sss", $username, $email, $hash);

if ($stmt->execute()) {
  json_response(true, "Register berhasil");
}
json_response(false, "Register gagal");
