<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.*,tienda.*,jakarta.json.*" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<body>
  <p class="inicio"></p>
  <%
    String mensaje = (String) request.getAttribute("mensaje");
  %>
  <div class="alert-container">
    <div class="alert-message"><%=mensaje%></div>
    <button class="alert-button" onclick="vaciarCarrito();">OK</button>
  </div>
  <script src="js/mis-etiquetas.js"></script>
  <script src="js/carrito.js"></script>
  <script src="js/dom.js"></script>
  <script src="js/libjson.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" crossorigin="anonymous"></script>
  <script type="text/javascript" src="https://translate.google.com/translate_a/element.js?cb=googleTranslateElementInit"></script>
</body>
</html>
