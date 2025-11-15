package Servlets;

import Modelo.GestionarUsuarios;
import Modelo.Usuario;
import javax.servlet.RequestDispatcher;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;

@WebServlet("/usuarios")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,
        maxFileSize = 1024 * 1024 * 10,
        maxRequestSize = 1024 * 1024 * 50
)
public class UsuariosServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private GestionarUsuarios gestionarUsuarios;

    @Override
    public void init() throws ServletException {
        String ruta = getServletContext().getRealPath("/data/usuarios.txt");
        gestionarUsuarios = new GestionarUsuarios(ruta);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("usuarios", gestionarUsuarios.ListarUsuarios());
        request.getRequestDispatcher("adminUsuarios.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("action");
        if (accion == null || accion.isEmpty()) {
            accion = request.getParameter("accion");
        }

        if (accion == null) {
            doGet(request, response);
            return;
        }

        switch (accion) {
            case "registrar":
                registrarUsuario(request, response);
                break;
            case "delete":
                eliminarUsuario(request, response);
                break;
            case "editar":
                editarUsuario(request, response);
                break;
            default:
                response.sendRedirect("usuarios");
        }
    }

    private void registrarUsuario(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        String cedula = request.getParameter("id");
        String nombre = request.getParameter("name");
        String correo = request.getParameter("email");
        String direccion = request.getParameter("address");
        String password = request.getParameter("password");

        Usuario nuevoUsuario = new Usuario(nombre, cedula, correo, password, direccion);
        gestionarUsuarios.agregarUsuario(nuevoUsuario);

        request.setAttribute("usuarios", gestionarUsuarios.ListarUsuarios());
        request.getRequestDispatcher("adminUsuarios.jsp").forward(request, response);
    }

    private void eliminarUsuario(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        String cedula = request.getParameter("id");
        gestionarUsuarios.eliminarUsuario(cedula);

        request.setAttribute("usuarios", gestionarUsuarios.ListarUsuarios());
        request.getRequestDispatcher("adminUsuarios.jsp").forward(request, response);
    }

    private void editarUsuario(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        String cedula = request.getParameter("id");
        String nombre = request.getParameter("name");

        Usuario existente = gestionarUsuarios.buscarUsuario(cedula);
        if (existente != null) {

            Part imagenPart = request.getPart("imagen");
            String rutaBase = getServletContext().getRealPath("/images");

            if (imagenPart != null && imagenPart.getSize() > 0) {
                String nombreArchivo = imagenPart.getSubmittedFileName();
                imagenPart.write(rutaBase + File.separator + nombreArchivo);
                existente.setImagen(nombreArchivo);
            }

            existente.setNombre(nombre);
            gestionarUsuarios.editarUsuario(existente);
        }

        request.setAttribute("usuarios", gestionarUsuarios.ListarUsuarios());
        request.setAttribute("usuarioEditado", cedula);
        request.getRequestDispatcher("adminUsuarios.jsp").forward(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Usuarios Servlet";
    }
}

