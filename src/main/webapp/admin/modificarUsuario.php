<?php session_start();
require_once("baseDatos.php");
if (isset($_SESSION['userid'])) {
// En nuestro ejemplo sabemos que siempre va a ser correcto,
// pero lo comprobamos para tener el código completo.
	$userid = $_SESSION['userid'];
?>
<!DOCTYPE html>
<html lang="es">
    <head>
		<title>ColchonFit</title>
		<link rel="icon" type="image/ico" href="./img/logo.png" sizes="64x64">
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <link rel="stylesheet" type="text/css" href="./css/estilos.css">
	</head>
    <body>
        <!-- Menu -->
        <mi-menu></mi-menu>
        <p class="separador"></p>
        <div class="container">
            
            <?php
                $usuario =  $_REQUEST['usuario'];
                $url =  $_REQUEST['url'];
                $resultados = obtenerDatosUsuario($usuario);
                if($fila=mysqli_fetch_row($resultados)){
            ?>
            <form id="form-usuarioGuardar" method="post" action="guardarUsuario.php">
                <input type="hidden" name="url" value=<?=$url ?>>
                <input type="hidden" name="usuario" value=<?=$usuario?>>
                <table class="tabla fin">
                    <tr class="table-head fila-tabla">
                        <th class="item-tabla">Nombre_Usuario</th>
                        <th class="item-tabla">Nombre</th>
                        <th class="item-tabla">Apellidos</th>
                        <th class="item-tabla">Telefono</th>
                    </tr>
                    

                    <tr class="fila-tabla">
                        <td class="item-tabla col-head">
                            <?=$usuario ?>
                        </td>
                        <td class="item-tabla col-head">
                            <input type="text" name="nombre" value=<?=$fila[0] ?>>
                        </td>
                        <td class="item-tabla">
                        <input type="text" name="apellidos" value=<?=$fila[1] ?>>
                        </td>
                        <td class="item-tabla">
                            <input type="text" name="telefono" pattern="[0-9]{9}" value=<?=$fila[2] ?>>
                        </td>
                        <td class="item-tabla">
                            <input type="submit" class="botonModifTabla" value="Guardar">    
                        </td>
                    </tr> 
                    <tr>
                        <td class="item-tabla"><input type="button" class="botonAnyaTabla" value="Volver" onclick="window.location.href='usuarios.php';"></td>   
                    </tr>
                </table>
            </form>
            <?php
                }
            ?>
        </div>
        <mi-pie></mi-pie>
        <script src="js/mis-etiquetas.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" crossorigin="anonymous"></script>
    </body>
</html>
<?php
}
else {
// Si se ha llamado directamente a este PHP se envía al HTML de login.
	header('Location: ./login.php');
}
?>