<?php
require_once "../modelos/Tienda.php";
header('Content-Type: application/json; charset=utf-8');

$tienda = new Tienda(); //instancia del modelo

// Decodifica las entidades HTML guardadas en la BD (ej: "70&amp;amp;quot;" → '70"') para mostrar texto limpio
function textoPlano($texto)
{
    $texto = (string)$texto;
    $anterior = null;
    while ($texto !== $anterior) {
        $anterior = $texto;
        $texto = html_entity_decode($texto, ENT_QUOTES, 'UTF-8');
    }
    return $texto;
}

// Recorta un texto recibido al largo máximo de la columna
function recortar($texto, $largo)
{
    $texto = trim((string)$texto);
    return function_exists('mb_substr') ? mb_substr($texto, 0, $largo, 'UTF-8') : substr($texto, 0, $largo);
}

function longitudTextoUtf8Tienda($texto)
{
    if (function_exists('mb_strlen')) {
        return mb_strlen($texto, 'UTF-8');
    }
    $cantidad = preg_match_all('/./us', $texto);
    return $cantidad === false ? strlen($texto) : $cantidad;
}

function textoPostTienda($campo)
{
    return isset($_POST[$campo]) && is_string($_POST[$campo]) ? trim($_POST[$campo]) : '';
}

// Arma el array de un producto para enviar al navegador
function armarProducto($reg)
{
    $reg = (object)$reg;
    return array(
        "idarticulo" => (int)$reg->idarticulo,
        "nombre" => textoPlano($reg->nombre),
        "categoria" => isset($reg->categoria) ? textoPlano($reg->categoria) : "",
        "marca" => isset($reg->marca) && $reg->marca !== null ? textoPlano($reg->marca) : "",
        "descripcion" => isset($reg->descripcion) ? textoPlano($reg->descripcion) : "",
        "codigo" => isset($reg->codigo) ? $reg->codigo : "",
        "precio_venta" => $reg->precio_venta !== null ? (float)$reg->precio_venta : null,
        "precio_formateado" => $reg->precio_venta !== null ? "$" . number_format((float)$reg->precio_venta, 2, ",", ".") : null, // "$1.500.000,00"
        "stock" => isset($reg->stock) ? (int)$reg->stock : 0,
        "imagen" => !empty($reg->imagen) ? $reg->imagen : "" // vacío = el JS muestra la imagen por defecto
    );
}

// CAPTURA LOS PARÁMETROS GET
$categoria = isset($_GET["categoria"]) ? limpiarCadena($_GET["categoria"]) : "";
$marca = isset($_GET["marca"]) ? limpiarCadena($_GET["marca"]) : "";
$buscar = isset($_GET["buscar"]) ? limpiarCadena(trim($_GET["buscar"])) : "";
$ordenar = isset($_GET["ordenar"]) ? limpiarCadena($_GET["ordenar"]) : "";
$pagina = isset($_GET["pagina"]) ? max(1, (int)$_GET["pagina"]) : 1;
$idarticulo = isset($_GET["idarticulo"]) ? (int)$_GET["idarticulo"] : 0;
// Configuración de paginación
$productos_por_pagina = 8;

$op = isset($_GET["op"]) ? $_GET["op"] : "";

switch ($op) {
    case 'listarProductos':
        // Total de productos que coinciden con los filtros (para la paginación)
        $total_productos = $tienda->contarProductos($categoria, $marca, $buscar);
        $total = (int)$total_productos['total'];
        $total_paginas = (int)ceil($total / $productos_por_pagina);
        $pagina = $total_paginas > 0 ? min($pagina, $total_paginas) : 1;
        $offset = ($pagina - 1) * $productos_por_pagina;

        $rspta = $tienda->listarProductos($categoria, $marca, $buscar, $ordenar, $productos_por_pagina, $offset);
        $data = Array();

        while ($reg = $rspta->fetch_object()) {
            $data[] = armarProducto($reg);
        }

        $results = array(
            "productos" => $data,
            "total_productos" => $total,
            "total_paginas" => $total_paginas,
            "pagina_actual" => $pagina,
            "productos_por_pagina" => $productos_por_pagina
        );

        echo json_encode($results);
        break;

    case 'listarCategorias':
        $rspta = $tienda->listarCategorias();
        $data = Array();

        while ($reg = $rspta->fetch_object()) {
            $data[] = array(
                "idcategoria" => (int)$reg->idcategoria,
                "nombre" => textoPlano($reg->nombre)
            );
        }

        echo json_encode($data);
        break;

    case 'listarMarcas':
        $rspta = $tienda->listarMarcas();
        $data = Array();

        while ($reg = $rspta->fetch_object()) {
            $data[] = array(
                "idmarca" => (int)$reg->idmarca,
                "nombre" => textoPlano($reg->nombre)
            );
        }

        echo json_encode($data);
        break;

    case 'mostrarProducto':
        $rspta = $tienda->mostrarProducto($idarticulo);

        if ($rspta) {
            echo json_encode(armarProducto($rspta));
        } else {
            echo json_encode(array("error" => "Producto no encontrado"));
        }
        break;

    case 'productosRelacionados':
        $producto = $tienda->mostrarProducto($idarticulo);
        $data = Array();

        if ($producto) {
            $rspta = $tienda->productosRelacionados($producto['idcategoria'], $idarticulo, 4);
            while ($reg = $rspta->fetch_object()) {
                $data[] = armarProducto($reg);
            }
        }

        echo json_encode($data);
        break;

    case 'confirmarPedido':
        $tipos_validos = array("DNI", "CUIT", "Pasaporte");
        $errores_campos = array();
        foreach (array("nombre", "tipo_documento", "num_documento", "email", "telefono", "direccion") as $campo) {
            if (isset($_POST[$campo]) && !is_string($_POST[$campo])) {
                $errores_campos[$campo] = "El formato de este dato no es válido.";
            }
        }

        $nombre_raw = textoPostTienda("nombre");
        $nombre_normalizado = preg_replace('/\s+/u', ' ', $nombre_raw);
        $nombre = $nombre_normalizado === null ? $nombre_raw : $nombre_normalizado;
        $tipo_documento = textoPostTienda("tipo_documento");
        $num_documento = textoPostTienda("num_documento");
        $email_original = textoPostTienda("email");
        $telefono = textoPostTienda("telefono");
        $direccion_raw = textoPostTienda("direccion");
        $direccion_normalizada = preg_replace('/\s+/u', ' ', $direccion_raw);
        $direccion = $direccion_normalizada === null ? $direccion_raw : $direccion_normalizada;

        if (!isset($errores_campos["nombre"])) {
            $largo = longitudTextoUtf8Tienda($nombre);
            $nombre_valido = preg_match('/^[\p{L}\p{M}]+(?:[ \'\x{2019}-][\p{L}\p{M}]+)*$/u', $nombre) === 1;
            if ($largo < 3 || $largo > 100 || !$nombre_valido) {
                $errores_campos["nombre"] = "Ingresá un nombre de 3 a 100 letras.";
            }
        }

        if (!isset($errores_campos["tipo_documento"]) && !in_array($tipo_documento, $tipos_validos, true)) {
            $errores_campos["tipo_documento"] = "Elegí DNI, CUIT o pasaporte.";
        }

        if (!isset($errores_campos["num_documento"])) {
            $documento_valido = false;
            if ($tipo_documento === "DNI") {
                $documento_valido = preg_match('/^[0-9]{7,8}$/', $num_documento) === 1;
            } elseif ($tipo_documento === "CUIT") {
                $documento_valido = preg_match('/^[0-9]{11}$/', $num_documento) === 1;
            } elseif ($tipo_documento === "Pasaporte") {
                $documento_valido = preg_match('/^[A-Za-z0-9]{6,20}$/', $num_documento) === 1;
            }
            if (!$documento_valido) {
                $errores_campos["num_documento"] = "El documento no coincide con el tipo seleccionado.";
            }
        }

        if (!isset($errores_campos["email"]) && (longitudTextoUtf8Tienda($email_original) > 50 || !filter_var($email_original, FILTER_VALIDATE_EMAIL))) {
            $errores_campos["email"] = "Ingresá un email válido de hasta 50 caracteres.";
        }

        if (!isset($errores_campos["telefono"]) && $telefono !== "") {
            $digitos_telefono = preg_replace('/[^0-9]/', '', $telefono);
            $telefono_valido = longitudTextoUtf8Tienda($telefono) <= 20
                && preg_match('/^\+?[0-9][0-9\s().-]*$/', $telefono) === 1
                && strlen($digitos_telefono) >= 7
                && strlen($digitos_telefono) <= 15;
            if (!$telefono_valido) {
                $errores_campos["telefono"] = "El teléfono debe tener de 7 a 15 dígitos.";
            }
        }

        if (!isset($errores_campos["direccion"])) {
            $largo = longitudTextoUtf8Tienda($direccion);
            $direccion_valida = $largo >= 5 && $largo <= 70
                && preg_match('/[\p{L}\p{N}]/u', $direccion) === 1
                && preg_match('/^[\p{L}\p{M}\p{N}\s.,#\/\'ºª°-]+$/u', $direccion) === 1;
            if (!$direccion_valida) {
                $errores_campos["direccion"] = "La dirección debe tener de 5 a 70 caracteres válidos.";
            }
        }

        if (count($errores_campos) > 0) {
            echo json_encode(array(
                "ok" => false,
                "mensaje" => implode(". ", array_values($errores_campos)),
                "errores" => $errores_campos
            ));
            break;
        }

        $cliente = array(
            "nombre" => limpiarCadena(recortar($nombre, 100)),
            "tipo_documento" => limpiarCadena($tipo_documento),
            "num_documento" => limpiarCadena(recortar($num_documento, 20)),
            "direccion" => limpiarCadena(recortar($direccion, 70)),
            "telefono" => limpiarCadena(recortar($telefono, 20)),
            "email" => limpiarCadena(recortar($email_original, 50))
        );

        $items_recibidos = isset($_POST["items"]) && is_string($_POST["items"]);
        $items_payload = $items_recibidos ? $_POST["items"] : "";
        $items_json = json_decode($items_payload, true);
        $items = array();
        $items_invalidos = !$items_recibidos
            || json_last_error() !== JSON_ERROR_NONE
            || !is_array($items_json)
            || count($items_json) === 0;

        if (!$items_invalidos) {
            foreach ($items_json as $item) {
                if (!is_array($item) || !array_key_exists("idarticulo", $item) || !array_key_exists("cantidad", $item)) {
                    $items_invalidos = true;
                    break;
                }

                $id = $item["idarticulo"];
                $cantidad = $item["cantidad"];
                if (!is_int($id) || !is_int($cantidad) || $id <= 0 || $cantidad <= 0 || $cantidad > 999) {
                    $items_invalidos = true;
                    break;
                }

                $cantidad_acumulada = (isset($items[$id]) ? $items[$id] : 0) + $cantidad;
                if ($cantidad_acumulada > 999) {
                    $items_invalidos = true;
                    break;
                }
                $items[$id] = $cantidad_acumulada;
            }
        }

        if ($items_invalidos || count($items) === 0) {
            echo json_encode(array(
                "ok" => false,
                "mensaje" => "El carrito contiene productos o cantidades inválidas. Actualizá la página e intentá de nuevo."
            ));
            break;
        }

        echo json_encode($tienda->registrarPedido($cliente, $items));
        break;

    default:
        echo json_encode(array("error" => "Operación no válida"));
        break;
}
?>
