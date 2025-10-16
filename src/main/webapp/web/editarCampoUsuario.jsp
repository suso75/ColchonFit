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
        <%
            AccesoBD con = AccesoBD.getInstance();
            int user = (int) session.getAttribute("usuario");
            UsuarioBD usu = con.obtenerDatosUsuario(user); 
            String usuario = usu.getUsuario();
            String nombreCompleto = usu.getNombre()+" "+usu.getApellidos();
            String provincia = usu.getProvincia();
            String poblacion = usu.getPoblacion();
            String domicilio = usu.getDomicilio();
            String telefono = usu.getTelefono();
            String cp = usu.getCp();
            String campo = (String) request.getAttribute("campo");
        %>
        <script>
            
            // Llama a la función JavaScript y pasa el parámetro
            document.addEventListener("DOMContentLoaded", function() {
                actualizarMenu('<%=(String)session.getAttribute("nomUsuario")%>');
                actualizarEstadoSesion(true);
            });
        </script>
        <div id="response">
            <div class="inicio">
                <section class="w-100 p-4 user-section">
                    <div class="row">
                        <div class="col-lg-4">
                            <div class="card mb-4">
                                <div class="card-body text-center">
                                    <img src="https://thumbs.dreamstime.com/b/icono-del-avatar-del-viejo-hombre-en-estilo-plano-icono-masculino-del-usuario-avatar-del-hombre-de-la-historieta-91602443.jpg" alt="avatar" class="rounded-circle img-fluid icono-perfil">
                                    <h5 class="my-3"><%=nombreCompleto%></h5>
                                    <p class="text-muted mb-1">Usuario Verificado</p>
                                    <p class="text-muted mb-4"><%=poblacion%>, <%=provincia%>, ES</p>
                                </div>
                            </div>                         
                            <div class="col-lg-4 text-center logout-div">
                                <a href="logout.html" class="logout-a" onclick="actualizarMenu('Usuario');">Logout <i class="bi bi-box-arrow-right"></i></a>
                            </div>
                        </div>
                        <div class="col-lg-8">
                            <div class="card mb-4">
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0">Nombre Completo</p>
                                        </div>
                                        <%if(campo.equals("nombreCompleto")){
                                            %>
                                            <div class="col-sm-8">
                                                <form method="get" action="editarCampoUsuario.html">
                                                    <input name="usuario" value="<%=user%>" type="hidden">
                                                    <input name="campo" value="nombreCompleto" type="hidden">
                                                    <input name="url" value="./loginUsuario.jsp" type="hidden">
                                                    <input type="text" name="nombreCompleto" pattern="[a-zA-ZñÑ' ']+" minlength="10" maxlength="30" placeholder="Introducir nuevo valor" required>   
                                                    <input type="submit" class="btn-login border-success text-success" value="Guardar"/>
                                                    <input type="button" class="btn-login border-primary text-primary" onclick="window.location.href='./loginUsuario.jsp'" value="Volver">
                                                </form>
                                            </div>
                                        <%}
                                        else{
                                        %>
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=nombreCompleto%></p>
                                        </div>
                                        <%}%>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0">Nombre de usuario</p>
                                        </div>
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=usuario%></p>
                                        </div>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0">Contraseña</p>
                                        </div>
                                        <%if(campo.equals("clave")){
                                            %>
                                            <div class="col-sm-8">
                                                <form method="get" id="formClave" action="editarCampoUsuario.html">
                                                    <input name="usuario" value="<%=user%>" type="hidden">
                                                    <input name="campo" value="clave" type="hidden">
                                                    <input name="url" value="./loginUsuario.jsp" type="hidden">
                                                    <input type="password" name="clave"  placeholder="Introducir nuevo valor" required>    
                                                    <input type="password" name="clave2" placeholder="Repite el valor" required>    
                                                    <input type="submit" class="btn-login border-success text-success" value="Guardar"/>
                                                    <input type="button" class="btn-login border-primary text-primary" onclick="window.location.href='./loginUsuario.jsp'" value="Volver">
                                                </form>
                                            </div>
                                        <%}
                                        else{
                                        %>
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=cp%></p>
                                        </div>
                                        <%}%>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0">CP</p>
                                        </div>
                                        <%if(campo.equals("cp")){
                                            %>
                                            <div class="col-sm-8">
                                                <form method="get" action="editarCampoUsuario.html">
                                                    <input name="usuario" value="<%=user%>" type="hidden">
                                                    <input name="campo" value="cp" type="hidden">
                                                    <input name="url" value="./loginUsuario.jsp" type="hidden">
                                                    <input type="text" name="cp" pattern="[1-9][0-9]*" minlength="5" maxlength="5" placeholder="Introducir nuevo valor" required>    
                                                    <input type="submit" class="btn-login border-success text-success" value="Guardar"/>
                                                    <input type="button" class="btn-login border-primary text-primary" onclick="window.location.href='./loginUsuario.jsp'" value="Volver">
                                                </form>
                                            </div>
                                        <%}
                                        else{
                                        %>
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=cp%></p>
                                        </div>
                                        <%}%>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0">Teléfono</p>
                                        </div>
                                        <%if(campo.equals("telefono")){
                                            %>
                                            <div class="col-sm-8">
                                                <form method="get" action="editarCampoUsuario.html">
                                                    <input name="usuario" value="<%=user%>" type="hidden">
                                                    <input name="campo" value="telefono" type="hidden">
                                                    <input name="url" value="./loginUsuario.jsp" type="hidden">
                                                    <input type="text" name="telefono" pattern="[1-9][0-9]*" minlength="9" maxlength="9" placeholder="Introducir nuevo valor" required>     
                                                    <input type="submit" class="btn-login border-success text-success" value="Guardar"/>
                                                    <input type="button" class="btn-login border-primary text-primary" onclick="window.location.href='./loginUsuario.jsp'" value="Volver">
                                                </form>
                                            </div>
                                        <%}
                                        else{
                                        %>
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=telefono%></p>
                                        </div>
                                        <%}%>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0">Dirección</p>
                                        </div>
                                        <%if(campo.equals("domicilio")){
                                            %>
                                            <div class="col-sm-8">
                                                <form method="get" action="editarCampoUsuario.html">
                                                    <input name="usuario" value="<%=user%>" type="hidden">
                                                    <input name="campo" value="domicilio" type="hidden">
                                                    <input name="url" value="./loginUsuario.jsp" type="hidden">
                                                    <input type="text" name="domicilio" pattern="[a-zA-ZñÑ' ']+" minlength="10" maxlength="30" placeholder="Introducir nuevo valor" required> 
                                                    <input type="submit" class="btn-login border-success text-success" value="Guardar"/>
                                                    <input type="button" class="btn-login border-primary text-primary" onclick="window.location.href='./loginUsuario.jsp'" value="Volver">
                                                </form>
                                            </div>
                                        <%}
                                        else{
                                        %>
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=domicilio%></p>
                                        </div>
                                        <%}%>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0">Población</p>
                                        </div>
                                        <%if(campo.equals("poblacion")){
                                            %>
                                            <div class="col-sm-8">
                                                <form method="get" action="editarCampoUsuario.html">
                                                    <input name="usuario" value="<%=user%>" type="hidden">
                                                    <input name="campo" value="poblacion" type="hidden">
                                                    <input name="url" value="./loginUsuario.jsp" type="hidden">
                                                    <input type="text" name="poblacion" pattern="[a-zA-ZñÑ' ']+" minlength="4" maxlength="15" placeholder="Introducir nuevo valor" required>   
                                                    <input type="submit" class="btn-login border-success text-success" value="Guardar"/>
                                                    <input type="button" class="btn-login border-primary text-primary" onclick="window.location.href='./loginUsuario.jsp'" value="Volver">
                                                </form>
                                            </div>
                                            </form>
                                        <%}
                                        else{
                                        %>
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=poblacion%></p>
                                        </div>
                                        <%}%>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0">Provincia</p>
                                        </div>
                                        <%if(campo.equals("provincia")){
                                            %>
                                            <div class="col-sm-8">
                                                <form method="get" action="editarCampoUsuario.html">
                                                    <input name="usuario" value="<%=user%>" type="hidden">
                                                    <input name="campo" value="provincia" type="hidden">
                                                    <input name="url" value="./loginUsuario.jsp" type="hidden">
                                                    <select name="provincia" required>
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
                                                    <input type="submit" class="btn-login border-success text-success" value="Guardar"/>
                                                    <input type="button" class="btn-login border-primary text-primary" onclick="window.location.href='./loginUsuario.jsp'" value="Volver"/>
                                                </form>
                                            </div>
                                            
                                        <%}
                                        else{
                                        %>
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=provincia%></p>
                                        </div>
                                        <%}%>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row" type="hidden">
                        <div class="col-lg-4 text-center"></div>
                        <div class="col-lg-8 text-center">
                            <div class="card mb-3">
                                <div class="card-header">
                                    Pedidos Realizados
                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-sm-2">
                                            <h5 class="mb-0">NºPedido</h5>
                                        </div>
                                        <div class="col-sm-3">
                                            <h5 class="mb-0">Fecha Solicitud</h5>
                                        </div>
                                        <div class="col-sm-3">
                                            <h5 class="mb-0">Coste</h5>
                                        </div>
                                    </div>
                                    <hr>
                                    <%
                                        ArrayList<PedidoBD> pedidos = con.obtenerPedidosUsuario(user);
                                        for(PedidoBD p: pedidos){
                                            int codigo = p.getCodigo();
                                            Date fecha = p.getFecha();
                                            float importe = p.getImporte();
                                            int estado = p.getEstado();
                                    %>
                                    <div class="row">
                                        <div class="col-sm-2">
                                            <p class="mb-0 text-muted"><%=codigo%></p>
                                        </div>
                                        <div class="col-sm-3">
                                            <p class="mb-0"><%=fecha%></p>
                                        </div>
                                        <div class="col-sm-3">
                                            <p class="mb-0"><%=importe%>€</p>
                                        </div>
                                        <div class="col-sm-2 text-success">
                                        <%if(estado != 4){
                                            %>
                                            <form style="display: inline" id="editarPedidoForm<%=codigo%>" action="editarPedido.html" method="post">
                                                <input hidden type="text" value="<%=codigo%>">
                                                <i class="bi bi-pencil-square"></i>
                                            </form>
                                        <%}%>
                                        </div>
                                        <div class="col-sm-2 text-danger">
                                        <%if(estado != 4){
                                        %>
                                            <form style="display: inline" id="cancelarPedidoForm<%=codigo%>" action="cancelarPedido.html" method="post">
                                                <input hidden type="text" name="codigoPedido" value="<%=codigo%>">
                                                <input hidden name="url" value="./loginUsuario.jsp">
                                                <i class="bi bi-x-circle" onclick="document.getElementById('cancelarPedidoForm<%=codigo%>').submit();"></i>        
                                            </form>
                                        <%}%>
                                        </div>
                                    </div>
                                    <hr>
                                    <%}%>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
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