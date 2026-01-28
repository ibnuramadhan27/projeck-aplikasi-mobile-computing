<?php
require_once("../config/cors.php");
require_once("../config/db.php");
require_once("../config/response.php");

$user_id = (int)($_POST["user_id"] ?? 0);
$anime_id = (int)($_POST["anime_id"] ?? 0);
$status = trim($_POST["status"] ?? "Plan");
$progress = (int)($_POST["progress_episode"] ?? 0);
$note = trim($_POST["note"] ?? "");

if ($user_id<=0 || $anime_id<=0) json_response(false, "user_id & anime_id wajib");

$stmt = $conn->prepare("INSERT INTO watchlist(user_id,anime_id,status,progress_episode,note) VALUES(?,?,?,?,?)");
$stmt->bind_param("iisis", $user_id,$anime_id,$status,$progress,$note);

if ($stmt->execute()) json_response(true, "Masuk watchlist");
json_response(false, "Gagal menambah watchlist");
