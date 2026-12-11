<?php
/** Conserva la imagen actual o guarda un archivo de imagen validado por su contenido. */
function guardarImagenOpcional($campo, $directorio, $imagenActual = '')
{
    $imagenActual = basename((string)$imagenActual);
    if (!isset($_FILES[$campo]) || $_FILES[$campo]['error'] === UPLOAD_ERR_NO_FILE) {
        if ($imagenActual !== '' && !preg_match('/^[A-Za-z0-9_.-]{1,50}$/', $imagenActual)) {
            throw new RuntimeException('El nombre de la imagen actual no es válido.');
        }
        return $imagenActual;
    }

    $archivo = $_FILES[$campo];
    if ($archivo['error'] !== UPLOAD_ERR_OK || !is_uploaded_file($archivo['tmp_name'])) {
        throw new RuntimeException('No se pudo recibir la imagen.');
    }
    if ($archivo['size'] > 5 * 1024 * 1024) {
        throw new RuntimeException('La imagen no puede superar los 5 MB.');
    }

    $tiposPermitidos = array(
        'image/jpeg' => '.jpg',
        'image/png' => '.png',
        'image/webp' => '.webp'
    );
    $finfo = new finfo(FILEINFO_MIME_TYPE);
    $tipo = $finfo->file($archivo['tmp_name']);
    if (!isset($tiposPermitidos[$tipo])) {
        throw new RuntimeException('Formato de imagen no permitido. Usá JPG, PNG o WebP.');
    }

    $nombre = bin2hex(random_bytes(16)) . $tiposPermitidos[$tipo];
    if (!move_uploaded_file($archivo['tmp_name'], rtrim($directorio, '/\\') . DIRECTORY_SEPARATOR . $nombre)) {
        throw new RuntimeException('No se pudo guardar la imagen.');
    }
    return $nombre;
}
