<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cancha La 10 - Reserva de Canchas Deportivas</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="<%=contextPath%>/css/styles.css">
    
</head>
<body>

<header class="main-header">
    <div class="logo-container">
        <i class="fas fa-futbol logo-icon"></i>

        <div class="logo-text">
            <h1>CANCHA <span>LA 10</span></h1>
            <p class="slogan">Tu cancha, tu partido, tu momento</p>
        </div>
    </div>
</header>

<nav class="main-nav">
    <ul class="nav-menu">
        <li><a href="<%=contextPath%>/"><i class="fas fa-home"></i> Inicio</a></li>
        <li><a href="<%=contextPath%>/canchas"><i class="fas fa-table-tennis"></i> Canchas</a></li>
        <li><a href="<%=contextPath%>/eventos"><i class="fas fa-calendar-alt"></i> Eventos</a></li>
        <li><a href="<%=contextPath%>/galeria"><i class="fas fa-images"></i> Galería</a></li>
        <li><a href="<%=contextPath%>/precios"><i class="fas fa-tag"></i> Precios</a></li>
        <li><a href="<%=contextPath%>/contacto"><i class="fas fa-envelope"></i> Contacto</a></li>
        <c:choose>
            <c:when test="${pageContext.request.userPrincipal != null}">
                <li><a href="<%=contextPath%>/mis-reservas"><i class="fas fa-calendar-check"></i> Mis Reservas</a></li>
                <li><a href="<%=contextPath%>/perfil"><i class="fas fa-user-circle"></i> Mi Perfil</a></li>
                <c:if test="${pageContext.request.isUserInRole('ADMIN')}">
                    <li><a href="<%=contextPath%>/admin/dashboard"><i class="fas fa-user-cog"></i> Admin</a></li>
                </c:if>
                <li><a href="<%=contextPath%>/logout"><i class="fas fa-sign-out-alt"></i> Cerrar Sesión</a></li>
            </c:when>
            <c:otherwise>
                <li><a href="<%=contextPath%>/login"><i class="fas fa-user"></i> Ingresar</a></li>
                <li><a href="<%=contextPath%>/registro"><i class="fas fa-user-plus"></i> Registrarse</a></li>
            </c:otherwise>
        </c:choose>
    </ul>
</nav>