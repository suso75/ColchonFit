<?php session_start();
require_once('baseDatos.php');

$nombre = $_REQUEST['nombre'];
$descripcion = $_REQUEST['descripcion'];
$precio = $_REQUEST['precio'];
$existencias = $_REQUEST['existencias'];
$imagen = $_REQUEST['imagen'];
$categoria = $_REQUEST['categoria'];

altaProducto($nombre,$descripcion,$precio,$imagen,$existencias,$categoria);
header("Location: ./productos.php");
?>