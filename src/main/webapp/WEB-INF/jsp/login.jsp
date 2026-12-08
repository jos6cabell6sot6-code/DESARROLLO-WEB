<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CANCHA LA 10 - Iniciar Sesión</title>

    <!-- Fuente -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <!-- Iconos -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <!-- CSS General -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/styles.css">

    <style>

        /* =========================================
           FONDO PRINCIPAL
        ========================================== */

        .auth-body {
            min-height: 100vh;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Poppins', sans-serif;

            background:
                radial-gradient(circle at top right,
                    rgba(229, 50, 62, 0.18),
                    transparent 35%),
                linear-gradient(135deg, #080808, #171717);

            padding: 30px;
        }


        /* =========================================
           CONTENEDOR
        ========================================== */

        .auth-container {
            width: 100%;
            max-width: 480px;
        }


        /* =========================================
           TARJETA LOGIN
        ========================================== */

        .auth-card {

            background: #ffffff;

            border-radius: 22px;

            padding: 45px 40px;

            border-top: 5px solid #e5232e;

            box-shadow:
                0 20px 60px rgba(0, 0, 0, 0.45);

        }


        /* =========================================
           CABECERA
        ========================================== */

        .auth-header {

            text-align: center;

            margin-bottom: 30px;

        }


        .auth-header .logo-icon {

            width: 62px;
            height: 62px;

            display: flex;

            align-items: center;
            justify-content: center;

            margin: 0 auto 15px;

            border-radius: 18px;

            background: #fff0f1;

            color: #e5232e;

            font-size: 30px;

        }


        .auth-header h1 {

            margin: 0;

            font-size: 32px;

            font-weight: 800;

            color: #151515;

        }


        .auth-header h1 span {

            color: #e5232e;

        }


        .auth-header p {

            margin-top: 8px;

            color: #777;

            font-size: 14px;

        }


        /* =========================================
           ALERTAS
        ========================================== */

        .alert {

            padding: 13px 15px;

            border-radius: 10px;

            margin-bottom: 20px;

            text-align: center;

            font-size: 14px;

        }


        .alert-error {

            background: #fff0f0;

            border: 1px solid #ffb6b6;

            color: #c9202b;

        }


        .alert-success {

            background: #effcf3;

            border: 1px solid #9de0b1;

            color: #18883c;

        }


        /* =========================================
           CAMPOS
        ========================================== */

        .form-group {

            margin-bottom: 18px;

        }


        .form-group label {

            display: block;

            margin-bottom: 8px;

            color: #333;

            font-size: 14px;

            font-weight: 600;

        }


        .input-container {

            position: relative;

        }


        .input-container i {

            position: absolute;

            left: 16px;

            top: 50%;

            transform: translateY(-50%);

            color: #e5232e;

        }


        .form-group input {

            width: 100%;

            box-sizing: border-box;

            padding: 14px 15px 14px 45px;

            border-radius: 10px;

            border: 1px solid #d7d7d7;

            background: #fafafa;

            color: #222;

            font-family: 'Poppins', sans-serif;

            font-size: 14px;

            transition: 0.3s;

        }


        .form-group input:focus {

            outline: none;

            border-color: #e5232e;

            background: #ffffff;

            box-shadow: 0 0 0 3px rgba(229, 35, 46, 0.10);

        }


        /* =========================================
           BOTÓN
        ========================================== */

        .btn-login {

            width: 100%;

            border: none;

            padding: 15px;

            border-radius: 10px;

            background: #e5232e;

            color: #ffffff;

            font-family: 'Poppins', sans-serif;

            font-size: 15px;

            font-weight: 700;

            cursor: pointer;

            margin-top: 8px;

            transition: 0.3s;

        }


        .btn-login:hover {

            background: #c91925;

            transform: translateY(-2px);

            box-shadow:
                0 8px 20px rgba(229, 35, 46, 0.30);

        }


        /* =========================================
           PIE
        ========================================== */

        .auth-footer {

            text-align: center;

            margin-top: 25px;

            padding-top: 20px;

            border-top: 1px solid #e5e5e5;

        }


        .auth-footer p {

            margin: 8px 0;

            color: #666;

            font-size: 13px;

        }


        .auth-footer a {

            color: #e5232e;

            font-weight: 600;

            text-decoration: none;

        }


        .auth-footer a:hover {

            text-decoration: underline;

        }


        /* =========================================
           RESPONSIVE
        ========================================== */

        @media (max-width: 600px) {

            .auth-body {

                padding: 15px;

            }

            .auth-card {

                padding: 35px 25px;

            }

            .auth-header h1 {

                font-size: 26px;

            }

        }

    </style>

</head>


<body class="auth-body">

<div class="auth-container">

    <div class="auth-card">


        <!-- CABECERA -->

        <div class="auth-header">

            <div class="logo-icon">

                <i class="fas fa-futbol"></i>

            </div>

            <h1>CANCHA <span>LA 10</span></h1>

            <p>Inicia sesión y disfruta de tu deporte favorito</p>

        </div>


        <!-- ALERTA DE ERROR -->

        <c:if test="${param.error != null}">

            <div class="alert alert-error">

                <i class="fas fa-exclamation-circle"></i>

                Usuario o contraseña incorrectos

            </div>

        </c:if>


        <!-- ALERTA DE LOGOUT -->

        <c:if test="${param.logout != null}">

            <div class="alert alert-success">

                <i class="fas fa-check-circle"></i>

                Has cerrado sesión exitosamente

            </div>

        </c:if>


        <!-- FORMULARIO -->

        <form action="${pageContext.request.contextPath}/login" method="post">


            <!-- USUARIO -->

            <div class="form-group">

                <label>DNI o Correo electrónico</label>

                <div class="input-container">

                    <i class="fas fa-user"></i>

                    <input
                        type="text"
                        name="username"
                        placeholder="Ingresa tu DNI o correo"
                        required
                        autofocus>

                </div>

            </div>


            <!-- CONTRASEÑA -->

            <div class="form-group">

                <label>Contraseña</label>

                <div class="input-container">

                    <i class="fas fa-lock"></i>

                    <input
                        type="password"
                        name="password"
                        placeholder="Ingresa tu contraseña"
                        required>

                </div>

            </div>


            <!-- BOTÓN -->

            <button type="submit" class="btn-login">

                Iniciar Sesión

                <i class="fas fa-arrow-right"></i>

            </button>


        </form>


        <!-- PIE -->

        <div class="auth-footer">

            <p>

                ¿No tienes una cuenta?

                <a href="${pageContext.request.contextPath}/registro">

                    Regístrate aquí

                </a>

            </p>


            <p>

                <a href="${pageContext.request.contextPath}/recuperar-password">

                    <i class="fas fa-key"></i>

                    ¿Olvidaste tu contraseña?

                </a>

            </p>

        </div>


    </div>

</div>

</body>

</html>