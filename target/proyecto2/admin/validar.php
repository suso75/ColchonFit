<?php
    require_once("baseDatos.php");
?>
<?php session_start();

    if($_SERVER['REQUEST_METHOD'] == "POST"){
        $usuario = $_REQUEST['usuario'];
        $clave = $_REQUEST['clave'];
        if(comprobarUsuario($usuario,$clave)){
            $_SESSION['userid'] = $usuario;
            header('Location: ./usuarios.php');
        }
        else{
            $mensaje = "No se ha podido iniciar sesion, usuario y/o contraseña erronea";
            $_SESSION['mensaje'] = $mensaje;
            header('Location: ./login.php');
        }
    }
    else{
        $mensaje = "No se que has hecho macaco";
        $_SESSION['mensaje'] = $mensaje;
        header('Location: ./login.php');
    }
?>