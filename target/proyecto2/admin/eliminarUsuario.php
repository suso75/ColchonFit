<?php
    require_once("baseDatos.php");
?>
<?php session_start();

    if($_SERVER['REQUEST_METHOD'] == "POST"){
        $idUsuario = $_REQUEST['idUsuario'];
        $url = $_REQUEST['url'];
        if(eliminarUsuario($idUsuario))
            header('Location: '. $url . '');
        else  
            header('Location: ./login.php');  
    }
    else{
        header('Location: ./login.php');
    }
?>