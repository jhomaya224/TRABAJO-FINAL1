
<%@include file="lib/headerAdmin.jsp" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<link href="./styles/style.css" rel="stylesheet" type="text/css">
<style>
   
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
<div class="image">
    <img src="images/logo_app.png" alt="banner principal"  width="25%" height="25%" />

</div>

<div class=" container">
    <form action="registroProductos.jsp" method="GET">
        <button type="submit" class="btn btn-primary">Agregar Producto</button>
    </form>
     <p>   </p>
    <form action="registroUsuarioAdmin.jsp" method="GET">
        <button type="submit" class="btn btn-primary">Agregar Usuario</button>
    </form>
    <p>   </p>
        <form method="post" action="UsuariosServlet" enctype="multipart/form-data">
        <button type="submit" class="btn btn-primary">Administrar Usuarios</button>
    </form>
    <p>   </p>
        <form action="productos" method="GET">
        <button type="submit" class="btn btn-primary">Administrar Productos</button>
    </form>
    <p>   </p>

</div>


<%@include   file="lib/footer.jsp" %>

