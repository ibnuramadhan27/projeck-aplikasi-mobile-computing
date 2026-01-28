<?php
require_once("../config/cors.php");
require_once("../config/db.php");
require_once("../config/response.php");

$title = trim($_POST["title"] ?? "");
$synopsis = trim($_POST["synopsis"] ?? "");
$image_url = trim($_POST["image_url"] ?? "");
$genre = trim($_POST["genre"] ?? "");

if ($title=="") json_response(false, "Title wajib");

$stmt = $conn->prepare("INSERT INTO anime(title,synopsis,image_url,genre) VALUES(?,?,?,?)");
$stmt->bind_param("ssss", $title,$synopsis,$image_url,$genre);

if ($stmt->execute()) json_response(true, "Anime ditambahkan");
json_response(false, "Gagal menambah anime");
