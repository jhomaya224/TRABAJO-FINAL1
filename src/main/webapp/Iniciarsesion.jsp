<%@include file="lib/header.jsp" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>


    <body>
      
  <div class="container">
      <form action="inUsuario.jsp" method="GET">
    <label for="exampleInputCodigo" class="form-label">Codigo</label>
    <input type="codigo" class="form-control" id="exampleInputCodigo" aria-describedby="codigoHelp">
    <div id="codigolHelp" class="form-text">Nunca compartiremos tu Contraseña con nadie más..</div>
  
    <label for="exampleInputPassword1" class="form-label">Contraseña</label>
    <input type="password" class="form-control" id="exampleInputPassword1">
    <p></p>
  <button type="submit" class="btn btn-primary">Entrar</button>
</form>
      <p></p>
      
      <form action="registroUsuario.jsp" method="GET">
        <button type="submit" class="btn btn-primary"> Registrarse</button>
    </form>
        </div>
    </body>

<%@include   file="lib/footer.jsp" %>
