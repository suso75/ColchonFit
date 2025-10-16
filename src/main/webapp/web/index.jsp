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
        <script src="js/dom.js"></script>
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
            %>
        <div id = "response">
            <div class="m-2 bg-light fin">
                <div class="row justify-content-md-center">
                    <div class="col descripcion-div">
                        <h1 class="display-4 fst-italic inicio">
                            Bienvenido a ColchonFit
                        </h1>
                        <p class="lead my-3 descripcion ">
                            En ColchonFit, nos dedicamos a brindarle la mejor experiencia de sueño posible. 
                            Con una amplia gama de colchones diseñados para adaptarse a sus necesidades individuales, estamos aquí para asegurarnos de que cada noche sea una noche de descanso reparador.
                            Nuestros colchones están meticulosamente diseñados y fabricados utilizando los materiales de más alta calidad, con tecnología de vanguardia para garantizar el máximo confort
                            y durabilidad. Ya sea que prefiera la firmeza de un colchón de espuma viscoelástica, la suavidad de un colchón de látex o la comodidad de un colchón de muelles ensacados, 
                            tenemos la solución perfecta para usted. En ColchonFit, nos enorgullece ofrecer un servicio excepcional a nuestros clientes. 
                            Nuestro equipo está aquí para brindarle asesoramiento experto y ayudarlo a encontrar el colchón perfecto que se adapte a sus necesidades y preferencias individuales. 
                            Además, ofrecemos entrega a domicilio y opciones de financiamiento para que obtener el colchón de sus sueños sea más fácil que nunca. Estamos comprometidos con su satisfacción 
                            y bienestar. Por eso, respaldamos todos nuestros productos con garantías sólidas y un servicio de atención al cliente excepcional. 
                            Con ColchonFit, puede estar seguro de que está invirtiendo en un sueño de calidad que le acompañará durante años.        
                        </p>
                    </div>
                    <div id="carouselExampleControls" class="carrusel carrousel slide carousel-fade col inicio" data-bs-ride="carousel">
                        <div class="carousel-inner">
                            <div class="carousel-item active">
                                <img src="./img/collage1.jpg" class="carrusel-img" alt="imagen 1">
                            </div>
                            <div class="carousel-item">
                                <img src="./img/collage2.jpg" class="carrusel-img" alt="imagen 2">
                            </div>
                            <div class="carousel-item">
                                <img src="./img/collage3.jpg" class="carrusel-img" alt="imagen 3">
                            </div>
                            <div class="carousel-item">
                                <img src="./img/collage4.jpg" class="carrusel-img" alt="imagen 4">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <mi-traductor></mi-traductor>
        <mi-pie></mi-pie>
        <script src="js/mis-etiquetas.js"></script>
        <script src="js/carrito.js"></script>
        <script src="js/libjson.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" crossorigin="anonymous"></script>
        <script type="text/javascript" src="https://translate.google.com/translate_a/element.js?cb=googleTranslateElementInit"></script>
    </body>
</html>