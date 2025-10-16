package tienda;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
//import jakarta.servlet.http.HttpSession;

public class EditarTarjeta extends HttpServlet{
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String url = request.getParameter("url");
        String user = request.getParameter("user");
        String titular = request.getParameter("titular");
        String numero = request.getParameter("numero");
        String cvv = request.getParameter("cvv");
        String fc = request.getParameter("fc");
        AccesoBD con = AccesoBD.getInstance();
        TarjetaBD t = con.obtenerTarjetaUsuario(Integer.parseInt(user));
        if(t.getUser() == -1)
            con.crearTarjeta(Integer.parseInt(user), titular, numero, cvv,fc);
        else
            con.editarTarjeta(Integer.parseInt(user), titular, numero, cvv,fc);
            
        request.getRequestDispatcher(url).forward(request, response);
    }
}
