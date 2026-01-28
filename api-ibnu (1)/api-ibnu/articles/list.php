<?php
require_once("../config/cors.php");
require_once("../config/db.php");
require_once("../config/response.php");

$stmt = $conn->prepare("SELECT * FROM articles ORDER BY id DESC");
$stmt->execute();
$res = $stmt->get_result();

$data = [];
while($row = $res->fetch_assoc()) $data[] = $row;

json_response(true, "OK", $data);
