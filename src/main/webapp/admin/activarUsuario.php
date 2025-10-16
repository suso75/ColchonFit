<?php
    require_once("baseDatos.php");
?>
<?php session_start();

    if($_SERVER['REQUEST_METHOD'] == "POST"){ 
        if(isset($_REQUEST['usuario']) && isset($_REQUEST['activo']) && isset($_REQUEST['url'])){
            $usuario = $_REQUEST['usuario'];
            $activo = $_REQUEST['activo'];
            $url = $_REQUEST['url'];
            if(activarUsuario($usuario,$activo)){
                if($activo > 0)
                    $_SESSION['mensaje'] = "El usuario ha sido desactivado correctamente";
                else
                    $_SESSION['mensaje'] = "El usuario ha sido activado correctamente";
            }
            else  
                $_SESSION['mensaje'] = "No se ha podido modificar el estado de actividad del usuario";
        }
        else
            $_SESSION['mensaje'] = "No se han pasado correctamente los parametros al activar/desactivar un usuario";
    }
    else{
        $_SESSION['mensaje'] = "Error: no se hizo el método POST";
    }
    header('Location: '. $url . '');
?>