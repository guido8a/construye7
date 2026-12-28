<%@ page contentType="text/html;charset=UTF-8" %>
<html xmlns="http://www.w3.org/1999/html">
<head>
    <title>${empr.empresa}</title>
    <meta name="layout" content="main"/>
    <style type="text/css">
    @page {
        size: 8.5in 11in;  /* width height */
        margin: 0.25in;
    }

    .item {
        width: 260px;
        height: 220px;
        float: left;
        margin: 4px;
        font-family: 'open sans condensed';
        border: none;

    }

    .imagen {
        width: 167px;
        height: 100px;
        margin: auto;
        margin-top: 10px;
    }

    .texto {
        width: 90%;
        height: 50px;
        padding-top: 0px;
        /*border: solid 1px black;*/
        margin: auto;
        margin: 8px;
        /*font-family: fantasy;*/
        font-family: "Open Sans", "Helvetica Neue", Helvetica, Arial, sans-serif;
        font-size: 13px;
        font-style: normal;
        /*text-align: justify;*/
    }

    .fuera {
        margin-left: 15px;
        margin-top: 20px;
        /*background-color: #317fbf; */
        background-color: rgba(255, 255, 255, 0.9);
        border: none;

    }

    .desactivado {
        color: #bbc;
    }

    .titl {
        font-family: 'open sans condensed';
        font-weight: bold;
        text-shadow: -2px 2px 1px rgba(0, 0, 0, 0.25);
    <g:if test="${janus.Parametros.findByEmpresaLike('SEP-C-GADPP')}">
    %{--<g:if test="${empr.sigla == message(code: 'ambiente2')}">--}%
        color: #418073;
    </g:if>
    <g:else>
        /*color: #6a5830;*/
        color: #00485a;
    </g:else>

        margin-top: 20px;
    }

    .bordes {
    <g:if test="${janus.Parametros.findByEmpresaLike('SEP-C-GADPP')}">
    %{--<g:if test="${empr.sigla == message(code: 'ambiente2')}">--}%
        background: #317063;
    </g:if>
    <g:else>
        background: #40525e;
    </g:else>

    }

    </style>
</head>

<body>

%{--<nav class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top" role="navigation">--}%
%{--    <div class="container-fluid">--}%

%{--        <a class="navbar-brand navbar-logo" href="${createLink(uri: '/inicio/index')}">--}%
%{--            <img src="${resource(dir: 'images/apli', file: 'logo.png')}" style="height:40px">--}%
%{--        </a>--}%

%{--        <button class="navbar-toggler" type="button"--}%
%{--                data-bs-toggle="collapse" data-bs-target="#navbarMenu"--}%
%{--                aria-controls="navbarMenu" aria-expanded="false" aria-label="Toggle navigation">--}%
%{--            <span class="navbar-toggler-icon"></span>--}%
%{--        </button>--}%

%{--        <div class="collapse navbar-collapse" id="navbarMenu">--}%
%{--            <ul class="navbar-nav me-auto mb-2 mb-lg-0">--}%
%{--                <li class="nav-item dropdown">--}%
%{--                    <a class="nav-link dropdown-toggle" href="#" role="button"--}%
%{--                       data-bs-toggle="dropdown" aria-expanded="false">--}%
%{--                        Inicio--}%
%{--                    </a>--}%
%{--                    <ul class="dropdown-menu">--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'inicio', action: 'inicio')}">Inicio</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'descargas', action: 'manualAdmnDire')}">Manual Administración Directa</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'descargas', action: 'manualAPU')}">Manual APU</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'descargas', action: 'manualContratos')}">Manual Contratación</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'descargas', action: 'manualEjec')}">Manual Ejecución</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'descargas', action: 'manualFinanciero')}">Manual Financiero</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'descargas', action: 'manualObras')}">Manual Obras</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'descargas', action: 'manualOferentes')}">Manual Oferentes</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'descargas', action: 'manualAdmnOfrt')}">Manual Oferentes GADLR</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'descargas', action: 'manualRprt')}">Manual Reportes</a></li>--}%
%{--                    </ul>--}%
%{--                </li>--}%

%{--                <li class="nav-item dropdown">--}%
%{--                    <a class="nav-link dropdown-toggle" href="#" role="button"--}%
%{--                       data-bs-toggle="dropdown" aria-expanded="false">--}%
%{--                        APU--}%
%{--                    </a>--}%
%{--                    <ul class="dropdown-menu">--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'mantenimientoItems', action: 'registro')}">1. Registro y Mant. de Items</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'mantenimientoItems', action: 'precios')}">2. Registro y Mant. de Precios</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'rubro', action: 'rubroPrincipal')}">3. Rubros</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'grupo', action: 'arbol')}">4. Grupos de Rubros</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'mantenimientoItems', action: 'vae')}">Registro y mant. del VAE</a></li>--}%
%{--                    </ul>--}%
%{--                </li>--}%

%{--                <li class="nav-item dropdown">--}%
%{--                    <a class="nav-link dropdown-toggle" href="#" role="button"--}%
%{--                       data-bs-toggle="dropdown" aria-expanded="false">--}%
%{--                        Obras--}%
%{--                    </a>--}%
%{--                    <ul class="dropdown-menu">--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'descargas', action: 'especificaciones')}">Especificaciones Generales</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'obra', action: 'registroObra')}">Registro de Obras</a></li>--}%
%{--                        <li><a class="dropdown-item" href="${createLink(controller: 'reportes', action: 'index')}">Reportes</a></li>--}%
%{--                    </ul>--}%
%{--                </li>--}%
%{--            </ul>--}%

%{--            <ul class="navbar-nav ms-auto">--}%
%{--                <li class="nav-item dropdown">--}%
%{--                    <a class="nav-link dropdown-toggle" href="#" role="button"--}%
%{--                       data-bs-toggle="dropdown" aria-expanded="false">--}%
%{--                        gochoa (APUS)--}%
%{--                    </a>--}%
%{--                    <ul class="dropdown-menu dropdown-menu-end">--}%
%{--                        <li>--}%
%{--                            <a class="dropdown-item" href="${createLink(controller: 'persona', action: 'personal')}">--}%
%{--                                <i class="fa fa-cogs"></i> Configuración--}%
%{--                            </a>--}%
%{--                        </li>--}%
%{--                        <li><hr class="dropdown-divider"></li>--}%
%{--                        <li>--}%
%{--                            <a class="dropdown-item" href="${createLink(controller: 'login', action: 'logout')}">--}%
%{--                                <i class="fa fa-power-off"></i> Salir--}%
%{--                            </a>--}%
%{--                        </li>--}%
%{--                    </ul>--}%
%{--                </li>--}%
%{--            </ul>--}%
%{--        </div>--}%
%{--    </div>--}%
%{--</nav>--}%

<div class="dialog" style="margin-top: 100px">
    <div style="text-align: center;"><h1 class="titl" style="font-size: 26px;"><elm:poneHtml textoHtml="${empr.nombre}"/></h1></div>

    <div class="body ui-corner-all bordes" style="width: 850px;position: relative;margin: auto;margin-top: 0px;height: 510px;">

        <g:if test="${prms.contains('3. Rubros')}">
            <a href="${createLink(controller: 'rubro', action: 'rubroPrincipal')}" title="Análisis de Precios Unitarios">
        </g:if>
        <div class="ui-corner-all  item fuera">
            <div class="ui-corner-all ui-widget-content item">
                <div class="imagen">
%{--                    <img src="${resource(dir: 'images', file: 'apu1.png')}" width="100%" height="100%"/>--}%
                    <asset:image src="apli/apu1.png" width="100%" height="100%"/>
                </div>

                <div class="texto"><b>Precios y análisis de precios unitarios</b>: registro y mantenimiento de
                ítems y rubros. Análisis de precios, rendimientos y listas de precios...</div>
            </div>
        </div>
        <g:if test="${prms.contains('3. Rubros')}">
            </a>
        </g:if>

        <g:if test="${prms.contains('Registro de Obras')}">
            <a href= "${createLink(controller:'obra', action: 'registroObra')}" title="Registro de Obras">
        </g:if>
        <div class="ui-corner-all item fuera">
            <div class="ui-corner-all ui-widget-content item">
                <div class="imagen">
%{--                    <img src="${resource(dir: 'images', file: 'obra100.png')}" width="100%" height="100%"/>--}%
                    <asset:image src="apli/obra100.png" width="100%" height="100%"/>
                </div>

                <div class="texto"><b>Obras</b>: registro de Obras, georeferenciación, los volúmenes de obra,
                variables de transporte y costos indirectos ...</div>
            </div>
        </div>
        <g:if test="${prms.contains('Registro de Obras')}">
            </a>
        </g:if>

        <g:if test="${prms.contains('3. Concursos')}">
            <a href= "${createLink(controller:'pac', action: 'registrarPac')}" title="Compras Públicas">
        </g:if>
        <div class="ui-corner-all item fuera">
            <div class="ui-corner-all ui-widget-content item">
                <div class="imagen">
%{--                    <img src="${resource(dir: 'images', file: 'bodega.png')}" width="100%" height="100%"/>--}%
                    <asset:image src="apli/bodega.png" width="100%" height="100%"/>
                </div>

                <div class="texto"><b>Compras Públicas</b>: plan anual de contrataciones, gestión de pliegos,
                control y seguimiento del PAC de obras...</div>
            </div>
        </div>
        <g:if test="${prms.contains('3. Concursos')}">
            </a>
        </g:if>

        <g:if test="${prms.contains('Contratos')}">
            <a href= "${createLink(controller:'contrato', action: 'verContrato')}" title="Contratos y Ejecución de Obras">
        </g:if>
        <div class="ui-corner-all  item fuera">
            <div class="ui-corner-all ui-widget-content item">
                <div class="imagen">
%{--                    <img src="${resource(dir: 'images', file: 'fiscalizar.png')}" width="100%" height="100%"/>--}%
                    <asset:image src="apli/fiscalizar.png" width="100%" height="100%"/>
                </div>

                <div class="texto"><b>Ejecución</b>: seguimiento a la ejecución de las obras: incio de obra,
                planillas, reajuste de precios, cronograma ...</div>
            </div>
        </div>
        <g:if test="${prms.contains('Contratos')}">
        </a>
        </g:if>

        <g:if test="${(session.perfil.descripcion != 'Oferente') && prms.contains('Reportes')}">
            <a href= "${createLink(controller:'reportes', action: 'index')}" title="Reportes del sistema">
        </g:if>
            <div class="ui-corner-all  item fuera">
                <div class="ui-corner-all ui-widget-content item">
                    <div class="imagen">
%{--                        <img src="${resource(dir: 'images', file: 'reporte.png')}" width="100%" height="100%"/>--}%
                        <asset:image src="apli/reporte.png" width="100%" height="100%"/>
                    </div>

                    <div class="texto"><b>Reportes</b>: formatos pdf, hoja de cálculo, texto plano y html.
                    obras, concursos, contratos, contratistas, avance de obra...</div>
                </div>
            </div>
    %{--<g:link  controller="documento" action="list" title="Documentos de los Proyectos">--}%
           <g:if test="${(session.perfil.descripcion != 'Oferente') && prms.contains('Reportes')}">
             </a>
           </g:if>

            <div class="ui-corner-all  item fuera">

            <div class="ui-corner-all ui-widget-content item">
                <div class="imagen">
%{--                    <img src="${resource(dir: 'images', file: 'manuales1.png')}" width="100%" height="100%" title="Manuales del sistema"/>--}%
                    <asset:image src="apli/manuales1.png" width="100%" height="100%"/>
                </div>

                <div class="texto"><b>Manuales del sistema:</b>
                    <g:link controller="descargas" action="manualIngreso" target="_blank">Ingreso al Sistema</g:link>,
                    <g:link controller="descargas" action="manualAPU" target="_blank">Análisis de Precios Unitarios</g:link>,
                    <g:link controller="descargas" action="manualObras" target="_blank">Obras</g:link>,
                    <g:link controller="descargas" action="manualContratos" target="_blank">Contratación</g:link>,
                    <g:link controller="descargas" action="manualEjec" target="_blank">Fiscalización</g:link>,
                    <g:link controller="descargas" action="manualOferentes" target="_blank">Oferentes</g:link>,
                    <g:link controller="descargas" action="manualRprt" target="_blank">Reportes</g:link>,
                    <g:link controller="descargas" action="manualAdmnDire" target="_blank">Administración Directa</g:link>,
                    <g:link controller="descargas" action="consultorias" target="_blank">Consultoría</g:link>
                </div>
            </div>
        </div>

        %{--<div style="text-align: center ; color:#004060">Desarrollado por: TEDEIN S.A. Versión ${message(code: 'version', default: '1.1.0x')}</div>--}%
        <div style="text-align: center ; color:#ffffff">Desarrollado por: TEDEIN S.A. Versión ${message(code: 'version', default: '1.1.0x')}</div>

    </div>
    <script type="text/javascript">
        $(".fuera").hover(function () {
            var d = $(this).find(".imagen")
            d.width(d.width() + 10)
            d.height(d.height() + 10)
//        $.each($(this).children(),function(){
//            $(this).width( $(this).width()+10)
//        });
        }, function () {
            var d = $(this).find(".imagen")
            d.width(d.width() - 10)
            d.height(d.height() - 10)
        })

    </script>
</body>
</html>

%{--
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
    <head>
        <meta name="layout" content="main">
        <title></title>
    </head>
    <body>
    </body>
</html>--}%
