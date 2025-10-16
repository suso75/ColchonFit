<?php session_start();
if (isset($_SESSION['userid'])){
    unset($_SESSION['userid']);
    $_SESSION['mensaje'] = "Sesion cerrada";
    header('Location: ./login.php');
}
else{
    header('Location: ./login.php');
}

?>