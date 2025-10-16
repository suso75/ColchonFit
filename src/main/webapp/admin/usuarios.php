<?php session_start();
require_once("baseDatos.php");
if (isset($_SESSION['userid'])) {
// En nuestro ejemplo sabemos que siempre va a ser correcto,
// pero lo comprobamos para tener el código completo.
	$userid = $_SESSION['userid'];
    if(isset($_SESSION['mensaje'])){
        $mensaje = $_SESSION['mensaje'];
        echo "<script>alert('" . $mensaje . "');</script>";
        unset($_SESSION['mensaje']);
    }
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
            <table class="tabla fin">
                <tr class="table-head fila-tabla">
                    <th class="item-tabla col-head">Id</th>
                    <th class="item-tabla">Nombre_Usuario</th>
                    <th class="item-tabla">Activo</th>
                    <th class="item-tabla"></th>
                    <th class="item-tabla"></th>
                    <th class="item-tabla"></th>
                </tr>
                <?php
                    $resultados = obtenerUsuarios();
                    while($fila=mysqli_fetch_row($resultados)){
                ?>

                <form id="form-usuarioActivar<?php echo "$fila[0]"; ?>" method="post" action="activarUsuario.php">
                    <input type="hidden" name="activo" value="<?=$fila[1] ?>" />
                    <input type="hidden" name="usuario" value="<?=$fila[2] ?>" />
                    <input type="hidden" name="url" value="usuarios.php" />
                </form>

                <form id="form-usuarioModificar<?php echo "$fila[0]"; ?>" method="post" action="modificarUsuario.php">
                    <input type="hidden" name="usuario" value="<?= $fila[2] ?>" />
                    <input type="hidden" name="url" value="usuarios.php" />
                </form> 
                <form id="form-usuarioEliminar<?php echo "$fila[0]"; ?>" method="post" action="eliminarUsuario.php">
                    <input type="hidden" name="idUsuario" value="<?= $fila[0] ?>" />
                    <input type="hidden" name="url" value="usuarios.php" />
                </form>  

                <tr class="fila-tabla">
                    <th class="item-tabla col-head">
                        <?php
                            echo "$fila[0]";
                        ?>
                    </th>
                    <td class="item-tabla">
                        <?php
                            echo "$fila[2]";
                        ?>
                    </td>
                    <td class="item-tabla">
                        <?php
                            if($fila[1] == 1){
                                echo "Activo";
                            }
                            else
                                echo "Inactivo";
                        ?>
                    </td>
                    <td class="item-tabla"><input type="button" class="botonAnyaTabla" value="<?php if($fila[1] ==1 ) echo 'Desactivar'; else echo 'Activar' ?>" onclick="document.getElementById('form-usuarioActivar<?php echo "$fila[0]"; ?>').submit()"></td>
                    <td class="item-tabla"><input type="button" class="botonModifTabla" value="Modificar Datos" onclick="document.getElementById('form-usuarioModificar<?php echo "$fila[0]"; ?>').submit()"></td>
                    <?php
                    if (!tienePedidos($fila[0])) {
                    ?>
                    <td class="item-tabla"><input type="button" class="botonElimTabla" value="Eliminar" onclick="document.getElementById('form-usuarioEliminar<?php echo "$fila[0]"; ?>').submit()"></td>
                    <?php
                    }
                    ?>
                </tr>
                <?php
                    }
                ?>
            </table>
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
