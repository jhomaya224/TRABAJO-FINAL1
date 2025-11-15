<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
        <link href="./styles/style.css" rel="stylesheet" type="text/css">

    <nav class="navbar navbar-expand-lg bg-body-tertiary">
        <div class="container-fluid">
            <img  src="images/logo.png" alt="logoheadder" width="12%" height="10%" alt="alt"/>
            <a class="navbar-brand" href="index.jsp">MARK´S FAST FOOODS</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <form action="index.jsp" method="GET" class="nav-item">
                        <button  class="nav-link active" aria-current="page" href="#" >Inicio</button>
                    </form>
                    <form action="adminUsuarios.jsp" method="GET" class="nav-item">
                        <button  class="nav-link active" aria-current="page" href="#" >Usuarios</button>
                    </form>
                    <form action="adminProductos.jsp" method="GET" class="nav-item">
                        <button  class="nav-link active" aria-current="page" href="#" >Productos</button>
                    </form>

                </ul>
                
            </div>
        </div>
    </nav>

</head>

<body>

