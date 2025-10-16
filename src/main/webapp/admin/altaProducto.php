<?php session_start();
require_once('baseDatos.php');

if($_SERVER['REQUEST_METHOD'] == "POST"){
    if(isset($_REQUEST['nombre']) && isset($_REQUEST['descripcion']) && isset($_REQUEST['precio']) && isset($_REQUEST['existencias']) && isset($_REQUEST['imagen']) && isset($_REQUEST['categoria'])){
        $nombre = $_REQUEST['nombre'];
        $descripcion = $_REQUEST['descripcion'];
        $precio = $_REQUEST['precio'];
        $existencias = $_REQUEST['existencias'];
        $imagen = $_REQUEST['imagen'];
        $categoria = $_REQUEST['categoria'];

        if(altaProducto($nombre,$descripcion,$precio,$imagen,$existencias,$categoria))
            $_SESSION['mensaje'] = $nombre ." se ha dado de alta un nuevo producto correctamente";
        else    
            $_SESSION['mensaje'] = "Error al dar alta producto";
    }
    else{
        $_SESSION['mensaje'] = "No se han rellenado todos los campos correctamente";
    }
}
else
    $_SESSION['mensaje'] = "Error: no se hizo el método POST";
header("Location: ./productos.php");
?>