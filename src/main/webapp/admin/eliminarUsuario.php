<?php
    require_once("baseDatos.php");
?>
<?php session_start();

    if($_SERVER['REQUEST_METHOD'] == "POST"){
        $idUsuario = $_REQUEST['idUsuario'];
        $url = $_REQUEST['url'];
        if(eliminarUsuario($idUsuario))
            $_SESSION['mensaje'] = "El usuario ha sido eliminado correctamente";
        else
            $_SESSION['mensaje'] = "No se ha podido eliminar al usuario";
    }
    else  
        $_SESSION['mensaje'] = "Error: no se hizo el método POST";

header('Location: ' . $url);

?>