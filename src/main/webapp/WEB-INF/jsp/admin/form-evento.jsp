<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>
        CANCHA LA 10 -
        ${empty evento.id ? 'Nuevo Evento' : 'Editar Evento'}
    </title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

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
            background: #f4f6f9;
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
            width: 245px;
            background: #171717;
            min-height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            z-index: 1000;
            color: white;
        }

        .sidebar-header {
            text-align: center;
            padding: 32px 20px;
            border-bottom: 1px solid #333;
        }

        .logo-circle {
            width: 58px;
            height: 58px;
            margin: 0 auto 14px;
            background: #ff1f3d;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .logo-circle i {
            color: white;
            font-size: 25px;
        }

        .sidebar-header h3 {
            margin: 0;
            font-size: 21px;
            font-weight: 800;
            color: white;
        }

        .sidebar-header h3 span {
            color: #ff1f3d;
        }

        .sidebar-header p {
            margin: 5px 0 0;
            color: #aaa;
            font-size: 13px;
        }


        /* ========================================
           MENÚ
        ======================================== */

        .sidebar-nav {
            padding: 18px 0;
        }

        .sidebar-nav ul {
            list-style: none;
            margin: 0;
            padding: 0;
        }

        .sidebar-nav li {
            margin-bottom: 5px;
        }

        .sidebar-nav a {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 15px 25px;
            color: #d5d5d5;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: 0.25s;
            border-radius: 0 12px 12px 0;
            margin-right: 10px;
        }

        .sidebar-nav a i {
            width: 20px;
            text-align: center;
            font-size: 16px;
        }

        .sidebar-nav a:hover {
            background: #252525;
            color: white;
        }

        .sidebar-nav a.active {
            background: #ff1f3d;
            color: white;
        }

        .logout {
            margin-top: 15px;
        }

        .logout a {
            color: #ff5b6e;
        }

        .logout a:hover {
            background: #2a1a1d;
            color: #ff1f3d;
        }


        /* ========================================
           CONTENIDO PRINCIPAL
        ======================================== */

        .admin-main {
            margin-left: 245px;
            width: calc(100% - 245px);
            padding: 32px 40px;
        }


        /* ========================================
           HEADER
        ======================================== */

        .admin-header {
            display: flex;
            align-items: center;
            gap: 12px;
            padding-bottom: 20px;
            margin-bottom: 28px;
            border-bottom: 1px solid #e2e2e2;
        }

        .admin-header i {
            color: #ff1f3d;
            font-size: 26px;
        }

        .admin-header h1 {
            margin: 0;
            font-size: 27px;
            font-weight: 800;
            color: #222;
        }


        /* ========================================
           CONTENEDOR DEL FORMULARIO
        ======================================== */

        .form-container {
            max-width: 900px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            padding: 35px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.06);
        }


        /* ========================================
           FORMULARIOS
        ======================================== */

        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            margin-bottom: 9px;
            font-size: 14px;
            font-weight: 700;
            color: #333;
        }

        .form-group label i {
            color: #ff1f3d;
            margin-right: 6px;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {

            width: 100%;
            padding: 14px 16px;

            border: 1px solid #dddddd;
            border-radius: 12px;

            background: #fafafa;
            color: #333;

            font-family: 'Poppins', sans-serif;
            font-size: 14px;

            outline: none;

            transition: 0.25s;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 120px;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {

            background: white;
            border-color: #ff1f3d;

            box-shadow: 0 0 0 3px rgba(255, 31, 61, 0.10);
        }

        .form-group input::placeholder {
            color: #aaa;
        }


        /* ========================================
           FILAS DEL FORMULARIO
        ======================================== */

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-row-3 {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }


        /* ========================================
           VISTA PREVIA DE IMAGEN
        ======================================== */

        .image-preview {
            margin-top: 15px;
        }

        .image-preview img {
            width: 220px;
            max-height: 150px;
            object-fit: cover;
            border-radius: 12px;
            border: 2px solid #f1f1f1;
        }


        /* ========================================
           BOTONES
        ======================================== */

        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            padding-top: 25px;
            border-top: 1px solid #eeeeee;
        }

        .btn-save,
        .btn-cancel {

            padding: 13px 28px;
            border-radius: 10px;

            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            font-weight: 700;

            text-decoration: none;
            cursor: pointer;

            transition: 0.25s;
        }

        .btn-save {

            border: none;

            background: #ff1f3d;
            color: white;

            box-shadow: 0 5px 15px rgba(255, 31, 61, 0.20);
        }

        .btn-save:hover {
            background: #e41430;
            transform: translateY(-2px);
        }

        .btn-cancel {

            background: #f3f3f3;
            color: #555;
            border: 1px solid #e0e0e0;
        }

        .btn-cancel:hover {
            background: #e8e8e8;
        }


        /* ========================================
           RESPONSIVE
        ======================================== */

        @media (max-width: 900px) {

            .admin-sidebar {
                width: 75px;
            }

            .sidebar-header h3,
            .sidebar-header p,
            .sidebar-nav span {
                display: none;
            }

            .sidebar-header {
                padding: 25px 5px;
            }

            .sidebar-nav a {
                justify-content: center;
                padding: 16px;
                margin-right: 0;
            }

            .admin-main {
                margin-left: 75px;
                width: calc(100% - 75px);
                padding: 25px;
            }

            .form-row,
            .form-row-3 {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 600px) {

            .admin-main {
                padding: 20px 15px;
            }

            .form-container {
                padding: 22px;
            }

            .admin-header h1 {
                font-size: 21px;
            }

            .form-actions {
                flex-direction: column;
            }

            .btn-save,
            .btn-cancel {
                width: 100%;
                text-align: center;
            }
        }

    </style>
</head>


<body>

<div class="admin-container">


    <!-- ========================================
         SIDEBAR
    ========================================= -->

    <aside class="admin-sidebar">

        <div class="sidebar-header">

            <div class="logo-circle">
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
                    <a href="${pageContext.request.contextPath}/admin/eventos"
                       class="active">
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

                <li class="logout">
                    <a href="${pageContext.request.contextPath}/logout">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Cerrar Sesión</span>
                    </a>
                </li>

            </ul>

        </nav>

    </aside>


    <!-- ========================================
         CONTENIDO PRINCIPAL
    ========================================= -->

    <main class="admin-main">


        <!-- HEADER -->

        <div class="admin-header">

            <i class="fas ${empty evento.id ? 'fa-plus-circle' : 'fa-edit'}"></i>

            <h1>
                ${empty evento.id ? 'Nuevo Evento' : 'Editar Evento'}
            </h1>

        </div>


        <!-- FORMULARIO -->

        <div class="form-container">

            <form action="${pageContext.request.contextPath}/admin/eventos/${empty evento.id ? 'guardar' : 'actualizar'}"
                  method="post">


                <!-- ID -->

                <c:if test="${not empty evento.id}">
                    <input type="hidden"
                           name="id"
                           value="${evento.id}">
                </c:if>


                <!-- TÍTULO -->

                <div class="form-group">

                    <label>
                        <i class="fas fa-heading"></i>
                        Título del Evento
                    </label>

                    <input type="text"
                           name="titulo"
                           value="${evento.titulo}"
                           placeholder="Ingrese el nombre del evento"
                           required>

                </div>


                <!-- DESCRIPCIÓN -->

                <div class="form-group">

                    <label>
                        <i class="fas fa-align-left"></i>
                        Descripción
                    </label>

                    <textarea name="descripcion"
                              rows="5"
                              placeholder="Ingrese una descripción del evento"
                              required>${evento.descripcion}</textarea>

                </div>


                <!-- FECHA Y HORARIOS -->

                <div class="form-row-3">


                    <div class="form-group">

                        <label>
                            <i class="fas fa-calendar-day"></i>
                            Fecha del Evento
                        </label>

                        <input type="date"
                               name="fechaEvento"
                               value="${evento.fechaEvento}"
                               required>

                    </div>


                    <div class="form-group">

                        <label>
                            <i class="fas fa-clock"></i>
                            Hora de Inicio
                        </label>

                        <input type="time"
                               name="horaInicio"
                               value="${evento.horaInicio}"
                               required>

                    </div>


                    <div class="form-group">

                        <label>
                            <i class="fas fa-clock"></i>
                            Hora de Fin
                        </label>

                        <input type="time"
                               name="horaFin"
                               value="${evento.horaFin}"
                               required>

                    </div>


                </div>


                <!-- UBICACIÓN Y CAPACIDAD -->

                <div class="form-row">


                    <div class="form-group">

                        <label>
                            <i class="fas fa-map-marker-alt"></i>
                            Ubicación
                        </label>

                        <input type="text"
                               name="ubicacion"
                               value="${evento.ubicacion}"
                               placeholder="Ejemplo: Cancha La 10"
                               required>

                    </div>


                    <div class="form-group">

                        <label>
                            <i class="fas fa-users"></i>
                            Capacidad
                        </label>

                        <input type="number"
                               name="capacidad"
                               value="${evento.capacidad}"
                               placeholder="Número de personas"
                               min="1"
                               required>

                    </div>


                </div>


                <!-- IMAGEN -->

                <div class="form-group">

                    <label>
                        <i class="fas fa-image"></i>
                        URL de la Imagen
                    </label>

                    <input type="text"
                           name="imagenUrl"
                           id="imagenUrl"
                           value="${evento.imagenUrl}"
                           placeholder="/img/eventos/nombre.jpg">

                    <div class="image-preview" id="imagePreview">

                        <c:if test="${not empty evento.imagenUrl}">

                            <img src="${pageContext.request.contextPath}${evento.imagenUrl}"
                                 alt="Vista previa">

                        </c:if>

                    </div>

                </div>


                <!-- ESTADO -->

                <div class="form-group">

                    <label>
                        <i class="fas fa-circle"></i>
                        Estado
                    </label>

                    <select name="estado">

                        <option value="PROXIMO"
                            ${evento.estado == 'PROXIMO' ? 'selected' : ''}>
                            Próximo
                        </option>

                        <option value="EN_CURSO"
                            ${evento.estado == 'EN_CURSO' ? 'selected' : ''}>
                            En Curso
                        </option>

                        <option value="FINALIZADO"
                            ${evento.estado == 'FINALIZADO' ? 'selected' : ''}>
                            Finalizado
                        </option>

                        <option value="CANCELADO"
                            ${evento.estado == 'CANCELADO' ? 'selected' : ''}>
                            Cancelado
                        </option>

                    </select>

                </div>


                <!-- BOTONES -->

                <div class="form-actions">

                    <button type="submit"
                            class="btn-save">

                        <i class="fas fa-save"></i>

                        ${empty evento.id ? 'Guardar Evento' : 'Actualizar Evento'}

                    </button>


                    <a href="${pageContext.request.contextPath}/admin/eventos"
                       class="btn-cancel">

                        <i class="fas fa-times"></i>

                        Cancelar

                    </a>

                </div>


            </form>

        </div>


    </main>

</div>


<!-- ========================================
     JAVASCRIPT - VISTA PREVIA
========================================= -->

<script>

    const imagenUrlInput = document.getElementById('imagenUrl');
    const imagePreview = document.getElementById('imagePreview');


    imagenUrlInput.addEventListener('input', function () {

        const url = this.value.trim();


        if (url && (url.startsWith('http') || url.startsWith('/img'))) {

            let imageUrl;


            if (url.startsWith('http')) {
                imageUrl = url;
            } else {
                imageUrl = '${pageContext.request.contextPath}' + url;
            }


            imagePreview.innerHTML = `
                <img src="${imageUrl}"
                     alt="Vista previa del evento">
            `;

        } else {

            imagePreview.innerHTML = '';

        }

    });

</script>

</body>

</html>