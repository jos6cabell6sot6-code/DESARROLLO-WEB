<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="includes/header.jsp" />

<link rel="stylesheet" href="<%=request.getContextPath()%>/css/index.css">

<main>
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="hero-content">
            <h1>Reserva tu cancha<br>en <span class="highlight">un solo click</span></h1>
            <p>La plataforma líder en reserva de canchas deportivas. Encuentra, reserva y paga en minutos.</p>
            <div class="hero-buttons">
                <c:choose>
                    <c:when test="${empty pageContext.request.userPrincipal}">
                        <a href="<%=request.getContextPath()%>/registro" class="btn-primary"><i class="fas fa-user-plus"></i> Registrarse</a>
                    </c:when>
                    <c:otherwise>
                        <a href="<%=request.getContextPath()%>/mis-reservas" class="btn-primary"><i class="fas fa-calendar-check"></i> Mis Reservas</a>
                    </c:otherwise>
                </c:choose>
                <a href="<%=request.getContextPath()%>/canchas" class="btn-secondary"><i class="fas fa-search"></i> Ver Canchas</a>
            </div>
        </div>
        <div class="hero-stats">
            <div class="stat">
                <i class="fas fa-futbol"></i>
                <h3>8+</h3>
                <p>Canchas</p>
            </div>
            <div class="stat">
                <i class="fas fa-users"></i>
                <h3>500+</h3>
                <p>Clientes</p>
            </div>
            <div class="stat">
                <i class="fas fa-calendar-check"></i>
                <h3>1000+</h3>
                <p>Reservas</p>
            </div>
        </div>
    </section>

    <!-- Canchas Destacadas -->
    <section class="section-card">
        <div class="glass-card">
            <h2><i class="fas fa-star"></i> Canchas Destacadas</h2>
            <div class="canchas-grid">
                <c:forEach var="cancha" items="${canchasDestacadas}">
                    <div class="cancha-card-3d">
                        <div class="cancha-img">
                            <img src="${pageContext.request.contextPath}${cancha.imagenUrl != null ? cancha.imagenUrl : '/img/canchas/default.jpg'}" alt="${cancha.nombre}">
                        </div>
                        <div class="cancha-info">
                            <h3>${cancha.nombre}</h3>
                            <p class="cancha-tipo"><i class="fas fa-tag"></i> ${cancha.tipo}</p>
                            <p class="cancha-precio"><i class="fas fa-dollar-sign"></i> S/ ${cancha.precioHora} / hora</p>
                            <a href="<%=request.getContextPath()%>/reservas" class="btn-reservar">Reservar</a>
                        </div>
                    </div>
                </c:forEach>
                <c:if test="${empty canchasDestacadas}">
                    <p>No hay canchas disponibles</p>
                </c:if>
            </div>
        </div>
    </section>

    <!-- Próximos Eventos -->
    <section class="section-card">
        <div class="glass-card">
            <h2><i class="fas fa-calendar-alt"></i> Próximos Eventos</h2>
            <div class="eventos-grid">
                <c:forEach var="evento" items="${eventosProximos}">
                    <div class="evento-card">
                        <div class="evento-fecha">
                            <span class="dia">${evento.fechaEvento.dayOfMonth}</span>
                            <span class="mes">${evento.fechaEvento.monthValue}</span>
                        </div>
                        <div class="evento-info">
                            <h3>${evento.titulo}</h3>
                            <p>${evento.descripcion}</p>
                            <a href="<%=request.getContextPath()%>/eventos" class="btn-mas">Ver más <i class="fas fa-arrow-right"></i></a>
                        </div>
                    </div>
                </c:forEach>
                <c:if test="${empty eventosProximos}">
                    <p>No hay eventos próximos</p>
                </c:if>
            </div>
        </div>
    </section>

    <!-- Testimonios -->
    <section class="section-card">
        <div class="glass-card">
            <h2><i class="fas fa-comment-dots"></i> Lo que dicen nuestros clientes</h2>
            <div class="testimonios-grid">
                <c:forEach var="resena" items="${ultimasResenas}">
                    <div class="testimonio">
                        <div class="testimonio-estrellas">
                            <c:forEach begin="1" end="${resena.calificacion}">
                                <i class="fas fa-star"></i>
                            </c:forEach>
                            <c:forEach begin="${resena.calificacion + 1}" end="5">
                                <i class="far fa-star"></i>
                            </c:forEach>
                        </div>
                        <p class="testimonio-texto">${resena.comentario}</p>
                        <div class="testimonio-autor">
                            <i class="fas fa-user-circle"></i>
                            <span>${resena.usuario.nombres}</span>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <!-- Llamada a la acción -->
    <section class="cta-section">
        <div class="cta-content">
            <h2>¿Listo para jugar?</h2>
            <p>Reserva ahora y disfruta de las mejores canchas deportivas</p>
            <c:choose>
                <c:when test="${empty pageContext.request.userPrincipal}">
                    <a href="<%=request.getContextPath()%>/registro" class="btn-primary">Comenzar ahora <i class="fas fa-arrow-right"></i></a>
                </c:when>
                <c:otherwise>
                    <a href="<%=request.getContextPath()%>/canchas" class="btn-primary">Reservar ahora <i class="fas fa-arrow-right"></i></a>
                </c:otherwise>
            </c:choose>
        </div>
    </section>
</main>

<jsp:include page="includes/footer.jsp" />