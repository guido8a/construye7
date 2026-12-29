<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <meta name="layout" content="main"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Parámetros</title>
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



