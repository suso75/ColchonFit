package tienda;

public class DetalleBD {
    int codigo_pedido;
    int codigo_producto;
    String nombre;
    float precio;
    int unidades;
    public DetalleBD() {
    }
    public int getCodigo_producto() {
        return codigo_producto;
    }

    public void setCodigo_producto(int codigo_producto) {
        this.codigo_producto = codigo_producto;
    }

    public int getCodigoPedido(){
        return codigo_pedido;
    }
    public void setCodigoPedido(int codigo){
        this.codigo_pedido = codigo;
    }
    public String getNombre() {
        return nombre;
    }
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }
    public float getPrecio() {
        return precio;
    }
    public void setPrecio(float precio) {
        this.precio = precio;
    }
    public int getUnidades() {
        return unidades;
    }
    public void setUnidades(int unidades) {
        this.unidades = unidades;
    }

}
