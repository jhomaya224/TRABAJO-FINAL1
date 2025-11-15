package Modelo;

public class Persona {
    String nombre;
    
    String cedula;
    String correo;
    String password;

    
    //constructor
    public Persona(String nombre, String cedula, String correo, String password) {
        this.nombre = nombre;
        
        this.cedula = cedula;
        this.correo = correo;
        this.password = password;

    }
    //Encapsulamiento

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getCedula() {
        return cedula;
    }

    public void setCedula(String cedula) {
        this.cedula = cedula;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

  
    
}
