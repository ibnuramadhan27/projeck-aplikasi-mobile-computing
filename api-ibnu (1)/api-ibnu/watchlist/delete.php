<?php
require_once("../config/cors.php");
require_once("../config/db.php");
require_once("../config/response.php");

$id = (int)($_POST["id"] ?? 0);
if ($id<=0) json_response(false, "ID tidak valid");

$stmt = $conn->prepare("DELETE FROM watchlist WHERE id=?");
$stmt->bind_param("i", $id);

if ($stmt->execute()) json_response(true, "Watchlist dihapus");
json_response(false, "Gagal hapus watchlist");
