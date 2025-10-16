package tienda;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
//import jakarta.servlet.http.HttpSession;

public class CancelarPedido extends HttpServlet{
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        AccesoBD con = AccesoBD.getInstance();
        String codigoPedidoString = request.getParameter("codigoPedido");
        String url = request.getParameter("url");
        if(con.cancelarPedido(Integer.parseInt(codigoPedidoString)))
            con.reponerStock(Integer.parseInt(codigoPedidoString));
        request.getRequestDispatcher(url).forward(request, response);
    }

    //doGet usado para cancelar un producto del pedido
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        AccesoBD con = AccesoBD.getInstance();
        String codigoPedidoString = request.getParameter("codigoPedido");
        String codigoProductoString = request.getParameter("codigoProducto");
        String unidades = request.getParameter("unidades");
        String unidadesCanceladas = request.getParameter("numOfProduct");
        String url = request.getParameter("url");
        con.cancelarProductoPedido(Integer.parseInt(codigoPedidoString), Integer.parseInt(codigoProductoString), Integer.parseInt(unidades), Integer.parseInt(unidadesCanceladas));
        
        request.getRequestDispatcher(url).forward(request, response);
    }
}
