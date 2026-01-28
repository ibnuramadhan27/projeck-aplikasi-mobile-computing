<?php
require_once("../config/cors.php");
require_once("../config/db.php");
require_once("../config/response.php");

$id = (int)($_POST["id"] ?? 0);
$title = trim($_POST["title"] ?? "");
$synopsis = trim($_POST["synopsis"] ?? "");
$image_url = trim($_POST["image_url"] ?? "");
$genre = trim($_POST["genre"] ?? "");

if ($id<=0) json_response(false, "ID tidak valid");
if ($title=="") json_response(false, "Title wajib");

$stmt = $conn->prepare("UPDATE anime SET title=?, synopsis=?, image_url=?, genre=? WHERE id=?");
$stmt->bind_param("ssssi", $title,$synopsis,$image_url,$genre,$id);

if ($stmt->execute()) json_response(true, "Anime diupdate");
json_response(false, "Gagal update anime");
