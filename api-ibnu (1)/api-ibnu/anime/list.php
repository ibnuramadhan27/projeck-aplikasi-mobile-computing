<?php
require_once("../config/cors.php");
require_once("../config/db.php");
require_once("../config/response.php");

$q = trim($_GET["q"] ?? "");
if ($q !== "") {
  $like = "%".$q."%";
  $stmt = $conn->prepare("SELECT * FROM anime WHERE title LIKE ? ORDER BY id DESC");
  $stmt->bind_param("s", $like);
} else {
  $stmt = $conn->prepare("SELECT * FROM anime ORDER BY id DESC");
}
$stmt->execute();
$res = $stmt->get_result();

$data = [];
while($row = $res->fetch_assoc()) $data[] = $row;

json_response(true, "OK", $data);
