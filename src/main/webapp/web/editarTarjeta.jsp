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
        <% if((String)session.getAttribute("nomUsuario") != null){
            %>
            <script>
                // Llama a la función JavaScript y pasa el parámetro
                document.addEventListener("DOMContentLoaded", function() {
                    actualizarMenu('<%=(String)session.getAttribute("nomUsuario")%>');
                    actualizarEstadoSesion(true);
                });
            </script>
            <%
            }
            else{
            %>
            <script>
                // Llama a la función JavaScript y pasa el parámetro
                document.addEventListener("DOMContentLoaded", function() {
                    actualizarMenu('Usuario');
                });
            </script>
        <%
        }
        int user = (int) session.getAttribute("usuario");
        AccesoBD con = AccesoBD.getInstance();
        TarjetaBD t = con.obtenerTarjetaUsuario(user);
        %>   
        <p class="inicio"></p>
        <div class="inicio fin">
            <div class="container form-registro">
                <div class="card">
                    <div class="card-header bg-dark text-white text-center">
                        EDITAR DATOS DE PAGO
                    </div>
                    <div class="card-body">
                        <form method="post" action="editarTarjeta.html" class="container">
                            <input type="hidden" name="url" value="./loginUsuario.jsp">
                            <input type="hidden" name="user" value="<%=user%>">
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    Titular de la Tarjeta
                                </div>
                                <div class="col-sm-3">
                                    <input type="text" name="titular" value="<%=t.getTitular()%>"  pattern="[A-Za-zñÑ' ']+" placeholder="Titular de la Tarjeta" autocapitalize="true" required>
                                </div>
                            </div>
                            <hr>
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    Numero de Tarjeta
                                </div>
                                <div class="col-sm-3">
                                    <input type="text" name="numero" placeholder="#### #### #### ####" value="<%=t.getNumero()%>" pattern="[0-9]{16}" required>
                                </div>
                            </div>
                            <hr>
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    CVV
                                </div>
                                <div class="col-sm-3">
                                    <input type="text" name="cvv" placeholder="###" title="Introduce el CVV" value="<%=t.getCvv()%>" pattern="[0-9]{3}" required>
                                </div>
                            </div>
                            <hr>
                            <div class="row justify-content-around">
                                <div class="col-sm-3">
                                    Fecha de Caducidad
                                </div>
                                <div class="col-sm-3">
                                    <input type="text" name="fc" placeholder="MM/AA" title="Introduce la fecha de Caducidad" value="<%=t.getFc()%>" pattern="[0-9]{2}/[0-9]{2}" required>
                                </div>
                            </div>
                            <hr>
                            <div class="card-footer text-center d-flex justify-content-around">
                                <input type="submit" class="btn-login border-success text-success" value="Guardar">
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