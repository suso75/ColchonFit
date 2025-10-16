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
        
        <?php session_start();
            if(isset($_SESSION['mensaje'])){
                $mensaje = $_SESSION['mensaje'];
                echo "<script>alert('" . $mensaje . "');</script>";
                unset($_SESSION['mensaje']);
            }
        ?>
        <p class="separador"></p>
        <div class="container">
            <form id="login-form" method="post" action="./validar.php">
                <table>
                    <tr>
                        <td>
                            <i class="bi bi-person-fill"></i>
                            Usuario:
                        </td>
                        <td>
                            <input type="text" name="usuario" class="nameLog">
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <i class="bi bi-key-fill"></i>
                            Contraseña:
                        </td>
                        <td>
                            <input type="password" name="clave" class="psswdLog">
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <input type="submit" class="btn-login" value="Entrar a mantenimiento">
                        </td>
                    </tr>
                </table>
            </form>
        </div>
        <mi-pie></mi-pie>
        <script src="js/mis-etiquetas.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" crossorigin="anonymous"></script>
    </body>
</html>