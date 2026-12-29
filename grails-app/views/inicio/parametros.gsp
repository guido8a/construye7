<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <meta name="layout" content="main"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Parámetros</title>

%{--    <style type="text/css">--}%
%{--    :root {--}%
%{--        --brand-primary: #00485a;--}%
%{--        --brand-accent: #00a3a3;--}%
%{--        --brand-gradient: linear-gradient(135deg, #003a4a 0%, #006b7a 100%);--}%
%{--        --card-bg: #ffffff;--}%
%{--        --text-primary: #1a2b33;--}%
%{--        --text-secondary: #5a6b73;--}%
%{--        --border-soft: #e3e9ee;--}%
%{--        --radius-lg: 18px;--}%
%{--        --radius-md: 12px;--}%
%{--        --transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);--}%
%{--    }--}%

%{--    <g:if test="${janus.Parametros.findByEmpresaLike('SEP-C-GADPP')}">--}%
%{--    :root {--}%
%{--        --brand-primary: #418073;--}%
%{--        --brand-accent: #5fb8a5;--}%
%{--        --brand-gradient: linear-gradient(135deg, #317063 0%, #5fb8a5 100%);--}%
%{--    }--}%
%{--    </g:if>--}%

%{--    body {--}%
%{--        font-family: "Open Sans", "Helvetica Neue", Helvetica, Arial, sans-serif;--}%
%{--        background: #f4f7f9;--}%
%{--        color: var(--text-primary);--}%
%{--    }--}%

%{--    .params-page {--}%
%{--        max-width: 1200px;--}%
%{--        margin: 24px auto 40px;--}%
%{--        padding: 0 16px;--}%
%{--    }--}%

%{--    /* ===== HERO ===== */--}%
%{--    .params-hero {--}%
%{--        display: flex;--}%
%{--        align-items: center;--}%
%{--        gap: 16px;--}%
%{--        margin-bottom: 22px;--}%
%{--    }--}%

%{--    .params-hero .hero-icon {--}%
%{--        width: 52px;--}%
%{--        height: 52px;--}%
%{--        border-radius: 14px;--}%
%{--        background: var(--brand-gradient);--}%
%{--        display: flex;--}%
%{--        align-items: center;--}%
%{--        justify-content: center;--}%
%{--        color: #fff;--}%
%{--        box-shadow: 0 8px 20px rgba(0, 72, 90, 0.28);--}%
%{--        flex-shrink: 0;--}%
%{--    }--}%

%{--    .params-hero .hero-icon i {--}%
%{--        font-size: 26px;--}%
%{--        line-height: 1;--}%
%{--    }--}%

%{--    .params-hero h1 {--}%
%{--        margin: 0;--}%
%{--        font-size: clamp(20px, 2.4vw, 26px);--}%
%{--        font-weight: 800;--}%
%{--        letter-spacing: -0.02em;--}%
%{--        background: var(--brand-gradient);--}%
%{--        -webkit-background-clip: text;--}%
%{--        background-clip: text;--}%
%{--        -webkit-text-fill-color: transparent;--}%
%{--    }--}%

%{--    .params-hero p {--}%
%{--        margin: 2px 0 0;--}%
%{--        font-size: 13px;--}%
%{--        color: var(--text-secondary);--}%
%{--        font-weight: 500;--}%
%{--    }--}%

%{--    /* ===== TABS ===== */--}%
%{--    .params-tabs {--}%
%{--        display: flex;--}%
%{--        gap: 8px;--}%
%{--        flex-wrap: wrap;--}%
%{--        margin-bottom: 20px;--}%
%{--        padding: 6px;--}%
%{--        background: #ffffff;--}%
%{--        border-radius: 999px;--}%
%{--        box-shadow: 0 4px 14px rgba(0, 0, 0, 0.06);--}%
%{--        border: 1px solid var(--border-soft);--}%
%{--        width: fit-content;--}%
%{--        max-width: 100%;--}%
%{--        list-style: none;--}%
%{--    }--}%

%{--    .params-tabs .nav-item {--}%
%{--        list-style: none;--}%
%{--    }--}%

%{--    .params-tabs .nav-link {--}%
%{--        display: inline-flex;--}%
%{--        align-items: center;--}%
%{--        gap: 8px;--}%
%{--        padding: 10px 18px;--}%
%{--        font-size: 13.5px;--}%
%{--        font-weight: 600;--}%
%{--        color: var(--text-secondary);--}%
%{--        text-decoration: none;--}%
%{--        border-radius: 999px;--}%
%{--        transition: var(--transition);--}%
%{--        white-space: nowrap;--}%
%{--        border: none;--}%
%{--        background: transparent;--}%
%{--    }--}%

%{--    .params-tabs .nav-link i {--}%
%{--        font-size: 15px;--}%
%{--        line-height: 1;--}%
%{--    }--}%

%{--    .params-tabs .nav-link:hover {--}%
%{--        color: var(--brand-primary);--}%
%{--        background: rgba(0, 163, 163, 0.08);--}%
%{--    }--}%

%{--    .params-tabs .nav-link.active {--}%
%{--        background: var(--brand-gradient) !important;--}%
%{--        color: #fff !important;--}%
%{--        box-shadow: 0 6px 16px rgba(0, 72, 90, 0.30);--}%
%{--    }--}%

%{--    /* ===== PANEL DE SECCIÓN ===== */--}%
%{--    .params-panel {--}%
%{--        background: var(--card-bg);--}%
%{--        border-radius: var(--radius-lg);--}%
%{--        box-shadow: 0 8px 24px rgba(0, 72, 90, 0.08);--}%
%{--        border: 1px solid var(--border-soft);--}%
%{--        overflow: hidden;--}%
%{--        position: relative;--}%
%{--    }--}%

%{--    .params-panel::before {--}%
%{--        content: "";--}%
%{--        position: absolute;--}%
%{--        top: 0; left: 0; right: 0;--}%
%{--        height: 5px;--}%
%{--        background: var(--brand-gradient);--}%
%{--    }--}%

%{--    .params-panel-header {--}%
%{--        padding: 20px 24px 14px;--}%
%{--        border-bottom: 1px solid var(--border-soft);--}%
%{--        display: flex;--}%
%{--        align-items: center;--}%
%{--        gap: 10px;--}%
%{--    }--}%

%{--    .params-panel-header h3 {--}%
%{--        margin: 0;--}%
%{--        font-size: 15px;--}%
%{--        font-weight: 700;--}%
%{--        letter-spacing: 0.02em;--}%
%{--        color: var(--brand-primary);--}%
%{--    }--}%

%{--    .params-panel-header .dot {--}%
%{--        width: 8px; height: 8px;--}%
%{--        border-radius: 50%;--}%
%{--        background: var(--brand-accent);--}%
%{--        box-shadow: 0 0 0 4px rgba(0, 163, 163, 0.15);--}%
%{--    }--}%

%{--    /* ===== GRID DE ACCIONES ===== */--}%
%{--    .params-grid {--}%
%{--        display: grid;--}%
%{--        grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));--}%
%{--        gap: 14px;--}%
%{--        padding: 20px 24px 24px;--}%
%{--    }--}%

%{--    .param-card {--}%
%{--        display: flex;--}%
%{--        align-items: flex-start;--}%
%{--        gap: 12px;--}%
%{--        padding: 14px;--}%
%{--        border-radius: var(--radius-md);--}%
%{--        background: #f9fbfc;--}%
%{--        border: 1px solid var(--border-soft);--}%
%{--        text-decoration: none;--}%
%{--        color: inherit;--}%
%{--        transition: var(--transition);--}%
%{--        position: relative;--}%
%{--        overflow: hidden;--}%
%{--    }--}%

%{--    .param-card::after {--}%
%{--        content: "";--}%
%{--        position: absolute;--}%
%{--        top: 0; left: 0; bottom: 0;--}%
%{--        width: 3px;--}%
%{--        background: var(--brand-gradient);--}%
%{--        transform: scaleY(0);--}%
%{--        transform-origin: top;--}%
%{--        transition: transform 0.25s ease;--}%
%{--    }--}%

%{--    .param-card:hover,--}%
%{--    .param-card:focus-visible {--}%
%{--        background: #ffffff;--}%
%{--        border-color: rgba(0, 163, 163, 0.35);--}%
%{--        box-shadow: 0 10px 26px rgba(0, 72, 90, 0.12);--}%
%{--        transform: translateY(-2px);--}%
%{--        outline: none;--}%
%{--        text-decoration: none;--}%
%{--    }--}%

%{--    .param-card:hover::after,--}%
%{--    .param-card:focus-visible::after {--}%
%{--        transform: scaleY(1);--}%
%{--    }--}%

%{--    .param-card .icon-box {--}%
%{--        width: 42px;--}%
%{--        height: 42px;--}%
%{--        border-radius: 10px;--}%
%{--        display: flex;--}%
%{--        align-items: center;--}%
%{--        justify-content: center;--}%
%{--        color: #fff;--}%
%{--        flex-shrink: 0;--}%
%{--        transition: var(--transition);--}%
%{--        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.12);--}%
%{--    }--}%

%{--    .param-card:hover .icon-box {--}%
%{--        transform: scale(1.06) rotate(-3deg);--}%
%{--    }--}%

%{--    .param-card .icon-box i {--}%
%{--        font-size: 20px;--}%
%{--        line-height: 1;--}%
%{--    }--}%

%{--    /* Colores por sección */--}%
%{--    .icon-blue  { background: linear-gradient(135deg, #00485a, #00a3a3); }--}%
%{--    .icon-green { background: linear-gradient(135deg, #2e7d5b, #5fb87a); }--}%
%{--    .icon-amber { background: linear-gradient(135deg, #b5750a, #e0a943); }--}%
%{--    .icon-red   { background: linear-gradient(135deg, #a23a3a, #d96a6a); }--}%

%{--    .param-card .content {--}%
%{--        flex: 1;--}%
%{--        min-width: 0;--}%
%{--    }--}%

%{--    .param-card .title {--}%
%{--        font-size: 13.5px;--}%
%{--        font-weight: 700;--}%
%{--        color: var(--brand-primary);--}%
%{--        margin: 0 0 4px;--}%
%{--        line-height: 1.3;--}%
%{--    }--}%

%{--    .param-card .desc {--}%
%{--        font-size: 12.5px;--}%
%{--        line-height: 1.45;--}%
%{--        color: var(--text-secondary);--}%
%{--        margin: 0;--}%
%{--    }--}%

%{--    /* Asegura que los paneles activos se muestren */--}%
%{--    .tab-content > .tab-pane { display: none; }--}%
%{--    .tab-content > .tab-pane.active { display: block; }--}%

%{--    /* ===== RESPONSIVE ===== */--}%
%{--    @media (max-width: 768px) {--}%
%{--        .params-tabs {--}%
%{--            width: 100%;--}%
%{--            justify-content: flex-start;--}%
%{--            overflow-x: auto;--}%
%{--            border-radius: 14px;--}%
%{--            scrollbar-width: none;--}%
%{--        }--}%
%{--        .params-tabs::-webkit-scrollbar { display: none; }--}%
%{--        .params-tabs .nav-link { font-size: 13px; padding: 9px 14px; }--}%
%{--        .params-grid { grid-template-columns: 1fr; padding: 16px; }--}%
%{--        .params-panel-header { padding: 16px 16px 12px; }--}%
%{--    }--}%

%{--    @media (prefers-reduced-motion: reduce) {--}%
%{--        * { transition: none !important; animation: none !important; }--}%
%{--    }--}%
%{--    </style>--}%
</head>

<body>

<div class="tedein-page">

    <%-- ===== HERO ===== --%>
    <div class="tedein-hero">
        <div class="hero-icon" aria-hidden="true">
            <i class="bi bi-gear"></i>
        </div>
        <div>
            <h1>Parámetros del Sistema</h1>
            <p>Configuración general, obras, contratación y ejecución</p>
        </div>
    </div>

    <%-- ===== TABS (Bootstrap 5) ===== --%>
    <ul class="nav nav-pills tedein-tabs" role="tablist">
        <li class="nav-item" role="presentation">
            <a href="#generales" class="nav-link active" data-bs-toggle="tab"
               data-bs-target="#generales" role="tab"
               aria-controls="generales" aria-selected="true">
                <i class="bi bi-sliders"></i> Generales
            </a>
        </li>
        <li class="nav-item" role="presentation">
            <a href="#obras" class="nav-link" data-bs-toggle="tab"
               data-bs-target="#obras" role="tab"
               aria-controls="obras" aria-selected="false">
                <i class="bi bi-building"></i> Obras
            </a>
        </li>
        <li class="nav-item" role="presentation">
            <a href="#contratacion" class="nav-link" data-bs-toggle="tab"
               data-bs-target="#contratacion" role="tab"
               aria-controls="contratacion" aria-selected="false">
                <i class="bi bi-file-earmark-text"></i> Contratación
            </a>
        </li>
        <li class="nav-item" role="presentation">
            <a href="#ejecucion" class="nav-link" data-bs-toggle="tab"
               data-bs-target="#ejecucion" role="tab"
               aria-controls="ejecucion" aria-selected="false">
                <i class="bi bi-clipboard-check"></i> Ejecución
            </a>
        </li>
    </ul>

    <div class="tab-content">

        <%-- ============ GENERALES ============ --%>
        <div class="tab-pane fade show active" id="generales" role="tabpanel">
            <div class="tedein-panel">
                <div class="tedein-panel-header">
                    <span class="dot"></span>
                    <h3>Parámetros generales del Sistema</h3>
                </div>
                <div class="tedein-grid">

                    <a href="#" class="tedein-card" id="btnAutentificacion"
                       title="Activar/Desactivar el servicio de autentificación">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-shield-check"></i>
                        </span>
                        <div class="content">
                            <p class="title">Servicio de autentificación</p>
                            <p class="desc">Activar o desactivar el servicio de autentificación del sistema.</p>
                        </div>
                    </a>

                    <g:link class="tedein-card" controller="administracion" action="list">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-building"></i>
                        </span>
                        <div class="content">
                            <p class="title">Administración</p>
                            <p class="desc">Del GADPP, autoridad principal.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="canton" action="arbol">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-globe-americas"></i>
                        </span>
                        <div class="content">
                            <p class="title">Distribución Geográfica</p>
                            <p class="desc">División geográfica del país en cantones, parroquias y comunidades.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="tipoItem" action="list">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-box-seam"></i>
                        </span>
                        <div class="content">
                            <p class="title">Tipo de Ítem</p>
                            <p class="desc">Para diferenciar entre ítems y rubros.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="unidad" action="list">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-folder"></i>
                        </span>
                        <div class="content">
                            <p class="title">Unidades</p>
                            <p class="desc">De medida para materiales, mano de obra y equipos.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="grupo" action="list">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-grid-3x3-gap"></i>
                        </span>
                        <div class="content">
                            <p class="title">Grupos de Rubros</p>
                            <p class="desc">Para clasificar los distintos análisis de precios.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="transporte" action="list">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-truck"></i>
                        </span>
                        <div class="content">
                            <p class="title">Transporte</p>
                            <p class="desc">Para diferenciar los ítems que participan en el transporte.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="direccion" action="list">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-geo-alt"></i>
                        </span>
                        <div class="content">
                            <p class="title">Direcciones del personal</p>
                            <p class="desc">Para la organización de los usuarios.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="departamento" action="list">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-people"></i>
                        </span>
                        <div class="content">
                            <p class="title">Coordinación del personal</p>
                            <p class="desc">Para la organización de los usuarios.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="funcion" action="list">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-person"></i>
                        </span>
                        <div class="content">
                            <p class="title">Funciones del personal</p>
                            <p class="desc">Que pueden desempeñar en la construcción de la obra o en los distintos momentos de la contratación y ejecución.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="tipoTramite" action="list">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-file-earmark-text"></i>
                        </span>
                        <div class="content">
                            <p class="title">Tipo de Trámite</p>
                            <p class="desc">Para la gestión de procesos y flujo de trabajo.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="rolTramite" action="list">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-credit-card"></i>
                        </span>
                        <div class="content">
                            <p class="title">Rol de la persona en el Trámite</p>
                            <p class="desc">Quien envía, quien recibe el documento.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="diaLaborable" action="calendario">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-calendar3"></i>
                        </span>
                        <div class="content">
                            <p class="title">Días laborables</p>
                            <p class="desc">Permite definir los días laborables en un calendario anual.</p>
                        </div>
                    </g:link>

                    <a href="#" class="tedein-card" id="btnCambiarIva" title="Cambiar IVA">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-percent"></i>
                        </span>
                        <div class="content">
                            <p class="title">IVA</p>
                            <p class="desc">Permite cambiar el valor del IVA.</p>
                        </div>
                    </a>

                    <g:link class="tedein-card" controller="fabricante" action="list">
                        <span class="icon-box icon-blue" aria-hidden="true">
                            <i class="bi bi-building-gear"></i>
                        </span>
                        <div class="content">
                            <p class="title">Fabricante</p>
                            <p class="desc">Permite la administración de fabricantes.</p>
                        </div>
                    </g:link>

                </div>
            </div>
        </div>

        <%-- ============ OBRAS ============ --%>
        <div class="tab-pane" id="obras" role="tabpanel">
            <div class="tedein-panel">
                <div class="tedein-panel-header">
                    <span class="dot"></span>
                    <h3>Parámetros de obras</h3>
                </div>
                <div class="tedein-grid">

                    <g:link class="tedein-card" controller="costo" action="arbol">
                        <span class="icon-box icon-green" aria-hidden="true">
                            <i class="bi bi-diagram-3"></i>
                        </span>
                        <div class="content">
                            <p class="title">Esquema de costos</p>
                            <p class="desc">A ejecutarse en un proyecto.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="tipoObra" action="list">
                        <span class="icon-box icon-green" aria-hidden="true">
                            <i class="bi bi-building"></i>
                        </span>
                        <div class="content">
                            <p class="title">Tipo de Obras</p>
                            <p class="desc">A ejecutarse en un proyecto.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="claseObra" action="list">
                        <span class="icon-box icon-green" aria-hidden="true">
                            <i class="bi bi-buildings"></i>
                        </span>
                        <div class="content">
                            <p class="title">Clase de Obra</p>
                            <p class="desc">Para distinguir entre varias clases de obra civiles y viales.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="estadoObra" action="list">
                        <span class="icon-box icon-green" aria-hidden="true">
                            <i class="bi bi-check2-circle"></i>
                        </span>
                        <div class="content">
                            <p class="title">Estado de la Obra</p>
                            <p class="desc">Distingue las fases de contratación y ejecución de la obra.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="programacion" action="list">
                        <span class="icon-box icon-green" aria-hidden="true">
                            <i class="bi bi-calendar-range"></i>
                        </span>
                        <div class="content">
                            <p class="title">Programa</p>
                            <p class="desc">Del cual forma parte una obra.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="auxiliar" action="textosFijos">
                        <span class="icon-box icon-green" aria-hidden="true">
                            <i class="bi bi-type"></i>
                        </span>
                        <div class="content">
                            <p class="title">Textos fijos</p>
                            <p class="desc">Para la generación de los documentos precontractuales.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="tipoFormulaPolinomica" action="list">
                        <span class="icon-box icon-green" aria-hidden="true">
                            <i class="bi bi-graph-up"></i>
                        </span>
                        <div class="content">
                            <p class="title">Tipo de fórmula polinómica</p>
                            <p class="desc">De reajuste de precios que puede tener un contrato.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="inicio" action="variables">
                        <span class="icon-box icon-green" aria-hidden="true">
                            <i class="bi bi-bar-chart"></i>
                        </span>
                        <div class="content">
                            <p class="title">Valores de costos indirectos</p>
                            <p class="desc">Valores por defecto que se usan en las obras.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="anio" action="list">
                        <span class="icon-box icon-green" aria-hidden="true">
                            <i class="bi bi-calendar-plus"></i>
                        </span>
                        <div class="content">
                            <p class="title">Ingreso de Años</p>
                            <p class="desc">Para el registro de periodos de los índices.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="valoresAnuales" action="list">
                        <span class="icon-box icon-green" aria-hidden="true">
                            <i class="bi bi-bar-chart-line"></i>
                        </span>
                        <div class="content">
                            <p class="title">Valores Anuales</p>
                            <p class="desc">Registro de valores anuales.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="tipoLista" action="list">
                        <span class="icon-box icon-green" aria-hidden="true">
                            <i class="bi bi-list-ul"></i>
                        </span>
                        <div class="content">
                            <p class="title">Tipo de Listas de precios</p>
                            <p class="desc">Clasificación de listas de precios.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="numero" action="list">
                        <span class="icon-box icon-green" aria-hidden="true">
                            <i class="bi bi-123"></i>
                        </span>
                        <div class="content">
                            <p class="title">Numeración</p>
                            <p class="desc">Configuración de numeración.</p>
                        </div>
                    </g:link>

                </div>
            </div>
        </div>

        <%-- ============ CONTRATACIÓN ============ --%>
        <div class="tab-pane" id="contratacion" role="tabpanel">
            <div class="tedein-panel">
                <div class="tedein-panel-header">
                    <span class="dot"></span>
                    <h3>Parámetros de contratación</h3>
                </div>
                <div class="tedein-grid">

                    <g:link class="tedein-card" controller="tipoContrato" action="list">
                        <span class="icon-box icon-amber" aria-hidden="true">
                            <i class="bi bi-file-earmark-text"></i>
                        </span>
                        <div class="content">
                            <p class="title">Tipo de Contrato</p>
                            <p class="desc">Que puede registrarse en el sistema para la ejecución de una obra.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="tipoGarantia" action="list">
                        <span class="icon-box icon-amber" aria-hidden="true">
                            <i class="bi bi-shield-check"></i>
                        </span>
                        <div class="content">
                            <p class="title">Tipo de Garantía</p>
                            <p class="desc">Que se puede recibir en un contrato.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="tipoConcurso" action="list">
                        <span class="icon-box icon-amber" aria-hidden="true">
                            <i class="bi bi-trophy"></i>
                        </span>
                        <div class="content">
                            <p class="title">Tipo de Concurso</p>
                            <p class="desc">Clasificación de los concursos del sistema.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="tipoDocumentoGarantia" action="list">
                        <span class="icon-box icon-amber" aria-hidden="true">
                            <i class="bi bi-file-earmark-lock"></i>
                        </span>
                        <div class="content">
                            <p class="title">Tipo de documento de garantía</p>
                            <p class="desc">Que se puede recibir para garantizar las distintas estipulaciones de un contrato.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="estadoGarantia" action="list">
                        <span class="icon-box icon-amber" aria-hidden="true">
                            <i class="bi bi-clock-history"></i>
                        </span>
                        <div class="content">
                            <p class="title">Estado de la garantía</p>
                            <p class="desc">Que emite la garantía.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="aseguradora" action="list">
                        <span class="icon-box icon-amber" aria-hidden="true">
                            <i class="bi bi-bank"></i>
                        </span>
                        <div class="content">
                            <p class="title">Aseguradora</p>
                            <p class="desc">O institución bancaria que emite la garantía.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="unidadIncop" action="list">
                        <span class="icon-box icon-amber" aria-hidden="true">
                            <i class="bi bi-rulers"></i>
                        </span>
                        <div class="content">
                            <p class="title">Unidad del Ítem</p>
                            <p class="desc">Unidades que se emplean en el INCOP.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="tipoProcedimiento" action="list">
                        <span class="icon-box icon-amber" aria-hidden="true">
                            <i class="bi bi-list-ol"></i>
                        </span>
                        <div class="content">
                            <p class="title">Tipo de Procedimiento</p>
                            <p class="desc">De contratación, se diferencian según el monto a contratar.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="tipoCompra" action="list">
                        <span class="icon-box icon-amber" aria-hidden="true">
                            <i class="bi bi-cart"></i>
                        </span>
                        <div class="content">
                            <p class="title">Tipo de Compra</p>
                            <p class="desc">Bien, obra o servicio a adquirir.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="fuenteFinanciamiento" action="list">
                        <span class="icon-box icon-amber" aria-hidden="true">
                            <i class="bi bi-cash-coin"></i>
                        </span>
                        <div class="content">
                            <p class="title">Fuente de financiamiento</p>
                            <p class="desc">Entidad que financia la adquisición o construcción.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="especialidadProveedor" action="list">
                        <span class="icon-box icon-amber" aria-hidden="true">
                            <i class="bi bi-person-badge"></i>
                        </span>
                        <div class="content">
                            <p class="title">Especialidad del Proveedor o Contratista</p>
                            <p class="desc">Experiencia o especialidad en los servicios que presta.</p>
                        </div>
                    </g:link>

                </div>
            </div>
        </div>

        <%-- ============ EJECUCIÓN ============ --%>
        <div class="tab-pane" id="ejecucion" role="tabpanel">
            <div class="tedein-panel">
                <div class="tedein-panel-header">
                    <span class="dot"></span>
                    <h3>Parámetros de ejecución</h3>
                </div>
                <div class="tedein-grid">

                    <g:link class="tedein-card" controller="tipoMulta" action="list">
                        <span class="icon-box icon-red" aria-hidden="true">
                            <i class="bi bi-exclamation-triangle"></i>
                        </span>
                        <div class="content">
                            <p class="title">Tipo de multa de la planilla</p>
                            <p class="desc">Que puede tener dentro del proceso de ejecución de la obra.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="tipoPlanilla" action="list">
                        <span class="icon-box icon-red" aria-hidden="true">
                            <i class="bi bi-file-earmark-spreadsheet"></i>
                        </span>
                        <div class="content">
                            <p class="title">Tipo de planilla</p>
                            <p class="desc">Que puede tener el proceso de ejecución de la obra: anticipo, liquidación, avance de obra, reajuste, etc.</p>
                        </div>
                    </g:link>

                    <g:link class="tedein-card" controller="codigoComprasPublicas" action="list">
                        <span class="icon-box icon-red" aria-hidden="true">
                            <i class="bi bi-upc-scan"></i>
                        </span>
                        <div class="content">
                            <p class="title">Código de Compras Públicas</p>
                            <p class="desc">Código de compras públicas.</p>
                        </div>
                    </g:link>

                </div>
            </div>
        </div>

    </div>
</div>

<script type="text/javascript" >

    $("#btnAutentificacion").click(function () {
        $.ajax({
            type    : "POST",
            url: "${createLink(action:'verificarServicio_ajax')}",
            success : function (msg) {
                var b = bootbox.dialog({
                    id      : "dlgVS",
                    title   : "Alerta",
                    message : msg,
                    buttons : {
                        cancelar : {
                            label     : "Cancelar",
                            className : "btn-primary",
                            callback  : function () {
                            }
                        },
                        guardar  : {
                            id        : "btnSave",
                            label     : "<i class='bi bi-check-square'></i> Aceptar",
                            className : "btn-success",
                            callback  : function () {
                                return activarServicio();
                            } //callback
                        } //guardar
                    } //buttons
                }); //dialog
            } //success
        }); //ajax
    });

    function activarServicio(){
        var dialog = cargarLoader("Guardando...");
        $.ajax({
            type    : "POST",
            url: "${createLink(action:'guardarServicio_ajax')}",
            data    : {},
            success : function (msg) {
                cerrarLoader(dialog)
                var parts = msg.split("_");
                if(parts[0] === 'ok'){
                    resultado(parts[1], "success");
                }else{
                    resultado(parts[1], "error");
                    return false;
                }
            }
        });
    }

</script>



