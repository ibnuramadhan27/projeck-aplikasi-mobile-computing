<?php
function json_response($success, $message, $data=null) {
  header("Content-Type: application/json");
  echo json_encode([
    "success" => $success,
    "message" => $message,
    "data" => $data
  ]);
  exit;
}
