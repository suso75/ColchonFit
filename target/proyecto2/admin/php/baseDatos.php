<?php

function conectar() {
   $bbdd = mysqli_connect("localhost","usuario","contraseña","bbdd");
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
   $consulta = "SELECT * FROM productos";
   $resultado = mysqli_query($bbdd,$consulta);
   desconectar($bbdd);
   return $resultado;
}
?>