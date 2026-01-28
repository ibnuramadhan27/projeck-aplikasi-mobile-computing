<?php
require_once("../config/cors.php");
require_once("../config/db.php");
require_once("../config/response.php");

$email    = trim($_POST["email"] ?? "");
$password = trim($_POST["password"] ?? "");

if ($email=="" || $password=="") {
  json_response(false, "Gmail dan password wajib diisi");
}

$stmt = $conn->prepare("SELECT id, username, password_hash FROM users WHERE email=?");
$stmt->bind_param("s", $email);
$stmt->execute();
$res = $stmt->get_result();
$user = $res->fetch_assoc();

if (!$user) json_response(false, "Email belum terdaftar");

if (!password_verify($password, $user["password_hash"])) {
  json_response(false, "Password salah");
}

$token = base64_encode($user["id"]."|".$email."|".time());

json_response(true, "Login berhasil", [
  "user_id" => (int)$user["id"],
  "email" => $email,
  "username" => $user["username"],
  "token" => $token
]);
