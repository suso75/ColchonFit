<?php session_start();
require_once('baseDatos.php');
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
        <table class="tabla fin">
            <tr class="table-head fila-tabla">
                <th class="item-tabla">Nombre_Producto</th>
                <th class="item-tabla">Cantidad Pedida</th>
                <th class="item-tabla">Precio Unitario</th>
                <th class="item-tabla"></th>
            </tr>
            <?php
                $pedido = $_REQUEST['idPedido'];
                $estado = $_REQUEST['estado'];
                $resultados = obtenerProductosPedido($pedido);
                $estados = ["Pedido","Enviado","Entregado","Cancelado"];
                while($fila = mysqli_fetch_row($resultados)){
            ?>
            <tr class="fila-tabla">
                <th class="item-tabla"><?=$fila[0]?></th>
                <td class="item-tabla"><?=$fila[1]?></td>
                <td class="item-tabla"><?=$fila[2]?></td>
            </tr>
            <?php
                }
            ?>
            <tr>
                <td class="item-tabla"><button class="botonAnyaTabla" onclick="window.location.href='./pedidos.php'">Volver </button></td>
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