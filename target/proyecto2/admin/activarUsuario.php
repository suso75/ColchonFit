<?php
    require_once("baseDatos.php");
?>
<?php session_start();

    if($_SERVER['REQUEST_METHOD'] == "POST"){
        $usuario = $_REQUEST['usuario'];
        $activo = $_REQUEST['activo'];
        $url = $_REQUEST['url'];
        if(activarUsuario($usuario,$activo))
            header('Location: '. $url . '');
        else  
            header('Location: ./login.php');  
    }
    else{
        header('Location: ./login.php');
    }
?>