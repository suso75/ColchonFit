<?php session_start();
require_once('baseDatos.php');


if($_SERVER['REQUEST_METHOD'] == "POST"){
    if(isset($_REQUEST['idPedido']) && isset($_REQUEST['url'])){
        $pedido = $_REQUEST['idPedido'];
        $url = $_REQUEST['url'];


        if(eliminarPedido($pedido))
            $_SESSION['mensaje'] = "EL pedido " . $pedido . " ha sido eliminado correctamente";
        else    
            $_SESSION['mensaje'] = "Error al eliminar un pedido";
    }
    else
        $_SESSION['mensaje'] = "Error: no se han pasado los parametros correctamente al eliminar un pedido";
}
else
    $_SESSION['mensaje'] = "Error: no se hizo el método POST";

header("Location: " . $url);
?>