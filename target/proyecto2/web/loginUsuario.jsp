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
        <%-- Utilizamos una variable en la sesión para informar de los mensajes de Error --%>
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
        <%-- Si no hay usuario o el usuario no es válido --%>
    
        <%
        if ((session.getAttribute("usuario") == null) ||
            ((Integer)session.getAttribute("usuario") <=0 ))
        {
        %>
        <script>
            // Llama a la función JavaScript y pasa el parámetro
            document.addEventListener("DOMContentLoaded", function() {
                actualizarMenu('Usuario');
            });
        </script>
        <%-- Mostramos el formulario para la introducción del usuario y la clave --%>
        <div class="login-div">
            <form id="lf" method="post" action="login.html">
                <input type="hidden" name="urlAcceso" value="./loginUsuario.jsp">
                <input type="hidden" name="urlReg" value="./registroUsuario.jsp">
                <table>
                    <tr>
                        <td>
                            <i class="bi bi-person-fill"></i>
                            Usuario:
                        </td>
                        <td>
                            <input type="text" name="usuario" id="nombreUsuario" class="nameLog">
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <i class="bi bi-key-fill"></i>
                            Contraseña:
                        </td>
                        <td>
                            <input type="password" name="clave" class="psswdLog">
                        </td>
                    </tr>
                    
                    <tr>
                        <td>
                            <input type="radio" name="tipoAcceso" class="btn-login" value="Acceso" checked="checked">
                            Acceso
                        </td>
                        <td class="radio-register">
                            <input type="radio" name="tipoAcceso" class="btn-login" value="Registro">
                            Registro
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <input type="submit" class="btn-login border-success text-success" value="Entrar">
                        </td>
                        <td>
                            <input type="reset" class="btn-cancelarLogin border-danger text-danger" value="Cancelar">
                        </td>
                    </tr>
                </table>
            </form>
        </div>
        <%
        } else {
            String[] avatares = {"https://thumbs.dreamstime.com/b/icono-del-avatar-del-viejo-hombre-en-estilo-plano-icono-masculino-del-usuario-avatar-del-hombre-de-la-historieta-91602443.jpg","https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Fthumbs.dreamstime.com%2Fb%2Fmujer-avatar-con-la-cara-sonriente-personaje-de-dibujos-animados-femenino-empresaria-icono-hermoso-gente-120331220.jpg&f=1&nofb=1&ipt=3734acb09407c8ca0c73e8d15e3bb30dc842bb2eb4b089f9fa63ff34dbd19a23&ipo=images"};
            AccesoBD con = AccesoBD.getInstance();
            int user = (int) session.getAttribute("usuario");
            UsuarioBD usu = con.obtenerDatosUsuario(user); 
            TarjetaBD tarjeta = con.obtenerTarjetaUsuario(user);
            System.out.println(user);
            System.out.println(tarjeta.getUser());
            String usuario = usu.getUsuario();
            String nombreCompleto = usu.getNombre()+" "+usu.getApellidos();
            String provincia = usu.getProvincia();
            String poblacion = usu.getPoblacion();
            String domicilio = usu.getDomicilio();
            String telefono = usu.getTelefono();
            String cp = usu.getCp();
            int sexo = usu.getSexo();
        %>
            <script>
                
                // Llama a la función JavaScript y pasa el parámetro
                document.addEventListener("DOMContentLoaded", function() {
                    actualizarMenu('<%=(String)session.getAttribute("nomUsuario")%>');
                    actualizarEstadoSesion(true);
                });
            </script>
            <div id="response">
                <section class="w-100 p-4 user-section">
                    <div class="row">
                        <div class="col-lg-4">
                            <div class="card mb-4">
                                <div class="card-body text-center">
                                    <img src="<%=avatares[sexo]%>" alt="avatar" class="rounded-circle img-fluid icono-perfil">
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
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=nombreCompleto%></p>
                                        </div>
                                        <div class="col-sm d-right">
                                            <form id="formNombreCompleto" method="post" action="editarCampoUsuario.html">
                                                <input hidden name="campo" value="nombreCompleto"/>
                                                <i class="bi bi-pencil-square" onclick="document.getElementById('formNombreCompleto').submit()"></i>
                                            </form>
                                        </div>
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
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0">*************</p>
                                        </div>
                                        <div class="col-sm d-right">
                                            <form id="formClave" method="post" action="editarCampoUsuario.html">
                                                <input type="hidden" name="campo" value="clave"/>
                                                <i class="bi bi-pencil-square" onclick="document.getElementById('formClave').submit()"></i>
                                            </form>
                                        </div>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0">CP</p>
                                        </div>
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=cp%></p>
                                        </div>
                                        <div class="col-sm d-right">
                                            <form id="formCp" method="post" action="editarCampoUsuario.html">
                                                <input type="hidden" name="campo" value="cp"/>
                                                <i class="bi bi-pencil-square" onclick="document.getElementById('formCp').submit()"></i>
                                            </form>
                                        </div>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0">Teléfono</p>
                                        </div>
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=telefono%></p>
                                        </div>
                                        <div class="col-sm d-right">
                                            <form id="formTelefono" method="post" action="editarCampoUsuario.html">
                                                <input type="hidden" name="campo" value="telefono"/>
                                                <i class="bi bi-pencil-square" onclick="document.getElementById('formTelefono').submit()"></i>
                                            </form>
                                        </div>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0">Dirección</p>
                                        </div>
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=domicilio%></p>
                                        </div>
                                        <div class="col-sm d-right">
                                            <form id="formDomicilio" method="post" action="editarCampoUsuario.html">
                                                <input type="hidden" name="campo" value="domicilio"/>
                                                <i class="bi bi-pencil-square" onclick="document.getElementById('formDomicilio').submit()"></i>
                                            </form>
                                        </div>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0">Población</p>
                                        </div>
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=poblacion%></p>
                                        </div>
                                        <div class="col-sm d-right">
                                            <form id="formPoblacion" method="post" action="editarCampoUsuario.html">
                                                <input type="hidden" name="campo" value="poblacion"/>
                                                <i class="bi bi-pencil-square" onclick="document.getElementById('formPoblacion').submit()"></i>
                                            </form>
                                        </div>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0">Provincia</p>
                                        </div>
                                        <div class="col-sm-8">
                                            <p class="text-muted mb-0"><%=provincia%></p>
                                        </div>
                                        <div class="col-sm d-right">
                                            <form id="formProvincia" method="post" action="editarCampoUsuario.html">
                                                <input type="hidden" name="campo" value="provincia"/>
                                                <i class="bi bi-pencil-square" onclick="document.getElementById('formProvincia').submit()"></i>
                                            </form>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-lg-4 text-center">
                            <% if(tarjeta.getUser() != -1){%>
                            <div class="card mb-3 w-100 tarjeta-divFondo">
                                <div class="card-body">
                                    <div class="row justify-between">
                                        <div class="col-sm-1">
                                            <img src="./img/chipTarjeta.png" class="chipTarjeta">
                                        </div>
                                        <div class="col-lg"></div>
                                        <div class="col-lg-4">
                                            <img src="./img/visa.png" class="visa">
                                        </div>
                                    </div>
                                    <div class="row text-white titularTarjetaFont">
                                        Número Tarjeta
                                    </div>
                                    <div class="row text-white numeroTarjetaFont">
                                        <%=tarjeta.getNumero()%>
                                    </div>
                                
                                    <div class="row text-white titularTarjetaFont">
                                        Nombre Titular
                                    </div>
                                    <div class="row text-white">
                                        <%=tarjeta.getTitular()%>
                                        <div class="col-lg">                                            
                                        </div>                                           
                                        <div class="col-lg-4">
                                            FC: <%=tarjeta.getFc()%>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <a href="./editarTarjeta.jsp">Editar Tarjeta</a>
                            <%}
                            else{
                            %>
                            <a href="./editarTarjeta.jsp">Añadir Tarjeta</a>
                            <%
                            }
                            %>
                            
                        </div>
                        <div class="col-lg-8 text-center">
                            <div class="card mb-3">
                                <div class="card-header">
                                    Pedidos Realizados
                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <h5 class="mb-0">NºPedido</h5>
                                        </div>
                                        <div class="col-sm-3">
                                            <h5 class="mb-0">Fecha Solicitud</h5>
                                        </div>
                                        <div class="col-sm-3">
                                            <h5 class="mb-0">Coste</h5>
                                        </div>
                                        <div class="col-sm-3">
                                            <h5 class="mb-0">Estado</h5>
                                        </div>
                                        <div class="col-sm-3"><h5 class="mb-0"></h5></div>
                                    </div>
                                    <hr>
                                    <%
                                        ArrayList<PedidoBD> pedidos = con.obtenerPedidosUsuario(user);
                                        String estados[] = {"P","E1","E2","C"};
                                        for(PedidoBD p: pedidos){
                                            int codigo = p.getCodigo();
                                            Date fecha = p.getFecha();
                                            float importe = p.getImporte();
                                            int estado = p.getEstado();
                                    %>
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <p class="mb-0 text-muted"><%=codigo%></p>
                                        </div>
                                        <div class="col-sm-3">
                                            <p class="mb-0"><%=fecha%></p>
                                        </div>
                                        <div class="col-sm-3">
                                            <p class="mb-0"><%=importe%>€</p>
                                        </div>
                                        <div class="col-sm-1">
                                            <form id="formInfoPedido<%=codigo%>" method="get" action="infoPedido.jsp">
                                                <input name="pedido" value="<%=codigo%>" hidden>
                                                <input name="estado" value="<%=estado%>" hidden>
                                                <i class="bi bi-info-circle" onclick="document.getElementById('formInfoPedido<%=codigo%>').submit();"></i>
                                            </form>
                                        </div>
                                        <div class="col-sm-1">
                                            <p> <%=estados[estado-1]%></p>
                                        </div>
                                        <div class="col-sm-1 text-danger">
                                        <%if(estado == 1){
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
                                    <p>P=Pendiente, E1=Enviado, E2=Entregado, C=Cancelado</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
            </div>
        <%
        }
        %>
        <mi-pie></mi-pie>
        <script src="js/mis-etiquetas.js"></script>
        <script src="js/carrito.js"></script>
        <script src="js/dom.js"></script>
        <script src="js/libjson.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" crossorigin="anonymous"></script>
        <script type="text/javascript" src="https://translate.google.com/translate_a/element.js?cb=googleTranslateElementInit"></script>
    </body>
</html>