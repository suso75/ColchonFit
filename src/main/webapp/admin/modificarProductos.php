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
        <?php
            $producto =  $_REQUEST['idProd'];
            $url =  $_REQUEST['url'];
            $resultados = obtenerDatosProducto($producto);
            if($fila=mysqli_fetch_row($resultados)){
        ?>
        <form method="post" action="alterProducto.php">
            <input type="hidden" name="idProd" value="<?=$producto?>" />
            <input type="hidden" name="url" value=<?=$url ?>>
            <table class="tabla fin">
                <tr class="table-head fila-tabla">
                    <td class="item-tabla"></td>
                    <th class="item-tabla">Modificar PRODUCTO</th>
                    <td class="item-tabla"></td>
                </tr>
                <tr class="fila-tabla">
                    <th class="item-tabla">Id Producto</th>
                    <td class="item-tabla"><input type="text" name="nombre" value="<?=$producto?>" disabled /></td>
                </tr>
                <tr class="fila-tabla">
                    <th class="item-tabla">Nombre Producto</th>
                    <td class="item-tabla"><input type="text" name="nombre" value="<?=$fila[0]?>" required /></td>
                </tr>
                <tr class="fila-tabla">
                    <th class="item-tabla">Descripcion</th>
                    <td class="item-tabla"><input type="text" name="descripcion" value="<?=$fila[1]?>"/></td>
                </tr>
                <tr class="fila-tabla">
                    <th class="item-tabla">Precio (€)</th>
                    <td class="item-tabla"><input type="text" name="precio" pattern="[0-9.]+" value="<?=$fila[2]?>" required /></td>
                </tr>
                <tr class="fila-tabla">
                    <th class="item-tabla">Existencias</th>
                    <td class="item-tabla"><input type="text" name="existencias" pattern="[0-9]+" value="<?=$fila[3]?>" required /></td>
                </tr>
                <tr class="fila-tabla">
                    <th class="item-tabla">Imagen</th>
                    <td class="item-tabla"><input type="text" name="imagen" value="<?=$fila[4]?>" /></td>
                </tr>
                <tr class="fila-tabla">
                    <th class="item-tabla">Categoria</th>
                    <td class="item-tabla"><input type="text" name="categoria" pattern="[0-5]{1}"  value="<?=$fila[5]?>" required /></td>
                </tr>
                <tr>
                    <td class="item-tabla"><input type="submit" class="botonModifTabla" value="Confirmar Modificación"></td>
                    <td class="item-tabla"><input type="button" class="botonAnyaTabla" onclick="window.location.href='<?=$url?>'" value="Volver"></td>
                </tr>
            </table>
        </form>
        <?php
            }
        ?>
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
