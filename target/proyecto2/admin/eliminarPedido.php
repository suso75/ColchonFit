<?php session_start();
require_once('baseDatos.php');

$pedido = $_REQUEST['idPedido'];
$url = $_REQUEST['url'];


eliminarPedido($pedido);
header("Location: " . $url);
?>