<?php session_start();
require_once("baseDatos.php");
if($_SERVER['REQUEST_METHOD'] == "POST"){
    if(isset($_REQUEST['usuario']) && isset($_REQUEST['url']) && isset($_REQUEST['nombre']) && isset($_REQUEST['apellidos']) && isset($_REQUEST['telefono'])){
        $usuario = $_REQUEST['usuario'];
        $url = $_REQUEST['url'];
        $nombre = $_REQUEST['nombre'];
        $apellidos = $_REQUEST['apellidos'];
        $telefono = $_REQUEST['telefono'];

        if(guardarDatosUsuario($usuario,$nombre,$apellidos,$telefono))
            $_SESSION['mensaje'] = "Los datos del usuario " . $usuario . " han sido modificados correctamente"; 
        else
            $_SESSION['mensaje'] = "Error: no se ha podido guardar los datos del usuario " . $usuario;   
    }
    else
        $_SESSION['mensaje'] = "Error: no se han pasado correctamente los parametros al intentar guardar los datos del usuario"; 
}
else
    $_SESSION['mensaje'] = "Error: no se hizo el método POST"; 

header("Location: " . $url);
?>


