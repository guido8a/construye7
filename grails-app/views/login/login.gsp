<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <meta name="layout" content="login">
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Login · ${empr?.empresa}</title>

    <style type="text/css">
    :root {
        --brand-primary: #00485a;
        --brand-accent: #00a3a3;
        --brand-gradient: linear-gradient(135deg, #003a4a 0%, #006b7a 100%);
        --card-bg: rgba(255, 255, 255, 0.96);
        --text-primary: #1a2b33;
        --text-secondary: #5a6b73;
        --radius-lg: 22px;
        --radius-md: 14px;
        --transition: all 0.28s cubic-bezier(0.4, 0, 0.2, 1);
    }

    <g:if test="${janus.Parametros.findByEmpresaLike('SEP-C-GADPP')}">
    :root {
        --brand-primary: #418073;
        --brand-accent: #5fb8a5;
        --brand-gradient: linear-gradient(135deg, #317063 0%, #5fb8a5 100%);
    }
    </g:if>

    body {
        font-family: "Open Sans", "Helvetica Neue", Helvetica, Arial, sans-serif;
        background: #f4f7f9;
        color: var(--text-primary);
        margin: 0;
    }

    /* ===== LAYOUT SPLIT ===== */
    .login-wrapper {
        min-height: 100vh;
        width: 100vw;                 /* cubre todo el ancho */
        margin: 0;
        padding: 0;
        display: grid;
        grid-template-columns: 1.1fr 1fr;
        background: #ffffff;          /* fondo base blanco, no gris */
        position: relative;
        left: 50%;
        right: 50%;
        margin-left: -50vw;           /* truco para romper cualquier container padre */
        margin-right: -50vw;
    }

    /* Panel visual (imagen + marca) */
    .login-visual {
        position: relative;
        background: var(--brand-gradient);
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        padding: 48px 32px;
        overflow: hidden;
        color: #fff;
        min-height: 100vh;            /* altura completa */
        width: 100%;
    }
    /* Patrón decorativo */
    .login-visual::before {
        content: "";
        position: absolute;
        inset: 0;
        background-image:
                radial-gradient(circle at 18% 22%, rgba(255,255,255,0.12) 0%, transparent 42%),
                radial-gradient(circle at 82% 78%, rgba(255,255,255,0.10) 0%, transparent 46%);
        pointer-events: none;
    }

    /* Marco de imagen con efecto glass */
    .visual-frame {
        position: relative;
        z-index: 1;
        width: 100%;
        max-width: 460px;
        border-radius: var(--radius-lg);
        overflow: hidden;
        box-shadow: 0 24px 60px rgba(0, 0, 0, 0.35);
        border: 1px solid rgba(255, 255, 255, 0.25);
        background: rgba(255, 255, 255, 0.08);
        backdrop-filter: blur(4px);
    }

    .visual-frame img {
        display: block;
        width: 100%;
        height: auto;
        object-fit: cover;
    }

    .visual-caption {
        position: relative;
        z-index: 1;
        margin-top: 22px;
        text-align: center;
        max-width: 420px;
    }

    .visual-caption h2 {
        font-size: 15px;
        font-weight: 600;
        letter-spacing: 0.06em;
        text-transform: uppercase;
        opacity: 0.85;
        margin: 0 0 6px;
    }

    .visual-caption p {
        font-size: 12.5px;
        line-height: 1.5;
        opacity: 0.7;
        margin: 0;
    }

    /* Panel de contenido (títulos + botón) */
    .login-content {
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        padding: 48px 32px;
        text-align: center;
        background: #ffffff;
        position: relative;
        min-height: 100vh;            /* altura completa */
        width: 100%;
    }
    .login-content::before {
        content: "";
        position: absolute;
        top: 0; left: 0; right: 0;
        height: 5px;
        background: var(--brand-gradient);
    }

    .brand-kicker {
        font-size: 12px;
        font-weight: 700;
        letter-spacing: 0.14em;
        text-transform: uppercase;
        color: var(--brand-accent);
        margin-bottom: 10px;
    }

    .login-content h1 {
        font-size: clamp(22px, 2.6vw, 30px);
        font-weight: 800;
        letter-spacing: -0.02em;
        margin: 0 0 6px;
        background: var(--brand-gradient);
        -webkit-background-clip: text;
        background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    .login-content .subtitle {
        font-size: 14px;
        color: var(--text-secondary);
        margin: 0 0 4px;
        font-weight: 500;
        line-height: 1.45;
    }

    .badge-prod {
        display: inline-block;
        margin-top: 14px;
        padding: 6px 14px;
        border-radius: 999px;
        font-size: 11.5px;
        font-weight: 700;
        letter-spacing: 0.04em;
        color: #904040;
        background: rgba(144, 64, 64, 0.10);
        border: 1px solid rgba(144, 64, 64, 0.22);
    }

    /* Botón principal */
    .btn-ingresar {
        margin-top: 30px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        padding: 14px 38px;
        font-size: 15px;
        font-weight: 700;
        letter-spacing: 0.02em;
        color: #fff;
        border: none;
        border-radius: 999px;
        background: var(--brand-gradient);
        box-shadow: 0 10px 26px rgba(0, 72, 90, 0.30);
        cursor: pointer;
        transition: var(--transition);
    }

    .btn-ingresar:hover,
    .btn-ingresar:focus-visible {
        transform: translateY(-3px);
        box-shadow: 0 16px 36px rgba(0, 72, 90, 0.40);
        outline: none;
    }

    .btn-ingresar:active {
        transform: translateY(-1px);
    }

    .btn-ingresar svg {
        width: 18px; height: 18px;
        stroke: currentColor; fill: none;
        stroke-width: 2; stroke-linecap: round; stroke-linejoin: round;
    }

    /* Footer */
    .login-footer {
        margin-top: 40px;
        font-size: 12px;
        color: var(--text-secondary);
        letter-spacing: 0.02em;
    }

    .login-footer strong { color: var(--brand-primary); }

    /* ===== MODAL ===== */
    .modal-content {
        border: none;
        border-radius: var(--radius-lg);
        overflow: hidden;
        box-shadow: 0 24px 60px rgba(0, 0, 0, 0.25);
    }

    .modal-header {
        background: var(--brand-gradient);
        color: #fff;
        border-bottom: none;
        padding: 18px 24px;
    }

    .modal-header .modal-title {
        font-weight: 700;
        font-size: 16px;
        letter-spacing: 0.02em;
    }

    .modal-header .btn-close {
        filter: invert(1) brightness(2);
        opacity: 0.85;
    }

    .modal-body {
        padding: 24px;
        background: #fff;
    }

    .modal-body .text-info {
        font-size: 13px;
        color: var(--text-secondary) !important;
        background: rgba(0, 163, 163, 0.08);
        border-left: 3px solid var(--brand-accent);
        padding: 10px 12px;
        border-radius: 6px;
        margin-bottom: 18px;
        line-height: 1.5;
    }

    .modal-body .form-label {
        font-size: 12.5px;
        font-weight: 700;
        letter-spacing: 0.03em;
        text-transform: uppercase;
        color: var(--brand-primary);
        margin-bottom: 6px;
    }

    .modal-body .form-control {
        border-radius: 10px;
        border: 1px solid #d5dde2;
        padding: 11px 14px;
        font-size: 14px;
        transition: var(--transition);
    }

    .modal-body .form-control:focus {
        border-color: var(--brand-accent);
        box-shadow: 0 0 0 3px rgba(0, 163, 163, 0.18);
    }

    .btn-validar {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        padding: 12px;
        font-weight: 700;
        font-size: 15px;
        border: none;
        border-radius: 10px;
        background: var(--brand-gradient);
        color: #fff;
        box-shadow: 0 8px 20px rgba(0, 72, 90, 0.28);
        transition: var(--transition);
    }

    .btn-validar:hover,
    .btn-validar:focus-visible {
        transform: translateY(-2px);
        box-shadow: 0 12px 28px rgba(0, 72, 90, 0.38);
        outline: none;
    }

    .btn-validar svg {
        width: 17px; height: 17px;
        stroke: currentColor; fill: none;
        stroke-width: 2; stroke-linecap: round; stroke-linejoin: round;
    }

    /* ===== RESPONSIVE ===== */
    @media (max-width: 860px) {
        .login-wrapper {
            grid-template-columns: 1fr;
            min-height: auto;
        }
        .login-visual {
            padding: 32px 20px 24px;
            order: 2;
        }
        .login-content {
            padding: 36px 22px 28px;
            order: 1;
        }
        .visual-frame {
            max-width: 320px;
        }
    }

    @media (prefers-reduced-motion: reduce) {
        * { transition: none !important; animation: none !important; }
    }
    </style>
</head>

<body>

<div class="login-wrapper">

    <%-- ===== PANEL VISUAL CON IMAGEN ===== --%>
    <section class="login-visual">
        <div class="visual-frame">
            <asset:image src="apli/portada.jpeg" alt="Portada del sistema"/>
        </div>
        <div class="visual-caption">
            <h2>Gestión de Obras y Contratación</h2>
            <p>Precios unitarios, obras, compras públicas, contratos y reportes en una sola plataforma.</p>
        </div>
    </section>

    <%-- ===== PANEL DE CONTENIDO ===== --%>
    <section class="login-content">
        <span class="brand-kicker">${empr?.empresa}</span>
        <h1>${raw(empr?.nombre)}</h1>
        <p class="subtitle">Sistema de Gestión de Obras y Contratación Pública</p>
        <span class="badge-prod">Sistema Mejorado · Producción</span>

        <button type="button" class="btn-ingresar"
                data-bs-toggle="modal" data-bs-target="#modal-ingreso"
                aria-label="Abrir formulario de ingreso">
            <svg viewBox="0 0 24 24" aria-hidden="true">
                <path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/>
                <path d="M10 17l5-5-5-5"/>
                <path d="M15 12H3"/>
            </svg>
            Ingresar
        </button>

        <div class="login-footer">
            Desarrollado por <strong>TEDEIN S.A.</strong> · Versión ${message(code: 'version', default: '1.1.0x')}
        </div>
    </section>

</div>

<%-- ===== MODAL DE INGRESO ===== --%>
<div class="modal fade" id="modal-ingreso" tabindex="-1"
     aria-labelledby="modalIngresoLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalIngresoLabel">Ingreso al Sistema</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
            </div>

            <div class="modal-body">
%{--                <p class="text-info mb-3">--}%
%{--                    Favor ingrese al sistema con la misma contraseña que usa para ingresar al SAD-WEB.--}%
%{--                </p>--}%

                <g:form name="frmLogin" controller="login" action="authenticate" class="form-horizontal">
                    <div class="mb-3">
                        <label class="form-label" for="login">Usuario</label>
                        <input name="username" id="login" type="text"
                               class="form-control required" placeholder="Usuario"
                               required autofocus autocomplete="username">
                    </div>

                    <div class="mb-3">
                        <label class="form-label" for="pass">Contraseña</label>
                        <input name="password" id="pass" type="password"
                               class="form-control required" placeholder="Contraseña"
                               required autocomplete="current-password">
                    </div>

                    <div class="d-grid">
                        <button type="submit" class="btn-validar">
                            <svg viewBox="0 0 24 24" aria-hidden="true">
                                <rect x="3" y="11" width="18" height="11" rx="2"/>
                                <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                            </svg>
                            Validar
                        </button>
                    </div>
                </g:form>
            </div>
        </div>
    </div>
</div>

<%-- JS de la aplicación --%>
<asset:javascript src="application.js"/>

%{--<script type="text/javascript">--}%
%{--    // Reabrir el modal si el login falló (mensaje flash)--}%
%{--    <g:if test="${flash.message}">--}%
%{--    document.addEventListener('DOMContentLoaded', function () {--}%
%{--        const modalEl = document.getElementById('modal-ingreso');--}%
%{--        if (typeof bootstrap !== 'undefined' && bootstrap.Modal) {--}%
%{--            bootstrap.Modal.getOrCreateInstance(modalEl).show();--}%
%{--        }--}%
%{--    });--}%
%{--    </g:if>--}%
%{--</script>--}%

<script type="text/javascript">
    <g:if test="${flash.message}">
    (function () {
        function abrirModal() {
            var modalEl = document.getElementById('modal-ingreso');
            if (!modalEl) { return; }
            if (typeof bootstrap === 'undefined' || !bootstrap.Modal) {
                // Bootstrap aún no cargó: reintenta
                setTimeout(abrirModal, 100);
                return;
            }
            var modal = bootstrap.Modal.getOrCreateInstance(modalEl);
            modal.show();
        }
        if (document.readyState === 'loading') {
            document.addEventListener('DOMContentLoaded', abrirModal);
        } else {
            abrirModal();
        }
    })();
    </g:if>
</script>

</body>
</html>