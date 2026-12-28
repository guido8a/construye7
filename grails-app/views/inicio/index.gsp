<%@ page contentType="text/html;charset=UTF-8" %>
<html xmlns="http://www.w3.org/1999/html">
<head>
    <title>${empr.empresa}</title>
    <meta name="layout" content="main"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>

    <style type="text/css">
    :root {
        --brand-primary: #00485a;
        --brand-accent: #00a3a3;
        --brand-gradient: linear-gradient(135deg, #00485a 0%, #00a3a3 100%);
        --card-bg: rgba(255, 255, 255, 0.96);
        --card-shadow: 0 8px 24px rgba(0, 72, 90, 0.12);
        --card-shadow-hover: 0 16px 40px rgba(0, 72, 90, 0.22);
        --text-primary: #1a2b33;
        --text-secondary: #5a6b73;
        --radius-lg: 18px;
        --radius-md: 12px;
        --transition: all 0.28s cubic-bezier(0.4, 0, 0.2, 1);
    }

    <g:if test="${janus.Parametros.findByEmpresaLike('SEP-C-GADPP')}">
    :root {
        --brand-primary: #418073;
        --brand-accent: #5fb8a5;
        --brand-gradient: linear-gradient(135deg, #317063 0%, #5fb8a5 100%);
        --card-shadow: 0 8px 24px rgba(49, 112, 99, 0.14);
        --card-shadow-hover: 0 16px 40px rgba(49, 112, 99, 0.26);
    }
    </g:if>

    @page {
        size: 8.5in 11in;
        margin: 0.25in;
    }

    body {
        font-family: "Open Sans", "Helvetica Neue", Helvetica, Arial, sans-serif;
        background: #f4f7f9;
        color: var(--text-primary);
        margin: 0;
    }

    /* ====== HERO / TÍTULO ====== */
    .hero {
        text-align: center;
        padding: 40px 16px 8px;
        margin-top: 0;   /* ← antes era 60px */
    }

    .hero h1 {
        font-size: clamp(22px, 3.2vw, 32px);
        font-weight: 800;
        letter-spacing: -0.02em;
        margin: 0;
        background: var(--brand-gradient);
        -webkit-background-clip: text;
        background-clip: text;
        -webkit-text-fill-color: transparent;
        text-shadow: 0 1px 0 rgba(0, 0, 0, 0.04);
    }

    .hero .subtitle {
        margin-top: 8px;
        font-size: 14px;
        color: var(--text-secondary);
        font-weight: 500;
    }

    /* ====== CONTENEDOR PRINCIPAL ====== */
    .dashboard {
        max-width: 1120px;
        margin: 24px auto 0;
        padding: 28px;
        background: var(--brand-gradient);
        border-radius: var(--radius-lg);
        box-shadow: 0 20px 50px rgba(0, 0, 0, 0.18);
        position: relative;
        overflow: hidden;
    }

    /* Patrón decorativo sutil */
    .dashboard::before {
        content: "";
        position: absolute;
        inset: 0;
        background-image:
                radial-gradient(circle at 20% 20%, rgba(255,255,255,0.08) 0%, transparent 40%),
                radial-gradient(circle at 80% 80%, rgba(255,255,255,0.06) 0%, transparent 45%);
        pointer-events: none;
    }

    .grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
        gap: 18px;
        position: relative;
        z-index: 1;
    }

    /* ====== TARJETAS ====== */
    .card {
        display: flex;
        flex-direction: column;
        background: var(--card-bg);
        border-radius: var(--radius-md);
        padding: 20px 18px 18px;
        text-decoration: none;
        color: inherit;
        box-shadow: var(--card-shadow);
        transition: var(--transition);
        border: 1px solid rgba(255, 255, 255, 0.5);
        position: relative;
        overflow: hidden;
        min-height: 240px;
    }

    .card::after {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        height: 4px;
        background: var(--brand-gradient);
        transform: scaleX(0);
        transform-origin: left;
        transition: transform 0.3s ease;
    }

    .card:hover,
    .card:focus-visible {
        transform: translateY(-6px);
        box-shadow: var(--card-shadow-hover);
        outline: none;
    }

    .card:hover::after,
    .card:focus-visible::after {
        transform: scaleX(1);
    }

    .card:focus-visible {
        box-shadow: var(--card-shadow-hover), 0 0 0 3px var(--brand-accent);
    }

    .card.disabled {
        opacity: 0.65;
        cursor: default;
        pointer-events: none;
        filter: grayscale(0.4);
    }

    /* Icono */
    .card-icon {
        width: 60px;
        height: 60px;
        display: flex;
        align-items: center;
        justify-content: center;
        background: var(--brand-gradient);
        border-radius: 14px;
        margin-bottom: 14px;
        color: #fff;
        box-shadow: 0 6px 14px rgba(0, 72, 90, 0.25);
        transition: var(--transition);
    }

    .card:hover .card-icon {
        transform: scale(1.08) rotate(-3deg);
    }

    .card-icon svg {
        width: 30px;
        height: 30px;
        stroke: currentColor;
        fill: none;
        stroke-width: 1.9;
        stroke-linecap: round;
        stroke-linejoin: round;
    }

    /* Título de tarjeta */
    .card-title {
        font-size: 15px;
        font-weight: 700;
        color: var(--brand-primary);
        margin: 0 0 8px;
        line-height: 1.3;
    }

    /* Descripción */
    .card-desc {
        font-size: 13px;
        line-height: 1.5;
        color: var(--text-secondary);
        margin: 0;
        flex-grow: 1;
    }

    /* Lista de manuales */
    .manual-list {
        display: flex;
        flex-wrap: wrap;
        gap: 6px;
        margin-top: 8px;
    }

    .manual-list a {
        display: inline-block;
        font-size: 11.5px;
        font-weight: 600;
        padding: 5px 10px;
        border-radius: 999px;
        background: rgba(0, 72, 90, 0.08);
        color: var(--brand-primary);
        text-decoration: none;
        transition: var(--transition);
        border: 1px solid rgba(0, 72, 90, 0.12);
    }

    .manual-list a:hover {
        background: var(--brand-gradient);
        color: #fff;
        transform: translateY(-1px);
        box-shadow: 0 4px 10px rgba(0, 72, 90, 0.2);
    }

    /* ====== FOOTER ====== */
    .footer {
        text-align: center;
        color: rgba(255, 255, 255, 0.85);
        font-size: 12px;
        padding: 16px 0 4px;
        position: relative;
        z-index: 1;
        letter-spacing: 0.02em;
    }

    /* ====== RESPONSIVE ====== */
    @media (max-width: 640px) {
        .dashboard {
            margin: 16px 10px;
            padding: 18px;
            border-radius: 14px;
        }
        .grid {
            grid-template-columns: 1fr;
            gap: 14px;
        }
        .card {
            min-height: auto;
            flex-direction: row;
            align-items: flex-start;
            gap: 14px;
            padding: 16px;
        }
        .card-icon {
            margin-bottom: 0;
            flex-shrink: 0;
            width: 50px;
            height: 50px;
        }
        .card-content {
            flex: 1;
        }
        .hero {
            margin-top: 30px;
        }
    }

    @media (prefers-reduced-motion: reduce) {
        * {
            transition: none !important;
            animation: none !important;
        }
    }
    </style>
</head>

<body>

<header class="hero">
    <h1><elm:poneHtml textoHtml="${empr.nombre}"/></h1>
    <p class="subtitle">Sistema de Gestión de Obras y Contratación Pública</p>
</header>

<main class="dashboard">
<div class="grid">

<%-- ===== PRECIOS Y APU ===== --%>
    <g:if test="${prms.contains('3. Rubros')}">
        <a href="${createLink(controller: 'rubro', action: 'rubroPrincipal')}"
               class="card" title="Análisis de Precios Unitarios" aria-label="Precios y análisis de precios unitarios">
    </g:if>
    <g:else>
        <div class="card disabled" aria-disabled="true">
    </g:else>
    <div class="card-icon" aria-hidden="true">
        <svg viewBox="0 0 24 24"><path d="M3 3h18v18H3z"/><path d="M8 8h8M8 12h8M8 16h5"/></svg>
    </div>
    <div class="card-content">
        <h2 class="card-title">Precios y APU</h2>
        <p class="card-desc">Registro y mantenimiento de ítems y rubros. Análisis de precios, rendimientos y listas de precios.</p>
    </div>
    <g:if test="${prms.contains('3. Rubros')}">
        </a>
    </g:if>
    <g:else>
        </div>
    </g:else>

<%-- ===== OBRAS ===== --%>
    <g:if test="${prms.contains('Registro de Obras')}">
        <a href="${createLink(controller:'obra', action: 'registroObra')}"
               class="card" title="Registro de Obras" aria-label="Registro de Obras">
    </g:if>
        <g:else>
            <div class="card disabled" aria-disabled="true">
        </g:else>
            <div class="card-icon" aria-hidden="true">
    <svg viewBox="0 0 24 24"><path d="M3 21h18M5 21V7l7-4 7 4v14M9 21v-6h6v6"/></svg>
</div>
    <div class="card-content">
        <h2 class="card-title">Obras</h2>
        <p class="card-desc">Registro de obras, georreferenciación, volúmenes de obra, variables de transporte y costos indirectos.</p>
    </div>
    <g:if test="${prms.contains('Registro de Obras')}">
        </a>
    </g:if>
    <g:else>
        </div>
    </g:else>

<%-- ===== COMPRAS PÚBLICAS / PAC ===== --%>
    <g:if test="${prms.contains('3. Concursos')}">
        <a href="${createLink(controller:'pac', action: 'registrarPac')}"
               class="card" title="Compras Públicas" aria-label="Compras Públicas">
    </g:if>
        <g:else>
            <div class="card disabled" aria-disabled="true">
        </g:else>
            <div class="card-icon" aria-hidden="true">
    <svg viewBox="0 0 24 24"><path d="M6 2h12l1 5H5l1-5zM5 7v13h14V7M9 11h6M9 15h6"/></svg>
</div>
    <div class="card-content">
        <h2 class="card-title">Compras Públicas</h2>
        <p class="card-desc">Plan anual de contrataciones, gestión de pliegos, control y seguimiento del PAC de obras.</p>
    </div>
    <g:if test="${prms.contains('3. Concursos')}">
        </a>
    </g:if>
    <g:else>
        </div>
    </g:else>

<%-- ===== CONTRATOS / EJECUCIÓN ===== --%>
    <g:if test="${prms.contains('Contratos')}">
        <a href="${createLink(controller:'contrato', action: 'verContrato')}"
               class="card" title="Contratos y Ejecución de Obras" aria-label="Contratos y Ejecución de Obras">
    </g:if>
        <g:else>
            <div class="card disabled" aria-disabled="true">
        </g:else>
            <div class="card-icon" aria-hidden="true">
    <svg viewBox="0 0 24 24"><path d="M4 4h16v16H4z"/><path d="M8 9l2 2-2 2M13 13h4"/></svg>
</div>
    <div class="card-content">
        <h2 class="card-title">Ejecución</h2>
        <p class="card-desc">Seguimiento a la ejecución de obras: inicio de obra, planillas, reajuste de precios, cronograma.</p>
    </div>
    <g:if test="${prms.contains('Contratos')}">
        </a>
    </g:if>
    <g:else>
        </div>
    </g:else>

<%-- ===== REPORTES ===== --%>
    <g:set var="puedeReportes" value="${(session.perfil.descripcion != 'Oferente') && prms.contains('Reportes')}"/>
    <g:if test="${puedeReportes}">
        <a href="${createLink(controller:'reportes', action: 'index')}"
               class="card" title="Reportes del sistema" aria-label="Reportes del sistema">
    </g:if>
        <g:else>
            <div class="card disabled" aria-disabled="true">
        </g:else>
            <div class="card-icon" aria-hidden="true">
    <svg viewBox="0 0 24 24"><path d="M4 20V10M10 20V4M16 20v-7M22 20H2"/></svg>
</div>
    <div class="card-content">
        <h2 class="card-title">Reportes</h2>
        <p class="card-desc">Formatos PDF, hoja de cálculo, texto plano y HTML. Obras, concursos, contratos, contratistas, avance de obra.</p>
    </div>
    <g:if test="${puedeReportes}">
        </a>
    </g:if>
    <g:else>
        </div>
    </g:else>

<%-- ===== MANUALES (siempre visible) ===== --%>
    <div class="card">
        <div class="card-icon" aria-hidden="true">
            <svg viewBox="0 0 24 24"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
        </div>
        <div class="card-content">
            <h2 class="card-title">Manuales del sistema</h2>
            <div class="manual-list">
                <g:link controller="descargas" action="manualIngreso" target="_blank">Ingreso</g:link>
                <g:link controller="descargas" action="manualAPU" target="_blank">APU</g:link>
                <g:link controller="descargas" action="manualObras" target="_blank">Obras</g:link>
                <g:link controller="descargas" action="manualContratos" target="_blank">Contratación</g:link>
                <g:link controller="descargas" action="manualEjec" target="_blank">Fiscalización</g:link>
                <g:link controller="descargas" action="manualOferentes" target="_blank">Oferentes</g:link>
                <g:link controller="descargas" action="manualRprt" target="_blank">Reportes</g:link>
                <g:link controller="descargas" action="manualAdmnDire" target="_blank">Adm. Directa</g:link>
                <g:link controller="descargas" action="consultorias" target="_blank">Consultoría</g:link>
            </div>
        </div>
    </div>

</div>

    <div class="footer">
        Desarrollado por TEDEIN S.A. · Versión ${message(code: 'version', default: '1.1.0x')}
    </div>
</main>

</body>
</html>