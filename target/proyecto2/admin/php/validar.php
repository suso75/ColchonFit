<?php session_start();

if(isset($_REQUEST['usuario']) && isset($_REQUEST['clave'])){
    $correcto = true;
    echo $correcto;
    if($correcto == true){
        $_SESSION['userid'] = 1;
        header('Location: ./accedido.php');
        echo "Ha llegado";
    }
    else{
        header('Location: ../login.html');
    }
}
else{
    header('Location: ../login.html');
}

?>