package tienda;

public class TarjetaBD {
    private int user;
    private String fc;
    private String cvv;
    private String numero;
    private String titular;
    
    
    public TarjetaBD() {
        this.fc = "";
        this.cvv="";
        this.numero="";
        this.titular="";
        this.user = -1;
    }

    public int getUser() {
        return user;
    }

    public void setUser(int user) {
        this.user = user;
    }

    public String getFc() {
        return fc;
    }

    public void setFc(String fc) {
        this.fc = fc;
    }

    public String getCvv() {
        return cvv;
    }

    public void setCvv(String cvv) {
        this.cvv = cvv;
    }

    public String getNumero() {
        return numero;
    }

    public void setNumero(String numero) {
        this.numero = numero;
    }

    public String getTitular() {
        return titular;
    }

    public void setTitular(String titular) {
        this.titular = titular;
    }
}
