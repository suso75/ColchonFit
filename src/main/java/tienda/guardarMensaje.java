package tienda;


import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class guardarMensaje extends HttpServlet{
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nombre = request.getParameter("name");
        String correo = request.getParameter("email");
        String  mensaje = request.getParameter("message");
        String url = request.getParameter("url");
        
        AccesoBD con = AccesoBD.getInstance();
        con.guardarMensaje(nombre, correo, mensaje);

        request.getRequestDispatcher(url).forward(request, response);
    }
}
