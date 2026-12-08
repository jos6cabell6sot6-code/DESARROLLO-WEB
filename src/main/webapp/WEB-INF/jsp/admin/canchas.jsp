<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CANCHA LA 10 - Gestión de Canchas</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/styles.css">

    <style>

        /* ========================================
           CONFIGURACIÓN GENERAL
        ======================================== */

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
        }

        .admin-body {
            background: #f4f5f7;
            min-height: 100vh;
            color: #222;
        }

        .admin-container {
            display: flex;
            min-height: 100vh;
        }


        /* ========================================
           SIDEBAR
        ======================================== */

        .admin-sidebar {
            width: 270px;
            background: #111;
            position: fixed;
            left: 0;
            top: 0;
            height: 100vh;

            overflow-y: auto;

            box-shadow: 4px 0 20px rgba(0,0,0,0.08);

            z-index: 1000;
        }


        /* LOGO */

        .sidebar-header {

            text-align: center;

            padding: 2rem 1rem 1.5rem;

            border-bottom: 1px solid #2a2a2a;
        }

        .sidebar-logo {

            width: 65px;
            height: 65px;

            background: #ef233c;

            color: white;

            border-radius: 50%;

            display: flex;

            align-items: center;
            justify-content: center;

            margin: 0 auto 12px;

            font-size: 2rem;

            box-shadow:
                0 8px 20px rgba(239,35,60,0.35);
        }

        .sidebar-header h3 {

            margin: 0;

            font-size: 1.25rem;

            color: white;

            font-weight: 800;
        }

        .sidebar-header h3 span {
            color: #ef233c;
        }

        .sidebar-header p {

            margin: 5px 0 0;

            font-size: 0.8rem;

            color: #aaa;
        }


        /* ========================================
           MENÚ
        ======================================== */

        .sidebar-nav ul {

            list-style: none;

            padding: 1rem 0;

            margin: 0;
        }

        .sidebar-nav ul li {

            margin: 3px 0;
        }

        .sidebar-nav ul li a {

            display: flex;

            align-items: center;

            gap: 15px;

            padding: 14px 22px;

            color: #ddd;

            text-decoration: none;

            font-size: 0.92rem;

            font-weight: 500;

            border-left: 4px solid transparent;

            transition: all 0.25s ease;
        }

        .sidebar-nav ul li a i {

            width: 20px;

            text-align: center;

            font-size: 1rem;
        }


        /* HOVER */

        .sidebar-nav ul li a:hover {

            background: #222;

            color: white;

            border-left-color: #ef233c;
        }


        /* ACTIVO */

        .sidebar-nav ul li a.active {

            background:

                linear-gradient(
                    90deg,
                    rgba(239,35,60,0.25),
                    rgba(239,35,60,0.05)
                );

            color: white;

            border-left-color: #ef233c;

            font-weight: 600;
        }

        .sidebar-nav ul li a.active i {

            color: #ef233c;
        }


        /* ========================================
           CONTENIDO PRINCIPAL
        ======================================== */

        .admin-main {

            flex: 1;

            margin-left: 270px;

            padding: 2rem 2.5rem;

            min-height: 100vh;
        }


        /* ========================================
           HEADER
        ======================================== */

        .admin-header {

            display: flex;

            justify-content: space-between;

            align-items: center;

            margin-bottom: 2rem;

            padding-bottom: 1.3rem;

            border-bottom: 2px solid #e5e5e5;
        }

        .admin-header h1 {

            margin: 0;

            font-size: 1.8rem;

            font-weight: 700;

            color: #222;

            display: flex;

            align-items: center;

            gap: 12px;
        }

        .admin-header h1 i {

            color: #ef233c;
        }


        /* ========================================
           BOTÓN NUEVA CANCHA
        ======================================== */

        .btn-primary {

            display: inline-flex;

            align-items: center;

            gap: 8px;

            background: #ef233c;

            color: white;

            text-decoration: none;

            padding: 11px 20px;

            border-radius: 10px;

            font-size: 0.9rem;

            font-weight: 600;

            box-shadow:
                0 6px 15px rgba(239,35,60,0.25);

            transition: all 0.3s ease;
        }

        .btn-primary:hover {

            background: #d90429;

            transform: translateY(-2px);

            box-shadow:
                0 10px 22px rgba(239,35,60,0.35);
        }


        /* ========================================
           BUSCADOR
        ======================================== */

        .search-box {

            position: relative;

            margin-bottom: 2rem;

            max-width: 500px;
        }

        .search-box input {

            width: 100%;

            padding: 13px 18px 13px 45px;

            border-radius: 12px;

            border: 1px solid #ddd;

            background: white;

            color: #333;

            font-family: inherit;

            font-size: 0.9rem;

            outline: none;

            box-shadow:
                0 4px 12px rgba(0,0,0,0.04);

            transition: 0.3s;
        }

        .search-box::before {

            content: "\f002";

            font-family: "Font Awesome 6 Free";

            font-weight: 900;

            position: absolute;

            left: 17px;

            top: 50%;

            transform: translateY(-50%);

            color: #999;

            z-index: 2;
        }

        .search-box input:focus {

            border-color: #ef233c;

            box-shadow:
                0 0 0 4px rgba(239,35,60,0.1);
        }


        /* ========================================
           GRID DE CANCHAS
        ======================================== */

        .canchas-grid {

            display: grid;

            grid-template-columns:
                repeat(auto-fill, minmax(300px, 1fr));

            gap: 1.5rem;
        }


        /* ========================================
           TARJETA
        ======================================== */

        .cancha-card {

            background: white;

            border-radius: 18px;

            overflow: hidden;

            border: 1px solid #e8e8e8;

            box-shadow:
                0 8px 25px rgba(0,0,0,0.06);

            transition: all 0.3s ease;
        }

        .cancha-card:hover {

            transform: translateY(-6px);

            box-shadow:
                0 15px 35px rgba(0,0,0,0.12);
        }


        /* ========================================
           IMAGEN
        ======================================== */

        .cancha-img {

            height: 190px;

            overflow: hidden;

            position: relative;

            background: #eee;
        }

        .cancha-img::after {

            content: "";

            position: absolute;

            inset: 0;

            background:
                linear-gradient(
                    to top,
                    rgba(0,0,0,0.35),
                    transparent 50%
                );

            pointer-events: none;
        }

        .cancha-img img {

            width: 100%;

            height: 100%;

            object-fit: cover;

            transition: transform 0.5s ease;
        }

        .cancha-card:hover .cancha-img img {

            transform: scale(1.08);
        }


        /* ========================================
           INFORMACIÓN
        ======================================== */

        .cancha-info {

            padding: 1.3rem;
        }

        .cancha-info h3 {

            margin: 0 0 8px;

            font-size: 1.15rem;

            font-weight: 700;

            color: #222;
        }

        .cancha-info p {

            margin: 6px 0;

            color: #666;

            font-size: 0.88rem;
        }


        /* ========================================
           PRECIO
        ======================================== */

        .cancha-precio {

            color: #ef233c !important;

            font-size: 1.15rem !important;

            font-weight: 700;

            margin-top: 12px !important;
        }


        /* ========================================
           ACCIONES
        ======================================== */

        .cancha-actions {

            display: flex;

            gap: 10px;

            margin-top: 1.2rem;

            padding-top: 1rem;

            border-top: 1px solid #eee;
        }

        .btn-edit,
        .btn-delete {

            flex: 1;

            text-align: center;

            padding: 10px;

            border-radius: 9px;

            text-decoration: none;

            font-size: 0.8rem;

            font-weight: 600;

            transition: all 0.25s ease;
        }


        /* EDITAR */

        .btn-edit {

            background: #f1f1f1;

            color: #333;
        }

        .btn-edit:hover {

            background: #ddd;

            transform: translateY(-2px);
        }


        /* ELIMINAR */

        .btn-delete {

            background: #fff0f1;

            color: #d90429;
        }

        .btn-delete:hover {

            background: #ef233c;

            color: white;

            transform: translateY(-2px);
        }


        /* ========================================
           MENSAJE VACÍO
        ======================================== */

        .empty-message {

            grid-column: 1 / -1;

            text-align: center;

            padding: 3rem;

            background: white;

            border-radius: 18px;

            color: #777;

            box-shadow:
                0 5px 20px rgba(0,0,0,0.05);
        }

        .empty-message i {

            display: block;

            font-size: 3rem;

            color: #ef233c;

            margin-bottom: 15px;
        }


        /* ========================================
           RESPONSIVE
        ======================================== */

        @media (max-width: 900px) {

            .admin-sidebar {

                width: 85px;
            }

            .sidebar-header h3,
            .sidebar-header p,
            .sidebar-nav ul li a span {

                display: none;
            }

            .sidebar-nav ul li a {

                justify-content: center;

                padding: 16px;
            }

            .admin-main {

                margin-left: 85px;

                padding: 1.5rem;
            }
        }


        @media (max-width: 600px) {

            .admin-header {

                flex-direction: column;

                align-items: flex-start;

                gap: 15px;
            }

            .admin-header h1 {

                font-size: 1.4rem;
            }

            .canchas-grid {

                grid-template-columns: 1fr;
            }

            .admin-main {

                padding: 1rem;
            }

            .btn-primary {

                width: 100%;

                justify-content: center;
            }
        }

    </style>

</head>


<body class="admin-body">

<div class="admin-container">


    <!-- ========================================
         SIDEBAR
    ======================================== -->

    <aside class="admin-sidebar">

        <div class="sidebar-header">

            <div class="sidebar-logo">
                <i class="fas fa-futbol"></i>
            </div>

            <h3>CANCHA <span>LA 10</span></h3>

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
                    <a href="${pageContext.request.contextPath}/admin/canchas"
                       class="active">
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
                        <i class="fas fa-calendar-alt"></i>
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
                    <a href="${pageContext.request.contextPath}/logout">
                        <i class="fas fa-right-from-bracket"></i>
                        <span>Cerrar Sesión</span>
                    </a>
                </li>

            </ul>

        </nav>

    </aside>



    <!-- ========================================
         CONTENIDO
    ======================================== -->

    <main class="admin-main">


        <!-- HEADER -->

        <div class="admin-header">

            <h1>
                <i class="fas fa-futbol"></i>
                Gestión de Canchas
            </h1>


            <a href="${pageContext.request.contextPath}/admin/canchas/nueva"
               class="btn-primary">

                <i class="fas fa-plus"></i>

                Nueva Cancha

            </a>

        </div>



        <!-- BUSCADOR -->

        <div class="search-box">

            <input
                type="text"
                id="searchInput"
                placeholder="Buscar cancha por nombre...">

        </div>



        <!-- GRID -->

        <div class="canchas-grid"
             id="canchasGrid">


            <c:forEach var="c"
                       items="${canchas}">


                <div class="cancha-card"
                     data-nombre="${c.nombre}">


                    <!-- IMAGEN -->

                    <div class="cancha-img">

                        <img
                            src="${pageContext.request.contextPath}${c.imagenUrl != null ? c.imagenUrl : '/img/canchas/default.jpg'}"

                            alt="${c.nombre}">

                    </div>



                    <!-- INFORMACIÓN -->

                    <div class="cancha-info">


                        <h3>
                            ${c.nombre}
                        </h3>


                        <p>

                            <i class="fas fa-futbol"
                               style="color:#ef233c;">
                            </i>

                            ${c.tipo}

                            &nbsp; | &nbsp;

                            <i class="fas fa-users"
                               style="color:#ef233c;">
                            </i>

                            ${c.capacidad} personas

                        </p>


                        <p class="cancha-precio">

                            S/ ${c.precioHora}

                            <span style="font-size:0.8rem; color:#777;">
                                / hora
                            </span>

                        </p>



                        <!-- BOTONES -->

                        <div class="cancha-actions">


                            <a href="${pageContext.request.contextPath}/admin/canchas/editar/${c.id}"
                               class="btn-edit">

                                <i class="fas fa-pen"></i>

                                Editar

                            </a>



                            <a href="${pageContext.request.contextPath}/admin/canchas/eliminar/${c.id}"
                               class="btn-delete"

                               onclick="return confirm('¿Eliminar esta cancha?')">

                                <i class="fas fa-trash"></i>

                                Eliminar

                            </a>


                        </div>


                    </div>


                </div>


            </c:forEach>



            <!-- SIN CANCHAS -->

            <c:if test="${empty canchas}">

                <div class="empty-message">

                    <i class="fas fa-futbol"></i>

                    <h3>No hay canchas registradas</h3>

                    <p>
                        Registra una nueva cancha para comenzar.
                    </p>

                </div>

            </c:if>


        </div>


    </main>


</div>



<!-- ========================================
     BUSCADOR JAVASCRIPT
======================================== -->

<script>

document
    .getElementById('searchInput')
    .addEventListener('keyup', function () {

        const filter =
            this.value.toLowerCase();

        const cards =
            document.querySelectorAll('.cancha-card');


        cards.forEach(card => {

            const nombre =
                card
                    .getAttribute('data-nombre')
                    .toLowerCase();


            card.style.display =
                nombre.includes(filter)
                    ? ''
                    : 'none';

        });

    });

</script>


</body>

</html>