<?php
    require_once("baseDatos.php");
?>
<?php session_start();
    if($_SERVER['REQUEST_METHOD'] == "POST"){
        if(isset($_REQUEST['idPedido']) && isset($_REQUEST['estado_pedido']) && isset($_REQUEST['url'])){
            $pedido = $_REQUEST['idPedido'];
            $estado = $_REQUEST['estado_pedido'];
            $url = $_REQUEST['url'];
            if(editarEstadoPedido($pedido,$estado))
                if($estado == 4){
                    if(restaurarStock($pedido))
                        $_SESSION['mensaje'] = "Se ha modificado el pedido " . $pedido . " correctamente y se ha actualizado el stock de sus productos"; 
                    else
                        $_SESSION['mensaje'] = "Se ha modificado el pedido " . $pedido . " correctamente pero hubo un ERROR al restaurar el stock de los productos"; 
                }
                else
                    $_SESSION['mensaje'] = "Se ha modificado el pedido " . $pedido . " correctamente";
            else
                $_SESSION['mensaje'] = "Error modificando el estado del pedido"; 
        }
        else
            $_SESSION['mensaje'] = "Error pasando alguno de los parametros al modificar el estado del pedido";
    }
    else{
        $_SESSION['mensaje'] = "Error: no se hizo el método POST";
    }

    header('Location: '. $url . '');
?>