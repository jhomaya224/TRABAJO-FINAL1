/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlets;

import Modelo.GestionarProductos;
import Modelo.Producto;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/productos")
@MultipartConfig
public class ProductosServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Cargar productos
        String rutaDatos = getServletContext().getRealPath("/data/productos.txt");
        GestionarProductos gestor = new GestionarProductos(rutaDatos);
        ArrayList<Producto> lista = gestor.getProductos();

        // Filtro por código si viene en GET
        String codB = request.getParameter("codigo");
        if (codB != null && !codB.isEmpty()) {
            lista.removeIf(p -> !p.getCodigo().contains(codB));
        }

        request.setAttribute("listaProductos", lista);
        request.getRequestDispatcher("adminProductos.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        String rutaDatos = getServletContext().getRealPath("/data/productos.txt");
        GestionarProductos gestor = new GestionarProductos(rutaDatos);
        String codigo = request.getParameter("codigo");

        if ("crear".equals(accion) || "editar".equals(accion)) {
            String nombre = request.getParameter("nombre");
            int cantidad = Integer.parseInt(request.getParameter("cantidad"));
            double precio = Double.parseDouble(request.getParameter("precio"));
            Part archivoImagen = request.getPart("imagen");

            String nombreArchivo = archivoImagen.getSubmittedFileName();
            String rutaImagenRel;

            if (nombreArchivo != null && !nombreArchivo.isEmpty()) {
                rutaImagenRel = "images/" + nombreArchivo;
                String rutaImagenAbs = getServletContext().getRealPath(rutaImagenRel);
                File carpetaImg = new File(rutaImagenAbs).getParentFile();
                if (!carpetaImg.exists()) {
                    carpetaImg.mkdirs();
                }
                archivoImagen.write(rutaImagenAbs);
            } else {
                Producto existente = gestor.buscar(codigo);
                rutaImagenRel = (existente != null) ? existente.getImagen() : "";
            }

            Producto producto = new Producto(codigo, nombre, cantidad, precio, rutaImagenRel);

            if ("crear".equals(accion)) {
                gestor.agregar(producto);
            } else if ("editar".equals(accion)) {
                gestor.actualizar(producto);
            }

        } else if ("eliminar".equals(accion)) {
            gestor.eliminar(codigo);
        }

        // Redirigir siempre al servlet /productos para evitar abrir JSP directamente
        response.sendRedirect("productos");
    }
}