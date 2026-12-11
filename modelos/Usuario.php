<?php 
//Incluímos inicialmente la conexión a la base de datos
require "../config/Conexion.php";

Class Usuario
{
	//Implementamos nuestro constructor
	public function __construct()
	{

	}

	//Implementamos un método para insertar registros
	public function insertar($nombre,$tipo_documento,$num_documento,$direccion,$telefono,$email,$cargo,$login, $clave,$imagen,$permisos)
	{
		return $this->guardarConPermisos(null, $nombre, $tipo_documento, $num_documento, $direccion, $telefono, $email, $cargo, $login, $clave, $imagen, $permisos);
	}
	//Implementamos un método para editar registros
	public function editar($idusuario,$nombre,$tipo_documento,$num_documento,$direccion,$telefono,$email,$cargo,$login, $clave,$imagen,$permisos)
	{
		return $this->guardarConPermisos((int)$idusuario, $nombre, $tipo_documento, $num_documento, $direccion, $telefono, $email, $cargo, $login, $clave, $imagen, $permisos);
	}

	/** Guarda usuario y permisos como una única operación. Una clave vacía conserva la existente. */
	private function guardarConPermisos($idusuario, $nombre, $tipo_documento, $num_documento, $direccion, $telefono, $email, $cargo, $login, $clave, $imagen, $permisos)
	{
		global $conexion;
		$permisos = is_array($permisos) ? array_values(array_unique(array_filter(array_map('intval', $permisos), function ($id) { return $id > 0; }))) : array();
		$conexion->begin_transaction();
		try {
			if ($idusuario === null) {
				$sql = "INSERT INTO usuario(nombre,tipo_documento,num_documento,direccion,telefono,email,cargo,login,clave,imagen,condicion) VALUES ('$nombre','$tipo_documento','$num_documento','$direccion','$telefono','$email','$cargo','$login','$clave','$imagen','1')";
				if (!ejecutarConsulta($sql)) { throw new Exception('No se pudo guardar el usuario'); }
				$idusuario = (int)$conexion->insert_id;
			} else {
				$sql = "UPDATE usuario SET nombre='$nombre',tipo_documento='$tipo_documento',num_documento='$num_documento',direccion='$direccion',telefono='$telefono',email='$email',cargo='$cargo',login='$login',imagen='$imagen'";
				if ($clave !== null && $clave !== '') { $sql .= ",clave='$clave'"; }
				$sql .= " WHERE idusuario='" . (int)$idusuario . "'";
				if (!ejecutarConsulta($sql)) { throw new Exception('No se pudo actualizar el usuario'); }
				if (!ejecutarConsulta("DELETE FROM usuario_permiso WHERE idusuario='" . (int)$idusuario . "'")) { throw new Exception('No se pudieron actualizar los permisos'); }
			}

			foreach ($permisos as $idpermiso) {
				if (!ejecutarConsulta("INSERT INTO usuario_permiso(idusuario,idpermiso) VALUES ('" . (int)$idusuario . "','" . (int)$idpermiso . "')")) {
					throw new Exception('No se pudieron guardar los permisos');
				}
			}
			$conexion->commit();
			return true;
		} catch (Throwable $e) {
			$conexion->rollback();
			return false;
		}
	}

	//Implementamos un método para activar categorías
	public function activar($idusuario)
	{
		$sql="UPDATE usuario SET condicion='1' WHERE idusuario='$idusuario'";
		return ejecutarConsulta($sql);
	}

	//Implementar un método para mostrar los datos de un registro a modificar
	public function mostrar($idusuario)
	{
		$sql="SELECT idusuario,nombre,tipo_documento,num_documento,direccion,telefono,email,cargo,login,imagen,condicion FROM usuario WHERE idusuario='" . (int)$idusuario . "'";
		return ejecutarConsultaSimpleFila($sql);
	}

	//Implementar un método para listar los registros
	public function listar()
	{
		$sql="SELECT idusuario,nombre,tipo_documento,num_documento,direccion,telefono,email,cargo,login,imagen,condicion FROM usuario";
		return ejecutarConsulta($sql);		
	}
	//Implementar un método para listar los permisos marcados en la consulta
	public function listarmarcados($idusuario)
	{
		$sql="SELECT * FROM usuario_permiso WHERE idusuario='$idusuario'";
		return ejecutarConsulta($sql);
	}
	//funcion para ver si el usuario tiene acceso al sistema
	public function verificar($login,$clave)
	{
		$sql="SELECT idusuario,nombre,tipo_documento,num_documento,telefono,email,cargo,imagen,login,clave FROM usuario WHERE login='$login' AND condicion='1' LIMIT 1";
		$rspta = ejecutarConsulta($sql);
		if (!$rspta) { return false; }
		$usuario = $rspta->fetch_object();
		if (!$usuario) { return false; }
		$valida = password_verify($clave, $usuario->clave);
		// Compatibilidad con las claves SHA-256 existentes: se actualizan al formato seguro al iniciar sesión.
		if (!$valida && preg_match('/^[a-f0-9]{64}$/i', $usuario->clave) && hash_equals(strtolower($usuario->clave), hash('sha256', $clave))) {
			$nuevaClave = password_hash($clave, PASSWORD_DEFAULT);
			if ($nuevaClave !== false) { ejecutarConsulta("UPDATE usuario SET clave='" . mysqli_real_escape_string($GLOBALS['conexion'], $nuevaClave) . "' WHERE idusuario='" . (int)$usuario->idusuario . "'"); }
			$valida = true;
		}
		if (!$valida) { return false; }
		unset($usuario->clave);
		return $usuario;

	}
	
}

?>
