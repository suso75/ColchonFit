<?php session_start();
require_once("baseDatos.php");

$usuario = $_REQUEST['usuario'];
$url = $_REQUEST['url'];
$nombre = $_REQUEST['nombre'];
$apellidos = $_REQUEST['apellidos'];
$telefono = $_REQUEST['telefono'];

if(guardarDatosUsuario($usuario,$nombre,$apellidos,$telefono))
    header("Location: " . $url);

?>


