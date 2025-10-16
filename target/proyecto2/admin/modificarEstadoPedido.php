<?php
    require_once("baseDatos.php");
?>
<?php session_start();

    if($_SERVER['REQUEST_METHOD'] == "POST"){
        $pedido = $_REQUEST['idPedido'];
        $estado = $_REQUEST['estado_pedido'];
        $url = $_REQUEST['url'];
        if(editarEstadoPedido($pedido,$estado) && $estado == 4)
            restaurarStock($pedido);
        
        header('Location: '. $url . '');
    }
    else{
        header('Location: ./login.php');
    }
?>