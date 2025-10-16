package tienda;

public class ProductoBD {
    private int codigo;
    private String nombre;
    private String descripcion;
    private float precio;
    private int stock;
    private String imagen;
    private int categoria;
    
    public int getCodigo() {
        return codigo;
    }
    public String getNombre() {
        return nombre;
    }
    public String getDescripcion() {
        return descripcion;
    }
    public float getPrecio() {
        return precio;
    }
    public int getStock() {
        return stock;
    }
    public String getImagen() {
        return imagen;
    }
    public void setCodigo(int codigo) {
        this.codigo = codigo;
    }
    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }
    public void setPrecio(float precio) {
        this.precio = precio;
    }
    public void setStock(int stock) {
        this.stock = stock;
    }
    public void setImagen(String imagen) {
        this.imagen = imagen;
    }
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }
    public int getCategoria() {
        return categoria;
    }
    public void setCategoria(int categoria) {
        this.categoria = categoria;
    }

    public String getNombreCategoria(){

        switch(this.categoria){
            case 0:
                return "ESPUMA";
            case 1:
                return "LATEX";
            case 2:
                return "MUELLES";
            case 3:
                return "LANA";
            case 4:
                return "GEL";
            case 5:
                return "ESPECIAL";
            default:
                return "UNKNOWN";
        }
    }
}
