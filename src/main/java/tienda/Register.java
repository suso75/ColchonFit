package tienda;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class Register extends HttpServlet{
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Accedemos a la URL
        String url = request.getParameter("url");
        // Accedemos al entorno de sesión y si no está creado lo creamos
        HttpSession session = request.getSession(true);
        // Accedemos a la base de datos
        AccesoBD con = AccesoBD.getInstance();

        // Obtenemos los parametros
        String nombre = request.getParameter("nombre");
        String apellidos = request.getParameter("apellidos");
        String usuario = request.getParameter("usuario");
        String clave = request.getParameter("clave");
        String clave2 = request.getParameter("clave2");
        String domicilio = request.getParameter("domicilio");
        String poblacion = request.getParameter("poblacion");
        String provincia = request.getParameter("provincia");
        String cp = request.getParameter("cp");
        String telefono = request.getParameter("tlf");
        String sexo = request.getParameter("sexo");
        // Ciframos la contraseña
        String claveSHA = Register.hashSHA256(clave);
        if(con.registrarUsuario(nombre,apellidos,usuario,claveSHA,domicilio,poblacion,provincia,cp,telefono,Integer.parseInt(sexo)) && (clave.equals(clave2))){
            session.setAttribute("mensaje", "Registro Completado correctamente");
        }
        else
            session.setAttribute("mensaje", "Error al registrarse");
        
        request.getRequestDispatcher(url).forward(request, response);
    }

    public static String hashSHA256(String contraseña) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] array = md.digest(contraseña.getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : array) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            return null;
        }
    }
}
