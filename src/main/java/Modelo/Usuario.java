package Modelo;

public class Usuario extends Persona {

   String direccion;
   //constructor

    public Usuario(String nombre, String cedula, String correo, String password, String direccion) {
        super(nombre, cedula, correo, password);

        this.direccion = direccion;
        
    }
   
    //encapsulamiento

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public void setImagen(String nombreArchivo) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
    
    
   
}
