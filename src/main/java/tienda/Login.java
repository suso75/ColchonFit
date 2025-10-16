package tienda;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class Login extends HttpServlet{
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Nombre del usuario
        String usuario = request.getParameter("usuario");
    
        // Clave
        String clave = Register.hashSHA256(request.getParameter("clave"));
    
        // URL a la que debemos volver
        String url = "";

        // Tipo de Acceso (Registro o Acceso)
        String tipoAcceso = request.getParameter("tipoAcceso");

        // Accedemos al entorno de sesión y si no está creado lo creamos
        HttpSession session = request.getSession(true);

        if(tipoAcceso.equals("Acceso")){
            // URL de Acceso
            url = request.getParameter("urlAcceso");

            AccesoBD con = AccesoBD.getInstance();
        
            if ((usuario != null) && (clave != null)) {
                int codigo = con.comprobarUsuarioBD(usuario,clave);
                if (codigo>0) {
                    session.setAttribute("usuario",codigo);
                    session.setAttribute("nomUsuario", usuario);
                }
                else {
                    session.setAttribute("mensaje","Usuario y/o clave incorrectos");
                }
            }
        }
        else{
            // URL de Registro
            url = request.getParameter("urlReg");
        }
        request.getRequestDispatcher(url).forward(request, response);
    }
}
