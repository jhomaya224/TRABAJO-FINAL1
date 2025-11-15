<%@page import="java.util.LinkedList"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Modelo.Usuario"%>
<%@page import="Modelo.GestionarUsuarios"%>
<%@include file="lib/headerAdmin.jsp" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>

<style>
    /* estilo para el bóton  "eliminar"  */
    button.btn.custom-btn,
    input[type="submit"].btn.custom-btn {
        appearance: none;       
        -webkit-appearance: none;
        color: #fff !important;
        background-color: #dc3545 !important;
        border: none;
        padding: 0.25rem 0.5rem;
        border-radius: 0.2rem;
        font-size: 0.875rem;
        line-height: 1.2;
        cursor: pointer;
    }

    button.btn.custom-btn:hover {
        background-color: #bb2d3b !important; 
    }
    .background-image {
      position: fixed;     
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      object-fit: cover;   
      z-index: -1;         
    } 
</style>
<img src="images/fondoo.png" alt="Fondo" class="background-image">
<div class="container mt-4">
    <h1 class="mb-4 text-center">Administración de Usuarios</h1>

    <!-- Formulario para búsqueda - filtro -->
    <form class="container mt-4" method="post" action="adminUsuarios.jsp">
        <div class="input-group">
            <input type="text" name="cedula" 
                   value="<%= request.getParameter("cedula") != null ? request.getParameter("cedula") : ""%>" 
                   class="form-control" placeholder="Buscar por cédula...">
            <button class="btn btn-primary" type="submit">Buscar</button>
        </div>
    </form>

    <a href="registroUsuario.jsp" class="btn btn-success mb-3">Agregar Usuario</a>

    <table class="table table-bordered table-hover">
        <thead class="table-dark">
            <tr>
                <th>Cédula</th>
                <th>Nombre</th>              
                <th>Tipo</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            <%
                GestionarUsuarios gestor = new GestionarUsuarios();
                LinkedList<Usuario> lista = gestor.ListarUsuarios();

                String buscar = request.getParameter("cedula");
                if (buscar != null && !buscar.trim().isEmpty()) {
                    lista.removeIf(u -> !u.getCedula().contains(buscar));
                }

                for (Usuario u : lista) {
            %>
            <tr>
                <td><%=u.getCedula()%></td>
                <td><%=u.getNombre()%></td>
          
            
                <td>
                    <div class="d-flex gap-1">
                        <!-- Botón eliminar -->
                        <form action="UsuariosServlet" method="post" style="display:inline;">
                            <input type="hidden" name="accion" value="delete">
                            <input type="hidden" name="id" value="<%=u.getCedula()%>">
                            <button type="submit" class="btn btn-danger btn-sm custom-btn"
                                    onclick="return confirm('¿Eliminar usuario?')">
                                Eliminar
                            </button>
                        </form>

                        <!-- Botón editar -->
                        <button type="button"
                                class="btn btn-warning btn-sm"
                                data-bs-toggle="modal"
                                data-bs-target="#modalEditar"
                                onclick="cargarUsuario('<%=u.getCedula()%>', '<%=u.getNombre()%>')">
                            Editar
                        </button>
                    </div>
                </td>
            </tr>
            <% }%>
        </tbody>
    </table>
</div>

<!-- Modal para función de EDITAR  -->
<div class="modal fade" id="modalEditar" tabindex="-1" aria-labelledby="editarLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <form action="UsuariosServlet" method="post" enctype="multipart/form-data">
                <div class="modal-header">
                    <h5 class="modal-title" id="editarLabel">Editar Usuario</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="accion" value="editar">
                    <input type="hidden" id="idEditar" name="id">

                    <div class="mb-3">
                        <label>Nombre:</label>
                        <input type="text" id="nombreEditar" name="name" class="form-control" required>
                    </div>

                   

                    <div class="mb-3">
                        <label>Tipo:</label>
                        <input type="text" id="tipoEditar" name="user_type" class="form-control" required>
                    </div>

                    
                </div>

                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Guardar Cambios</button>
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cerrar</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    function cargarUsuario(id, nombre, edad, tipo, imagen) {
        document.getElementById('idEditar').value = id;
        document.getElementById('nombreEditar').value = nombre;
        document.getElementById('tipoEditar').value = tipo;
    }
</script>

<%@include file="lib/footer.jsp" %>