<?php session_start();
require_once('baseDatos.php');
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
        <form method="post" action="pedidos.php">
        <p class="lb-buscar">
            <a class="ab">Filtros:</a>
            <br>
            <?php
                $usuarios = obtenerUsuarios();
                $productos = obtenerProductos();
            ?>
            <select name="filtroProducto" id="filtroProducto">
                <option value="-1" selected >Todos</option>
                <?php
                while($fila=mysqli_fetch_row($productos)){
                ?>
                <option value="<?=$fila[0]?>" ><?=$fila[1]?></option>
                <?php
                }
                ?>
            </select>
            <select name="oy1" id="oy1">
                <option value="and">y</option>
                <option value="or">o</option>
            </select>
            <br>
            <select name="filtroUsuario" id="filtroUsuario">
                <option value="-1" selected >Todos</option>
                <?php
                while($fila=mysqli_fetch_row($usuarios)){
                ?>
                <option value="<?=$fila[0]?>" ><?=$fila[2]?></option>
                <?php
                }
                ?>
            </select>
            <select name="oy2" id="oy2">
                <option value="and">y</option>
                <option value="or">o</option>
            </select>
            <br>
            <input type="radio" name="filtroFecha" value="<="/>Antes
            <input type="radio" name="filtroFecha" value=">="/>Despues
            <input type="radio" name="filtroFecha" value="="/>Ese dia
            <input type="radio" name="filtroFecha" value="-1" checked />Sin restriccion
            <input type="date" name="fecha" value="2024-05-08" max="2050-01-01" min="2024-01-01" />
            <button class="btn-buscar"><i class="bi bi-search"></i></button>
        </p>
        </form>
        <br>
        <table class="tabla fin">
            <tr class="table-head fila-tabla">
                <th class="item-tabla">Id</th>
                <th class="item-tabla">Nombre_Usuario</th>
                <th class="item-tabla">Fecha Pedido</th>
                <th class="item-tabla">Estado</th>
                <th class="item-tabla"></th>
                <th class="item-tabla"></th>
            </tr>
            <?php
                if(isset($_REQUEST['filtroUsuario']) or isset($_REQUEST['filtroProducto'])){
                    $usuarioFiltrado = $_REQUEST['filtroUsuario'];
                    $productoFiltrado = $_REQUEST['filtroProducto'];
                    $fechaFiltrada = $_REQUEST['fecha'];
                    $cuando = $_REQUEST['filtroFecha'];
                    $oy1 = $_REQUEST['oy1'];
                    $oy2 = $_REQUEST['oy2'];
                    $resultados = obtenerPedidosFiltrado($usuarioFiltrado,$productoFiltrado,$fechaFiltrada,$cuando,$oy1,$oy2);
                }
                else
                    $resultados = obtenerPedidos();
                $estados = ["Pedido","Enviado","<b style='color:green'>Entregado</b>","<span style='color: red'>Cancelado</span>"];
                while($fila = mysqli_fetch_row($resultados)){
            ?>
            <tr class="fila-tabla">
                <th class="item-tabla"><?=$fila[0]?></th>
                <td class="item-tabla"><?=$fila[1]?></td>
                <td class="item-tabla"><?=$fila[2]?></td>
                <?php
                    if($fila[3] == 4 or $fila[3] == 3){
                ?>
                    <td class="item-tabla"><?=$estados[$fila[3]-1]?></td>
                <?php
                    }
                    else{
                ?>
                    <td class="item-tabla">
                        <form method="post" action="modificarEstadoPedido.php" id="formModificarEstadoPedido<?=$fila[0]?>">
                            <input type="hidden" name="idPedido" value="<?=$fila[0]?>" />
                            <input type="hidden" name="url" value="pedidos.php" />
                            <select name="estado_pedido" id="estado_pedido">
                                <option value="1" <?php if($fila[3] == 1) echo 'selected="selected"'; ?>>Pendiente</option>
                                <option value="2" <?php if($fila[3] == 2) echo 'selected="selected"'; ?>>Enviado</option>
                                <option value="3" <?php if($fila[3] == 3) echo 'selected="selected"'; ?>>Entregado</option>
                                <option value="4"> Cancelado</option>
                            </select>
                        </form>
                    </td>
                <?php
                    }
                ?>
                
                <form method="post" action="productosPedidos.php">
                    <input type="hidden" name="idPedido" value="<?=$fila[0]?>" />
                    <input type="hidden" name="estado" value="<?=$fila[3]?>" />
                    <td class="item-tabla"><input type="submit"class="botonAnyaTabla" value="Mostrar Productos"></td>
                </form> 
                <?php
                    if($fila[3] == 4){
                    ?>
                    <form method="post" action="eliminarPedido.php">
                        <input type="hidden" name="idPedido" value="<?=$fila[0]?>" />
                        <input type="hidden" name="url" value="pedidos.php" />
                        <td class="item-tabla"><input type="submit" class="botonElimTabla" value="Eliminar" /></td>
                    </form>
                    <?php
                        }
                        else if($fila[3] != 3){
                    ?>
                    <td class="item-tabla"><button class="botonModifTabla" onclick="document.getElementById('formModificarEstadoPedido<?=$fila[0]?>').submit()">Modificar Estado</button></td>
                    <?php
                        }
                    ?>

               
                
            </tr>
            <?php
                }
            ?>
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