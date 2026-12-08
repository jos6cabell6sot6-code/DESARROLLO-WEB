
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CANCHA LA 10 - ${empty cancha.id ? 'Nueva Cancha' : 'Editar Cancha'}</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: #f4f6f9;
            color: #202124;
        }

        /* CONTENEDOR PRINCIPAL */

        .admin-container {
            display: flex;
            min-height: 100vh;
        }

        /* SIDEBAR */

        .admin-sidebar {
            width: 245px;
            background: #171717;
            min-height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            color: white;
        }

        .sidebar-header {
            padding: 30px 20px;
            text-align: center;
            border-bottom: 1px solid #303030;
        }

        .logo-icon {
            width: 58px;
            height: 58px;
            background: #ff1e3a;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0 auto 15px;
            font-size: 25px;
            color: white;
        }

        .sidebar-header h3 {
            margin: 0;
            font-size: 21px;
            font-weight: 800;
            color: white;
        }

        .sidebar-header h3 span {
            color: #ff1e3a;
        }

        .sidebar-header p {
            margin-top: 5px;
            font-size: 12px;
            color: #bdbdbd;
        }

        /* MENU */

        .sidebar-nav {
            padding-top: 18px;
        }

        .sidebar-nav ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .sidebar-nav li {
            margin-bottom: 5px;
        }

        .sidebar-nav a {
            display: flex;
            align-items: center;
            gap: 15px;
            margin: 0 12px;
            padding: 14px 16px;
            text-decoration: none;
            color: #dddddd;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 600;
            transition: 0.3s;
        }

        .sidebar-nav a i {
            width: 20px;
            text-align: center;
            font-size: 16px;
        }

        .sidebar-nav a:hover {
            background: #262626;
            color: white;
        }

        .sidebar-nav a.active {
            background: #ff1e3a;
            color: white;
        }

        .logout {
            margin-top: 25px !important;
            color: #ff5367 !important;
        }

        /* CONTENIDO */

        .admin-main {
            margin-left: 245px;
            width: calc(100% - 245px);
            padding: 32px 40px;
        }

        /* HEADER */

        .admin-header {
            padding-bottom: 22px;
            border-bottom: 1px solid #e2e2e2;
            margin-bottom: 28px;
        }

        .admin-header h1 {
            margin: 0;
            font-size: 27px;
            font-weight: 800;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .admin-header h1 i {
            color: #ff1e3a;
        }

        .admin-header p {
            margin: 6px 0 0;
            color: #777;
            font-size: 13px;
        }

        /* FORMULARIO */

        .form-container {
            max-width: 1000px;
            background: white;
            border-radius: 22px;
            padding: 32px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.06);
        }

        .form-title {
            font-size: 17px;
            font-weight: 700;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .form-title i {
            color: #ff1e3a;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 22px;
        }

        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-size: 13px;
            font-weight: 700;
            color: #333;
        }

        .form-group label i {
            color: #ff1e3a;
            margin-right: 5px;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 13px 15px;
            border: 1px solid #dedede;
            border-radius: 10px;
            font-family: 'Poppins', sans-serif;
            font-size: 13px;
            outline: none;
            transition: 0.3s;
            background: #fff;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            border-color: #ff1e3a;
            box-shadow: 0 0 0 3px rgba(255,30,58,0.08);
        }

        .form-help {
            display: block;
            margin-top: 7px;
            font-size: 11px;
            color: #888;
        }

        /* SELECCIÓN DE SEDE */

        .sede-container {
            padding: 22px;
            background: #fff8f8;
            border: 1px solid #ffdadd;
            border-radius: 15px;
            margin-bottom: 25px;
        }

        .sede-container-title {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 18px;
        }

        .sede-container-title i {
            width: 42px;
            height: 42px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #ff1e3a;
            color: white;
            border-radius: 11px;
            font-size: 17px;
        }

        .sede-container-title h3 {
            margin: 0;
            font-size: 16px;
            color: #222;
        }

        .sede-container-title p {
            margin: 4px 0 0;
            font-size: 11px;
            color: #777;
        }

        .sede-seleccionada {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 12px;
            margin-top: 12px;
            border-radius: 9px;
            background: #eaf8ef;
            color: #168b45;
            font-size: 12px;
            font-weight: 600;
        }

        .sede-seleccionada i {
            font-size: 16px;
        }

        /* PREVIEW IMAGEN */

        .image-preview {
            margin-top: 15px;
        }

        .image-preview img {
            max-width: 230px;
            max-height: 150px;
            object-fit: cover;
            border-radius: 12px;
            border: 2px solid #eee;
        }

        /* BOTONES */

        .form-actions {
            display: flex;
            gap: 12px;
            margin-top: 15px;
            padding-top: 22px;
            border-top: 1px solid #eeeeee;
        }

        .btn-save,
        .btn-cancel {
            border: none;
            padding: 13px 25px;
            border-radius: 10px;
            font-family: 'Poppins', sans-serif;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            transition: 0.3s;
        }

        .btn-save {
            background: #ff1e3a;
            color: white;
        }

        .btn-save:hover {
            background: #e10f29;
            transform: translateY(-2px);
        }

        .btn-cancel {
            background: #f1f1f1;
            color: #555;
        }

        .btn-cancel:hover {
            background: #dddddd;
        }

        /* RESPONSIVE */

        @media(max-width: 768px) {

            .admin-sidebar {
                width: 75px;
            }

            .sidebar-header h3,
            .sidebar-header p,
            .sidebar-nav span {
                display: none;
            }

            .sidebar-nav a {
                justify-content: center;
                margin: 5px;
                padding: 15px;
            }

            .admin-main {
                margin-left: 75px;
                width: calc(100% - 75px);
                padding: 25px 20px;
            }

            .form-row {
                grid-template-columns: 1fr;
            }

            .form-container {
                padding: 22px;
            }

        }

        @media(max-width: 480px) {

            .admin-main {
                padding: 20px 12px;
            }

            .form-container {
                padding: 18px;
            }

            .form-actions {
                flex-direction: column;
            }

            .btn-save,
            .btn-cancel {
                text-align: center;
            }

        }

    </style>
</head>

<body>

<div class="admin-container">

    <!-- SIDEBAR -->

    <aside class="admin-sidebar">

        <div class="sidebar-header">

            <div class="logo-icon">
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
                    <a href="${pageContext.request.contextPath}/admin/sedes">
                        <i class="fas fa-building"></i>
                        <span>Sedes</span>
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
                    <a href="${pageContext.request.contextPath}/logout"
                       class="logout">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Cerrar Sesión</span>
                    </a>
                </li>

            </ul>

        </nav>

    </aside>

    <!-- CONTENIDO -->

    <main class="admin-main">

        <div class="admin-header">

            <h1>
                <i class="fas ${empty cancha.id ? 'fa-plus-circle' : 'fa-edit'}"></i>

                ${empty cancha.id ? 'Nueva Cancha' : 'Editar Cancha'}
            </h1>

            <p>
                ${empty cancha.id
                    ? 'Registra una nueva cancha deportiva en CANCHA LA 10'
                    : 'Actualiza la información de la cancha seleccionada'}
            </p>

        </div>

        <!-- FORMULARIO -->

        <div class="form-container">

            <div class="form-title">
                <i class="fas fa-futbol"></i>
                Información de la Cancha
            </div>

            <form action="${pageContext.request.contextPath}/admin/canchas/${empty cancha.id ? 'guardar' : 'actualizar'}"
                  method="post">

                <c:if test="${not empty cancha.id}">
                    <input type="hidden"
                           name="id"
                           value="${cancha.id}">
                </c:if>

                <!-- ================================= -->
                <!-- ASIGNAR SEDE -->
                <!-- ================================= -->

                <div class="sede-container">

                    <div class="sede-container-title">

                        <i class="fas fa-building"></i>

                        <div>
                            <h3>Asignación de sede</h3>
                            <p>Selecciona dónde estará ubicada esta cancha.</p>
                        </div>

                    </div>

                    <div class="form-group">

                        <label for="sedeId">
                            <i class="fas fa-map-marker-alt"></i>
                            Sede deportiva
                        </label>

                        <select name="sedeId"
                                id="sedeId"
                                required>

                            <option value="">
                                -- Selecciona una sede --
                            </option>

                            <c:forEach var="sede" items="${sedes}">

                                <option value="${sede.id}"
                                    <c:if test="${cancha.sede != null && cancha.sede.id == sede.id}">
                                        selected
                                    </c:if>>
                                    ${sede.nombre} - ${sede.direccion}
                                </option>

                            </c:forEach>

                            <!-- Conservar visualmente una sede anterior inactiva -->
                            <c:if test="${cancha.sede != null && cancha.sede.estado == 'INACTIVA'}">
                                <option value="${cancha.sede.id}" selected>
                                    ${cancha.sede.nombre} - INACTIVA
                                </option>
                            </c:if>

                        </select>

                        <span class="form-help">
                            Las nuevas canchas solo pueden asignarse a sedes activas.
                        </span>

                    </div>

                    <c:if test="${cancha.sede != null}">
                        <div class="sede-seleccionada">
                            <i class="fas fa-check-circle"></i>
                            Sede actualmente asociada:
                            ${cancha.sede.nombre}
                        </div>
                    </c:if>

                </div>

                <!-- NOMBRE Y TIPO -->

                <div class="form-row">

                    <div class="form-group">

                        <label for="nombre">
                            <i class="fas fa-tag"></i>
                            Nombre de la Cancha
                        </label>

                        <input type="text"
                               id="nombre"
                               name="nombre"
                               value="${cancha.nombre}"
                               placeholder="Ejemplo: Cancha Fútbol 7"
                               required>

                    </div>

                    <div class="form-group">

                        <label for="tipo">
                            <i class="fas fa-futbol"></i>
                            Tipo de Deporte
                        </label>

                        <select name="tipo" id="tipo" required>

                            <option value="">Seleccione un deporte</option>

                            <option value="Fútbol"
                                ${cancha.tipo == 'Fútbol' ? 'selected' : ''}>
                                Fútbol
                            </option>

                            <option value="Tenis"
                                ${cancha.tipo == 'Tenis' ? 'selected' : ''}>
                                Tenis
                            </option>

                            <option value="Básquet"
                                ${cancha.tipo == 'Básquet' ? 'selected' : ''}>
                                Básquet
                            </option>

                            <option value="Vóley"
                                ${cancha.tipo == 'Vóley' ? 'selected' : ''}>
                                Vóley
                            </option>

                            <option value="Paddle"
                                ${cancha.tipo == 'Paddle' ? 'selected' : ''}>
                                Paddle
                            </option>

                            <option value="Frontón"
                                ${cancha.tipo == 'Frontón' ? 'selected' : ''}>
                                Frontón
                            </option>

                        </select>

                    </div>

                </div>

                <!-- DESCRIPCIÓN -->

                <div class="form-group">

                    <label for="descripcion">
                        <i class="fas fa-align-left"></i>
                        Descripción
                    </label>

                    <textarea name="descripcion"
                              id="descripcion"
                              placeholder="Ingrese una breve descripción de la cancha..."
                              rows="4">${cancha.descripcion}</textarea>

                </div>

                <!-- PRECIO Y CAPACIDAD -->

                <div class="form-row">

                    <div class="form-group">

                        <label for="precioHora">
                            <i class="fas fa-money-bill-wave"></i>
                            Precio por Hora
                        </label>

                        <input type="number"
                               step="0.01"
                               min="0"
                               id="precioHora"
                               name="precioHora"
                               value="${cancha.precioHora}"
                               placeholder="Ejemplo: 50.00"
                               required>

                    </div>

                    <div class="form-group">

                        <label for="capacidad">
                            <i class="fas fa-users"></i>
                            Capacidad
                        </label>

                        <input type="number"
                               min="1"
                               id="capacidad"
                               name="capacidad"
                               value="${cancha.capacidad}"
                               placeholder="Número de personas"
                               required>

                    </div>

                </div>

                <!-- IMAGEN -->

                <div class="form-group">

                    <label for="imagenUrl">
                        <i class="fas fa-image"></i>
                        URL de la Imagen
                    </label>

                    <input type="text"
                           name="imagenUrl"
                           id="imagenUrl"
                           value="${cancha.imagenUrl}"
                           placeholder="/img/canchas/nombre.jpg">

                    <span class="form-help">
                        Puedes utilizar una ruta local o una URL de imagen.
                    </span>

                    <div class="image-preview"
                         id="imagePreview">

                        <c:if test="${not empty cancha.imagenUrl}">
                            <img src="${pageContext.request.contextPath}${cancha.imagenUrl}"
                                 alt="Vista previa de la cancha">
                        </c:if>

                    </div>

                </div>

                <!-- ESTADO -->

                <div class="form-group">

                    <label for="estado">
                        <i class="fas fa-circle"></i>
                        Estado de la Cancha
                    </label>

                    <select name="estado" id="estado">

                        <option value="DISPONIBLE"
                            ${cancha.estado == 'DISPONIBLE' || empty cancha.estado ? 'selected' : ''}>
                            Disponible
                        </option>

                        <option value="MANTENIMIENTO"
                            ${cancha.estado == 'MANTENIMIENTO' ? 'selected' : ''}>
                            Mantenimiento
                        </option>

                        <option value="RESERVADO"
                            ${cancha.estado == 'RESERVADO' ? 'selected' : ''}>
                            Reservado
                        </option>

                    </select>

                </div>

                <!-- BOTONES -->

                <div class="form-actions">

                    <button type="submit"
                            class="btn-save">

                        <i class="fas fa-save"></i>

                        ${empty cancha.id ? 'Guardar Cancha' : 'Actualizar Cancha'}

                    </button>

                    <a href="${pageContext.request.contextPath}/admin/canchas"
                       class="btn-cancel">

                        <i class="fas fa-times"></i>
                        Cancelar

                    </a>

                </div>

            </form>

        </div>

    </main>

</div>

<!-- JAVASCRIPT -->

<script>

    const imagenUrlInput =
        document.getElementById('imagenUrl');

    const imagePreview =
        document.getElementById('imagePreview');

    const contexto =
        '${pageContext.request.contextPath}';

    // Vista previa de la imagen
    imagenUrlInput.addEventListener('input', function () {

        const url = this.value.trim();

        if (!url) {
            imagePreview.innerHTML = '';
            return;
        }

        let imageSrc;

        if (url.startsWith('http://') ||
            url.startsWith('https://')) {

            imageSrc = url;

        } else if (url.startsWith('/')) {

            imageSrc = contexto + url;

        } else {

            imagePreview.innerHTML =
                '<small style="color:#c92332;">' +
                'Introduce una URL válida o una ruta que comience con /' +
                '</small>';

            return;
        }

        const imagen = document.createElement('img');

        imagen.src = imageSrc;
        imagen.alt = 'Vista previa de la cancha';

        imagen.onerror = function () {
            imagePreview.innerHTML =
                '<small style="color:#c92332;">' +
                'No se pudo cargar la imagen.' +
                '</small>';
        };

        imagePreview.innerHTML = '';
        imagePreview.appendChild(imagen);

    });

</script>

</body>
</html>
