package tienda;

import java.sql.*;
import java.sql.Date;
import java.util.*;

public final class AccesoBD {
	private static AccesoBD instanciaUnica = null;
	private Connection conexionBD = null;

	public static AccesoBD getInstance(){
		if (instanciaUnica == null){
			instanciaUnica = new AccesoBD();
		}
		return instanciaUnica;
	}

	private AccesoBD() {
		abrirConexionBD();
	}

	public void abrirConexionBD() {
		if (conexionBD == null)
		{
			String JDBC_DRIVER = "org.mariadb.jdbc.Driver";
			// daw es el nombre de la base de datos que hemos creado con anterioridad.
			String DB_URL = "jdbc:mariadb://localhost:3306/daw";
			// El usuario root y su clave son los que se puso al instalar MariaDB.
			String USER = "root";
			String PASS = "root";
			try {
				Class.forName(JDBC_DRIVER);
				conexionBD = DriverManager.getConnection(DB_URL,USER,PASS);
			}
			catch(Exception e) {
				System.err.println("No se ha podido conectar a la base de datos");
				System.err.println(e.getMessage());
                e.printStackTrace();
			}
		}
	}

	public boolean comprobarAcceso() {
		abrirConexionBD();
		return (conexionBD != null);
	}

    public List<ProductoBD> obtenerProductosBD(){
        abrirConexionBD();

        ArrayList<ProductoBD> productos = new ArrayList<>();
        
        try {
            String con = "SELECT codigo,nombre,descripcion,precio,existencias,imagen,categoria FROM productos ORDER BY categoria";
            Statement s = conexionBD.createStatement();
            ResultSet resultado = s.executeQuery(con);
            while(resultado.next()){
                ProductoBD producto = new ProductoBD();
                producto.setCodigo(resultado.getInt("codigo"));
                producto.setNombre(resultado.getString("nombre"));
                producto.setDescripcion(resultado.getString("descripcion"));
                producto.setPrecio(resultado.getFloat("precio"));
                producto.setStock(resultado.getInt("existencias"));
                producto.setImagen(resultado.getString("imagen"));
				producto.setCategoria(resultado.getInt("categoria"));
                productos.add(producto);
            }
        }
        catch (Exception e){
            System.err.println("Error ejecutando la consulta a la base de datos");
            System.err.println(e.getMessage());
        }

        return productos;
    }

	public List<ProductoBD> obtenerProductosBuscadosBD(String buscado, int categoria){
        abrirConexionBD();

        ArrayList<ProductoBD> productos = new ArrayList<>();
        
        try {
			String con = "";
			ResultSet resultado;
			PreparedStatement s;
			//Si la categoría es 6 significa que se busca en todas las categorias
			if(categoria == 6 && !buscado.equals("")){
            	con = "SELECT codigo, nombre, descripcion, precio, existencias, imagen, categoria FROM productos WHERE UPPER(nombre) LIKE UPPER(?) ORDER BY categoria";
				s = conexionBD.prepareStatement(con);
				s.setString(1,  "%"+buscado+"%");
            	resultado = s.executeQuery();
			}//Sino pues buscamos la categoria que es
			else{
				con = "SELECT codigo, nombre, descripcion, precio, existencias, imagen, categoria FROM productos WHERE UPPER(nombre) LIKE UPPER(?) AND categoria = ?";
				s = conexionBD.prepareStatement(con);
				s.setString(1, "%"+buscado+"%");
				s.setInt(2, categoria);
            	resultado = s.executeQuery();
			}
			
			
            while(resultado.next()){
                ProductoBD producto = new ProductoBD();
                producto.setCodigo(resultado.getInt("codigo"));
                producto.setNombre(resultado.getString("nombre"));
                producto.setDescripcion(resultado.getString("descripcion"));
                producto.setPrecio(resultado.getFloat("precio"));
                producto.setStock(resultado.getInt("existencias"));
                producto.setImagen(resultado.getString("imagen"));
				producto.setCategoria(resultado.getInt("categoria"));
                productos.add(producto);
            }
        }
        catch (Exception e){
            System.err.println("Error ejecutando la consulta de busqueda a la base de datos");
            System.err.println(e.getMessage());
			e.printStackTrace();
        }

        return productos;
    }

	public int comprobarUsuarioBD(String usuario, String clave) {
		abrirConexionBD();
	
		int codigo = -1;
	
		try{
			String con = "SELECT codigo FROM usuarios WHERE usuario=? AND clave=?";
			PreparedStatement s = conexionBD.prepareStatement(con);
			s.setString(1,usuario);
			s.setString(2,clave);
	
			ResultSet resultado = s.executeQuery();
	
			// El usuario/clave se encuentra en la BD
	
			if ( resultado.next() ) {
				codigo =  resultado.getInt("codigo");
			}
		}
		catch(Exception e) {
	
			// Error en la conexión con la BD
			System.err.println("Error verificando usuario/clave");
			System.err.println(e.getMessage());
			e.printStackTrace();
		}
	
		return codigo;
	}

	public boolean registrarUsuario(String nombre, String apellidos, String usuario, String clave, String domicilio, String poblacion, String provincia, String cp, String telefono,int sexo){
		abrirConexionBD();
		
		String con = "INSERT INTO usuarios(activo,admin,usuario,clave,nombre,apellidos,domicilio,poblacion,provincia,cp,telefono,sexo)";
		con += " VALUES(1,0,?,?,?,?,?,?,?,?,?,?)";
		try{
			PreparedStatement s = conexionBD.prepareStatement(con);
			s.setString(1, usuario);
			s.setString(2, clave);
			s.setString(3, nombre);
			s.setString(4, apellidos);
			s.setString(5, domicilio);
			s.setString(6, poblacion);
			s.setString(7, provincia);
			s.setString(8, cp);
			s.setString(9, telefono);
			s.setInt(10,sexo);
			s.executeUpdate();
		}
		catch(Exception e) {
	
			// Error en la conexión con la BD
			System.err.println("Error verificando usuario/clave");
			System.err.println(e.getMessage());
			e.printStackTrace();
			return false;
		}
		return true;
	}

	public UsuarioBD obtenerDatosUsuario(Integer codigo){
		abrirConexionBD();

        UsuarioBD user = new UsuarioBD();
        
        try {
            String con = "SELECT usuario,nombre,apellidos,domicilio,cp,provincia,poblacion,telefono,sexo FROM usuarios WHERE codigo = ?";
            PreparedStatement s = conexionBD.prepareStatement(con);
			s.setInt(1, codigo);
            ResultSet resultado = s.executeQuery();
            if(resultado.next()){
				user.setUsuario(resultado.getString("usuario"));
				user.setNombre(resultado.getString("nombre"));
				user.setApellidos(resultado.getString("apellidos"));
                user.setDomicilio(resultado.getString("domicilio"));
                user.setCp(resultado.getString("cp"));
                user.setProvincia(resultado.getString("provincia"));
				user.setPoblacion(resultado.getString("poblacion"));
				user.setTelefono(resultado.getString("telefono"));
				user.setSexo(resultado.getInt("sexo"));
				user.setCodigo(codigo);
            }
        }
        catch (Exception e){
            System.err.println("Error ejecutando la consulta a la base de datos");
            System.err.println(e.getMessage());
        }

        return user;
	}

	public int tramitarPedido(int persona, Date dia,float importe,ArrayList<Producto> productos){
		abrirConexionBD();
		int codigo_pedido = -1;
		String con = "INSERT INTO pedidos(persona,fecha,importe,estado)";
		con += " VALUES(?,?,?,1)";
		try{
			PreparedStatement s = conexionBD.prepareStatement(con);
			s.setInt(1, persona);
			s.setDate(2, dia);
			s.setFloat(3,importe);
			s.executeUpdate();	
		}
		catch(Exception e) {
	
			// Error en la conexión con la BD
			System.err.println("Error insertando pedido");
			System.err.println(e.getMessage());
			e.printStackTrace();
			return codigo_pedido;
		}
		con = "SELECT max(codigo) FROM pedidos";
		try{
			Statement statement = conexionBD.createStatement();
			ResultSet result = statement.executeQuery(con);
			if(result.next())
				codigo_pedido = result.getInt("max(codigo)");

			if(codigo_pedido > 0){
				for(Producto p: productos){
					con = "INSERT INTO detalle(codigo_pedido,codigo_producto,unidades,precio_unitario)";
					con += " VALUES(?,?,?,?)";
					try{
						PreparedStatement s = conexionBD.prepareStatement(con);
						s.setInt(1, codigo_pedido);
						s.setInt(2, p.getCodigo());
						s.setInt(3, p.getCantidad());
						s.setFloat(4,p.getPrecio());

						s.executeUpdate();
					}
					catch(Exception e) {
				
						// Error en la conexión con la BD
						System.err.println("Error insertando detalles");
						System.err.println(e.getMessage());
						e.printStackTrace();
						return codigo_pedido;
					}
				}
			}
		}catch(SQLException e){
			// Error en la conexión con la BD
			System.err.println("Error obteniendo el codigo del pedido");
			System.err.println(e.getMessage());
			e.printStackTrace();
			return codigo_pedido;
		}

		return codigo_pedido;
	}

	public ArrayList<PedidoBD> obtenerPedidosUsuario(Integer codigo){
		abrirConexionBD();
        ArrayList<PedidoBD> pedidos = new ArrayList<PedidoBD>();

        try {
            String con = "SELECT codigo,persona,fecha,importe,estado FROM pedidos WHERE persona = ?";
            PreparedStatement s = conexionBD.prepareStatement(con);
			s.setInt(1, codigo);
            ResultSet resultado = s.executeQuery();
            while(resultado.next()){
				PedidoBD pedido = new PedidoBD();
				pedido.setCodigo(resultado.getInt("codigo"));
				pedido.setPersona(resultado.getInt("persona"));
				pedido.setFecha(resultado.getDate("fecha"));
				pedido.setImporte(resultado.getFloat("importe"));
				pedido.setEstado(resultado.getInt("estado"));
				pedidos.add(pedido);
            }
        }
        catch (Exception e){
            System.err.println("Error ejecutando la consulta a la base de datos");
            System.err.println(e.getMessage());
        }

        return pedidos;
	}

	public boolean cancelarPedido(int codigoPedido){
		abrirConexionBD();
		String con = "UPDATE pedidos SET estado = 4 WHERE codigo = ?";
		try{
			PreparedStatement p = conexionBD.prepareStatement(con);
			p.setInt(1,codigoPedido);
			p.executeUpdate();
		}
		catch(Exception e) {		
			// Error en la conexión con la BD
			System.err.println("Error cancelando pedido");
			System.err.println(e.getMessage());
			e.printStackTrace();
			return false;
		}
		
		return true;
	}

	public boolean cancelarProductoPedido(int codigo_pedido, int codigo_producto,int totalUnidades,int unidades){
		abrirConexionBD();
		String con;
		if(unidades == totalUnidades)
			con = "delete from detalle where codigo_producto = ? and codigo_pedido = ?";
		else
			con = "update detalle set unidades = unidades- ? where codigo_producto = ? and codigo_pedido = ?";
		try{
			PreparedStatement s = conexionBD.prepareStatement(con);
			s.setInt(1, unidades);
			s.setInt(2,codigo_producto);
			s.setInt(3,codigo_pedido);
			s.executeUpdate();
			
			reponerStockProducto(codigo_producto, unidades);
		}
		catch(Exception e) {		
			// Error en la conexión con la BD
			System.err.println("Error cancelando producto");
			System.err.println(e.getMessage());
			e.printStackTrace();
			return false;
		}
		return true;
	}
	
	public boolean reponerStock(int codigoPedido){
		abrirConexionBD();
		String con = "SELECT codigo_producto, unidades FROM detalle WHERE codigo_pedido = ?";
	
		try{
			PreparedStatement s = conexionBD.prepareStatement(con);
			s.setInt(1, codigoPedido);
			ResultSet resultado = s.executeQuery();
			while(resultado.next()){
				int unidades = resultado.getInt("unidades");
				int codigo_producto = resultado.getInt("codigo_producto");
				this.reponerStockProducto(codigo_producto, unidades);
			}
		} 
		catch(Exception e) {		
			// Error en la conexión con la BD
			System.err.println("Error reponiendo stock de los productos del pedido");
			System.err.println(e.getMessage());
			e.printStackTrace();
			return false;
		}
		return true;
	}

	public boolean reponerStockProducto(int codigo_producto, int unidades){
		String updt = "UPDATE productos SET existencias = existencias + ? WHERE codigo = ?";
		try{
			PreparedStatement s = conexionBD.prepareStatement(updt);
			s.setInt(1,unidades);
			s.setInt(2,codigo_producto);
			s.executeUpdate();
		}
		catch(Exception e) {		
			// Error en la conexión con la BD
			System.err.println("Error reponiendo stock del producto");
			System.err.println(e.getMessage());
			e.printStackTrace();
			return false;
		}
		return true;
	}
	public boolean editarCampoUsuario(String campo, String valor, int usuario){
		abrirConexionBD();
		String con = "UPDATE usuarios SET "+campo+" = ? WHERE codigo = ?";
		try{
			PreparedStatement p = conexionBD.prepareStatement(con);
			p.setString(1,valor);
			p.setInt(2,usuario);
			p.executeUpdate();
		}
		catch(Exception e) {		
			// Error en la conexión con la BD
			System.err.println("Error editando el campo '"+campo+"' del usuario");
			System.err.println(e.getMessage());
			e.printStackTrace();
			return false;
		}
		return true;
	}
	//Devuelve el detalle del pedido cuyo codigo identificador se pasa como parametro
	public ArrayList<DetalleBD> getInfoPedido(int codigo){
		abrirConexionBD();
		ArrayList<DetalleBD> detalle = new ArrayList<DetalleBD>();
		String consulta = "select d.codigo_producto as codigo_producto, p.nombre as nombre,p.precio as precio,d.unidades as unidades from detalle d JOIN productos p ON p.codigo = d.codigo_producto where d.codigo_pedido= ? ;";
		try{
			PreparedStatement s = conexionBD.prepareStatement(consulta);
			s.setInt(1, codigo);
			ResultSet res = s.executeQuery();
			while(res.next()){
				DetalleBD d = new DetalleBD();
				d.setCodigoPedido(codigo);
				d.setCodigo_producto(res.getInt("codigo_producto"));
				d.setNombre(res.getString("nombre"));
				d.setPrecio(res.getFloat("precio"));
				d.setUnidades(res.getInt("unidades"));
				detalle.add(d);
			}
		}
		catch(Exception e) {		
			// Error en la conexión con la BD
			System.err.println("Error obteniendo informacion de pedido '"+codigo+"'");
			System.err.println(e.getMessage());
			e.printStackTrace();
			return null;
		}
		return detalle;
	}

	public boolean editarTarjeta(int user, String titular, String numero,String cvv, String fc){
		abrirConexionBD();
		String consulta = "UPDATE tarjeta SET titular = ?, numero = ?, cvv = ?, fecha_caducidad = ? where user = ?";
		try{
			PreparedStatement s = conexionBD.prepareStatement(consulta);
			s.setString(1, titular);
			s.setString(2, numero);
			s.setString(3, cvv);
			s.setString(4, fc);
			s.setInt(5,user);
			s.executeUpdate();
		}
		catch(Exception e) {
			// Error en la conexión con la BD
			System.err.println("Error editando los datos de pago del usuario");
			System.err.println(e.getMessage());
			e.printStackTrace();
			return false;
		}
		return true;
	}
	public boolean crearTarjeta(int user, String titular, String numero,String cvv, String fc){
		abrirConexionBD();
		String consulta = "INSERT INTO tarjeta(titular,numero,cvv,fecha_caducidad,user) VALUES(?,?,?,?,?)";
		try{
			PreparedStatement s = conexionBD.prepareStatement(consulta);
			s.setString(1, titular);
			s.setString(2, numero);
			s.setString(3, cvv);
			s.setString(4, fc);
			s.setInt(5,user);
			s.executeUpdate();
		}
		catch(Exception e) {
			// Error en la conexión con la BD
			System.err.println("Error creando los datos de pago del usuario");
			System.err.println(e.getMessage());
			e.printStackTrace();
			return false;
		}
		return true;
	}

	public TarjetaBD obtenerTarjetaUsuario(int user){
		abrirConexionBD();
		TarjetaBD t = new TarjetaBD();
		String consulta = "SELECT user,cvv,fecha_caducidad,numero,titular FROM tarjeta WHERE user = ?";
		try{
			PreparedStatement s = conexionBD.prepareStatement(consulta);
			s.setInt(1, user);
			ResultSet r = s.executeQuery();
			if(r.next()){
				t.setUser(r.getInt("user"));
				t.setCvv(r.getString("cvv"));
				t.setFc(r.getString("fecha_caducidad"));
				t.setNumero(r.getString("numero"));
				t.setTitular(r.getString("titular"));
			}
		}
		catch(Exception e) {
			// Error en la conexión con la BD
			System.err.println("Error obteniendo los datos de pago del usuario");
			System.err.println(e.getMessage());
			e.printStackTrace();
			return null;
		}
		return t;
	}

	public boolean guardarMensaje(String nombre, String correo, String mensaje){
		abrirConexionBD();
		String consulta="INSERT INTO mensajes(nombre,correo,mensaje) VALUES(?,?,?)";
		try{
			PreparedStatement s = conexionBD.prepareStatement(consulta);
			s.setString(1, nombre);
			s.setString(2, correo);
			s.setString(3, mensaje);
			s.executeUpdate();	
		}
		catch(Exception e) {
			// Error en la conexión con la BD
			System.err.println("Error guardando el mensaje de la pestaña contacto");
			System.err.println(e.getMessage());
			e.printStackTrace();
			return false;
		}
		return true;
	}


}