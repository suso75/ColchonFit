<?php session_start();
require_once('baseDatos.php');


if($_SERVER['REQUEST_METHOD'] == "POST"){
    if(isset($_REQUEST['categoria']) && isset($_REQUEST['url']) && isset($_REQUEST['existencias']) && isset($_REQUEST['precio']) && isset($_REQUEST['descripcion']) && isset($_REQUEST['nombre']) && isset($_REQUEST['idProd']) && isset($_REQUEST['imagen'])){
        $codigo = $_REQUEST['idProd'];
        $nombre = $_REQUEST['nombre'];
        $descripcion = $_REQUEST['descripcion'];
        $precio = $_REQUEST['precio'];
        $existencias = $_REQUEST['existencias'];
        $imagen = $_REQUEST['imagen'];
        $categoria = $_REQUEST['categoria'];
        $url = $_REQUEST['url'];
        if(alterProducto($codigo,$nombre,$descripcion,$precio,$imagen,$existencias,$categoria))
            $_SESSION['mensaje'] = $nombre . " ha sido modificado correctamente";
        else    
            $_SESSION['mensaje'] = "Error al modificar el producto";
    }
    else
        $_SESSION['mensaje'] = "No se han rellenado todos los campos";
}
else
    $_SESSION['mensaje'] = "Error: no se hizo el método POST";
header("Location: " . $url);
?>