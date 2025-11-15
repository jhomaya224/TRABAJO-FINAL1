
<%@include file="lib/header.jsp" %>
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
     <form action="Iniciarsesion.jsp" method="GET">
        <button type="submit" class="btn btn-primary"> Iniciar sesion</button>
    </form>
    <p>   </p>
    <form action="IniciarsesionAdmin.jsp" method="GET">
        <button type="submit" class="btn btn-primary">Iniciar sesion como administrador</button>
    </form>
    <p>   </p>
    <form action="registroUsuario.jsp" method="GET">
        <button type="submit" class="btn btn-primary">Registrarse</button>
    </form>
    <p>   </p>
</div>


<%@include   file="lib/footer.jsp" %>

