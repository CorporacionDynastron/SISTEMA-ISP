
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!-- BARRA DE NAVEGACION MOVIL -->
<header class="stellar-mobile-header">
    <button type="button"
            id="stellarMenuToggle"
            class="stellar-menu-toggle"
            aria-label="Abrir menú"
            aria-controls="stellarSidebar"
            aria-expanded="false">
        <span></span>
        <span></span>
        <span></span>
    </button>

    <div class="stellar-mobile-brand">
        🌐 Grupo <span>Stellar</span>
    </div>
</header>

<!-- FONDO DEL MENU MOVIL -->
<div id="stellarMenuOverlay"
     class="stellar-menu-overlay"
     aria-hidden="true">
</div>

<!-- MENU LATERAL -->
<aside class="sidebar" id="stellarSidebar">

    <div class="logo">
        🌐 Grupo <span>Stellar</span>
    </div>

    <nav class="menu" aria-label="Navegación principal">

        <div class="menu-titulo">Principal</div>

        <a href="${pageContext.request.contextPath}/DashboardServlet">
            📊 Dashboard
        </a>

        <div class="menu-titulo">Gestión</div>

        <a href="${pageContext.request.contextPath}/ClienteServlet">
            👥 Clientes
        </a>

        <a href="${pageContext.request.contextPath}/PagoServlet">
            💰 Pagos
        </a>

        <a href="${pageContext.request.contextPath}/MorosidadServlet">
            🔴 Morosidad
        </a>

        <a href="${pageContext.request.contextPath}/CobranzasServlet">
            💰 Cobranzas
        </a>

        <a href="${pageContext.request.contextPath}/AvisosWhatsAppServlet">
            📱 Avisos WhatsApp
        </a>

        <a href="${pageContext.request.contextPath}/ReporteServlet">
            📈 Reportes
        </a>

        <div class="menu-titulo">Cuenta</div>

        <a href="${pageContext.request.contextPath}/LogoutServlet"
           class="logout">
            🚪 Cerrar sesión
        </a>

    </nav>

</aside>

<script>
(function () {
    const sidebar = document.getElementById('stellarSidebar');
    const toggle = document.getElementById('stellarMenuToggle');
    const overlay = document.getElementById('stellarMenuOverlay');
    const mobile = window.matchMedia('(max-width: 900px)');

    if (!sidebar || !toggle || !overlay) return;

    function setMenu(open) {
        open = open && mobile.matches;

        sidebar.classList.toggle('stellar-open', open);
        overlay.classList.toggle('stellar-open', open);
        toggle.classList.toggle('stellar-open', open);
        document.body.classList.toggle('stellar-menu-open', open);

        toggle.setAttribute('aria-expanded', String(open));
        toggle.setAttribute(
            'aria-label',
            open ? 'Cerrar menú' : 'Abrir menú'
        );

        sidebar.inert = mobile.matches && !open;
    }

    toggle.addEventListener('click', function () {
        setMenu(!sidebar.classList.contains('stellar-open'));
    });

    overlay.addEventListener('click', function () {
        setMenu(false);
        toggle.focus();
    });

    sidebar.querySelectorAll('a').forEach(function (link) {
        link.addEventListener('click', function () {
            setMenu(false);
        });
    });

    document.addEventListener('keydown', function (event) {
        if (event.key === 'Escape' &&
            sidebar.classList.contains('stellar-open')) {
            setMenu(false);
            toggle.focus();
        }
    });

    mobile.addEventListener('change', function () {
        setMenu(false);
    });

    setMenu(false);
})();
</script>
