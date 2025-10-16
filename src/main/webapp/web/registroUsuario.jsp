<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.*,tienda.*" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>ColchonFit</title>
        <link rel="icon" type="image/ico" href="./img/logo.png" sizes="64x64">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <link rel="stylesheet" type="text/css" href="./css/estilos.css">
    </head>
    <body>
        <mi-menu></mi-menu>
        <script>
            // Llama a la función JavaScript y pasa el parámetro
            document.addEventListener("DOMContentLoaded", function() {
                actualizarMenu('Usuario');
                var formulario = document.getElementById("form-registro");
                // Escuchar el evento submit del formulario
                formulario.addEventListener("submit", function(event) {
                    // Validar las contraseñas
                    if (!validarContraseñas()) {
                        event.preventDefault(); // Cancelar el envío del formulario si la validación falla
                    }
                });
            });
        </script>   
        <div class="inicio fin">
            <div class="container form-registro">
                <div class="card">
                    <div class="card-header bg-dark text-white text-center">
                        REGISTRO USUARIO
                    </div>
                    <div class="card-body">
                        <form method="post" action="registro.html" class="container">
                            <input type="hidden" name="url" value="./loginUsuario.jsp">
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    Nombre
                                </div>
                                <div class="col-sm-3">
                                    <input type="text" name="nombre"  placeholder="Nombre" pattern="[A-Za-z]+" autocapitalize="true" required>
                                </div>
                            </div>
                            <hr>
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    Apellidos
                                </div>
                                <div class="col-sm-3">
                                    <input type="text" name="apellidos"  pattern="[A-Za-zñÑ' ']+" placeholder="Apellidos" autocapitalize="true" required>
                                </div>
                            </div>
                            <hr>
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    Usuario*
                                </div>
                                <div class="col-sm-3">
                                    <input type="text" name="usuario" placeholder="Nombre de Usuario" title="Introduce tu nombre de usuario" pattern="[A-Za-z]+[0-9]*" required>
                                </div>
                            </div>
                            <hr>
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    Contraseña*
                                </div>
                                <div class="col-sm-3">
                                    <input type="password" id="clave" name="clave"  placeholder="Introduce tu contraseña" title="Introduce una contraseña de entre 15 y 32 caracteres" required>
                                </div>
                            </div>
                            <hr>
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    Repetir Contraseña*
                                </div>
                                <div class="col-sm-3">
                                    <input type="password" id="clave2" name="clave2"  placeholder="Introduce de nuevo tu contraseña" title="Introduce una contraseña de entre 15 y 32 caracteres" required>
                                </div>
                            </div>
                            <hr>
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    Domicilio
                                </div>
                                <div class="col-sm-3">
                                    <input type="text" name="domicilio"  placeholder="Domicilio" minlength="10" required>
                                </div>
                            </div>
                            <hr>
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    Población
                                </div>
                                <div class="col-sm-3">
                                    <input type="text" name="poblacion"  placeholder="Poblacion" minlength="5" pattern="[A-Za-z]+" required>
                                </div>
                            </div>
                            <hr>
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    Provincia
                                </div>
                                <div class="col-sm-3">
                                    <select name="provincia">
                                        <option value="Alava">Alava</option>
                                        <option value="Albacete">Albacete</option>
                                        <option value="Alicante">Alicante</option>
                                        <option value="Almeria">Almería</option>
                                        <option value="Avila">Avila</option>
                                        <option value="Badajoz">Badajoz</option>
                                        <option value="Islas Baleares">Islas Baleares</option>
                                        <option value="Barcelona">Barcelona</option>
                                        <option value="Burgos">Burgos</option>
                                        <option value="Caceres">Cáceres</option>
                                        <option value="Cadiz">Cádiz</option>
                                        <option value="Castellon">Castellón</option>
                                        <option value="Ciudad Real">Ciudad Real</option>
                                        <option value="Cordoba">Córdoba</option>
                                        <option value="A Coruna">A Coruña</option>
                                        <option value="Cuenca">Cuenca</option>
                                        <option value="Girona">Girona</option>
                                        <option value="Granada">Granada</option>
                                        <option value="Guadalajara">Guadalajara</option>
                                        <option value="Gipuzkoa">Gipuzkoa</option>
                                        <option value="Huelva">Huelva</option>
                                        <option value="Huesca">Huesca</option>
                                        <option value="Jaen">Jaen</option>
                                        <option value="Leon">León</option>
                                        <option value="Lleida">Lleida</option>
                                        <option value="La Rioja">La Rioja</option>
                                        <option value="Lugo">Lugo</option>
                                        <option value="Madrid">Madrid</option>
                                        <option value="Malaga">Málaga</option>
                                        <option value="Murcia">Murcia</option>
                                        <option value="Navarra">Navarra</option>
                                        <option value="Orense">Orense</option>
                                        <option value="Asturias">Asturias</option>
                                        <option value="Palencia">Palencia</option>
                                        <option value="Las Palmas">Las Palmas</option>
                                        <option value="Pontevedra">Pontevedra</option>
                                        <option value="Salamanca">Salamanca</option>
                                        <option value="S.C.Tenerife">S.C.Tenerife</option>
                                        <option value="Cantabria">Cantabria</option>
                                        <option value="Segovia">Segovia</option>
                                        <option value="Sevilla">Sevilla</option>
                                        <option value="Soria">Soria</option>
                                        <option value="Tarragona">Tarragona</option>
                                        <option value="Teruel">Teruel</option>
                                        <option value="Toledo">Toledo</option>
                                        <option value="Valencia">Valencia</option>
                                        <option value="Valladolid">Valladolid</option>
                                        <option value="Vizcaya">Vizcaya</option>
                                        <option value="Zamora">Zamora</option>
                                        <option value="Zaragoza">Zaragoza</option>
                                        <option value="Ceuta">Ceuta</option>
                                        <option value="Melilla">Melilla</option>
                                    </select>
                                </div>
                            </div>
                            <hr>
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    CP
                                </div>
                                <div class="col-sm-3">
                                    <input type="text" name="cp" maxlength="5" placeholder="Código postal" pattern="[0-9]{5}" minlength="5" maxlength="5" required>
                                </div>
                            </div>
                            <hr>
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    Telefono
                                </div>
                                <div class="col-sm-3">
                                    <input type="text" name="tlf"  placeholder="Numero telefonico"  pattern="[0-9]{9}" maxlength="9" minlength="9" required>
                                </div>
                            </div>
                            <hr>
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    Sexo
                                </div>
                                <div class="col-sm-3">
                                    <input type="radio" value="0" name="sexo" /> Hombre   
                                    <br>
                                    <input type="radio" value="1" name="sexo" /> Mujer   
                                </div>
                            </div>
                            <div class="card-footer text-center d-flex justify-content-around">
                                <input type="submit" class="btn-login border-success text-success" value="Registrar">
                                <input type="reset" class="btn-login border-danger text-danger" value="Vaciar">
                                <input type="button" class="btn-login border-primary text-primary" onclick="window.location.href='./loginUsuario.jsp'" value="Volver">
                            </div>
                        </form>
                    </div>
                    
                </div>
            </div>
        </div>
        <mi-pie></mi-pie>
        <script src="js/mis-etiquetas.js"></script>
        <script src="js/carrito.js"></script>
        <script src="js/dom.js"></script>
        <script src="js/libjson.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" crossorigin="anonymous"></script>
        <script type="text/javascript" src="https://translate.google.com/translate_a/element.js?cb=googleTranslateElementInit"></script>
    </body>
</html>