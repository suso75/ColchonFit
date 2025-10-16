<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.*,tienda.*" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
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
        <%
            List<ProductoBD> productos = (List<ProductoBD>)request.getAttribute("productosBuscados");
            int pagina = 1;     
            int contador = 6;
            String paginaString;
            if(request.getAttribute("pagina") == null)
                paginaString = request.getParameter("pagina");
            else{
                paginaString = (String) request.getAttribute("pagina");
                request.removeAttribute("pagina");
            }

            if(paginaString != null)
                pagina = Integer.parseInt(paginaString);

            String buscado ="";
            if((String)request.getAttribute("buscado") != null){
                buscado = (String)request.getAttribute("buscado");
                request.removeAttribute("buscado");
            }
            String catBuscada = (String) request.getAttribute("categoriaBuscada");
            if(catBuscada == null)
                catBuscada = "6";

            if (productos != null) {
                request.removeAttribute("productosBuscados");
            }
            else{
                AccesoBD con = AccesoBD.getInstance();
                productos = con.obtenerProductosBD();
            }
        %>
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
            <div class="album py-5 bg-light">
                <div class="container">
                    <div class="row">
                        <form method="get" id="form-buscarProd" class="form-buscarProd" action="busqueda.html">
                            <div class="d-flex justify-content-between"> 
                                <input type="hidden" name="url" value="./productos.jsp">
                                <input type="hidden" name="pagina" value="<%=1%>">
                                <div class="div-busqueda">
                                    <input type="text" name="buscado" placeholder="Buscar">
                                    <button type="submit"><i class="bi bi-search"></i></button>
                                </div>
                                <select name="categorias" id="categorias" onchange="document.getElementById('form-buscarProd').submit();">
                                    <%
                                    String[][] opciones = {
                                        {"Todos", "6"},
                                        {"Espuma", "0"},
                                        {"Látex", "1"},
                                        {"Muelles", "2"},
                                        {"Lana", "3"},
                                        {"Gel", "4"},
                                        {"Especial", "5"}
                                    }; 
                                    for(String[] opcion: opciones){
                                        String nomOption = opcion[0];
                                        String valorOption = opcion[1];
                                        boolean seleccionado = valorOption.equals(catBuscada);
                                    %>
                                        <option value="<%=valorOption%>" <%= seleccionado ? "selected" : "" %>><%=nomOption%> </option>
                                    <%}%>
                                </select>
                            </div>
                        </form> 
                    </div> 
                    <div class="row">
                        
                        <%
                        List<ProductoBD> productosPagina = productos;
                        boolean end = false;
                        System.out.println(productos.size());
                        if(pagina*contador >= productos.size()){
                            end = true;
                        }
                        if(end)
                            productosPagina = productos.subList((pagina-1)*contador,productos.size());
                        else
                            productosPagina = productos.subList((pagina-1)*contador,contador*(pagina-1)+contador);

                        for (ProductoBD producto : productosPagina){
                            int codigo=producto.getCodigo();
                            String nombre= producto.getNombre();
                            String descripcion=producto.getDescripcion();
                            float precio=producto.getPrecio();
                            int existencias=producto.getStock();
                            String imagen=producto.getImagen();
                            String categoria = producto.getNombreCategoria();
                        %>
                        <div class="col-md-4">
                            <div class="card mb-4 box-shadow producto">
                                <% if (existencias > 0) {
                                    %>
                                    <img class="card-img-top" alt="Colchon1" src="<%=imagen%>" width="630" height="319">
                                        <% } else { %>
                                            <div class="prod-agotado">
                                                <img class="card-img-top" alt="<%=nombre%>" src="<%=imagen%>" width="630" height="319">
                                            </div>
                                        <% } %>
                                <div class="card-body align-items-center">
                                    <p class="card-title titulo-prod">
                                        <%=nombre%>
                                    </p>
                                    <p class="card-subtitle mb-2 text-muted">Categoria <%=categoria%></p>
                                    <p class="card-text"><%=descripcion%></p>
                                    <div class="align-items-center infoBuy">
                                        <% if (existencias > 0) {
                                            %>
                                            <button type="button bottom-0 start-0" class="btn btn-outline-success" onclick="anyadirAlCarrito(parseInt('<%=codigo%>'), '<%=nombre%>', '<%=precio%>', parseInt(document.getElementById('<%=codigo%>').value), '<%=existencias%>')">Comprar</button>
                                        <% } else { %>
                                            <span class="text-danger">Agotado</span>
                                        <% } %>
                                        <a class="prec-prod bottom-0 end-50"><%=precio%>€</a>
                                        <div class = "customCant bottom-0 end-0">
                                            <i class="bi bi-caret-left-fill flechasCant" onclick="disminuirCantidad('<%=codigo%>');"></i>
                                            <input type="text" disabled  min="1" id="<%=codigo%>" class="cantProd" value="1" />
                                            <i class="bi bi-caret-right-fill flechasCant" onclick="aumentarCantidad('<%=codigo%>');"></i>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <% 
                        }
                        %>
                    </div>
                    <div class="row">
                        <div class="d-flex justify-content-between">
                            <form method="get" action="busqueda.html">
                                <%
                                if(pagina > 1){
                                %>
                                <div>
                                    <input type="hidden" name="url" value="./productos.jsp">
                                    <input type="hidden" value='<%=buscado%>' name="buscado" />
                                    <input type="hidden" value='<%=catBuscada%>' name="categorias" />
                                    <input type="hidden" value="<%=pagina-1%>" name="pagina" />
                                    <input type="submit" value="Anterior" />
                                </div>
                                <%
                                }
                                %>
                            </form>    
                            <form method="get" action="busqueda.html">
                                <%
                                if(!end){
                                %>
                                    <div>
                                        <input type="hidden" name="url" value="./productos.jsp">
                                        <input type="hidden" value='<%=buscado%>' name="buscado" />
                                        <input type="hidden" value='<%=catBuscada%>' name="categorias" />
                                        <input type="hidden" value="<%=pagina+1%>" name="pagina" />
                                        <input type="submit" value="Siguiente" />
                                    </div>
                                <%
                                }
                                %>
                            </form>
                        </div>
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