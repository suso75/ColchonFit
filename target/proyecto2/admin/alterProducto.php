<?php session_start();
require_once('baseDatos.php');

$codigo = $_REQUEST['idProd'];
$nombre = $_REQUEST['nombre'];
$descripcion = $_REQUEST['descripcion'];
$precio = $_REQUEST['precio'];
$existencias = $_REQUEST['existencias'];
$imagen = $_REQUEST['imagen'];
$categoria = $_REQUEST['categoria'];
$url = $_REQUEST['url'];

alterProducto($codigo,$nombre,$descripcion,$precio,$imagen,$existencias,$categoria);
header("Location: " . $url);
?>