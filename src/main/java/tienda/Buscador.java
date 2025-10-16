package tienda;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class Buscador extends HttpServlet{
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // URL a la que debemos volver
        String url = request.getParameter("url");
        //Producto buscado
        String buscado = request.getParameter("buscado");
        //Pagina 
        String pagina = request.getParameter("pagina");
        //Categoria seleccionada
        String categoria = request.getParameter("categorias");

        if(buscado != "" || !categoria.equals("6")){
            //Obtenemos los productos de la base de datos
            AccesoBD con = AccesoBD.getInstance();
            List<ProductoBD> productos = con.obtenerProductosBuscadosBD(buscado,Integer.parseInt(categoria));
            request.setAttribute("productosBuscados", productos);
            request.setAttribute("categoriaBuscada",categoria);
            request.setAttribute("buscado", buscado);
            request.setAttribute("pagina",pagina);
        }
        
        request.getRequestDispatcher(url).forward(request, response);
    }
}
