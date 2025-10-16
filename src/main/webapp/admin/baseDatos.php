<?php

function conectar() {
   $bbdd = mysqli_connect("localhost","root","root","daw");
   if (mysqli_connect_error()) {
      printf("Error conectando a la base de datos: %s\n",mysqli_connect_error());
      exit();
   }
   return $bbdd;
}

function desconectar($bbdd) {
   mysqli_close($bbdd);
}

function obtenerProductos() {
   $bbdd = conectar();
   $consulta = "SELECT codigo,nombre FROM productos";
   $resultado = mysqli_query($bbdd,$consulta);
   desconectar($bbdd);
   return $resultado;
}

function comprobarUsuario($usuario,$clave){
   $recurso = conectar();
   $encontrado = false;

   if($recurso){
       if($mi_consulta = mysqli_prepare($recurso,"SELECT * FROM `usuarios` WHERE usuario=? and clave=? and admin='1'")){
           mysqli_stmt_bind_param($mi_consulta,"ss",$usuario,$clave);
           mysqli_stmt_execute($mi_consulta);
           $resultados = mysqli_stmt_get_result($mi_consulta);
           $encontrado = (mysqli_num_rows($resultados) > 0);
           mysqli_free_result($resultados);
           mysqli_stmt_close($mi_consulta);
       }
   }
   desconectar($recurso);
   return $encontrado;
}

function obtenerUsuarios(){
   $recurso = conectar();

   if($recurso){
       if($mi_consulta = mysqli_prepare($recurso,"SELECT codigo,activo,usuario FROM usuarios WHERE admin='0'")){
           mysqli_stmt_execute($mi_consulta);
           $resultados = mysqli_stmt_get_result($mi_consulta);
           mysqli_stmt_close($mi_consulta);
       }
   }
   desconectar($recurso);
   return $resultados;
}
function activarUsuario($usuario,$activo){
   $recurso = conectar();

   if($recurso){
      if($activo == 1){
         $activo = 0;
      }
      else{
         $activo = 1;
      }
      if($mi_consulta = mysqli_prepare($recurso,"UPDATE usuarios SET activo=? WHERE usuario=?")){
         mysqli_stmt_bind_param($mi_consulta,"is",$activo,$usuario);
         mysqli_stmt_execute($mi_consulta);
         mysqli_stmt_close($mi_consulta);
      }
      else
         return false;
   }
   desconectar($recurso);
   return true;
}

function tienePedidos($idUsuario){
   $recurso = conectar();
   $tiene = false;

   if($recurso){
      if($mi_consulta = mysqli_prepare($recurso,"SELECT * from pedidos WHERE persona = ?")){
         mysqli_stmt_bind_param($mi_consulta,"i",$idUsuario);
         mysqli_stmt_execute($mi_consulta);
         $resultados = mysqli_stmt_get_result($mi_consulta);
         $tiene = (mysqli_num_rows($resultados) > 0);
         mysqli_free_result($resultados);
         mysqli_stmt_close($mi_consulta);
      }
   }
   desconectar($recurso);
   return $tiene;
}

function eliminarUsuario($idUsuario){
   $recurso = conectar();
   $ok = false;
   if($recurso){
      if($mi_consulta = mysqli_prepare($recurso,"DELETE FROM usuarios WHERE codigo = ?")){
         mysqli_stmt_bind_param($mi_consulta,"i",$idUsuario);
         if(mysqli_stmt_execute($mi_consulta))
            $ok = true;
         mysqli_stmt_close($mi_consulta);
      }
   }
   desconectar($recurso);
   return $ok;
}

function obtenerDatosUsuario($usuario){
   $recurso = conectar();

   if($recurso){
       if($mi_consulta = mysqli_prepare($recurso,"SELECT nombre,apellidos,telefono FROM `usuarios` WHERE usuario=?")){
         mysqli_stmt_bind_param($mi_consulta,"s",$usuario);  
         mysqli_stmt_execute($mi_consulta);
         $resultados = mysqli_stmt_get_result($mi_consulta);
         mysqli_stmt_close($mi_consulta);
       }
   }
   desconectar($recurso);
   return $resultados;
}

function guardarDatosUsuario($usuario,$nombre,$apellidos,$telefono){
   $recurso = conectar();

   if($recurso){
      if($mi_consulta = mysqli_prepare($recurso,"UPDATE usuarios SET nombre=?,apellidos=?,telefono=? WHERE usuario=?")){
         mysqli_stmt_bind_param($mi_consulta,"ssss",$nombre,$apellidos,$telefono,$usuario);
         mysqli_stmt_execute($mi_consulta);
         mysqli_stmt_close($mi_consulta);
      }
      else
         return false;
   }
   desconectar($recurso);
   return true;
}

function obtenerDatosProducto($id){
   $recurso = conectar();

   if($recurso){
       if($mi_consulta = mysqli_prepare($recurso,"SELECT nombre,descripcion,precio,existencias,imagen,categoria FROM `productos` WHERE codigo=?")){
         mysqli_stmt_bind_param($mi_consulta,"i",$id);  
         mysqli_stmt_execute($mi_consulta);
         $resultados = mysqli_stmt_get_result($mi_consulta);
         mysqli_stmt_close($mi_consulta);
       }
   }
   desconectar($recurso);
   return $resultados;
}

function altaProducto($nombre,$descripcion,$precio,$imagen,$existencias,$categoria){
   $recurso = conectar();
   $ok = false;
   if($recurso){
      if($mi_consulta = mysqli_prepare($recurso, "INSERT INTO productos(nombre,descripcion,precio,imagen,existencias,categoria) VALUES(?,?,?,?,?,?)")){
         mysqli_stmt_bind_param($mi_consulta,"ssdsis",$nombre,$descripcion,$precio,$imagen,$existencias,$categoria);
         if(mysqli_stmt_execute($mi_consulta))
            $ok = true;
         mysqli_stmt_close($mi_consulta);
      }
   }
   desconectar($recurso);
   return $ok;
}

function alterProducto($codigo,$nombre,$descripcion,$precio,$imagen,$existencias,$categoria){
   $recurso = conectar();
   $ok = false;
   if($recurso){
      if($mi_consulta = mysqli_prepare($recurso, "UPDATE productos SET nombre=?,descripcion=?,precio=?,imagen=?,existencias=?,categoria=? WHERE codigo = ?")){
         mysqli_stmt_bind_param($mi_consulta,"ssdsisi",$nombre,$descripcion,$precio,$imagen,$existencias,$categoria,$codigo);
         if(mysqli_stmt_execute($mi_consulta))
            $ok = true;
         mysqli_stmt_close($mi_consulta);
      }
   }
   desconectar($recurso);
   return $ok;
}

function obtenerListaProductosSinPedidos(){
   $recurso = conectar();
   $lista = [];
   if($recurso){
      if($mi_consulta = mysqli_prepare($recurso, "select pr.codigo from productos pr where pr.codigo not in( select d.codigo_producto from detalle d join pedidos p on p.codigo = d.codigo_pedido);")){
         mysqli_stmt_execute($mi_consulta);
         $resultados = mysqli_stmt_get_result($mi_consulta);
         while($fila = mysqli_fetch_row($resultados)){
            array_push($lista,$fila[0]);
         }
         mysqli_stmt_close($mi_consulta);
      }
   }
   desconectar($recurso);
   return $lista;
}

function obtenerPedidos(){
   $recurso = conectar();

   if($recurso){
       if($mi_consulta = mysqli_prepare($recurso,"SELECT DISTINCT p.codigo,u.usuario,p.fecha,p.estado FROM pedidos p JOIN usuarios u ON u.codigo = p.persona;")){
           mysqli_stmt_execute($mi_consulta);
           $resultados = mysqli_stmt_get_result($mi_consulta);
           mysqli_stmt_close($mi_consulta);
       }
   }
   desconectar($recurso);
   return $resultados;
}

function obtenerProductosPedido($idPedido){
   $recurso = conectar();

   if($recurso){
      if($mi_consulta = mysqli_prepare($recurso,"SELECT pr.nombre,d.unidades,pr.precio FROM detalle d JOIN productos pr ON pr.codigo = d.codigo_producto WHERE d.codigo_pedido = ?;")){
         mysqli_stmt_bind_param($mi_consulta,"i",$idPedido);  
         mysqli_stmt_execute($mi_consulta);
         $resultados = mysqli_stmt_get_result($mi_consulta);
         mysqli_stmt_close($mi_consulta);
      }
   }
   desconectar($recurso);
   return $resultados;
}

function editarEstadoPedido($idPedido,$estado){
   $recurso = conectar();
   $ok = false;

   if($recurso){
      if($mi_consulta = mysqli_prepare($recurso,"UPDATE pedidos SET estado = ? WHERE codigo = ?")){
         mysqli_stmt_bind_param($mi_consulta,"ii",$estado,$idPedido);  
         if(mysqli_stmt_execute($mi_consulta))
            $ok = true;
         mysqli_stmt_close($mi_consulta);
      }
   }
   desconectar($recurso);
   return $ok;
}

function restaurarStock($pedido){
   $recurso = conectar();
   if($recurso){
      if($mi_consulta = mysqli_prepare($recurso,"SELECT codigo_producto, unidades FROM detalle WHERE codigo_pedido = ?")){
         mysqli_stmt_bind_param($mi_consulta,"i",$pedido);
         mysqli_stmt_execute($mi_consulta);
         $resultados = mysqli_stmt_get_result($mi_consulta);
         while($fila = mysqli_fetch_row($resultados)){
            if(!reponerStockProducto($recurso,$fila[0], $fila[1]))
               return false;
         }
         mysqli_stmt_close($mi_consulta);
      }
      else
         return false;
   }
   desconectar($recurso);
   return true;
}

function reponerStockProducto($recurso,$codigo,$unidades){
   if($recurso){
      if($mi_consulta = mysqli_prepare($recurso,"UPDATE productos SET existencias = existencias + ? WHERE codigo = ?")){
         mysqli_stmt_bind_param($mi_consulta,"ii",$unidades,$codigo);
         mysqli_stmt_execute($mi_consulta);
         $resultados = mysqli_stmt_get_result($mi_consulta);
         mysqli_stmt_close($mi_consulta);
      }
      else 
         return false;
   }
   return true;
}

function eliminarPedido($idPedido){
   $recurso = conectar();
   $ok = false;

   if($recurso){
      if($mi_consulta = mysqli_prepare($recurso,"DELETE FROM detalle WHERE codigo_pedido = ?")){
         mysqli_stmt_bind_param($mi_consulta,"i",$idPedido);  
         if(mysqli_stmt_execute($mi_consulta))
            $ok = true;
         mysqli_stmt_close($mi_consulta);
      }
      if($mi_consulta = mysqli_prepare($recurso,"DELETE FROM pedidos WHERE codigo = ?")){
         mysqli_stmt_bind_param($mi_consulta,"i",$idPedido);  
         if(mysqli_stmt_execute($mi_consulta))
            $ok = true;
         else
            $ok = false;
         mysqli_stmt_close($mi_consulta);
      }
   }
   desconectar($recurso);
   return $ok;
}

function eliminarProducto($idProducto){
   $recurso = conectar();
   $ok = false;

   if($recurso){
      if($mi_consulta = mysqli_prepare($recurso,"DELETE FROM productos WHERE codigo = ?")){
         mysqli_stmt_bind_param($mi_consulta,"i",$idProducto);  
         if(mysqli_stmt_execute($mi_consulta))
            $ok = true;
         mysqli_stmt_close($mi_consulta);
      }
   }
   desconectar($recurso);
   return $ok;
}

function obtenerPedidosFiltrado($usuario, $producto, $fecha, $cuando, $oy1, $oy2){
   $recurso = conectar();
   if($recurso){
      $consulta = "SELECT DISTINCT p.codigo, u.usuario, p.fecha, p.estado FROM pedidos p JOIN usuarios u ON u.codigo = p.persona JOIN detalle d ON d.codigo_pedido = p.codigo";


      if($usuario != -1){
         $consulta .= " WHERE u.codigo = ?";
         $parametros = "i";
         $valores = array($usuario);
      }
      
      if($producto != -1){
         $consulta .= ($usuario != -1 ? " " . $oy1 : " WHERE") . " d.codigo_producto = ?";
         if(isset($parametros))
            $parametros .= "i";
         else 
            $parametros = "i";
         $valores[] = $producto;
      }
      
      if($cuando != -1){
         $consulta .= (($usuario != -1 || $producto != -1) ? " " . $oy2 : " WHERE") . " p.fecha " . $cuando . "?";
         if(isset($parametros))
            $parametros .= "s";
         else
            $parametros = "s";
         $valores[] = $fecha;
      }

      if($mi_consulta = mysqli_prepare($recurso, $consulta)){
         if(isset($parametros)){
            mysqli_stmt_bind_param($mi_consulta, $parametros, ...$valores);
         }
         mysqli_stmt_execute($mi_consulta);
         $resultados = mysqli_stmt_get_result($mi_consulta);
         mysqli_stmt_close($mi_consulta);
      }
   }
   desconectar($recurso);
   return $resultados;
}

function obtenerMensajesClientes(){
   $recurso = conectar();
   if($recurso){
      $consulta = "SELECT nombre,correo,mensaje FROM mensajes";
      
      if($mi_consulta = mysqli_prepare($recurso, $consulta)){
         mysqli_stmt_execute($mi_consulta);
         $resultados = mysqli_stmt_get_result($mi_consulta);
         mysqli_stmt_close($mi_consulta);
      }
   }
   desconectar($recurso);
   return $resultados;
}
?>