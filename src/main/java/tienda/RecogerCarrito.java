package tienda;

import jakarta.json.*;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;

public class RecogerCarrito extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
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
            carritoJSON.add(nuevo);
        }

        if(correctStock(carritoJSON)){
            request.setAttribute("carrito", carritoJSON);
            request.setAttribute("mensaje","Todo en orden");
        }
        else{
            request.setAttribute("mensaje", "No se ha podido recoger el carrito correctamente");
        }
        request.getRequestDispatcher("resguardo.jsp").forward(request, response);
    }
    public boolean correctStock(ArrayList<Producto> carritoJSON){
        AccesoBD con = AccesoBD.getInstance();
        List<ProductoBD> productos = con.obtenerProductosBD();

        //Comprobacion de los stocks
        for (Producto product : carritoJSON) {
            int contador = 0;
            for(ProductoBD p: productos){
                if(p.getCodigo() == product.getCodigo())
                    break;
                else
                    contador++;
            }
            if(productos.get(contador).getStock() < product.getCantidad())
                return false;
        }

        return true;
    }
}
