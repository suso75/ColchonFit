package tienda;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class EditarCampoUsuario extends HttpServlet{
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String campo = request.getParameter("campo");
        request.setAttribute("campo",campo);
        request.getRequestDispatcher("editarCampoUsuario.jsp").forward(request, response);

    }
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession sesion = request.getSession(true);
        String campo = request.getParameter("campo");
        String valor = request.getParameter(campo);
        String user = request.getParameter("usuario");
        AccesoBD con = AccesoBD.getInstance();
        if(campo.equals("nombreCompleto")){
            String[] partes = valor.split(" ");
            if(con.editarCampoUsuario("nombre", partes[0], Integer.parseInt(user)) &&
            con.editarCampoUsuario("apellidos", partes[1]+" "+partes[2], Integer.parseInt(user)))
                sesion.setAttribute("mensaje", "El campo "+campo+" ha sido modificado correctamente.");
        }
        else if(campo.equals("clave")){
            String clave2 = request.getParameter("clave2");
            if(valor.equals(clave2)){
                if(con.editarCampoUsuario(campo, Register.hashSHA256(valor), Integer.parseInt(user)))
                    sesion.setAttribute("mensaje", "La contraseña ha sido modificada correctamente.");
            }
            else{
                sesion.setAttribute("mensaje", "Las contraseñas no coinciden");
            }
        }
        else if(con.editarCampoUsuario(campo, valor, Integer.parseInt(user))){
            sesion.setAttribute("mensaje", "El campo "+campo+" ha sido modificado correctamente.");
        }   
        else
            sesion.setAttribute("mensaje", "Error al modificar el campo: "+campo);
            
        request.getRequestDispatcher("./loginUsuario.jsp").forward(request, response);
    }
}