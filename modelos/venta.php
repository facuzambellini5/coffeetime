<?php 
//Incluímos inicialmente la conexión a la base de datos
require "../config/Conexion.php";
 
Class Venta
{
    //Implementamos nuestro constructor
    public function __construct()
    {
 
    }
 
    //Implementamos un método para insertar registros
    public function insertar($idcliente,$idusuario,$tipo_comprobante,$serie_comprobante,$num_comprobante,$fecha_hora,$impuesto,$total_venta,$idarticulo,$cantidad,$precio_venta,$descuento)
    {
        if (!is_array($idarticulo) || !is_array($cantidad) || !is_array($precio_venta) || !is_array($descuento) || count($idarticulo) === 0 || count($idarticulo) !== count($cantidad) || count($idarticulo) !== count($precio_venta) || count($idarticulo) !== count($descuento)) { return false; }
        global $conexion;
        $conexion->begin_transaction();
        try {
            $sql="INSERT INTO venta (idcliente,idusuario,tipo_comprobante,serie_comprobante,num_comprobante,fecha_hora,impuesto,total_venta,estado) VALUES ('$idcliente','$idusuario','$tipo_comprobante','$serie_comprobante','$num_comprobante','$fecha_hora','$impuesto','$total_venta','Aceptado')";
            if (!ejecutarConsulta($sql)) { throw new Exception('No se pudo guardar la venta'); }
            $idventanew=(int)$conexion->insert_id;
            for ($i = 0; $i < count($idarticulo); $i++) {
                $sql_detalle = "INSERT INTO detalle_venta(idventa,idarticulo,cantidad,precio_venta,descuento) VALUES ('$idventanew','" . (int)$idarticulo[$i] . "','" . (int)$cantidad[$i] . "','" . (float)$precio_venta[$i] . "','" . (float)$descuento[$i] . "')";
                if (!ejecutarConsulta($sql_detalle)) { throw new Exception('No se pudo guardar el detalle de la venta'); }
            }
            $conexion->commit();
            return true;
        } catch (Throwable $e) {
            $conexion->rollback();
            return false;
        }
    }
 
     
    //Implementamos un método para anular la venta
    public function anular($idventa)
    {
        $sql="UPDATE venta SET estado='Anulado' WHERE idventa='$idventa'";
        return ejecutarConsulta($sql);
    }
 
 
    //Implementar un método para mostrar los datos de un registro a modificar
    public function mostrar($idventa)
    {
        $sql="SELECT v.idventa,DATE(v.fecha_hora) as fecha,v.idcliente,p.nombre as cliente,u.idusuario,u.nombre as usuario,v.tipo_comprobante,v.serie_comprobante,v.num_comprobante,v.total_venta,v.impuesto,v.estado FROM venta v INNER JOIN persona p ON v.idcliente=p.idpersona INNER JOIN usuario u ON v.idusuario=u.idusuario WHERE v.idventa='$idventa'";
        return ejecutarConsultaSimpleFila($sql);
    }
 
    public function listarDetalle($idventa)
    {
        $sql="SELECT dv.idventa,dv.idarticulo,a.nombre,dv.cantidad,dv.precio_venta,dv.descuento,(dv.cantidad*dv.precio_venta-dv.descuento) as subtotal FROM detalle_venta dv inner join articulo a on dv.idarticulo=a.idarticulo where dv.idventa='$idventa'";
        return ejecutarConsulta($sql);
    }
 
    //Implementar un método para listar los registros
    //$origen: "" = todas | "web" = pedidos de la tienda online (serie WEB) | "local" = ventas cargadas en el sistema
    public function listar($origen="")
    {
        $sql="SELECT v.idventa,DATE(v.fecha_hora) as fecha,v.idcliente,p.nombre as cliente,u.idusuario,u.nombre as usuario,v.tipo_comprobante,v.serie_comprobante,v.num_comprobante,v.total_venta,v.impuesto,v.estado FROM venta v INNER JOIN persona p ON v.idcliente=p.idpersona INNER JOIN usuario u ON v.idusuario=u.idusuario";

        if ($origen=='web')
        {
            $sql.=" WHERE v.serie_comprobante='WEB'";
        }
        else if ($origen=='local')
        {
            $sql.=" WHERE (v.serie_comprobante IS NULL OR v.serie_comprobante<>'WEB')";
        }

        $sql.=" ORDER by v.idventa desc";
        return ejecutarConsulta($sql);
    }
    public function ventacabecera($idventa)
    {
        $sql="SELECT v.idventa,v.idcliente,p.nombre as cliente, p.direccion,p.tipo_documento,p.num_documento,p.email,p.telefono,v.idusuario,u.nombre as usuario, v.tipo_comprobante,v.serie_comprobante,v.num_comprobante,date(v.fecha_hora) as fecha,v.impuesto,v.total_venta FROM venta v INNER JOIN persona p on v.idcliente=p.idpersona INNER JOIN usuario u on v.idusuario=u.idusuario WHERE v.idventa='$idventa'";
        
        return ejecutarConsulta($sql);
    }
    public function ventadetalle($idventa)
    {
        $sql="SELECT a.nombre as articulo,a.codigo,d.cantidad,d.precio_venta,d.descuento,(d.cantidad*d.precio_venta-d.descuento) as subtotal FROM detalle_venta d INNER JOIN articulo a on d.idarticulo=a.idarticulo WHERE d.idventa='$idventa'";
        return ejecutarConsulta($sql);
    }
    
     
}
?>
