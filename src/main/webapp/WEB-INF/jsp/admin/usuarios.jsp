<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CANCHA LA 10 - Gestión de Usuarios</title>

    <!-- Fuente -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <!-- Iconos -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/styles.css">

    <style>

        /* =====================================================
           CONFIGURACIÓN GENERAL
        ===================================================== */

        * {
            box-sizing: border-box;
        }

        body.admin-body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: #f4f5f7;
            color: #222;
        }

        .admin-container {
            display: flex;
            min-height: 100vh;
        }


        /* =====================================================
           SIDEBAR
        ===================================================== */

        .admin-sidebar {
            width: 280px;
            min-height: 100vh;
            background: #161616;
            position: fixed;
            left: 0;
            top: 0;
            z-index: 1000;
            border-right: 3px solid #ef233c;
            overflow-y: auto;
        }

        .sidebar-header {
            text-align: center;
            padding: 28px 20px;
            border-bottom: 1px solid rgba(255,255,255,0.12);
        }

        .sidebar-header i {
            font-size: 45px;
            color: #ef233c;
            margin-bottom: 10px;
        }

        .sidebar-header h3 {
            margin: 5px 0;
            font-size: 24px;
            color: #ffffff;
            font-weight: 800;
        }

        .sidebar-header h3 span {
            color: #ef233c;
        }

        .sidebar-header p {
            margin: 0;
            color: #bdbdbd;
            font-size: 13px;
        }


        /* =====================================================
           MENÚ
        ===================================================== */

        .sidebar-nav ul {
            list-style: none;
            margin: 0;
            padding: 15px 0;
        }

        .sidebar-nav ul li {
            margin: 5px 0;
        }

        .sidebar-nav ul li a {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 14px 22px;

            color: #e5e5e5;
            text-decoration: none;
            font-weight: 500;

            border-left: 4px solid transparent;

            transition: all 0.3s ease;
        }

        .sidebar-nav ul li a i {
            width: 22px;
            font-size: 17px;
        }

        .sidebar-nav ul li a:hover {
            background: rgba(239, 35, 60, 0.12);
            color: #ffffff;
            border-left-color: #ef233c;
        }

        .sidebar-nav ul li a.active {
            background: #ef233c;
            color: white;
            border-left-color: #ffffff;
            font-weight: 700;
        }


        /* =====================================================
           CONTENIDO PRINCIPAL
        ===================================================== */

        .admin-main {
            flex: 1;
            margin-left: 280px;
            padding: 35px;
            min-height: 100vh;
        }


        /* =====================================================
           HEADER
        ===================================================== */

        .admin-header {
            display: flex;
            justify-content: space-between;
            align-items: center;

            margin-bottom: 30px;
            padding-bottom: 20px;

            border-bottom: 2px solid #e5e5e5;
        }

        .admin-header h1 {
            margin: 0;

            display: flex;
            align-items: center;
            gap: 12px;

            font-size: 28px;
            font-weight: 800;
            color: #222;
        }

        .admin-header h1 i {
            color: #ef233c;
        }


        /* =====================================================
           BOTÓN NUEVO USUARIO
        ===================================================== */

        .btn-primary {
            display: inline-flex;
            align-items: center;
            gap: 10px;

            padding: 12px 22px;

            background: #ef233c;
            color: white;

            text-decoration: none;
            border-radius: 12px;

            font-weight: 600;

            box-shadow: 0 5px 15px rgba(239, 35, 60, 0.25);

            transition: all 0.3s ease;
        }

        .btn-primary:hover {
            background: #d90429;
            transform: translateY(-3px);

            box-shadow: 0 8px 20px rgba(239, 35, 60, 0.35);
        }


        /* =====================================================
           TARJETA DE TABLA
        ===================================================== */

        .table-container {
            background: #ffffff;

            border-radius: 20px;
            padding: 25px;

            box-shadow: 0 10px 30px rgba(0,0,0,0.08);

            border: 1px solid #eeeeee;

            overflow-x: auto;
        }


        /* =====================================================
           BUSCADOR
        ===================================================== */

        .search-box {
            display: flex;
            align-items: center;
            gap: 12px;

            margin-bottom: 25px;
        }

        .search-box-input {
            position: relative;
            flex: 1;
        }

        .search-box-input i {
            position: absolute;
            left: 16px;
            top: 50%;

            transform: translateY(-50%);

            color: #ef233c;
        }

        .search-box input {
            width: 100%;

            padding: 13px 20px 13px 45px;

            border: 1px solid #dddddd;
            border-radius: 12px;

            outline: none;

            font-family: 'Poppins', sans-serif;

            transition: all 0.3s ease;
        }

        .search-box input:focus {
            border-color: #ef233c;

            box-shadow: 0 0 0 4px rgba(239,35,60,0.10);
        }


        /* =====================================================
           TABLA
        ===================================================== */

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background: #1f1f1f;
        }

        th {
            padding: 16px;

            color: #ffffff;

            text-align: left;
            font-size: 13px;
            font-weight: 600;
        }

        th:first-child {
            border-radius: 12px 0 0 0;
        }

        th:last-child {
            border-radius: 0 12px 0 0;
        }

        td {
            padding: 16px;

            border-bottom: 1px solid #eeeeee;

            font-size: 13px;
            color: #444;
        }

        tbody tr {
            transition: all 0.25s ease;
        }

        tbody tr:hover {
            background: #fff5f6;
        }

        tbody tr:last-child td {
            border-bottom: none;
        }


        /* =====================================================
           BADGES
        ===================================================== */

        .badge-admin,
        .badge-cliente,
        .badge-activo,
        .badge-inactivo {
            display: inline-block;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 11px;
            font-weight: 600;
        }

        .badge-admin {
            background: #ffe5e8;
            color: #d90429;
        }

        .badge-cliente {
            background: #eeeeee;
            color: #333333;
        }

        .badge-activo {
            background: #e4f8ec;
            color: #198754;
        }

        .badge-inactivo {
            background: #ffe5e5;
            color: #dc3545;
        }


        /* =====================================================
           BOTONES DE ACCIÓN
        ===================================================== */

        .btn-action {
            display: inline-flex;

            align-items: center;
            gap: 6px;

            padding: 8px 13px;

            border-radius: 9px;

            text-decoration: none;

            font-size: 12px;
            font-weight: 600;

            transition: all 0.3s ease;
        }

        .btn-disable {
            background: #fff0f1;
            color: #d90429;
        }

        .btn-disable:hover {
            background: #d90429;
            color: white;
        }

        .btn-edit {
            background: #e6f7ed;
            color: #198754;
        }

        .btn-edit:hover {
            background: #198754;
            color: white;
        }


        /* =====================================================
           MENSAJE VACÍO
        ===================================================== */

        .empty-row td {
            padding: 40px;
            text-align: center;
            color: #888;
        }


        /* =====================================================
           RESPONSIVE
        ===================================================== */

        @media (max-width: 900px) {

            .admin-sidebar {
                width: 80px;
            }

            .sidebar-header h3,
            .sidebar-header p,
            .sidebar-nav ul li a span {
                display: none;
            }

            .sidebar-header {
                padding: 25px 10px;
            }

            .sidebar-nav ul li a {
                justify-content: center;
                padding: 16px;
            }

            .admin-main {
                margin-left: 80px;
                padding: 25px;
            }

        }


        @media (max-width: 600px) {

            .admin-main {
                margin-left: 0;
                padding: 20px;
            }

            .admin-sidebar {
                display: none;
            }

            .admin-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 18px;
            }

            .admin-header h1 {
                font-size: 22px;
            }

            .table-container {
                padding: 15px;
            }

        }

    </style>
</head>


<body class="admin-body">

<div class="admin-container">


    <!-- =====================================================
         SIDEBAR
    ====================================================== -->

    <aside class="admin-sidebar">

        <div class="sidebar-header">
            <i class="fas fa-futbol"></i>

            <h3>CANCHA <span>LA 10</span></h3>

            <p>Panel Administrador</p>
        </div>


        <nav class="sidebar-nav">

            <ul>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/dashboard">
                        <i class="fas fa-gauge-high"></i>
                        <span>Dashboard</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/usuarios" class="active">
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

                <li>
                    <a href="${pageContext.request.contextPath}/admin/eventos">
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
                    <a href="${pageContext.request.contextPath}/admin/canchas/nueva">
                        <i class="fas fa-circle-plus"></i>
                        <span>Insertar Cancha</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/registro">
                        <i class="fas fa-user-plus"></i>
                        <span>Insertar Usuario</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/logout">
                        <i class="fas fa-right-from-bracket"></i>
                        <span>Cerrar Sesión</span>
                    </a>
                </li>

            </ul>

        </nav>

    </aside>



    <!-- =====================================================
         CONTENIDO PRINCIPAL
    ====================================================== -->

    <main class="admin-main">


        <!-- HEADER -->

        <div class="admin-header">

            <h1>
                <i class="fas fa-users"></i>
                Gestión de Usuarios
            </h1>


            <a href="${pageContext.request.contextPath}/registro"
               class="btn-primary">

                <i class="fas fa-plus"></i>
                Nuevo Usuario

            </a>

        </div>



        <!-- =====================================================
             TABLA DE USUARIOS
        ====================================================== -->

        <div class="table-container">


            <!-- BUSCADOR -->

            <div class="search-box">

                <div class="search-box-input">

                    <i class="fas fa-search"></i>

                    <input
                        type="text"
                        id="searchInput"
                        placeholder="Buscar usuario por DNI, nombre o email..."
                    >

                </div>

            </div>



            <!-- TABLA -->

            <table>

                <thead>

                    <tr>

                        <th>ID</th>
                        <th>DNI</th>
                        <th>Nombres</th>
                        <th>Email</th>
                        <th>Teléfono</th>
                        <th>Rol</th>
                        <th>Estado</th>
                        <th>Acciones</th>

                    </tr>

                </thead>


                <tbody id="userTableBody">


                    <c:forEach var="u" items="${usuarios}">

                        <tr>

                            <td>${u.id}</td>

                            <td>${u.dni}</td>

                            <td>
                                <strong>
                                    ${u.nombres} ${u.apellidos}
                                </strong>
                            </td>

                            <td>${u.email}</td>

                            <td>${u.telefono}</td>


                            <!-- ROL -->

                            <td>

                                <span class="badge-${u.rol}">

                                    ${u.rol}

                                </span>

                            </td>


                            <!-- ESTADO -->

                            <td>

                                <span class="badge-${u.activo ? 'activo' : 'inactivo'}">

                                    ${u.activo ? 'Activo' : 'Inactivo'}

                                </span>

                            </td>


                            <!-- ACCIONES -->

                            <td>


                                <c:if test="${u.activo}">

                                    <a
                                        href="${pageContext.request.contextPath}/admin/usuarios/desactivar/${u.id}"
                                        class="btn-action btn-disable"

                                        onclick="return confirm('¿Desactivar este usuario?')"
                                    >

                                        <i class="fas fa-ban"></i>

                                        Desactivar

                                    </a>

                                </c:if>



                                <c:if test="${not u.activo}">

                                    <a
                                        href="${pageContext.request.contextPath}/admin/usuarios/activar/${u.id}"
                                        class="btn-action btn-edit"

                                        onclick="return confirm('¿Activar este usuario?')"
                                    >

                                        <i class="fas fa-check-circle"></i>

                                        Activar

                                    </a>

                                </c:if>


                            </td>


                        </tr>

                    </c:forEach>



                    <!-- SI NO EXISTEN USUARIOS -->

                    <c:if test="${empty usuarios}">

                        <tr class="empty-row">

                            <td colspan="8">

                                <i class="fas fa-users"
                                   style="font-size: 35px; color: #ef233c;"></i>

                                <br><br>

                                No hay usuarios registrados

                            </td>

                        </tr>

                    </c:if>


                </tbody>

            </table>


        </div>


    </main>


</div>



<!-- =====================================================
     BUSCADOR
===================================================== -->

<script>

    document.getElementById('searchInput')
        .addEventListener('keyup', function () {

            const filter = this.value.toLowerCase();

            const rows =
                document.querySelectorAll('#userTableBody tr');


            rows.forEach(row => {

                const text =
                    row.textContent.toLowerCase();


                row.style.display =
                    text.includes(filter)
                        ? ''
                        : 'none';

            });

        });

</script>


</body>
</html>