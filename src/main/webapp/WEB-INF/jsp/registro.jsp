<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CANCHA LA 10 - Registro de Usuario</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    <style>
        
/* ==========================================
   CANCHA LA 10 - REGISTRO DE USUARIO
   ========================================== */

.auth-body {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 35px 18px;
    font-family: 'Poppins', 'Segoe UI', sans-serif;
    color: #171717;
    background:
        linear-gradient(rgba(15, 15, 15, .83), rgba(15, 15, 15, .92)),
        url('../img/canchas/banner.jpg') center / cover fixed no-repeat,
        #202020;
}

.auth-container {
    width: 100%;
    max-width: 760px;
    margin: auto;
}

.auth-card {
    background: #ffffff;
    border: 1px solid #e5e7eb;
    border-top: 5px solid #e5232e;
    border-radius: 16px;
    padding: clamp(22px, 5vw, 42px);
    box-shadow: 0 20px 60px rgba(0, 0, 0, .3);
    animation: registroEntrada .45s ease both;
}

.auth-header {
    text-align: center;
    margin-bottom: 28px;
}

.auth-header .logo-icon {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 65px;
    height: 65px;
    margin-bottom: 10px;
    border-radius: 16px;
    background: #fff0f0;
    color: #e5232e;
    font-size: 2rem;
}

.auth-header h1 {
    color: #171717;
    font-size: clamp(1.8rem, 5vw, 2.5rem);
    font-weight: 800;
    letter-spacing: -1px;
    line-height: 1.3;
}

.auth-header h1 span {
    color: #e5232e;
}

.auth-header p {
    margin-top: 8px;
    color: #656565;
    font-size: .98rem;
}

/* FORMULARIO */

.auth-card .form-row {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 0 18px;
}

.auth-card .form-group {
    margin-bottom: 19px;
}

.auth-card .form-group label {
    display: block;
    margin-bottom: 7px;
    color: #292929;
    font-size: .91rem;
    font-weight: 600;
}

.auth-card .form-group label i {
    color: #e5232e;
    margin-right: 5px;
}

.auth-card .form-group input,
.auth-card .form-group select {
    display: block;
    width: 100%;
    min-height: 47px;
    padding: 11px 13px;
    border: 1px solid #d1d5db;
    border-radius: 8px;
    background: #ffffff;
    color: #171717;
    font-family: inherit;
    font-size: .95rem;
    transition: border-color .2s, box-shadow .2s;
}

.auth-card .form-group input::placeholder {
    color: #9ca3af;
}

.auth-card .form-group input:focus,
.auth-card .form-group select:focus {
    outline: none;
    border-color: #e5232e;
    box-shadow: 0 0 0 3px rgba(229, 35, 46, .12);
}

.input-with-button {
    display: flex;
    align-items: stretch;
    gap: 9px;
}

.auth-card .input-with-button input {
    flex: 1;
    min-width: 0;
}

.btn-consultar {
    flex-shrink: 0;
    padding: 0 17px;
    border: 1px solid #e5232e;
    border-radius: 8px;
    background: #e5232e;
    color: #ffffff;
    font-family: inherit;
    font-weight: 700;
    cursor: pointer;
    transition: background .2s;
}

.btn-consultar:hover {
    background: #bd1722;
}

/* BOTÓN DE REGISTRO */

.btn-login {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    width: 100%;
    min-height: 50px;
    margin-top: 12px;
    padding: 13px 20px;
    border: none;
    border-radius: 8px;
    background: #e5232e;
    color: #ffffff;
    font-family: inherit;
    font-size: 1rem;
    font-weight: 700;
    cursor: pointer;
    transition: background .2s, transform .2s;
}

.btn-login:hover {
    background: #bd1722;
    transform: translateY(-1px);
}

/* MENSAJES */

.auth-card .alert {
    padding: 12px 15px;
    border-radius: 8px;
    margin-bottom: 18px;
    text-align: left;
    font-size: .92rem;
}

.auth-card .alert-error {
    background: #fff0f0;
    border: 1px solid #f3b4b8;
    color: #a91f2a;
}

.auth-card .alert-success {
    background: #eaf8ef;
    border: 1px solid #a8dfb8;
    color: #176b38;
}

/* ENLACE A INICIAR SESIÓN */

.auth-footer {
    text-align: center;
    margin-top: 23px;
    padding-top: 20px;
    border-top: 1px solid #e5e7eb;
}

.auth-footer p {
    color: #555555;
    font-size: .92rem;
}

.auth-footer a {
    color: #d91f2a;
    font-weight: 700;
    text-decoration: none;
}

.auth-footer a:hover {
    text-decoration: underline;
}

@keyframes registroEntrada {
    from {
        opacity: 0;
        transform: translateY(12px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* ADAPTACIÓN A CELULARES */

@media (max-width: 600px) {
    .auth-body {
        padding: 18px 12px;
        background-attachment: scroll;
    }

    .auth-card {
        padding: 23px 18px;
        border-radius: 12px;
    }

    .auth-card .form-row {
        grid-template-columns: 1fr;
        gap: 0;
    }

    .auth-header {
        margin-bottom: 23px;
    }

    .auth-header .logo-icon {
        width: 55px;
        height: 55px;
        font-size: 1.7rem;
    }

    .auth-card .form-group {
        margin-bottom: 15px;
    }

    .btn-consultar {
        padding: 0 12px;
        font-size: .84rem;
    }
}

    </style>
</head>
<body class="auth-body">

<div class="auth-container">
    <div class="auth-card">
        <div class="auth-header">
            <i class="fas fa-futbol logo-icon"></i>
            <h1>CANCHA <span>LA 10</span></h1>
            <p>Crea tu cuenta y comienza a reservar</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/registrar" method="post">
            <div class="form-group">
                <label><i class="fas fa-qrcode"></i> DNI</label>
                <div class="input-with-button">
                    <input type="text" name="dni" id="dniInput" placeholder="8 dígitos" maxlength="8" required>
                    <button type="button" class="btn-consultar" onclick="consultarDNI()">Consultar</button>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label><i class="fas fa-user"></i> Nombres</label>
                    <input type="text" name="nombres" id="nombresInput" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-user-tag"></i> Apellidos</label>
                    <input type="text" name="apellidos" id="apellidosInput" required>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label><i class="fas fa-envelope"></i> Email</label>
                    <input type="email" name="email" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-phone"></i> Teléfono</label>
                    <input type="tel" name="telefono" maxlength="9">
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label><i class="fas fa-lock"></i> Contraseña</label>
                    <input type="password" name="password" id="passwordInput" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-lock"></i> Confirmar Contraseña</label>
                    <input type="password" id="confirmPasswordInput" required>
                </div>
            </div>

            <!-- Mostrar selección de rol solo si hay un ADMIN logueado que está creando otro usuario -->
            <c:if test="${sessionScope.usuarioRol == 'ADMIN'}">
                <div class="form-group" style="margin-top: 1rem;">
                    <label><i class="fas fa-user-shield"></i> Asignar Rol (Solo Admin)</label>
                    <select name="rol">
                        <option value="CLIENTE">CLIENTE</option>
                        <option value="CAJERO">CAJERO</option>
                        <option value="ADMIN">ADMINISTRADOR</option>
                    </select>
                </div>
            </c:if>

            <button type="submit" class="btn-login" id="registroBtn">Registrarse <i class="fas fa-user-plus"></i></button>
        </form>

        <div class="auth-footer">
            <p>¿Ya tienes cuenta? <a href="${pageContext.request.contextPath}/login">Inicia sesión aquí</a></p>
        </div>
    </div>
</div>

<script>
function consultarDNI() {
    const dni = document.getElementById('dniInput').value;
    if (dni.length !== 8) {
        alert('Ingrese un DNI válido de 8 dígitos');
        return;
    }

    fetch('${pageContext.request.contextPath}/api/consultar-dni?dni=' + dni, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' }
    })
    .then(response => response.json())
    .then(data => {
        if (data && data.nombres) {
            document.getElementById('nombresInput').value = data.nombres || '';
            const apellidoPaterno = data.apellido_paterno || data.apellidoPaterno || '';
            const apellidoMaterno = data.apellido_materno || data.apellidoMaterno || '';
            document.getElementById('apellidosInput').value = (apellidoPaterno + ' ' + apellidoMaterno).trim();
            alert('Datos cargados correctamente');
        } else {
            alert('No se encontraron datos para este DNI');
        }
    })
    .catch(error => {
        console.error('Error:', error);
        alert('Error al consultar el DNI');
    });
}

document.getElementById('registroBtn')?.addEventListener('click', function(e) {
    const password = document.getElementById('passwordInput').value;
    const confirm = document.getElementById('confirmPasswordInput').value;
    if (password !== confirm) {
        e.preventDefault();
        alert('Las contraseñas no coinciden');
    }
});
</script>

</body>
</html>