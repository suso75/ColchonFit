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
        <div id="response">
            <div class="container px-4 py-5 central" id="featured-3a">
                <div class="row g-4 py-5 row-cols-1 row-cols-lg-2">
                    <div class="feature col">
                        <h2>Historia</h2>
                        <p class="descripcion">ColchonFit fue fundada en el año 2005 por un equipo de emprendedores con una visión compartida: mejorar la calidad del sueño 
                            de las personas mediante colchones de alta calidad y diseño ergonómico. 
                            Desde entonces, hemos estado comprometidos con la innovación continua y la excelencia en la industria del descanso.</p>
                    </div>
                    <div class="feature col">
                        <h2>Actividad Detallada</h2>
                        <p class="descripcion">
                            ColchonFit se especializa en la fabricación y venta de una amplia gama de colchones diseñados para adaptarse a las necesidades individuales de 
                            nuestros clientes. 
                            Nuestros productos incluyen colchones de espuma viscoelástica, látex, muelles ensacados, y combinaciones de estos materiales 
                            para proporcionar la combinación perfecta de soporte y comodidad.
                            <br>
                            Además de los colchones, también ofrecemos una variedad de productos complementarios, como almohadas ergonómicas, protectores de colchón y 
                            bases ajustables, para crear el entorno de descanso ideal.
                        </p>
                    </div>
                </div>
            </div>
            <div class="b-example-divider"></div>
            <div class="container px-4 py-5 central" id="featured-3b">
                <div class="row g-4 py-5 row-cols-1 row-cols-lg-2">
                    <div class="feature col">
                        <h2>Controles de calidad</h2>
                        <p class="descripcion">En ColchonFit, nos tomamos muy en serio la calidad de nuestros productos. Todos 
                            nuestros colchones pasan por rigurosos controles de calidad en cada etapa del
                            proceso de fabricación, desde la selección de materiales hasta la producción final.<br>
                            Trabajamos con los mejores proveedores de materiales para garantizar la 
                            durabilidad, comodidad y seguridad de nuestros productos.<br>
                            Nuestro equipo de control de calidad realiza pruebas exhaustivas para asegurarse
                            de que cada colchón cumpla con nuestros estándares de calidad antes de llegar a
                            nuestros clientes. Además, ofrecemos garantías sólidas para respaldar la calidad de
                            nuestros productos y la satisfacción de nuestros clientes.
                        </p>
                    </div>
                    <div class="feature col">
                        <h2>Organizacion</h2>
                        <p class="descripcion">La organización de ColchonFit está diseñada para garantizar una operación eficiente y centrada en el cliente. <br>
                            Contamos con equipos especializados en diferentes áreas, como investigación y desarrollo, producción, ventas y atención al cliente.<br>
                            Nuestro equipo de investigación y desarrollo está constantemente investigando nuevas tecnologías y materiales para mejorar nuestros 
                            productos y satisfacer las necesidades cambiantes de nuestros clientes.<br> Nuestro equipo de ventas está dedicado a brindar asesoramiento 
                            experto y atención personalizada a cada cliente, ayudándolos a encontrar el colchón perfecto para sus necesidades.<br>
                            Por último, nuestro equipo de atención al cliente está disponible para responder cualquier pregunta o inquietud que puedan 
                            tener nuestros clientes, proporcionando un servicio excepcional antes, durante y después de la compra.
                        </p>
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