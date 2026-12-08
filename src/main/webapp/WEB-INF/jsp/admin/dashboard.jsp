
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CANCHA LA 10 - Panel Administrador</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/styles.css">

    <style>

        /* =========================================
           VARIABLES - CANCHA LA 10
        ========================================= */

        :root {
            --rojo: #ef233c;
            --rojo-oscuro: #d90429;
            --negro: #1f1f1f;
            --sidebar: #202124;
            --fondo: #f4f5f7;
            --blanco: #ffffff;
            --gris: #6c757d;
            --borde: #e9ecef;
        }

        /* =========================================
           BODY
        ========================================= */

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        .admin-body {
            font-family: 'Poppins', sans-serif;
            background: var(--fondo);
            color: #222;
            min-height: 100vh;
        }

        /* =========================================
           CONTENEDOR
        ========================================= */

        .admin-container {
            display: flex;
            min-height: 100vh;
        }

        /* =========================================
           SIDEBAR
        ========================================= */

        .admin-sidebar {
            width: 280px;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            background: var(--sidebar);
            overflow-y: auto;
            box-shadow: 4px 0 20px rgba(0, 0, 0, 0.10);
            z-index: 1000;
        }

        /* =========================================
           LOGO SIDEBAR
        ========================================= */

        .sidebar-header {
            text-align: center;
            padding: 30px 15px;
            border-bottom: 1px solid rgba(255,255,255,0.10);
        }

        .sidebar-header i {
            font-size: 45px;
            color: var(--rojo);
            margin-bottom: 10px;
        }

        .sidebar-header h3 {
            font-size: 22px;
            font-weight: 800;
            color: white;
        }

        .sidebar-header h3::first-letter {
            color: var(--rojo);
        }

        .sidebar-header p {
            font-size: 12px;
            color: #a9a9a9;
            margin-top: 5px;
        }

        /* =========================================
           MENÚ
        ========================================= */

        .sidebar-nav ul {
            list-style: none;
            padding: 15px 10px;
        }

        .sidebar-nav ul li {
            margin-bottom: 5px;
        }

        .sidebar-nav ul li a {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 13px 16px;
            color: #d9d9d9;
            text-decoration: none;
            border-radius: 12px;
            transition: all 0.3s ease;
        }

        .sidebar-nav ul li a i {
            width: 22px;
            text-align: center;
            font-size: 17px;
        }

        .sidebar-nav ul li a:hover {
            background: rgba(239, 35, 60, 0.15);
            color: white;
            transform: translateX(4px);
        }

        .sidebar-nav ul li a.active {
            background: linear-gradient(
                135deg,
                var(--rojo),
                var(--rojo-oscuro)
            );
            color: white;
            box-shadow: 0 8px 20px rgba(239,35,60,0.30);
        }

        /* =========================================
           RESALTAR GESTIÓN DE HORARIOS
        ========================================= */

        .sidebar-nav ul li a.menu-horarios {
            border: 1px solid rgba(239,35,60,0.25);
        }

        .sidebar-nav ul li a.menu-horarios i {
            color: #ff5266;
        }

        .sidebar-nav ul li a.menu-horarios:hover {
            background: var(--rojo);
            color: white;
        }

        .sidebar-nav ul li a.menu-horarios:hover i {
            color: white;
        }

        /* =========================================
           RESALTAR GESTIÓN DE SEDES
        ========================================= */

        .sidebar-nav ul li a.menu-sedes {
            border: 1px solid rgba(239,35,60,0.25);
        }

        .sidebar-nav ul li a.menu-sedes i {
            color: #ff5266;
        }

        .sidebar-nav ul li a.menu-sedes:hover {
            background: var(--rojo);
            color: white;
        }

        .sidebar-nav ul li a.menu-sedes:hover i {
            color: white;
        }

        /* =========================================
           RESALTAR REPORTE GENERAL
        ========================================= */

        .sidebar-nav ul li a.menu-reportes {
            border: 1px solid rgba(239,35,60,0.25);
        }

        .sidebar-nav ul li a.menu-reportes i {
            color: #ff5266;
        }

        .sidebar-nav ul li a.menu-reportes:hover {
            background: var(--rojo);
            color: white;
        }

        .sidebar-nav ul li a.menu-reportes:hover i {
            color: white;
        }

        /* =========================================
           CONTENIDO PRINCIPAL
        ========================================= */

        .admin-main {
            flex: 1;
            margin-left: 280px;
            padding: 30px 40px;
            min-height: 100vh;
        }

        /* =========================================
           HEADER
        ========================================= */

        .admin-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: var(--blanco);
            padding: 18px 25px;
            border-radius: 18px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.06);
            margin-bottom: 30px;
        }

        .admin-header h1 {
            font-size: 26px;
            font-weight: 700;
            color: var(--negro);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .admin-header h1 i {
            color: var(--rojo);
        }

        /* =========================================
           USUARIO ADMIN
        ========================================= */

        .admin-user {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 600;
            color: var(--negro);
        }

        .admin-user i {
            width: 42px;
            height: 42px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: rgba(239,35,60,0.12);
            color: var(--rojo);
            border-radius: 50%;
        }

        /* =========================================
           ESTADÍSTICAS
        ========================================= */

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 22px;
            margin-bottom: 35px;
        }

        .stat-card {
            background: var(--blanco);
            border-radius: 20px;
            padding: 25px;
            display: flex;
            align-items: center;
            gap: 18px;
            border: 1px solid var(--borde);
            box-shadow: 0 8px 25px rgba(0,0,0,0.07);
            transition: all 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.12);
        }

        .stat-icon {
            width: 65px;
            height: 65px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 18px;
            background: rgba(239,35,60,0.10);
            color: var(--rojo);
            font-size: 26px;
            flex-shrink: 0;
        }

        .stat-info h3 {
            font-size: 28px;
            font-weight: 800;
            color: var(--negro);
            margin-bottom: 3px;
        }

        .stat-info p {
            color: var(--gris);
            font-size: 14px;
        }

        /* =========================================
           ACCIONES RÁPIDAS
        ========================================= */

        .quick-actions {
            margin-top: 15px;
        }

        .quick-actions h2 {
            font-size: 22px;
            font-weight: 700;
            color: var(--negro);
            margin-bottom: 18px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .quick-actions h2 i {
            color: var(--rojo);
        }

        .actions-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 18px;
        }

        /* =========================================
           BOTONES DE ACCIONES
        ========================================= */

        .action-btn {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 22px;
            background: var(--blanco);
            border-radius: 18px;
            text-decoration: none;
            color: var(--negro);
            font-weight: 600;
            border: 1px solid var(--borde);
            box-shadow: 0 5px 20px rgba(0,0,0,0.06);
            transition: all 0.3s ease;
        }

        .action-btn i {
            width: 45px;
            height: 45px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: rgba(239,35,60,0.10);
            color: var(--rojo);
            border-radius: 12px;
            font-size: 20px;
            flex-shrink: 0;
        }

        .action-btn:hover {
            background: var(--rojo);
            color: white;
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(239,35,60,0.25);
        }

        .action-btn:hover i {
            background: white;
            color: var(--rojo);
        }

        /* =========================================
           ACCIÓN DE HORARIOS Y SEDES
        ========================================= */

        .action-horarios,
        .action-sedes,
        .action-reportes {
            border-left: 4px solid var(--rojo);
        }

        /* =========================================
           SCROLLBAR
        ========================================= */

        .admin-sidebar::-webkit-scrollbar {
            width: 6px;
        }

        .admin-sidebar::-webkit-scrollbar-thumb {
            background: var(--rojo);
            border-radius: 10px;
        }

        /* =========================================
           RESPONSIVE
        ========================================= */

        @media (max-width: 900px) {

            .admin-sidebar {
                width: 230px;
            }

            .admin-main {
                margin-left: 230px;
                padding: 25px;
            }
        }

        @media (max-width: 768px) {

            .admin-sidebar {
                width: 75px;
            }

            .sidebar-header {
                padding: 20px 5px;
            }

            .sidebar-header h3,
            .sidebar-header p,
            .sidebar-nav ul li a span {
                display: none;
            }

            .sidebar-header i {
                font-size: 32px;
            }

            .sidebar-nav ul {
                padding: 15px 8px;
            }

            .sidebar-nav ul li a {
                justify-content: center;
                padding: 15px 8px;
            }

            .sidebar-nav ul li a i {
                width: auto;
            }

            .admin-main {
                margin-left: 75px;
                padding: 18px;
                width: calc(100% - 75px);
            }

            .admin-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .actions-grid {
                grid-template-columns: 1fr;
            }
        }

    </style>

</head>

<body class="admin-body">

<div class="admin-container">

    <!-- =========================================
         SIDEBAR
    ========================================== -->

    <aside class="admin-sidebar">

        <div class="sidebar-header">

            <i class="fas fa-futbol"></i>

            <h3>CANCHA LA 10</h3>

            <p>Panel Administrativo</p>

        </div>

        <nav class="sidebar-nav">

            <ul>

                <!-- DASHBOARD -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/dashboard"
                       class="active">
                        <i class="fas fa-tachometer-alt"></i>
                        <span>Dashboard</span>
                    </a>
                </li>

                <!-- USUARIOS -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/usuarios">
                        <i class="fas fa-users"></i>
                        <span>Usuarios</span>
                    </a>
                </li>

                <!-- CANCHAS -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/canchas">
                        <i class="fas fa-futbol"></i>
                        <span>Canchas</span>
                    </a>
                </li>

                <!-- SEDES -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/sedes"
                       class="menu-sedes">
                        <i class="fas fa-building"></i>
                        <span>Sedes</span>
                    </a>
                </li>

                <!-- RESERVAS -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/reservas">
                        <i class="fas fa-calendar-check"></i>
                        <span>Reservas</span>
                    </a>
                </li>

                <!-- REPORTE GENERAL -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/reportes"
                       class="menu-reportes">
                        <i class="fas fa-chart-pie"></i>
                        <span>Reporte General</span>
                    </a>
                </li>

                <!-- GESTIÓN DE HORARIOS -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/horarios"
                       class="menu-horarios">
                        <i class="fas fa-clock"></i>
                        <span>Gestión de Horarios</span>
                    </a>
                </li>

                <!-- EVENTOS -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/eventos">
                        <i class="fas fa-calendar-alt"></i>
                        <span>Eventos</span>
                    </a>
                </li>

                <!-- PUNTO DE VENTA -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/pos">
                        <i class="fas fa-store"></i>
                        <span>Punto de Venta (POS)</span>
                    </a>
                </li>

                <!-- INVENTARIO -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/productos">
                        <i class="fas fa-box"></i>
                        <span>Inventario</span>
                    </a>
                </li>

                <!-- INSERTAR CANCHA -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/canchas/nueva">
                        <i class="fas fa-plus-circle"></i>
                        <span>Insertar Cancha</span>
                    </a>
                </li>

                <!-- INSERTAR USUARIO -->

                <li>
                    <a href="${pageContext.request.contextPath}/registro">
                        <i class="fas fa-user-plus"></i>
                        <span>Insertar Usuario</span>
                    </a>
                </li>

                <!-- CERRAR SESIÓN -->

                <li>
                    <a href="${pageContext.request.contextPath}/logout">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Cerrar Sesión</span>
                    </a>
                </li>

            </ul>

        </nav>

    </aside>

    <!-- =========================================
         CONTENIDO PRINCIPAL
    ========================================== -->

    <main class="admin-main">

        <!-- HEADER -->

        <div class="admin-header">

            <h1>
                <i class="fas fa-tachometer-alt"></i>
                Dashboard
            </h1>

            <div class="admin-user">

                <i class="fas fa-user-shield"></i>

                <span>
                    <c:out value="${pageContext.request.userPrincipal.name}" />
                </span>

            </div>

        </div>

        <!-- ESTADÍSTICAS -->

        <div class="stats-grid">

            <!-- USUARIOS -->

            <div class="stat-card">

                <div class="stat-icon">
                    <i class="fas fa-users"></i>
                </div>

                <div class="stat-info">
                    <h3><c:out value="${totalUsuarios}" /></h3>
                    <p>Usuarios Registrados</p>
                </div>

            </div>

            <!-- CANCHAS -->

            <div class="stat-card">

                <div class="stat-icon">
                    <i class="fas fa-futbol"></i>
                </div>

                <div class="stat-info">
                    <h3><c:out value="${totalCanchas}" /></h3>
                    <p>Canchas</p>
                </div>

            </div>

            <!-- RESERVAS TOTALES -->

            <div class="stat-card">

                <div class="stat-icon">
                    <i class="fas fa-calendar-check"></i>
                </div>

                <div class="stat-info">
                    <h3><c:out value="${totalReservas}" /></h3>
                    <p>Reservas Totales</p>
                </div>

            </div>

            <!-- RESERVAS PENDIENTES -->

            <div class="stat-card">

                <div class="stat-icon">
                    <i class="fas fa-clock"></i>
                </div>

                <div class="stat-info">
                    <h3><c:out value="${reservasPendientes}" /></h3>
                    <p>Reservas Pendientes</p>
                </div>

            </div>

        </div>

        <!-- ACCIONES RÁPIDAS -->

        <section class="quick-actions">

            <h2>
                <i class="fas fa-bolt"></i>
                Acciones Rápidas
            </h2>

            <div class="actions-grid">

                <!-- AGREGAR CANCHA -->

                <a href="${pageContext.request.contextPath}/admin/canchas/nueva"
                   class="action-btn">

                    <i class="fas fa-plus-circle"></i>
                    <span>Agregar Cancha</span>

                </a>

                <!-- AGREGAR USUARIO -->

                <a href="${pageContext.request.contextPath}/registro"
                   class="action-btn">

                    <i class="fas fa-user-plus"></i>
                    <span>Agregar Usuario</span>

                </a>

                <!-- GESTIONAR USUARIOS -->

                <a href="${pageContext.request.contextPath}/admin/usuarios"
                   class="action-btn">

                    <i class="fas fa-users"></i>
                    <span>Gestionar Usuarios</span>

                </a>

                <!-- VER RESERVAS -->

                <a href="${pageContext.request.contextPath}/admin/reservas"
                   class="action-btn">

                    <i class="fas fa-eye"></i>
                    <span>Ver Reservas</span>

                </a>

                <!-- REPORTE GENERAL -->

                <a href="${pageContext.request.contextPath}/admin/reportes"
                   class="action-btn action-reportes">

                    <i class="fas fa-chart-pie"></i>
                    <span>Reporte General</span>

                </a>

                <!-- GESTIONAR HORARIOS -->

                <a href="${pageContext.request.contextPath}/admin/horarios"
                   class="action-btn action-horarios">

                    <i class="fas fa-clock"></i>
                    <span>Gestionar Horarios</span>

                </a>

                <!-- GESTIONAR SEDES -->

                <a href="${pageContext.request.contextPath}/admin/sedes"
                   class="action-btn action-sedes">

                    <i class="fas fa-building"></i>
                    <span>Gestionar Sedes</span>

                </a>

            </div>

        </section>

    </main>

</div>

</body>

</html>
