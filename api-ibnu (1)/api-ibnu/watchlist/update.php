<?php
require_once("../config/cors.php");
require_once("../config/db.php");
require_once("../config/response.php");

$id = (int)($_POST["id"] ?? 0);
$status = trim($_POST["status"] ?? "Plan");
$progress = (int)($_POST["progress_episode"] ?? 0);
$note = trim($_POST["note"] ?? "");

if ($id<=0) json_response(false, "ID tidak valid");

$stmt = $conn->prepare("UPDATE watchlist SET status=?, progress_episode=?, note=? WHERE id=?");
$stmt->bind_param("sisi", $status,$progress,$note,$id);

if ($stmt->execute()) json_response(true, "Watchlist diupdate");
json_response(false, "Gagal update watchlist");
