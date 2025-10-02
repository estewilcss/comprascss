<%@page import="modell.Compras"%>
<%@page import="java.util.List"%>
<%@page import="controller.ComprasJpaController"%>
<%@page import="modell.Usuario"%>
<%
    HttpSession sesion = request.getSession();
    Usuario u = (Usuario) sesion.getAttribute("user");

    if (u == null) {
        response.sendRedirect("index.jsp");
    }
%>
<%
    ComprasJpaController solicitudController = new ComprasJpaController();
    List<Compras> solicitudes = solicitudController.findComprasEntities();

    int solicitudesPendientes = 0;
    int solicitudesSolicitado = 0;
    int solicitudesEntregado = 0;
    int solicitudesRechazado = 0;
    for (Compras solicitud : solicitudes) {
        if ("Pendiente".equalsIgnoreCase(solicitud.getESTADOcodigo().getNombre())) {
            solicitudesPendientes++;
        }
    }
    for (Compras solicitud : solicitudes) {
        if ("solicitado".equalsIgnoreCase(solicitud.getESTADOcodigo().getNombre())) {
            solicitudesSolicitado++;
        }
    }
    for (Compras solicitud : solicitudes) {
        if ("entregado".equalsIgnoreCase(solicitud.getESTADOcodigo().getNombre())) {
            solicitudesEntregado++;
        }
    }
    for (Compras solicitud : solicitudes) {
        if ("rechazado".equalsIgnoreCase(solicitud.getESTADOcodigo().getNombre())) {
            solicitudesRechazado++;
        }
    }
%>

<%
    // Recuperar las solicitudes de GTIC guardadas 
    int totalSolicitudes = solicitudes.size();

%>
<!DOCTYPE html>
<html lang="es">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Inicio</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
        <link rel="shortcut icon" href="asset/img/favicon.ico" type="image/x-icon">
        <link rel="stylesheet" href="asset/css/style.css">
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    </head>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Raleway:ital,wght@0,100..900;1,100..900&family=Winky+Sans:ital,wght@0,300..900;1,300..900&display=swap');
        body{
            font-family: "Oswald", sans-serif;
        }
    </style>

    <body>
        <!-- Sidebar -->
        <div class="sidebar p-3" id="sidebar">
            <div class="text-center mb-4">
                <img src="asset/img/Logo.png" width="150px" alt="Logo" class="img-fluid mb-2">
                <h4>
                    <% if (u != null) {
                            out.print(u.getEmpleado());
                        } %>
                </h4>
                <small>Clinica Salud Social S.A.S</small>
            </div>
            <ul class="nav flex-column">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="dashboard.jsp" id="overviewDropdown" role="button"
                       data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="fas fa-home"></i> Menu
                    </a>
                    <ul class="dropdown-menu" aria-labelledby="overviewDropdown">
                        <li><a class="nav-link dropdown" href="dashboard.jsp">Inicio</a></li>
                            <% if (u != null && u.getROLcodigo() != null && "ADMINISTRADOR".equals(u.getROLcodigo().getNombre())) { %>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="compras.jsp"> 
                                <i class="bi bi-clipboard-check"></i> Solicitudes de Compras</a>
                        </li>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="solicitud.jsp">
                                <i class="bi bi-search"></i> Consulta de Compras
                            </a>
                        </li>

                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="requerimiento_compras.jsp">
                                <i class="bi bi-clipboard-check"></i> Requerimiento a Compras
                            </a>
                        </li>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="Ccompras.jsp" 
                               <i class="bi bi-search"></i> Consulta de Requerimiento
                            </a>
                        </li>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="tabladatos.jsp" 
                               <i class="bi bi-search"></i> Tabla de Requerimiento
                            </a>
                        </li>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="requerimiento_servicio.jsp" 
                               <i class="bi bi-search"></i> Requerimientos de Servicios
                            </a>
                        </li>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="cservicios.jsp" 
                               <i class="bi bi-search"></i> Consulta Requerimientos Servicios
                            </a>
                        </li>

                    </ul>
                </li>

                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="cambiarcontraseña.jsp" id="overviewDropdown" role="button"
                       data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="bi bi-gear-fill"></i> Configuracion
                    </a>
                    <ul class="dropdown-menu" aria-labelledby="overviewDropdown">
                        <li><a class="dropdown-item" href="cambiarcontraseña.jsp">Cambiar contraseña</a></li>
                        <li><a class="dropdown-item" href="creacionusuario.jsp">Crear Usuario</a></li>
                    </ul>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="cerrarsecion.jsp">
                        <i class="fas fa-sign-out-alt"></i> Cerrar sesión
                    </a>

                </li>
                <% } else if (u != null && u.getROLcodigo() != null && "COMPRAS".equals(u.getROLcodigo().getNombre())) { %>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="compras.jsp"> 
                        <i class="bi bi-clipboard-check"></i> Solicitudes de Compras</a>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="solicitud.jsp">
                        <i class="bi bi-search"></i> Consulta de Compras
                    </a>
                </li>

                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="requerimiento_compras.jsp">
                        <i class="bi bi-clipboard-check"></i> Requerimiento a Compras
                    </a>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="Ccompras.jsp" 
                       <i class="bi bi-search"></i> Consulta de Requerimiento
                    </a>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="tabladatos.jsp" 
                       <i class="bi bi-search"></i> Tabla de Requerimiento
                    </a>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="requerimiento_servicio.jsp" 
                       <i class="bi bi-search"></i> Requerimientos de Servicios
                    </a>
                </li>

            </ul>
        </li>

        <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="cambiarcontraseña.jsp" id="overviewDropdown" role="button"
               data-bs-toggle="dropdown" aria-expanded="false">
                <i class="bi bi-gear-fill"></i> Configuracion
            </a>
            <ul class="dropdown-menu" aria-labelledby="overviewDropdown">
                <li><a class="dropdown-item" href="cambiarcontraseña.jsp">Cambiar contraseña</a></li>

            </ul>
        </li>
        <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="cerrarsecion.jsp">
                <i class="fas fa-sign-out-alt"></i> Cerrar sesión
            </a>

        </li>
        <% } else if (u != null && u.getROLcodigo() != null && "AUXILIAR".equals(u.getROLcodigo().getNombre())) { %>
        <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="compras.jsp"> 
                <i class="bi bi-clipboard-check"></i> Solicitudes de Compras</a>
        </li>
        <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="solicitud.jsp">
                <i class="bi bi-search"></i> Consulta de Compras
            </a>
        </li>

        <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="requerimiento_compras.jsp">
                <i class="bi bi-clipboard-check"></i> Requerimiento a Compras
            </a>
        </li>
        <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="Ccompras.jsp" 
               <i class="bi bi-search"></i> Consulta de Requerimiento
            </a>
        </li>
    </ul>
</li>

<li class="nav-item dropdown">
    <a class="nav-link dropdown-toggle" href="cambiarcontraseña.jsp" id="overviewDropdown" role="button"
       data-bs-toggle="dropdown" aria-expanded="false">
        <i class="bi bi-gear-fill"></i> Configuracion
    </a>
    <ul class="dropdown-menu" aria-labelledby="overviewDropdown">
        <li><a class="dropdown-item" href="cambiarcontraseña.jsp">Cambiar contraseña</a></li>

    </ul>
</li>
<li class="nav-item dropdown">
    <a class="nav-link dropdown-toggle" href="cerrarsecion.jsp">
        <i class="fas fa-sign-out-alt"></i> Cerrar sesión
    </a>

</li>
<% } else { %>
<li class="nav-item dropdown">
    <a class="nav-link dropdown-toggle" href="requerimiento_compras.jsp">
        <i class="bi bi-clipboard-check"></i> Requerimiento a Compras
    </a>
</li>
<li class="nav-item dropdown">
    <a class="nav-link dropdown-toggle" href="Ccompras.jsp" 
       <i class="bi bi-search"></i> Consulta de Requerimiento
    </a>
</li>
<li class="nav-item dropdown">
    <a class="nav-link dropdown-toggle" href="cerrarsecion.jsp">
        <i class="fas fa-sign-out-alt"></i> Cerrar sesión
    </a>

</li>

<% }%>   
</ul>
</div>
<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container-fluid">
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
    </div>
</nav>
<!-- Main Content -->
<div class="main-content p-4">
    <div class="container-fluid" style="background-color:#e5e7eb;">
        <div class="row g-3" >
            <div class="col-md-6 col-lg-3">
                <div class="card bg-one overview-card border-0" style="background-color: rgba(251, 188, 4);">
                    <div class="card-body text-center">
                        <div ><img src="asset/icons/pendiente.png" alt="" width="50px"></div>
                        <h5>Pendiente</h5>
                        <h1><%= solicitudesPendientes%></h1>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="card bg-two overview-card border-0" style="background-color: rgb(52, 187, 228);">
                    <div class="card-body text-center">
                        <div ><img src="asset/icons/solicitantes.png" alt="" width="50px"></div>
                        <h5>Solicitado</h5>
                        <h1><%= solicitudesSolicitado%></h1>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="card bg-three overview-card border-0" style="background-color: rgb(196, 35, 35);">
                    <div class="card-body text-center">
                        <div ><img src="asset/icons/rechazar.png" alt="" width="50px"></div>
                        <h5>Rechazado</h5>
                        <h1><%= solicitudesRechazado%></h1>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="card bg-four overview-card border-0" style="background-color: rgba(52, 168, 83);">
                    <div class="card-body text-center">
                        <div ><img src="asset/icons/entrega.png" alt="" width="50px"></div>
                        <h5>Entregado</h5>
                        <h1><%= solicitudesEntregado%></h1>
                    </div>
                </div>
            </div>
        </div>
        <div class="row mt-4 cd">
            <div class="col-md-6 col-lg-6">
                <div class="card">
                    <div class="card-body">
                        <div class="cd">
                            <p style="font-size: 45px">CLINICA SALUD SOCIAL S.A.S</p>
                            <p><em>Con pasión para servir</em></p>
                        </div>
                    </div>
                    <style>
                        .cd {
                            margin: 0;
                            padding: 0;
                            text-align: center;
                        }
                        .cd p {
                            margin: 0;
                            padding: 0;
                        }
                    </style>
                </div>
            </div>
            <div class="col-md-6 col-lg-6">
                <div class="card border-0">
                    <div class="card-body">
                        <div style="width: 100%; margin: 50px auto;">
                            <canvas id="myBarChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Today's Appointments Table -->
        <script>
            const ctx = document.getElementById('myBarChart').getContext('2d');

            const data = {
                labels: ['January', 'February', 'March', 'April', 'May', 'June', 'July'],
                datasets: [{
                        label: 'My First Dataset',
                        data: [65, 59, 80, 81, 56, 55, 40],
                        backgroundColor: [
                            'rgba(255, 99, 132, 0.2)',
                            'rgba(255, 159, 64, 0.2)',
                            'rgba(255, 205, 86, 0.2)',
                            'rgba(75, 192, 192, 0.2)',
                            'rgba(54, 162, 235, 0.2)',
                            'rgba(153, 102, 255, 0.2)',
                            'rgba(201, 203, 207, 0.2)'
                        ],
                        borderColor: [
                            'rgb(255, 99, 132)',
                            'rgb(255, 159, 64)',
                            'rgb(255, 205, 86)',
                            'rgb(75, 192, 192)',
                            'rgb(54, 162, 235)',
                            'rgb(153, 102, 255)',
                            'rgb(201, 203, 207)'
                        ],
                        borderWidth: 1
                    }]
            };

            const config = {
                type: 'bar',
                data: data,
                options: {
                    responsive: true,
                    plugins: {
                        legend: {
                            position: 'top',
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true
                        }
                    }
                },
            };

            new Chart(ctx, config);
        </script>
    </div>
</div>


<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.min.js"></script>

<script>
            $(document).ready(function () {
                $(".navbar-toggler").click(function () {
                    $("#sidebar").toggleClass("show");
                });
            });
</script>
</body>

</html>