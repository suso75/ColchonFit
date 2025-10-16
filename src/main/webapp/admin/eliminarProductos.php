<?php
    require_once("baseDatos.php");
?>
<?php session_start();

    if($_SERVER['REQUEST_METHOD'] == "POST"){
        if(isset($_REQUEST['url']) && isset($_REQUEST['idProd'])){

            $idProd = $_REQUEST['idProd'];
            $url = $_REQUEST['url'];

        if(eliminarProducto($idProd))
            $_SESSION['mensaje'] = "El producto ha sido eliminado correctamente";
        else
            $_SESSION['mensaje'] = "No se ha podido eliminar al producto";
        }
        else
        $_SESSION['mensaje'] = "Error al pasar los parametros al intentar eliminar un producto";
    }
    else  
        $_SESSION['mensaje'] = "Error: no se hizo el método POST";

    header('Location: '. $url . '');
?>