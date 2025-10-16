<%@ page language="java" contentType="text/html; charset=UTF-8" import="tienda.*,java.util.*" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset=”UTF-8">
    <title>Página de comprobación</title>
</head>
<body>
    <%
    String mensaje = (String)session.getAttribute("mensaje");

    if (mensaje != null) {
        session.removeAttribute("mensaje");
    %>
    <script>alert('<%=mensaje%>')</script>
    <%
    } 
    AccesoBD con=AccesoBD.getInstance();
       boolean res=con.comprobarAcceso();
    %>
    <h1>
        <%=res%>
    </h1>
    <a href="web/index.jsp">Web</a>
    <br>
    <a href="admin/login.php">Admin</a>
</body>
</html>