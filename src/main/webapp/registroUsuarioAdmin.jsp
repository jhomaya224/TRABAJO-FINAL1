<%@include file="lib/headerAdmin.jsp" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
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
<img src="images/fondoo.png" alt="Fondo" class="background-image" action="Iniciarsesion.jsp" method="GET">
<div class="container">
    <form method="post" action="UsuariosServlet" enctype="multipart/form-data">
        <input type="hidden" name="action" value="registrar">
        <div class="form-group">
            <label>Identificación</label>
            <input type="text" class="form-control" name ="id" placeholder="identificación">
        </div>
        <div class="form-group">
            <label>Nombre</label>
            <input type="text" class="form-control" name ="name" placeholder="Nombre">
        </div>
        
        <div class="form-group">
            <label>Correo</label>
            <input type="email" class="form-control" name ="email" placeholder="Correo">
        </div>
        <div class="form-group">
            <label>Dirección</label>
            <input type="text" class="form-control" name ="address" placeholder="Dirección">
        </div>
        <div class="form-group">
            <label for="password">Contraseña</label>
            <input type="password" class="form-control" name="password" required>
        </div>

        


        <button type="submit" class="btn btn-primary">Registrar</button>

    </form><br>
    <h3>Mensaje</h3>

    <div class="alert alert-secondary" role="alert">
       
    </div>



</div>

<%@include   file="lib/footer.jsp" %>
