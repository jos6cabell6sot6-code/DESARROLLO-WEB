<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CANCHA LA 10 - Gestión de Eventos</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/styles.css">

    <style>

        /* =========================================
           CONFIGURACIÓN GENERAL
        ========================================= */

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
        }

        .admin-body {
            background: #f4f6f9;
            min-height: 100vh;
            color: #1f2937;
        }

        .admin-container {
            display: flex;
            min-height: 100vh;
        }


        /* =========================================
           SIDEBAR
        ========================================= */

        .admin-sidebar {
            width: 245px;
            background: #171717;
            min-height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            overflow-y: auto;
            z-index: 1000;
        }

        .sidebar-header {
            height: 260px;
            padding: 32px 20px;
            text-align: center;
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }

        .logo-circle {
            width: 58px;
            height: 58px;
            background: #ff1f3d;
            border-radius: 50%;
            margin: 0 auto 18px;

            display: flex;
            align-items: center;
            justify-content: center;

            color: white;
            font-size: 27px;

            box-shadow: 0 8px 20px rgba(255,31,61,0.25);
        }

        .sidebar-header h3 {
            color: #ffffff;
            font-size: 21px;
            font-weight: 800;
            margin-bottom: 5px;
        }

        .sidebar-header h3 span {
            color: #ff1f3d;
        }

        .sidebar-header p {
            color: #b8b8b8;
            font-size: 12px;
        }


        /* =========================================
           MENÚ
        ========================================= */

        .sidebar-nav {
            padding: 18px 10px;
        }

        .sidebar-nav ul {
            list-style: none;
        }

        .sidebar-nav ul li {
            margin-bottom: 7px;
        }

        .sidebar-nav ul li a {
            display: flex;
            align-items: center;
            gap: 15px;

            padding: 14px 16px;

            color: #d5d5d5;
            text-decoration: none;

            font-size: 14px;
            font-weight: 600;

            border-radius: 11px;

            transition: all 0.25s ease;
        }

        .sidebar-nav ul li a i {
            width: 18px;
            text-align: center;
            font-size: 16px;
        }

        .sidebar-nav ul li a:hover {
            background: rgba(255,255,255,0.07);
            color: white;
        }

        .sidebar-nav ul li a.active {
            background: #ff1f3d;
            color: #ffffff;

            box-shadow: 0 8px 18px rgba(255,31,61,0.25);
        }

        .logout-link {
            color: #ff5268 !important;
            margin-top: 25px;
        }

        .logout-link:hover {
            background: rgba(255,31,61,0.08) !important;
        }


        /* =========================================
           CONTENIDO PRINCIPAL
        ========================================= */

        .admin-main {
            margin-left: 245px;
            width: calc(100% - 245px);

            padding: 32px 40px;
        }


        /* =========================================
           HEADER
        ========================================= */

        .admin-header {
            display: flex;
            justify-content: space-between;
            align-items: center;

            padding-bottom: 22px;
            margin-bottom: 28px;

            border-bottom: 1px solid #e5e7eb;
        }

        .admin-header h1 {
            display: flex;
            align-items: center;
            gap: 12px;

            font-size: 26px;
            font-weight: 800;
            color: #1f2937;
        }

        .admin-header h1 i {
            color: #ff1f3d;
            font-size: 25px;
        }


        /* =========================================
           BOTÓN NUEVO EVENTO
        ========================================= */

        .btn-primary {
            display: inline-flex;
            align-items: center;
            gap: 9px;

            background: #ff1f3d;
            color: white;

            padding: 12px 20px;
            border-radius: 10px;

            text-decoration: none;

            font-size: 13px;
            font-weight: 700;

            transition: all 0.25s ease;

            box-shadow: 0 8px 18px rgba(255,31,61,0.18);
        }

        .btn-primary:hover {
            background: #e91834;
            transform: translateY(-2px);
        }


        /* =========================================
           CONTENEDOR DE FILTROS
        ========================================= */

        .filter-container {
            background: #ffffff;

            border-radius: 20px;

            padding: 24px;

            margin-bottom: 24px;

            box-shadow: 0 10px 30px rgba(0,0,0,0.04);
        }

        .filter-title {
            display: flex;
            align-items: center;
            gap: 10px;

            font-size: 14px;
            font-weight: 700;

            color: #1f2937;

            margin-bottom: 18px;
        }

        .filter-title i {
            color: #ff1f3d;
        }

        .filters {
            display: flex;
            gap: 14px;
            flex-wrap: wrap;
        }

        .filters select {
            width: 230px;

            padding: 13px 16px;

            border-radius: 10px;

            border: 1px solid #dfe3e8;

            background: white;

            color: #4b5563;

            font-family: 'Poppins', sans-serif;
            font-size: 13px;

            outline: none;

            cursor: pointer;
        }

        .filters select:focus {
            border-color: #ff1f3d;
            box-shadow: 0 0 0 3px rgba(255,31,61,0.08);
        }


        /* =========================================
           TABLA
        ========================================= */

        .table-container {
            background: #ffffff;

            border-radius: 20px;

            padding: 22px;

            overflow-x: auto;

            box-shadow: 0 10px 30px rgba(0,0,0,0.04);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 850px;
        }

        thead {
            background: #f7f7f8;
        }

        th {
            padding: 15px 13px;

            text-align: left;

            color: #374151;

            font-size: 10px;
            font-weight: 800;

            text-transform: uppercase;
        }

        td {
            padding: 20px 13px;

            border-bottom: 1px solid #eeeeee;

            color: #4b5563;

            font-size: 12px;
            font-weight: 500;

            vertical-align: middle;
        }

        tbody tr {
            transition: background 0.2s ease;
        }

        tbody tr:hover {
            background: #fff9fa;
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        .event-id {
            font-weight: 800;
            color: #374151;
        }

        .event-title {
            color: #374151;
            font-weight: 700;
            text-transform: uppercase;
        }


        /* =========================================
           BADGES DE ESTADO
        ========================================= */

        .badge-evento {
            display: inline-flex;

            align-items: center;
            justify-content: center;

            padding: 7px 13px;

            border-radius: 20px;

            font-size: 10px;
            font-weight: 800;

            text-transform: uppercase;
        }

        /* Próximo */

        .badge-PROXIMO {
            background: #fff3cd;
            color: #d28a00;
        }

        /* En curso */

        .badge-EN_CURSO {
            background: #d1fae5;
            color: #059669;
        }

        /* Finalizado */

        .badge-FINALIZADO {
            background: #e8f1ff;
            color: #2563eb;
        }

        /* Cancelado */

        .badge-CANCELADO {
            background: #ffe0e4;
            color: #e11d48;
        }


        /* =========================================
           BOTONES DE ACCIÓN
        ========================================= */

        .actions {
            display: flex;
            gap: 8px;
        }

        .btn-action {
            display: inline-flex;

            align-items: center;
            justify-content: center;

            gap: 6px;

            padding: 9px 12px;

            border-radius: 8px;

            text-decoration: none;

            font-size: 11px;
            font-weight: 700;

            transition: all 0.25s ease;
        }

        .btn-edit {
            background: #e8f1ff;
            color: #2563eb;
        }

        .btn-edit:hover {
            background: #2563eb;
            color: white;
        }

        .btn-delete {
            background: #ffe3e6;
            color: #e11d48;
        }

        .btn-delete:hover {
            background: #e11d48;
            color: white;
        }


        /* =========================================
           SIN EVENTOS
        ========================================= */

        .empty-message {
            text-align: center;
            padding: 40px !important;
            color: #9ca3af;
        }


        /* =========================================
           RESPONSIVE
        ========================================= */

        @media (max-width: 992px) {

            .admin-sidebar {
                width: 80px;
            }

            .sidebar-header {
                height: auto;
                padding: 25px 10px;
            }

            .sidebar-header h3,
            .sidebar-header p,
            .sidebar-nav span {
                display: none;
            }

            .sidebar-nav ul li a {
                justify-content: center;
                padding: 15px 10px;
            }

            .sidebar-nav ul li a i {
                width: auto;
                font-size: 18px;
            }

            .admin-main {
                margin-left: 80px;
                width: calc(100% - 80px);
            }
        }


        @media (max-width: 768px) {

            .admin-main {
                padding: 25px 15px;
            }

            .admin-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .admin-header h1 {
                font-size: 21px;
            }

            .btn-primary {
                width: 100%;
                justify-content: center;
            }

            .filters select {
                width: 100%;
            }

            .actions {
                flex-direction: column;
            }

        }

    </style>

</head>


<body class="admin-body">

<div class="admin-container">


    <!-- =========================================
         SIDEBAR
    ========================================= -->

    <aside class="admin-sidebar">

        <div class="sidebar-header">

            <div class="logo-circle">
                <i class="fas fa-futbol"></i>
            </div>

            <h3>
                CANCHA <span>LA 10</span>
            </h3>

            <p>Panel Administrador</p>

        </div>


        <nav class="sidebar-nav">

            <ul>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/dashboard">
                        <i class="fas fa-chart-pie"></i>
                        <span>Dashboard</span>
                    </a>
                </li>


                <li>
                    <a href="${pageContext.request.contextPath}/admin/usuarios">
                        <i class="fas fa-users"></i>
                        <span>Usuarios</span>
                    </a>
                </li>


                <li>
                    <a href="${pageContext.request.contextPath}/admin/canchas">
                        <i class="fas fa-futbol"></i>
                        <span>Canchas</span>
                    </a>
                </li>


                <li>
                    <a href="${pageContext.request.contextPath}/admin/reservas">
                        <i class="fas fa-calendar-check"></i>
                        <span>Reservas</span>
                    </a>
                </li>


                <!-- EVENTOS ACTIVO -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/eventos"
                       class="active">

                        <i class="fas fa-calendar-days"></i>

                        <span>Eventos</span>

                    </a>
                </li>


                <li>
                    <a href="${pageContext.request.contextPath}/admin/pos">
                        <i class="fas fa-cash-register"></i>
                        <span>Punto de Venta</span>
                    </a>
                </li>


                <li>
                    <a href="${pageContext.request.contextPath}/admin/productos">
                        <i class="fas fa-box"></i>
                        <span>Inventario</span>
                    </a>
                </li>


                <li>
                    <a href="${pageContext.request.contextPath}/logout"
                       class="logout-link">

                        <i class="fas fa-right-from-bracket"></i>

                        <span>Cerrar Sesión</span>

                    </a>
                </li>

            </ul>

        </nav>

    </aside>



    <!-- =========================================
         CONTENIDO
    ========================================= -->

    <main class="admin-main">


        <!-- HEADER -->

        <div class="admin-header">

            <h1>
                <i class="fas fa-calendar-days"></i>
                Gestión de Eventos
            </h1>


            <a href="${pageContext.request.contextPath}/admin/eventos/nuevo"
               class="btn-primary">

                <i class="fas fa-plus"></i>
                Nuevo Evento

            </a>

        </div>



        <!-- =====================================
             FILTROS
        ====================================== -->

        <div class="filter-container">

            <div class="filter-title">

                <i class="fas fa-filter"></i>

                Filtrar Eventos

            </div>


            <div class="filters">

                <select id="estadoFilter">

                    <option value="todos">
                        Todos los estados
                    </option>

                    <option value="PROXIMO">
                        Próximo
                    </option>

                    <option value="EN_CURSO">
                        En Curso
                    </option>

                    <option value="FINALIZADO">
                        Finalizado
                    </option>

                    <option value="CANCELADO">
                        Cancelado
                    </option>

                </select>

            </div>

        </div>



        <!-- =====================================
             TABLA
        ====================================== -->

        <div class="table-container">

            <table>

                <thead>

                    <tr>

                        <th>ID</th>

                        <th>Título</th>

                        <th>Fecha</th>

                        <th>Ubicación</th>

                        <th>Capacidad</th>

                        <th>Estado</th>

                        <th>Acciones</th>

                    </tr>

                </thead>


                <tbody id="eventosTableBody">


                    <c:forEach var="e" items="${eventos}">

                        <tr data-estado="${e.estado}">


                            <!-- ID -->

                            <td class="event-id">

                                #${e.id}

                            </td>


                            <!-- TÍTULO -->

                            <td class="event-title">

                                ${e.titulo}

                            </td>


                            <!-- FECHA -->

                            <td>

                                ${e.fechaEvento.dayOfMonth}/
                                ${e.fechaEvento.monthValue}/
                                ${e.fechaEvento.year}

                            </td>


                            <!-- UBICACIÓN -->

                            <td>

                                ${e.ubicacion}

                            </td>


                            <!-- CAPACIDAD -->

                            <td>

                                ${e.capacidad}

                            </td>


                            <!-- ESTADO -->

                            <td>

                                <span class="badge-evento badge-${e.estado}">

                                    ${e.estado}

                                </span>

                            </td>


                            <!-- ACCIONES -->

                            <td>

                                <div class="actions">


                                    <!-- EDITAR -->

                                    <a href="${pageContext.request.contextPath}/admin/eventos/editar/${e.id}"
                                       class="btn-action btn-edit">

                                        <i class="fas fa-pen"></i>

                                        Editar

                                    </a>


                                    <!-- ELIMINAR -->

                                    <a href="${pageContext.request.contextPath}/admin/eventos/eliminar/${e.id}"
                                       class="btn-action btn-delete"

                                       onclick="return confirm('¿Eliminar este evento?')">

                                        <i class="fas fa-trash"></i>

                                        Eliminar

                                    </a>


                                </div>

                            </td>


                        </tr>

                    </c:forEach>



                    <!-- SIN EVENTOS -->

                    <c:if test="${empty eventos}">

                        <tr>

                            <td colspan="7"
                                class="empty-message">

                                <i class="fas fa-calendar-xmark"
                                   style="font-size:30px; display:block; margin-bottom:10px;">
                                </i>

                                No hay eventos registrados

                            </td>

                        </tr>

                    </c:if>


                </tbody>

            </table>

        </div>


    </main>


</div>



<!-- =========================================
     JAVASCRIPT FILTRO
========================================= -->

<script>

    const estadoFilter =
        document.getElementById('estadoFilter');

    const rows =
        document.querySelectorAll('#eventosTableBody tr');


    if (estadoFilter) {

        estadoFilter.addEventListener('change', function () {

            const estado = this.value;


            rows.forEach(row => {

                if (row.cells.length === 1) return;


                const rowEstado =
                    row.getAttribute('data-estado');


                if (
                    estado === 'todos'
                    ||
                    rowEstado === estado
                ) {

                    row.style.display = '';

                } else {

                    row.style.display = 'none';

                }

            });

        });

    }

</script>


</body>

</html>