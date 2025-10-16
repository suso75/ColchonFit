package tienda;

import jakarta.json.*;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.InputStreamReader;
import java.time.LocalDate;
import java.util.ArrayList;

public class Tramitacion extends HttpServlet{
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException,IOException{
        HttpSession sesion = request.getSession(true);
        //Inicializamos la variable precio total
        float precTot = 0;
        //Recogemos los productos del carrito
        ArrayList<Producto> carritoJSON = new ArrayList<Producto>();
        JsonReader jsonReader = Json.createReader(
            new InputStreamReader(
                request.getInputStream(), "utf-8"));

        JsonArray jobj = jsonReader.readArray();
        
        for (int i = 0; i < jobj.size(); i++) {
            JsonObject prod = jobj.getJsonObject(i);
            Producto nuevo = new Producto();
            nuevo.setCodigo(prod.getInt("codigo"));
            nuevo.setNombre(prod.getString("nombre"));
            nuevo.setPrecio(Float.parseFloat(prod.getString("precio")));
            nuevo.setCantidad(prod.getInt("cantidad"));
            precTot += nuevo.getPrecio()*nuevo.getCantidad();
            carritoJSON.add(nuevo);
        }
        //Recogemos el usuario
        int usuario = (int)sesion.getAttribute("usuario");
        //Obtenemos el dia de hoy
        LocalDate today = LocalDate.now();
        //Tramitamos el pedido
        AccesoBD accesoBD = AccesoBD.getInstance();
        int codigo = accesoBD.tramitarPedido(usuario, java.sql.Date.valueOf(today), precTot, carritoJSON);
        if(codigo > 0)
            request.setAttribute("mensaje", "Se ha realizado el pedido correctamente. El id es "+codigo);
        else
            request.setAttribute("mensaje", "No se ha podido realizar el pedido");
        request.getRequestDispatcher("./pedidoFinalizado.jsp").forward(request,response);
    }   
}
