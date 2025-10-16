<%@page language="java" contentType="text/html;charset=UTF-8" import="tienda.*,java.util.*" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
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
            AccesoBD con = AccesoBD.getInstance();
            int codigo = Integer.parseInt(request.getParameter("pedido"));
            int estadoPedido = Integer.parseInt(request.getParameter("estado"));
            ArrayList<DetalleBD> detalle = con.getInfoPedido(codigo);
            int nprods = detalle.size();
        %>
        <p class="inicio"></p>
        <div class="row d-flex justify-content-center">
            <div class="col-lg-8 text-center">
                <div class="card mb-3">
                    <div class="card-header">
                        Info pedido (<%=codigo%>)
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-sm-3">
                                <h5 class="mb-0">Producto</h5>
                            </div>
                            <div class="col-sm-3">
                                <h5 class="mb-0">Unidades Pedidas</h5>
                            </div>
                            <div class="col-sm-3">
                                <h5 class="mb-0">Coste (1ud)</h5>
                            </div>
                        </div>
                        <hr>
                        <%
                            for(DetalleBD d: detalle){
                                int codigo_producto = d.getCodigo_producto();
                                int unidades = d.getUnidades();
                                String nombre_producto = d.getNombre();
                                float precio = d.getPrecio();
                                nprods*=unidades;
                        %>
                        <div class="row">
                            <div class="col-sm-3">
                                <p class="mb-0 text-muted"><%=nombre_producto%></p>
                            </div>
                            <div class="col-sm-3">
                                <p class="mb-0"><%=unidades%></p>
                            </div>
                            <div class="col-sm-3">
                                <p class="mb-0"><%=precio%>€</p>
                            </div>
                            <%
                            if(estadoPedido == 1){
                            %>
                            <div class="col-sm-3 text-danger">
                                <%
                                    //si solo queda un producto en el pedido, se cancela el pedido directamente
                                    if (nprods == 1){
                                %>
                                <form style="display: inline" id="cancelarPedidoForm<%=codigo_producto%>" action="cancelarPedido.html" method="post">
                                <%
                                }
                                else{
                                %>
                                <form style="display: inline" id="cancelarPedidoForm<%=codigo_producto%>" action="cancelarPedido.html" method="get">
                                <%}%>
                                    <input type="hidden" name="codigoProducto" value="<%=codigo_producto%>">
                                    <input type="hidden" name="codigoPedido" value="<%=codigo%>">
                                    <input type="hidden" name="unidades" value="<%=unidades%>">
                                    <input type="hidden" name="url" value="./loginUsuario.jsp">
                                    <input type="number" name="numOfProduct" max="<%=unidades%>" min="1" value="1" />
                                    <i class="bi bi-x-circle" onclick="document.getElementById('cancelarPedidoForm<%=codigo_producto%>').submit();"></i>        
                                </form>
                            </div>
                            <%}%>
                        </div>
                        <hr>
                        <%}%>
                        <input type="button" value="Volver" class="btn-login border-primary text-primary" onclick="window.location.href='./loginUsuario.jsp'">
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