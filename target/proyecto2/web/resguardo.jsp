<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.*,tienda.*,jakarta.json.*" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
  <body class="bodyResguardo">
    <p class="inicio"></p>
    <div class="container containerResguardo inicio">
      <h1 class="h1Resguardo">Resumen del Pedido</h1>
      <div class="grupo-tablas row">
        <div class="div-contenidoCarrito col">
          <div class="summaryResguardo">
            <table class="table">
              <tr class ="trResguardo">
                <th class="thResguardo">Codigo</th>
                <th class="thResguardo">Detalles del producto</th>
                <th class="thResguardo">Cantidad</th>
                <th class="thResguardo">Subtotal</th>
              </tr>
              <%
              float precioTotal = 0;
              int usuario = (Integer)session.getAttribute("usuario");
              AccesoBD con = AccesoBD.getInstance();
              UsuarioBD usu = con.obtenerDatosUsuario(usuario);
              TarjetaBD t = con.obtenerTarjetaUsuario(usuario);
              ArrayList<Producto> carrito = (ArrayList<Producto>)request.getAttribute("carrito");          
              for(Producto producto: carrito){
                int codigo = producto.getCodigo();
                String nombre = producto.getNombre();
                float precio = producto.getPrecio();
                int cantidad = producto.getCantidad();
                precioTotal += cantidad*precio;
              %>
              <tr class ="trResguardo">
                <td class ="tdResguardo">
                  <p><%=codigo%></p>
                </td>
                <td class ="tdResguardo">
                  <p><%=nombre%></p>
                </td>
                <td class ="tdResguardo">
                  <p><%=cantidad%></p>
                </td>
                <td class ="tdResguardo">
                  <p><%=precio%>€</p>
                </td>
              </tr>
              <%}%>
            </table>
          </div>      
          <div class="coste-total-tramite">
            Total:
            <span id="coste-total"><%=precioTotal%>€</span>
          </div>
        </div>
        <div class="div-infoEnvioPedido col">
          <table>
            <tr>
              <td class ="tdResguardo">Direccion:</td>
              <td class ="tdResguardo"><input type="text" id="direccion" name="direccion" disabled value="<%=usu.getDomicilio()%>"></td>
              <td><button class="btn btn-outline-success btn-sm" id="modificarDireccion" onclick="modificarActivo('direccion','modificarDireccion');">Modificar</button></td>
            </tr>
            <tr>
              <td class ="tdResguardo">Codigo postal:</td>
              <td class ="tdResguardo"><input type="text" id="cp" name="cp" disabled value="<%=usu.getCp()%>"></td>
              <td><button class="btn btn-outline-success btn-sm" id="modificarCp" onclick="modificarActivo('cp','modificarCp');">Modificar</button></td>
            </tr>
          </table>
          <div class="d-inline">
            <input type="radio" name="metodoPago" value="Tarjeta" onchange="mostrarDatosTarjeta()" checked/> Tarjeta
            <input type="radio" name="metodoPago" value="Transferencia" onchange="mostrarDatosTransferencia()"/> Transferencia
          </div>
          <table id="tablaTransferencia" class="tablaMetodoPago">
            <tr>
              <td class ="tdResguardo">Numero de Cuenta:</td>
              <td class ="tdResguardo"><input type="text" pattern="[1-9][0-9]*" title="Recuerda que el pago se efectuara tras un periodo de tiempo y que por ello no se enviará hasta una vez efectuado el pago" maxlength="12" value="<%=t.getNumero()%>" minlength="12" id="destinatario1" name="destinatario1"  required></td>
            </tr>
          </table>
          <table id="tablaTarjeta">
            <tr>
              <td class ="tdResguardo">Numero de Tarjeta de Credito:</td>
              <td class ="tdResguardo"><input type="text" pattern="[0-9]{10}" maxlength="10" value="<%=t.getNumero()%>" id="destinatario1" name="destinatario1"  required></td>
            </tr>
            <tr>
              <td class ="tdResguardo">Titular:</td>
              <td class ="tdResguardo"><input type="text" id="titular" maxlength="3" value="<%=t.getTitular()%>" minlength="3" name="titular" required></td>
            </tr>
            <tr>
              <td class ="tdResguardo">CVV:</td>
              <td class ="tdResguardo"><input type="text" id="cvv" maxlength="3" minlength="3" name="cvv"  value="<%=t.getCvv()%>" required></td>
            </tr>
            <tr>
              <td class ="tdResguardo">Fecha de caducidad:</td>
              <td class ="tdResguardo"><input type="text" id="direccion" maxlength="3" minlength="3" name="fc" value="<%=t.getFc()%>" required></td>
            </tr>
          </table>
        </div>
      </div>
      <div class="botones-tramite">
        <p>
          <a href="."> Regresar</a>
        </p>
        <p>
          <button class="btn btn-primary" onclick="EnviarCarrito('tramitacion.html','response',carrito)">Tramitar Pedido</button>
        </p>
      </div>
    </div>
    <script src="js/mis-etiquetas.js"></script>
    <script src="js/carrito.js"></script>
    <script src="js/dom.js"></script>
    <script src="js/libjson.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" crossorigin="anonymous"></script>
  </body>
</html>
