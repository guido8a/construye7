<%@ page import="janus.Administracion" %>
<!doctype html>
<html>
<head>
    <meta name="layout" content="main">
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Lista de Administraciones</title>

    <style type="text/css">
    :root {
        --brand-primary: #00485a;
        --brand-accent: #00a3a3;
        --brand-gradient: linear-gradient(135deg, #003a4a 0%, #006b7a 100%);
        --card-bg: #ffffff;
        --text-primary: #1a2b33;
        --text-secondary: #5a6b73;
        --border-soft: #e3e9ee;
        --radius-lg: 18px;
        --radius-md: 12px;
        --transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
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
    }

    .adm-page {
        max-width: 1200px;
        margin: 24px auto 40px;
        padding: 0 16px;
    }

    /* ===== HERO ===== */
    .adm-hero {
        display: flex;
        align-items: center;
        gap: 16px;
        margin-bottom: 22px;
    }

    .adm-hero .hero-icon {
        width: 52px;
        height: 52px;
        border-radius: 14px;
        background: var(--brand-gradient);
        display: flex;
        align-items: center;
        justify-content: center;
        color: #fff;
        box-shadow: 0 8px 20px rgba(0, 72, 90, 0.28);
        flex-shrink: 0;
    }

    .adm-hero .hero-icon i { font-size: 26px; line-height: 1; }

    .adm-hero h1 {
        margin: 0;
        font-size: clamp(20px, 2.4vw, 26px);
        font-weight: 800;
        letter-spacing: -0.02em;
        background: var(--brand-gradient);
        -webkit-background-clip: text;
        background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    .adm-hero p {
        margin: 2px 0 0;
        font-size: 13px;
        color: var(--text-secondary);
        font-weight: 500;
    }

    /* ===== BARRA DE ACCIONES ===== */
    .adm-actions {
        display: flex;
        flex-wrap: wrap;
        gap: 10px;
        margin-bottom: 18px;
    }

    .btn-toolbar-tedein {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        padding: 10px 18px;
        font-size: 13.5px;
        font-weight: 600;
        border-radius: 10px;
        text-decoration: none;
        border: none;
        cursor: pointer;
        transition: var(--transition);
        line-height: 1.2;
    }

    .btn-toolbar-tedein i { font-size: 15px; line-height: 1; }

    .btn-toolbar-tedein.btn-back {
        background: #eef3f5;
        color: var(--brand-primary);
        border: 1px solid var(--border-soft);
    }
    .btn-toolbar-tedein.btn-back:hover {
        background: var(--brand-primary);
        color: #fff;
        transform: translateY(-2px);
        box-shadow: 0 8px 20px rgba(0, 72, 90, 0.25);
    }

    .btn-toolbar-tedein.btn-new {
        background: var(--brand-gradient);
        color: #fff;
        box-shadow: 0 6px 16px rgba(0, 72, 90, 0.30);
    }
    .btn-toolbar-tedein.btn-new:hover {
        transform: translateY(-2px);
        box-shadow: 0 12px 26px rgba(0, 72, 90, 0.40);
    }

    /* ===== PANEL / TABLA ===== */
    .adm-panel {
        background: var(--card-bg);
        border-radius: var(--radius-lg);
        box-shadow: 0 8px 24px rgba(0, 72, 90, 0.08);
        border: 1px solid var(--border-soft);
        overflow: hidden;
        position: relative;
    }

    .adm-panel::before {
        content: "";
        position: absolute;
        top: 0; left: 0; right: 0;
        height: 5px;
        background: var(--brand-gradient);
    }

    .adm-panel-header {
        padding: 20px 24px 14px;
        border-bottom: 1px solid var(--border-soft);
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .adm-panel-header h3 {
        margin: 0;
        font-size: 15px;
        font-weight: 700;
        letter-spacing: 0.02em;
        color: var(--brand-primary);
    }

    .adm-panel-header .dot {
        width: 8px; height: 8px;
        border-radius: 50%;
        background: var(--brand-accent);
        box-shadow: 0 0 0 4px rgba(0, 163, 163, 0.15);
    }

    .adm-panel-header .count-badge {
        margin-left: auto;
        font-size: 12px;
        font-weight: 700;
        color: var(--brand-primary);
        background: rgba(0, 72, 90, 0.08);
        padding: 4px 10px;
        border-radius: 999px;
    }

    .table-tedein {
        width: 100%;
        border-collapse: collapse;
        font-size: 13.5px;
    }

    .table-tedein thead th {
        background: #f9fbfc;
        color: var(--brand-primary);
        font-weight: 700;
        font-size: 11.5px;
        letter-spacing: 0.06em;
        text-transform: uppercase;
        padding: 12px 16px;
        text-align: left;
        border-bottom: 1px solid var(--border-soft);
        white-space: nowrap;
    }

    .table-tedein tbody td {
        padding: 12px 16px;
        border-bottom: 1px solid var(--border-soft);
        color: var(--text-primary);
        vertical-align: middle;
    }

    .table-tedein tbody tr {
        transition: background 0.15s ease;
    }

    .table-tedein tbody tr:hover {
        background: rgba(0, 163, 163, 0.05);
    }

    .table-tedein tbody tr:last-child td {
        border-bottom: none;
    }

    .table-tedein .td-name {
        font-weight: 700;
        color: var(--brand-primary);
    }

    .table-tedein .td-desc {
        color: var(--text-secondary);
        max-width: 320px;
    }

    .table-tedein .td-date {
        white-space: nowrap;
        color: var(--text-secondary);
        font-variant-numeric: tabular-nums;
    }

    .table-tedein .td-actions {
        white-space: nowrap;
        text-align: right;
    }

    .btn-row {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        width: 32px;
        height: 32px;
        border-radius: 8px;
        border: none;
        cursor: pointer;
        color: #fff;
        margin-left: 4px;
        transition: var(--transition);
    }

    .btn-row i { font-size: 14px; line-height: 1; }

    .btn-row.btn-show { background: linear-gradient(135deg, #006b7a, #00a3a3); }
    .btn-row.btn-edit { background: linear-gradient(135deg, #2e7d5b, #5fb87a); }
    .btn-row.btn-delete { background: linear-gradient(135deg, #a23a3a, #d96a6a); }

    .btn-row:hover {
        transform: translateY(-2px) scale(1.05);
        box-shadow: 0 6px 14px rgba(0, 0, 0, 0.18);
    }

    .empty-state {
        text-align: center;
        padding: 40px 20px;
        color: var(--text-secondary);
    }

    .empty-state i {
        font-size: 40px;
        color: var(--brand-accent);
        opacity: 0.5;
        display: block;
        margin-bottom: 10px;
    }

    .empty-state p { margin: 0; font-size: 14px; }

    /* ===== RESPONSIVE ===== */
    @media (max-width: 768px) {
        .adm-hero { flex-direction: column; align-items: flex-start; gap: 10px; }
        .adm-panel-header { padding: 16px; flex-wrap: wrap; }
        .table-tedein thead { display: none; }
        .table-tedein tbody tr {
            display: block;
            padding: 12px;
            border-bottom: 1px solid var(--border-soft);
        }
        .table-tedein tbody td {
            display: flex;
            justify-content: space-between;
            padding: 6px 0;
            border: none;
            text-align: right;
        }
        .table-tedein tbody td::before {
            content: attr(data-label);
            font-weight: 700;
            color: var(--brand-primary);
            font-size: 11.5px;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            text-align: left;
        }
        .table-tedein .td-actions { justify-content: flex-end; }
        .table-tedein .td-actions::before { content: ''; }
    }

    @media (prefers-reduced-motion: reduce) {
        * { transition: none !important; animation: none !important; }
    }
    </style>
</head>

<body>

<div class="adm-page">

    <%-- ===== HERO ===== --%>
    <div class="adm-hero">
        <div class="hero-icon" aria-hidden="true">
            <i class="bi bi-building"></i>
        </div>
        <div>
            <h1>Administraciones</h1>
            <p>Gestión de administraciones del sistema</p>
        </div>
    </div>

    <%-- ===== BARRA DE ACCIONES ===== --%>
    <div class="adm-actions">
        <g:link class="btn-toolbar-tedein btn-back" controller="inicio" action="parametros">
            <i class="bi bi-arrow-left"></i>
            Parámetros
        </g:link>
        <a href="#" class="btn-toolbar-tedein btn-new">
            <i class="bi bi-plus-lg"></i>
            Nueva Administración
        </a>
    </div>

    <%-- ===== PANEL / TABLA ===== --%>
    <div id="list-administracion" class="adm-panel">
        <div class="adm-panel-header">
            <span class="dot"></span>
            <h3>Lista de Administraciones</h3>
            <span class="count-badge">${administracionInstanceList?.size() ?: 0} registros</span>
        </div>

        <div style="overflow-x: auto;">
            <table class="table-tedein">
                <thead>
                <tr>
                    <th>Nombre Prefecto</th>
                    <th>Descripción</th>
                    <th>Fecha Inicio</th>
                    <th>Fecha Fin</th>
                    <th style="width: 120px; text-align: right;">Acciones</th>
                </tr>
                </thead>
                <tbody>
                <g:if test="${administracionInstanceList}">
                    <g:each in="${administracionInstanceList}" status="i" var="administracionInstance">
                        <tr>
                            <td class="td-name" data-label="Nombre Prefecto">
                                ${administracionInstance?.nombrePrefecto}
                            </td>
                            <td class="td-desc" data-label="Descripción">
                                ${administracionInstance?.descripcion}
                            </td>
                            <td class="td-date" data-label="Fecha Inicio">
                                <g:formatDate date="${administracionInstance.fechaInicio}" format="dd-MM-yyyy"/>
                            </td>
                            <td class="td-date" data-label="Fecha Fin">
                                <g:formatDate date="${administracionInstance.fechaFin}" format="dd-MM-yyyy"/>
                            </td>
                            <td class="td-actions" data-label="Acciones">
                                <a class="btn-row btn-show" href="#" title="Ver"
                                   data-id="${administracionInstance.id}">
                                    <i class="bi bi-eye"></i>
                                </a>
                                <a class="btn-row btn-edit" href="#" title="Editar"
                                   data-id="${administracionInstance.id}">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <a class="btn-row btn-delete" href="#" title="Eliminar"
                                   data-id="${administracionInstance.id}">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </td>
                        </tr>
                    </g:each>
                </g:if>
                <g:else>
                    <tr>
                        <td colspan="5">
                            <div class="empty-state">
                                <i class="bi bi-inbox"></i>
                                <p>No hay administraciones registradas.</p>
                            </div>
                        </td>
                    </tr>
                </g:else>
                </tbody>
            </table>
        </div>
    </div>

</div>

<script type="text/javascript">

    function createEditRow(id) {
        var title = id ? "Editar " : "Crear ";
        var data = id ? {id : id} : {};

        $.ajax({
            type    : "POST",
            url: "${createLink(action:'form_ajax')}",
            data    : data,
            success : function (msg) {
                var b = bootbox.dialog({
                    id      : "dlgCreateEdit",
                    title   : title + " Prefecto",
                    message : msg,
                    buttons : {
                        cancelar : {
                            label     : "Cancelar",
                            className : "btn-primary",
                            callback  : function () {}
                        },
                        guardar  : {
                            id        : "btnSave",
                            label     : "<i class='fa fa-save'></i> Guardar",
                            className : "btn-success",
                            callback  : function () {
                                return submitFormAdministracion();
                            }
                        }
                    }
                });
                setTimeout(function () {
                    b.find(".form-control").not(".datepicker").first().focus()
                }, 500);
            }
        });
    }

    function submitFormAdministracion() {
        var $form = $("#frmAdministracion");
        if ($form.valid()) {
            var data = $form.serialize();
            var dialog = cargarLoader("Guardando...");
            $.ajax({
                type    : "POST",
                url     : $form.attr("action"),
                data    : data,
                success : function (msg) {
                    dialog.modal('hide');
                    var parts = msg.split("_");
                    if(parts[0] === 'ok'){
                        log(parts[1], "success");
                        setTimeout(function () {
                            location.reload();
                        }, 800);
                    }else{
                        bootbox.alert('<i class="fa fa-exclamation-triangle text-danger fa-3x"></i> ' + '<strong style="font-size: 14px">' + parts[1] + '</strong>');
                        return false;
                    }
                }
            });
        } else {
            return false;
        }
    }

    function deleteRow(itemId) {
        bootbox.dialog({
            title   : "Alerta",
            message : "<i class='fa fa-trash fa-2x pull-left text-danger text-shadow'></i><p style='font-weight: bold'> Está seguro que desea eliminar este registro? Esta acción no se puede deshacer.</p>",
            buttons : {
                cancelar : {
                    label     : "Cancelar",
                    className : "btn-primary",
                    callback  : function () {}
                },
                eliminar : {
                    label     : "<i class='fa fa-trash'></i> Eliminar",
                    className : "btn-danger",
                    callback  : function () {
                        var v = cargarLoader("Eliminando...");
                        $.ajax({
                            type    : "POST",
                            url     : '${createLink(action:'delete_ajax')}',
                            data    : {
                                id : itemId
                            },
                            success : function (msg) {
                                v.modal("hide");
                                var parts = msg.split("_");
                                if(parts[0] === 'ok'){
                                    log(parts[1],"success");
                                    setTimeout(function () {
                                        location.reload()
                                    }, 800);
                                }else{
                                    log(parts[1],"error")
                                }
                            }
                        });
                    }
                }
            }
        });
    }

    $(function () {

        $(".btn-new").click(function () {
            createEditRow();
        });

        $(".btn-edit").click(function () {
            var id = $(this).data("id");
            createEditRow(id);
        });

        $(".btn-show").click(function () {
            var id = $(this).data("id");
            $.ajax({
                type    : "POST",
                url     : "${createLink(controller: 'administracion', action:'show_ajax')}",
                data    : {
                    id : id
                },
                success : function (msg) {
                    bootbox.dialog({
                        title   : "Administración",
                        message : msg,
                        buttons : {
                            ok : {
                                label     : "Aceptar",
                                className : "btn-primary",
                                callback  : function () {}
                            }
                        }
                    });
                }
            });
        });

        $(".btn-delete").click(function () {
            var id = $(this).data("id");
            deleteRow(id);
        });

    });

</script>

</body>
</html>
%{--<%@ page import="janus.Administracion" %>--}%
%{--<!doctype html>--}%
%{--<html>--}%
%{--<head>--}%
%{--    <meta name="layout" content="main">--}%
%{--    <title>--}%
%{--        Lista de Administraciones--}%
%{--    </title>--}%
%{--</head>--}%
%{--<body>--}%

%{--<div class="span12 btn-group" role="navigation">--}%
%{--    <g:link class="link btn btn-info" controller="inicio" action="parametros">--}%
%{--        <i class="fa fa-arrow-left"></i>--}%
%{--        Parámetros--}%
%{--    </g:link>--}%
%{--    <a href="#" class="btn btn-success btn-new">--}%
%{--        <i class="fa fa-file"></i>--}%
%{--        Nueva Administración--}%
%{--    </a>--}%
%{--</div>--}%

%{--<div id="list-administracion" class="span12" role="main" style="margin-top: 10px;">--}%

%{--    <table class="table table-bordered table-striped table-condensed table-hover">--}%
%{--        <thead>--}%
%{--        <tr>--}%
%{--            <th>Nombre Prefecto</th>--}%
%{--            <th>Descripción</th>--}%
%{--            <th>Fecha Inicio</th>--}%
%{--            <th>Fecha Fin</th>--}%
%{--            <th style="width: 100px">Acciones</th>--}%
%{--        </tr>--}%
%{--        </thead>--}%
%{--        <tbody>--}%
%{--        <g:each in="${administracionInstanceList}" status="i" var="administracionInstance">--}%
%{--            <tr>--}%
%{--                <td>${administracionInstance?.nombrePrefecto}</td>--}%
%{--                <td>${administracionInstance?.descripcion}</td>--}%
%{--                <td><g:formatDate date="${administracionInstance.fechaInicio}" format="dd-MM-yyyy"/></td>--}%
%{--                <td><g:formatDate date="${administracionInstance.fechaFin}" format="dd-MM-yyyy"/></td>--}%
%{--                <td>--}%
%{--                    <a class="btn btn-info btn-xs btn-show" href="#"  title="Ver" data-id="${administracionInstance.id}">--}%
%{--                        <i class="fa fa-clipboard"></i>--}%
%{--                    </a>--}%
%{--                    <a class="btn btn-success btn-xs btn-edit" href="#"  title="Editar" data-id="${administracionInstance.id}">--}%
%{--                        <i class="fa fa-edit"></i>--}%
%{--                    </a>--}%

%{--                    <a class="btn btn-danger btn-xs btn-delete" href="#" title="Eliminar" data-id="${administracionInstance.id}">--}%
%{--                        <i class="fa fa-trash"></i>--}%
%{--                    </a>--}%
%{--                </td>--}%
%{--            </tr>--}%
%{--        </g:each>--}%
%{--        </tbody>--}%
%{--    </table>--}%
%{--</div>--}%

%{--<script type="text/javascript">--}%

%{--    function createEditRow(id) {--}%
%{--        var title = id ? "Editar " : "Crear ";--}%
%{--        var data = id ? {id : id} : {};--}%

%{--        $.ajax({--}%
%{--            type    : "POST",--}%
%{--            url: "${createLink(action:'form_ajax')}",--}%
%{--            data    : data,--}%
%{--            success : function (msg) {--}%
%{--                var b = bootbox.dialog({--}%
%{--                    id      : "dlgCreateEdit",--}%
%{--                    title   : title + " Prefecto",--}%
%{--                    message : msg,--}%
%{--                    buttons : {--}%
%{--                        cancelar : {--}%
%{--                            label     : "Cancelar",--}%
%{--                            className : "btn-primary",--}%
%{--                            callback  : function () {--}%
%{--                            }--}%
%{--                        },--}%
%{--                        guardar  : {--}%
%{--                            id        : "btnSave",--}%
%{--                            label     : "<i class='fa fa-save'></i> Guardar",--}%
%{--                            className : "btn-success",--}%
%{--                            callback  : function () {--}%
%{--                                return submitFormAdministracion();--}%
%{--                            } //callback--}%
%{--                        } //guardar--}%
%{--                    } //buttons--}%
%{--                }); //dialog--}%
%{--                setTimeout(function () {--}%
%{--                    b.find(".form-control").not(".datepicker").first().focus()--}%
%{--                }, 500);--}%
%{--            } //success--}%
%{--        }); //ajax--}%
%{--    } //createEdit--}%

%{--    function submitFormAdministracion() {--}%
%{--        var $form = $("#frmAdministracion");--}%
%{--        if ($form.valid()) {--}%
%{--            var data = $form.serialize();--}%
%{--            var dialog = cargarLoader("Guardando...");--}%
%{--            $.ajax({--}%
%{--                type    : "POST",--}%
%{--                url     : $form.attr("action"),--}%
%{--                data    : data,--}%
%{--                success : function (msg) {--}%
%{--                    dialog.modal('hide');--}%
%{--                    var parts = msg.split("_");--}%
%{--                    if(parts[0] === 'ok'){--}%
%{--                        log(parts[1], "success");--}%
%{--                        setTimeout(function () {--}%
%{--                            location.reload();--}%
%{--                        }, 800);--}%
%{--                    }else{--}%
%{--                        bootbox.alert('<i class="fa fa-exclamation-triangle text-danger fa-3x"></i> ' + '<strong style="font-size: 14px">' + parts[1] + '</strong>');--}%
%{--                        return false;--}%
%{--                    }--}%
%{--                }--}%
%{--            });--}%
%{--        } else {--}%
%{--            return false;--}%
%{--        }--}%
%{--    }--}%

%{--    function deleteRow(itemId) {--}%
%{--        bootbox.dialog({--}%
%{--            title   : "Alerta",--}%
%{--            message : "<i class='fa fa-trash fa-2x pull-left text-danger text-shadow'></i><p style='font-weight: bold'> Está seguro que desea eliminar este registro? Esta acción no se puede deshacer.</p>",--}%
%{--            buttons : {--}%
%{--                cancelar : {--}%
%{--                    label     : "Cancelar",--}%
%{--                    className : "btn-primary",--}%
%{--                    callback  : function () {--}%
%{--                    }--}%
%{--                },--}%
%{--                eliminar : {--}%
%{--                    label     : "<i class='fa fa-trash'></i> Eliminar",--}%
%{--                    className : "btn-danger",--}%
%{--                    callback  : function () {--}%
%{--                        var v = cargarLoader("Eliminando...");--}%
%{--                        $.ajax({--}%
%{--                            type    : "POST",--}%
%{--                            url     : '${createLink(action:'delete_ajax')}',--}%
%{--                            data    : {--}%
%{--                                id : itemId--}%
%{--                            },--}%
%{--                            success : function (msg) {--}%
%{--                                v.modal("hide");--}%
%{--                                var parts = msg.split("_");--}%
%{--                                if(parts[0] === 'ok'){--}%
%{--                                    log(parts[1],"success");--}%
%{--                                    setTimeout(function () {--}%
%{--                                        location.reload()--}%
%{--                                    }, 800);--}%
%{--                                }else{--}%
%{--                                    log(parts[1],"error")--}%
%{--                                }--}%
%{--                            }--}%
%{--                        });--}%
%{--                    }--}%
%{--                }--}%
%{--            }--}%
%{--        });--}%
%{--    }--}%

%{--    $(function () {--}%

%{--        $(".btn-new").click(function () {--}%
%{--            createEditRow();--}%
%{--        }); //click btn new--}%

%{--        $(".btn-edit").click(function () {--}%
%{--            var id = $(this).data("id");--}%
%{--            createEditRow(id);--}%
%{--        }); //click btn edit--}%

%{--        $(".btn-show").click(function () {--}%
%{--            var id = $(this).data("id");--}%
%{--            $.ajax({--}%
%{--                type    : "POST",--}%
%{--                url     : "${createLink(controller: 'administracion', action:'show_ajax')}",--}%
%{--                data    : {--}%
%{--                    id : id--}%
%{--                },--}%
%{--                success : function (msg) {--}%
%{--                    bootbox.dialog({--}%
%{--                        title   : "Administración",--}%
%{--                        message : msg,--}%
%{--                        buttons : {--}%
%{--                            ok : {--}%
%{--                                label     : "Aceptar",--}%
%{--                                className : "btn-primary",--}%
%{--                                callback  : function () {--}%
%{--                                }--}%
%{--                            }--}%
%{--                        }--}%
%{--                    });--}%
%{--                }--}%
%{--            });--}%
%{--        }); //click btn show--}%

%{--        $(".btn-delete").click(function () {--}%
%{--            var id = $(this).data("id");--}%
%{--            deleteRow(id);--}%
%{--        });--}%

%{--    });--}%

%{--</script>--}%

%{--</body>--}%
%{--</html>--}%