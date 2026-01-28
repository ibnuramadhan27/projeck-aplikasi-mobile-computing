<?php
require_once("../config/cors.php");
require_once("../config/db.php");
require_once("../config/response.php");

$user_id = (int)($_GET["user_id"] ?? 0);
if ($user_id<=0) json_response(false, "user_id wajib");

$stmt = $conn->prepare("
  SELECT w.*, a.title, a.image_url, a.genre
  FROM watchlist w
  JOIN anime a ON a.id = w.anime_id
  WHERE w.user_id=?
  ORDER BY w.updated_at DESC
");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$res = $stmt->get_result();

$data = [];
while($row = $res->fetch_assoc()) $data[] = $row;

json_response(true, "OK", $data);
