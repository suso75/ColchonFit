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
        <table class="tabla fin">
            <tr class="table-head fila-tabla">
                <th class="item-tabla">Id</th>
                <th class="item-tabla">Nombre Producto</th>
                <th class="item-tabla"></th>
            </tr>
            <?php
                $productosEliminables = obtenerListaProductosSinPedidos(); //funcion para obtener un array con los codigos de aquellos productos que no tienen pedidos
                $resultados = obtenerProductos();
                while($fila=mysqli_fetch_row($resultados)){
            ?>
                <tr class="fila-tabla">
                    <th class="item-tabla"><?=$fila[0]?></th>
                    <td class="item-tabla"><?=$fila[1]?></td>
                    <form method="post" action="modificarProductos.php">
                    <input type="hidden" name="idProd" value="<?=$fila[0]?>" />
                    <input type="hidden" name="url" value="productos.php" />
                    <td class="item-tabla"><button class="botonModifTabla">Modificar Datos</button></td>
                    </form>
                    <?php
                        if(in_array($fila[0],$productosEliminables)){
                    ?>
                        <form method="post" action="eliminarProductos.php">
                        <input type="hidden" name="idProd" value="<?=$fila[0]?>" />
                        <input type="hidden" name="url" value="productos.php" />
                        <td class="item-tabla"><button class="botonElimTabla">Eliminar</button></td>
                        </form>
                    <?php
                        }
                    ?>
                </tr>
            <?php
                }
            ?>
            <tr>
                <td class="item-tabla"></td>
                <td class="item-tabla"></td>
                <form method="post" action="anyadirProducto.php">
                    <td class="item-tabla"><button class="botonAnyaTabla" type="submit">+</button></td>
                </form>
            </tr>
            
        </table>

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
