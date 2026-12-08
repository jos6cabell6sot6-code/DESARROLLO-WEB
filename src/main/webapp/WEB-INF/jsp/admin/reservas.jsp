
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Gestión de Reservas | CANCHA LA 10</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: #f4f6f9;
            color: #222;
        }

        .layout {
            display: flex;
            min-height: 100vh;
        }

        /* MENÚ LATERAL */

        .sidebar {
            width: 250px;
            background: #111;
            color: white;
            padding: 25px 15px;
            flex-shrink: 0;
        }

        .brand {
            text-align: center;
            padding: 10px 0 30px;
            border-bottom: 1px solid #333;
            margin-bottom: 25px;
        }

        .brand h2 {
            font-size: 22px;
            font-weight: 800;
        }

        .brand h2 span {
            color: #f21f32;
        }

        .brand small {
            display: block;
            color: #aaa;
            font-size: 10px;
            letter-spacing: 2px;
            margin-top: 5px;
        }

        .menu a {
            display: block;
            text-decoration: none;
            color: #ccc;
            padding: 13px 15px;
            border-radius: 8px;
            margin-bottom: 8px;
            font-size: 13px;
            transition: .3s;
        }

        .menu a:hover,
        .menu a.active {
            background: #f21f32;
            color: white;
        }

        /* CONTENIDO */

        .main {
            flex: 1;
            min-width: 0;
            padding: 30px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }

        .topbar h1 {
            font-size: 25px;
            font-weight: 700;
            color: #171717;
        }

        .topbar p {
            font-size: 12px;
            color: #888;
            margin-top: 5px;
        }

        .admin-label {
            background: white;
            padding: 10px 16px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
            box-shadow: 0 2px 8px #0000000a;
        }

        /* TARJETAS */

        .card {
            background: white;
            padding: 25px;
            border-radius: 13px;
            box-shadow: 0 3px 15px #00000008;
            margin-bottom: 25px;
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
            margin-bottom: 20px;
        }

        .card-header h2 {
            font-size: 17px;
            font-weight: 700;
        }

        .card-header p {
            color: #999;
            font-size: 11px;
            margin-top: 4px;
        }

        /* MENSAJES */

        .mensaje {
            padding: 13px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 12px;
        }

        .mensaje-exito {
            background: #e1f6e9;
            color: #16733a;
            border: 1px solid #b9e8c9;
        }

        .mensaje-error {
            background: #ffe5e5;
            color: #b42323;
            border: 1px solid #f5c1c1;
        }

        /* FILTROS */

        .filters {
            display: grid;
            grid-template-columns: repeat(3, minmax(150px, 1fr));
            gap: 15px;
            margin-bottom: 20px;
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .filter-group label {
            font-size: 11px;
            font-weight: 600;
            color: #555;
        }

        .filter-group input,
        .filter-group select {
            width: 100%;
            padding: 11px;
            border: 1px solid #e2e2e2;
            border-radius: 7px;
            outline: none;
            background: white;
            font-size: 12px;
        }

        .filter-group input:focus,
        .filter-group select:focus {
            border-color: #f21f32;
        }

        .filter-actions {
            display: flex;
            gap: 10px;
            align-items: center;
            flex-wrap: wrap;
        }

        .btn {
            border: none;
            padding: 11px 17px;
            border-radius: 7px;
            cursor: pointer;
            text-decoration: none;
            font-size: 12px;
            font-weight: 600;
            display: inline-flex;
            justify-content: center;
            align-items: center;
            gap: 6px;
        }

        .btn-filtrar {
            background: #f21f32;
            color: white;
        }

        .btn-filtrar:hover {
            background: #d91527;
        }

        .btn-limpiar {
            background: #eee;
            color: #333;
        }

        .btn-limpiar:hover {
            background: #ddd;
        }

        /* TABLA */

        .table-container {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1450px;
        }

        thead {
            background: #f7f7f7;
        }

        th {
            color: #666;
            font-size: 10px;
            font-weight: 700;
            text-transform: uppercase;
            padding: 15px 12px;
            text-align: left;
            white-space: nowrap;
        }

        td {
            padding: 15px 12px;
            border-bottom: 1px solid #eee;
            font-size: 11px;
            color: #444;
            vertical-align: middle;
        }

        tbody tr:hover {
            background: #fafafa;
        }

        .cliente {
            font-weight: 600;
            color: #222;
        }

        .subtexto {
            display: block;
            color: #999;
            font-size: 10px;
            margin-top: 4px;
        }

        /* ESTADOS */

        .estado {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 9px;
            font-weight: 700;
            white-space: nowrap;
        }

        .PENDIENTE {
            background: #fff4d8;
            color: #ad7900;
        }

        .CONFIRMADA {
            background: #dff7e8;
            color: #168044;
        }

        .FINALIZADA {
            background: #e5edff;
            color: #315cb5;
        }

        .ANULADA {
            background: #ffe2e2;
            color: #c62828;
        }

        /* DATOS DE CONFIRMACIÓN */

        .admin-confirmacion {
            color: #168044;
            font-weight: 600;
        }

        .sin-confirmacion {
            color: #999;
            font-size: 10px;
        }

        .fecha-confirmacion {
            font-size: 10px;
            color: #555;
            white-space: nowrap;
        }

        /* ACCIONES */

        .acciones {
            display: flex;
            align-items: center;
            gap: 7px;
            flex-wrap: wrap;
        }

        .form-estado {
            margin: 0;
        }

        .select-estado {
            padding: 7px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 10px;
            background: white;
            cursor: pointer;
        }

        .btn-documento {
            padding: 7px 9px;
            border-radius: 5px;
            text-decoration: none;
            background: #eee;
            color: #333;
            font-size: 10px;
            font-weight: 600;
            white-space: nowrap;
        }

        .btn-documento:hover {
            background: #ddd;
        }

        /* BOTÓN HISTORIAL */

        .btn-historial {
            padding: 7px 10px;
            border-radius: 5px;
            text-decoration: none;
            background: #e7efff;
            color: #2455a4;
            font-size: 10px;
            font-weight: 600;
            white-space: nowrap;
            transition: .3s;
        }

        .btn-historial:hover {
            background: #2455a4;
            color: white;
        }

        .sin-resultados {
            text-align: center;
            padding: 35px;
            color: #999;
            font-size: 13px;
        }

        /* RESPONSIVE */

        @media (max-width: 1000px) {
            .filters {
                grid-template-columns: repeat(2, minmax(140px, 1fr));
            }
        }

        @media (max-width: 700px) {
            .layout {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
            }

            .menu {
                display: flex;
                overflow-x: auto;
                gap: 5px;
            }

            .menu a {
                white-space: nowrap;
                margin-bottom: 0;
            }

            .main {
                padding: 18px;
            }

            .filters {
                grid-template-columns: 1fr;
            }

            .filter-actions {
                align-items: stretch;
            }
        }
    </style>
</head>

<body>

<div class="layout">

    <!-- MENÚ LATERAL -->

    <aside class="sidebar">

        <div class="brand">
            <h2>CANCHA <span>LA 10</span></h2>
            <small>SISTEMA DE GESTIÓN</small>
        </div>

        <nav class="menu">

            <a href="${pageContext.request.contextPath}/admin/dashboard">
                Dashboard
            </a>

            <a href="${pageContext.request.contextPath}/admin/usuarios">
                Usuarios
            </a>

            <a href="${pageContext.request.contextPath}/admin/canchas">
                Canchas
            </a>

            <a href="${pageContext.request.contextPath}/admin/reservas"
               class="active">
                Reservas
            </a>

            <a href="${pageContext.request.contextPath}/admin/eventos">
                Eventos
            </a>

            <a href="${pageContext.request.contextPath}/admin/pos">
                Punto de venta
            </a>

            <a href="${pageContext.request.contextPath}/admin/inventario">
                Inventario
            </a>

            <a href="${pageContext.request.contextPath}/logout">
                Cerrar sesión
            </a>

        </nav>

    </aside>

    <!-- CONTENIDO PRINCIPAL -->

    <main class="main">

        <header class="topbar">

            <div>
                <h1>Gestión de Reservas</h1>
                <p>
                    Administra, consulta y confirma las reservas de CANCHA LA 10.
                </p>
            </div>

            <div class="admin-label">
                PANEL ADMINISTRATIVO
            </div>

        </header>

        <!-- MENSAJE DE ÉXITO -->

        <c:if test="${not empty success}">
            <div class="mensaje mensaje-exito">
                <c:out value="${success}"/>
            </div>
        </c:if>

        <!-- MENSAJE DE ERROR -->

        <c:if test="${not empty error}">
            <div class="mensaje mensaje-error">
                <c:out value="${error}"/>
            </div>
        </c:if>

        <!-- FILTROS -->

        <section class="card">

            <div class="card-header">
                <div>
                    <h2>Filtros de búsqueda</h2>
                    <p>
                        Encuentra reservas según sus datos y características.
                    </p>
                </div>
            </div>

            <form action="${pageContext.request.contextPath}/admin/reservas"
                  method="get">

                <div class="filters">

                    <div class="filter-group">
                        <label>Estado de reserva</label>

                        <select name="estado">
                            <option value="">Todos los estados</option>

                            <c:forEach var="e" items="${estados}">
                                <option value="${e}"
                                    <c:if test="${estadoSeleccionado eq e}">
                                        selected
                                    </c:if>>
                                    ${e}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="filter-group">
                        <label>Fecha desde</label>

                        <input type="date"
                               name="fechaDesde"
                               value="${fechaDesde}">
                    </div>

                    <div class="filter-group">
                        <label>Fecha hasta</label>

                        <input type="date"
                               name="fechaHasta"
                               value="${fechaHasta}">
                    </div>

                    <div class="filter-group">
                        <label>Sede</label>

                        <select name="sedeId">
                            <option value="">Todas las sedes</option>

                            <c:forEach var="sede" items="${sedes}">
                                <option value="${sede.id}"
                                    <c:if test="${sedeSeleccionada eq sede.id}">
                                        selected
                                    </c:if>>
                                    ${sede.nombre}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="filter-group">
                        <label>Cancha</label>

                        <select name="canchaId">
                            <option value="">Todas las canchas</option>

                            <c:forEach var="cancha" items="${canchas}">
                                <option value="${cancha.id}"
                                    <c:if test="${canchaSeleccionada eq cancha.id}">
                                        selected
                                    </c:if>>
                                    ${cancha.nombre}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="filter-group">
                        <label>Buscar cliente</label>

                        <input type="text"
                               name="busqueda"
                               value="${busqueda}"
                               placeholder="Nombre, DNI o correo">
                    </div>

                </div>

                <div class="filter-actions">

                    <button type="submit" class="btn btn-filtrar">
                        Buscar reservas
                    </button>

                    <a href="${pageContext.request.contextPath}/admin/reservas"
                       class="btn btn-limpiar">
                        Limpiar filtros
                    </a>

                </div>

            </form>

        </section>

        <!-- TABLA DE RESERVAS -->

        <section class="card">

            <div class="card-header">
                <div>
                    <h2>Listado de reservas</h2>
                    <p>
                        Consulta las reservas y sus datos de confirmación.
                    </p>
                </div>
            </div>

            <div class="table-container">

                <table>

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Cliente</th>
                            <th>Cancha</th>
                            <th>Fecha</th>
                            <th>Horario</th>
                            <th>Monto</th>
                            <th>Estado</th>
                            <th>Administrador que confirmó</th>
                            <th>Fecha de confirmación</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>

                    <tbody>

                        <!-- RESERVAS REGISTRADAS -->

                        <c:if test="${not empty reservas}">

                            <c:forEach var="r" items="${reservas}">

                                <tr>

                                    <!-- ID -->

                                    <td>
                                        #${r.id}
                                    </td>

                                    <!-- CLIENTE -->

                                    <td>
                                        <span class="cliente">
                                            ${r.usuario.nombreCompleto}
                                        </span>

                                        <span class="subtexto">
                                            DNI: ${r.usuario.dni}
                                        </span>

                                        <span class="subtexto">
                                            ${r.usuario.email}
                                        </span>
                                    </td>

                                    <!-- CANCHA -->

                                    <td>
                                        <strong>
                                            ${r.cancha.nombre}
                                        </strong>

                                        <span class="subtexto">
                                            ${r.cancha.sede.nombre}
                                        </span>
                                    </td>

                                    <!-- FECHA -->

                                    <td>
                                        ${r.fechaReserva}
                                    </td>

                                    <!-- HORARIO -->

                                    <td>
                                        ${r.horaInicio} - ${r.horaFin}
                                    </td>

                                    <!-- MONTO -->

                                    <td>
                                        S/
                                        <fmt:formatNumber
                                            value="${r.montoTotal}"
                                            minFractionDigits="2"
                                            maxFractionDigits="2"/>
                                    </td>

                                    <!-- ESTADO -->

                                    <td>
                                        <span class="estado ${r.estado}">
                                            ${r.estado}
                                        </span>
                                    </td>

                                    <!-- ADMINISTRADOR QUE CONFIRMÓ -->

                                    <td>

                                        <c:if test="${not empty r.administradorConfirmacion}">
                                            <span class="admin-confirmacion">
                                                ${r.administradorConfirmacion.nombreCompleto}
                                            </span>
                                        </c:if>

                                        <c:if test="${empty r.administradorConfirmacion}">
                                            <span class="sin-confirmacion">
                                                Sin confirmar
                                            </span>
                                        </c:if>

                                    </td>

                                    <!-- FECHA Y HORA DE CONFIRMACIÓN -->

                                    <td>

                                        <c:if test="${not empty r.fechaConfirmacion}">
                                            <span class="fecha-confirmacion">
                                                ${r.fechaConfirmacion}
                                            </span>
                                        </c:if>

                                        <c:if test="${empty r.fechaConfirmacion}">
                                            <span class="sin-confirmacion">
                                                No disponible
                                            </span>
                                        </c:if>

                                    </td>

                                    <!-- ACCIONES -->

                                    <td>

                                        <div class="acciones">

                                            <!-- CAMBIAR ESTADO -->

                                            <form class="form-estado"
                                                  action="${pageContext.request.contextPath}/admin/reservas/estado/${r.id}"
                                                  method="post"
                                                  data-reserva-id="${r.id}">

                                                <select name="estado"
                                                        class="select-estado"
                                                        onchange="procesarEstadoReserva(this)">

                                                    <option value="PENDIENTE"
                                                        <c:if test="${r.estado eq 'PENDIENTE'}">
                                                            selected
                                                        </c:if>>
                                                        Pendiente
                                                    </option>

                                                    <option value="CONFIRMADA"
                                                        <c:if test="${r.estado eq 'CONFIRMADA'}">
                                                            selected
                                                        </c:if>>
                                                        Confirmada
                                                    </option>

                                                    <option value="FINALIZADA"
                                                        <c:if test="${r.estado eq 'FINALIZADA'}">
                                                            selected
                                                        </c:if>>
                                                        Finalizada
                                                    </option>

                                                    <option value="ANULADA"
                                                        <c:if test="${r.estado eq 'ANULADA'}">
                                                            selected
                                                        </c:if>>
                                                        Anulada
                                                    </option>

                                                </select>

                                            </form>

                                            <!-- GENERAR FACTURA -->

                                            <a class="btn-documento"
                                               href="${pageContext.request.contextPath}/admin/facturas/generar/${r.id}">
                                                Factura
                                            </a>

                                            <!-- GENERAR BOLETA -->

                                            <a class="btn-documento"
                                               href="${pageContext.request.contextPath}/admin/facturas/boleta/${r.id}">
                                                Boleta
                                            </a>

                                            <!-- VER HISTORIAL -->

                                            <a class="btn-historial"
                                               href="${pageContext.request.contextPath}/admin/reservas/historial/${r.id}">
                                                Ver historial
                                            </a>

                                        </div>

                                    </td>

                                </tr>

                            </c:forEach>

                        </c:if>

                        <!-- MENSAJE CUANDO NO HAY RESERVAS -->

                        <c:if test="${empty reservas}">
                            <tr>
                                <td colspan="10" class="sin-resultados">
                                    No se encontraron reservas con los filtros seleccionados.
                                </td>
                            </tr>
                        </c:if>

                    </tbody>

                </table>

            </div>

        </section>

    </main>

</div>

<!-- JAVASCRIPT -->

<script>

    function procesarEstadoReserva(select) {

        const formulario = select.form;

        const reservaId = formulario.dataset.reservaId;

        const rutaBase =
            '${pageContext.request.contextPath}/admin/reservas';

        if (select.value === 'CONFIRMADA') {

            formulario.action =
                rutaBase + '/confirmar/' + reservaId;

        } else {

            formulario.action =
                rutaBase + '/estado/' + reservaId;

        }

        formulario.submit();
    }

</script>

</body>
</html>
