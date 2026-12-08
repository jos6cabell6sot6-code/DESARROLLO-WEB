<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer class="main-footer">
    <div class="footer-content">
        <div class="footer-col">
            <h4>SportReserve</h4>
            <p>Automatizando el deporte desde 2026</p>
            <div class="social-icons">
                <a href="#"><i class="fab fa-facebook"></i></a>
                <a href="#"><i class="fab fa-instagram"></i></a>
                <a href="#"><i class="fab fa-whatsapp"></i></a>
                <a href="#"><i class="fab fa-tiktok"></i></a>
            </div>
        </div>
        <div class="footer-col">
            <h4>Enlaces rápidos</h4>
            <ul>
                <li><a href="<%=request.getContextPath()%>/canchas">Canchas</a></li>
                <li><a href="<%=request.getContextPath()%>/eventos">Eventos</a></li>
                <li><a href="<%=request.getContextPath()%>/precios">Precios</a></li>
                <li><a href="<%=request.getContextPath()%>/contacto">Contacto</a></li>
            </ul>
        </div>
        <div class="footer-col">
            <h4>Contacto</h4>
            <p><i class="fas fa-phone"></i> +51 987 654 321</p>
            <p><i class="fas fa-envelope"></i> reservas@sportreserve.pe</p>
            <p><i class="fas fa-map-marker-alt"></i> Lima, Perú</p>
        </div>
    </div>
    <div class="footer-bottom">
        <p>&copy; 2026 SportReserve - Gestión inteligente de canchas deportivas</p>
    </div>
</footer>
<script src="<%=request.getContextPath()%>/js/main.js"></script>
</body>
</html>