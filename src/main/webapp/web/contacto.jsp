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
        <%
        String mensaje = (String)session.getAttribute("mensaje");
        if (mensaje != null) {
        %>
        <%-- Eliminamos el mensaje consumido --%>
        <%
            session.removeAttribute("mensaje");
        %>
        <script>alert('<%=mensaje%>')</script>
        <%
        }
        %>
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
        %>
        <div id="response">
            <div class="container fin">
                <div class="row justify-content-md-center inicio">
                    <div class="col">
                        <h2>¿Dónde estamos?</h2>
                        <i class="bi bi-pin-map-fill"></i>
                        Pl. del Baró de Cortés, s/n, L'Eixample, 46006 València, Valencia
                        <iframe class="mapa" src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d12321.764781373533!2d-0.3770200730091732!3d39.45936048198777!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0xd6048cbb62c924b%3A0xc5d807058756ac64!2sMercat%20de%20Russafa!5e0!3m2!1ses!2ses!4v1708280985950!5m2!1ses!2ses" width="600" height="450" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>    
                    </div>
                    <div class="col">
                        <h2>Mandanos un mensaje</h2>
                        <form method="post" action="guardarMensaje.html">
                            <input type="hidden" value="./contacto.jsp" name="url">
                            <table>
                                <tr>
                                    <td>
                                        Nombre:
                                    </td>
                                    <td>
                                        <input type="text" id="name" name="name" required>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        Correo Electrónico:
                                    </td>
                                    <td>
                                        <input type="email" id="email" name="email" required>
                                    </td>
                                </tr>
                                <tr>
                                    <td>Mensaje:</td>
                                    <td><textarea id="message" name="message" rows="4" cols="50" required></textarea></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td><input type="submit" value="Enviar"></td>
                                </tr>
                            </table>
                        </form>
                    </div>
                    <div class="row">
                        <h2>Redes Sociales</h2>
                        <i class="bi bi-instagram i-redes"><a href="https://www.instagram.com/colchonfit/" target="_blank" class="link-redes">@ColchonFit</a></i>
                        <br>
                        <i class="bi bi-telegram i-redes"><a href="https://web.telegram.org" target="_blank" class="link-redes">@colchonFitMensajes</a></i>
                        <br>
                        <i class="bi bi-facebook i-redes"><a href="https://www.facebook.com/groups/448505576978666/" target="_blank" class="link-redes">@colchonFitOficial</a></i>
                        <br>
                        <i class="bi bi-youtube i-redes"><a href="https://www.youtube.com/@Colchonfit" target="_blank" class="link-redes">@ColchonFitOficial</a></i>
                        <br>
                        <i class="bi bi-telephone i-redes"><a class="link-redes">+600554221</a></i>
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