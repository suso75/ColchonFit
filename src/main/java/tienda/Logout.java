package tienda;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;



public class Logout extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Obtener la sesión actual
        HttpSession session = request.getSession(false);
        
        // Verificar si hay una sesión existente
        if (session != null) {
            // Eliminar la variable de sesión específica (en este caso, "usuario")
            session.removeAttribute("usuario");
            session.removeAttribute("nomUsuario");
        }
        session.invalidate();
        // Redireccionar a alguna página después de cerrar sesión
        response.sendRedirect("loginUsuario.jsp"); 
    }
}
