<?php
// Endpoint de una versión anterior del catálogo que consultaba otra base de datos.
http_response_code(410);
header("Content-Type: application/json; charset=utf-8");
echo json_encode(array("success" => false, "message" => "Este endpoint fue reemplazado por la tienda coffeetime."), JSON_UNESCAPED_UNICODE);
