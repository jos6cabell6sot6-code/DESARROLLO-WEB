
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Sedes | CANCHA LA 10</title>

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #f3f4f6;
            color: #222;
        }

        .sidebar {
            width: 250px;
            height: 100vh;
            background: #151515;
            color: white;
            position: fixed;
            top: 0;
            left: 0;
            padding: 25px 18px;
            overflow-y: auto;
        }

        .logo {
            text-align: center;
            font-size: 23px;
            font-weight: 800;
            margin-bottom: 35px;
        }

        .logo span {
            color: #ef233c;
        }

        .sidebar h4 {
            color: #999;
            font-size: 11px;
            margin: 22px 10px 12px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 13px 12px;
            color: #ccc;
            text-decoration: none;
            border-radius: 8px;
            margin-bottom: 5px;
            font-size: 14px;
            transition: .3s;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #ef233c;
            color: white;
        }

        .sidebar a i {
            width: 20px;
            text-align: center;
        }

        .main {
            margin-left: 250px;
            padding: 30px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 28px;
            flex-wrap: wrap;
            gap: 15px;
        }

        .topbar h1 {
            font-size: 26px;
            color: #191919;
        }

        .topbar p {
            color: #777;
            margin-top: 5px;
            font-size: 14px;
        }

        .admin-user {
            background: white;
            padding: 10px 16px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,.05);
        }

        .admin-user i {
            color: #ef233c;
            font-size: 20px;
        }

        .stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
            margin-bottom: 25px;
        }

        .stat-card {
            background: white;
            padding: 22px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,.04);
            display: flex;
            align-items: center;
            gap: 17px;
        }

        .stat-icon {
            width: 52px;
            height: 52px;
            border-radius: 12px;
            background: #fff0f1;
            color: #ef233c;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 22px;
        }

        .stat-card h3 {
            font-size: 25px;
            margin-bottom: 4px;
        }

        .stat-card p {
            font-size: 13px;
            color: #888;
        }

        .content-card {
            background: white;
            border-radius: 14px;
            padding: 24px;
            box-shadow: 0 3px 12px rgba(0,0,0,.04);
        }

        .content-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 22px;
        }

        .content-header h2 {
            font-size: 19px;
        }

        .btn {
            border: none;
            padding: 11px 17px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-primary {
            background: #ef233c;
            color: white;
        }

        .btn-primary:hover {
            background: #d71932;
        }

        .btn-edit {
            background: #fff0f1;
            color: #ef233c;
            padding: 9px 11px;
        }

        .btn-delete {
            background: #fee2e2;
            color: #dc2626;
            padding: 9px 11px;
        }

        .btn-status {
            background: #f1f5f9;
            color: #333;
            padding: 8px 10px;
        }

        .search-box {
            position: relative;
            max-width: 350px;
            width: 100%;
        }

        .search-box input {
            width: 100%;
            padding: 12px 15px 12px 40px;
            border: 1px solid #ddd;
            border-radius: 8px;
            outline: none;
        }

        .search-box i {
            position: absolute;
            left: 14px;
            top: 14px;
            color: #999;
        }

        .table-container {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 850px;
        }

        thead {
            background: #f8f8f8;
        }

        th {
            text-align: left;
            padding: 15px 12px;
            font-size: 12px;
            color: #777;
            text-transform: uppercase;
        }

        td {
            padding: 16px 12px;
            border-bottom: 1px solid #eee;
            font-size: 13px;
        }

        tbody tr:hover {
            background: #fffafa;
        }

        .sede-name {
            font-weight: 700;
            color: #222;
        }

        .sede-id {
            color: #999;
            font-size: 11px;
            margin-top: 4px;
        }

        .badge {
            padding: 6px 11px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
        }

        .badge-active {
            background: #dcfce7;
            color: #15803d;
        }

        .badge-inactive {
            background: #fee2e2;
            color: #b91c1c;
        }

        .actions {
            display: flex;
            align-items: center;
            gap: 7px;
        }

        .actions form {
            display: inline;
        }

        .empty {
            text-align: center;
            padding: 45px 15px;
            color: #888;
        }

        .empty i {
            font-size: 40px;
            color: #ddd;
            margin-bottom: 12px;
        }

        .alert {
            padding: 13px 16px;
            border-radius: 8px;
            margin-bottom: 18px;
            font-size: 14px;
        }

        .alert-success {
            background: #dcfce7;
            color: #166534;
        }

        .alert-error {
            background: #fee2e2;
            color: #991b1b;
        }

        @media (max-width: 900px) {
            .sidebar {
                width: 210px;
            }

            .main {
                margin-left: 210px;
                padding: 20px;
            }

            .stats {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 650px) {
            .sidebar {
                position: relative;
                width: 100%;
                height: auto;
            }

            .main {
                margin-left: 0;
                padding: 15px;
            }

            .topbar {
                align-items: flex-start;
            }
        }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<aside class="sidebar">

    <div class="logo">
        CANCHA <span>LA 10</span>
    </div>

    <h4>Principal</h4>

    <a href="${pageContext.request.contextPath}/admin/dashboard">
        <i class="fas fa-chart-pie"></i> Dashboard
    </a>

    <h4>Administración</h4>

    <a href="${pageContext.request.contextPath}/admin/usuarios">
        <i class="fas fa-users"></i> Usuarios
    </a>

    <a href="${pageContext.request.contextPath}/admin/canchas">
        <i class="fas fa-futbol"></i> Canchas
    </a>

    <a href="${pageContext.request.contextPath}/admin/sedes" class="active">
        <i class="fas fa-building"></i> Sedes
    </a>

    <a href="${pageContext.request.contextPath}/admin/horarios">
        <i class="fas fa-clock"></i> Horarios
    </a>

    <a href="${pageContext.request.contextPath}/admin/reservas">
        <i class="fas fa-calendar-check"></i> Reservas
    </a>

    <a href="${pageContext.request.contextPath}/admin/eventos">
        <i class="fas fa-calendar-days"></i> Eventos
    </a>

    <h4>Operaciones</h4>

    <a href="${pageContext.request.contextPath}/admin/pos">
        <i class="fas fa-cash-register"></i> POS
    </a>

    <a href="${pageContext.request.contextPath}/admin/inventario">
        <i class="fas fa-boxes-stacked"></i> Inventario
    </a>

    <h4>Cuenta</h4>

    <a href="${pageContext.request.contextPath}/logout">
        <i class="fas fa-sign-out-alt"></i> Cerrar sesión
    </a>

</aside>

<!-- CONTENIDO PRINCIPAL -->
<main class="main">

    <div class="topbar">
        <div>
            <h1>Gestión de Sedes</h1>
            <p>Administra las sedes y sus datos de contacto.</p>
        </div>

        <div class="admin-user">
            <i class="fas fa-user-circle"></i>
            <span>Administrador</span>
        </div>
    </div>

    <!-- MENSAJES -->
    <c:if test="${not empty mensaje}">
        <div class="alert alert-success">
            <i class="fas fa-check-circle"></i>
            <c:out value="${mensaje}"/>
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-error">
            <i class="fas fa-exclamation-circle"></i>
            <c:out value="${error}"/>
        </div>
    </c:if>

    <!-- ESTADÍSTICAS -->
    <div class="stats">

        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-building"></i>
            </div>
            <div>
                <h3>${sedes.size()}</h3>
                <p>Total de sedes</p>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-check-circle"></i>
            </div>
            <div>
                <h3>
                    <c:set var="activas" value="0"/>
                    <c:forEach items="${sedes}" var="s">
                        <c:if test="${s.estado == 'ACTIVA'}">
                            <c:set var="activas" value="${activas + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${activas}
                </h3>
                <p>Sedes activas</p>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-ban"></i>
            </div>
            <div>
                <h3>
                    <c:set var="inactivas" value="0"/>
                    <c:forEach items="${sedes}" var="s">
                        <c:if test="${s.estado == 'INACTIVA'}">
                            <c:set var="inactivas" value="${inactivas + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${inactivas}
                </h3>
                <p>Sedes inactivas</p>
            </div>
        </div>

    </div>

    <!-- TABLA DE SEDES -->
    <section class="content-card">

        <div class="content-header">

            <div>
                <h2><i class="fas fa-list" style="color:#ef233c"></i>
                    Listado de sedes
                </h2>
            </div>

            <a href="${pageContext.request.contextPath}/admin/sedes/nueva"
               class="btn btn-primary">
                <i class="fas fa-plus"></i>
                Nueva sede
            </a>

        </div>

        <div style="margin-bottom:20px">
            <div class="search-box">
                <i class="fas fa-search"></i>
                <input type="text"
                       id="buscarSede"
                       placeholder="Buscar sede por nombre, dirección...">
            </div>
        </div>

        <div class="table-container">

            <table id="tablaSedes">

                <thead>
                    <tr>
                        <th>ID / Sede</th>
                        <th>Dirección</th>
                        <th>Teléfono</th>
                        <th>Correo</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach items="${sedes}" var="sede">

                        <tr>

                            <td>
                                <div class="sede-name">
                                    <c:out value="${sede.nombre}"/>
                                </div>
                                <div class="sede-id">
                                    Código: #${sede.id}
                                </div>
                            </td>

                            <td>
                                <i class="fas fa-location-dot"
                                   style="color:#ef233c"></i>
                                <c:out value="${sede.direccion}"/>
                            </td>

                            <td>
                                <c:out value="${sede.telefono}"/>
                            </td>

                            <td>
                                <c:out value="${sede.correo}"/>
                            </td>

                            <td>
                                <c:choose>
                                    <c:when test="${sede.estado == 'ACTIVA'}">
                                        <span class="badge badge-active">
                                            ACTIVA
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-inactive">
                                            INACTIVA
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <div class="actions">

                                    <!-- EDITAR -->
                                    <a href="${pageContext.request.contextPath}/admin/sedes/editar/${sede.id}"
                                       class="btn btn-edit"
                                       title="Editar sede">
                                        <i class="fas fa-pen"></i>
                                    </a>

                                    <!-- CAMBIAR ESTADO -->
                                    <form action="${pageContext.request.contextPath}/admin/sedes/cambiar-estado/${sede.id}"
                                          method="post">

                                        <c:if test="${_csrf != null}">
                                            <input type="hidden"
                                                   name="${_csrf.parameterName}"
                                                   value="${_csrf.token}"/>
                                        </c:if>

                                        <c:choose>
                                            <c:when test="${sede.estado == 'ACTIVA'}">
                                                <input type="hidden"
                                                       name="estado"
                                                       value="INACTIVA"/>

                                                <button type="submit"
                                                        class="btn btn-status"
                                                        title="Desactivar sede"
                                                        onclick="return confirm('¿Deseas desactivar esta sede?')">
                                                    <i class="fas fa-toggle-on"></i>
                                                </button>
                                            </c:when>

                                            <c:otherwise>
                                                <input type="hidden"
                                                       name="estado"
                                                       value="ACTIVA"/>

                                                <button type="submit"
                                                        class="btn btn-status"
                                                        title="Activar sede">
                                                    <i class="fas fa-toggle-off"></i>
                                                </button>
                                            </c:otherwise>
                                        </c:choose>

                                    </form>

                                    <!-- ELIMINAR -->
                                    <form action="${pageContext.request.contextPath}/admin/sedes/eliminar/${sede.id}"
                                          method="post"
                                          onsubmit="return confirm('¿Estás seguro de eliminar esta sede?')">

                                        <c:if test="${_csrf != null}">
                                            <input type="hidden"
                                                   name="${_csrf.parameterName}"
                                                   value="${_csrf.token}"/>
                                        </c:if>

                                        <button type="submit"
                                                class="btn btn-delete"
                                                title="Eliminar sede">
                                            <i class="fas fa-trash"></i>
                                        </button>

                                    </form>

                                </div>
                            </td>

                        </tr>

                    </c:forEach>

                    <c:if test="${empty sedes}">
                        <tr>
                            <td colspan="6">
                                <div class="empty">
                                    <i class="fas fa-building"></i>
                                    <h3>No hay sedes registradas</h3>
                                    <p>Registra tu primera sede para comenzar.</p>
                                </div>
                            </td>
                        </tr>
                    </c:if>

                </tbody>

            </table>

        </div>

    </section>

</main>

<script>
    // Búsqueda de sedes
    document.getElementById("buscarSede").addEventListener("keyup", function() {

        const filtro = this.value.toLowerCase();
        const filas = document.querySelectorAll("#tablaSedes tbody tr");

        filas.forEach(function(fila) {

            const contenido = fila.textContent.toLowerCase();

            fila.style.display = contenido.includes(filtro) ? "" : "none";

        });
    });
</script>

</body>
</html>
