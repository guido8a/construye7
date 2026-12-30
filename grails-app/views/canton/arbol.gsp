<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <meta name="layout" content="main">
    <meta name="viewport" content="width=device-width, initial-scale=1"/>

    <title>División Política</title>

    <asset:javascript src="/jstree-3.0.8/dist/jstree.min.js"/>
    <asset:stylesheet src="/jstree-3.0.8/dist/themes/default/style.min.css"/>
    <style type="text/css">
    /* ===== ÁRBOL ===== */
    #tree {
        overflow-y : auto;
        height     : 480px;
        padding    : 8px 4px;
    }

    .jstree-search {
        color : #5F87B2 !important;
        font-weight: 700;
    }

    /* ===== LEYENDA ===== */
    .tree-legend {
        display: flex;
        flex-wrap: wrap;
        gap: 8px;
    }

    .tree-legend .legend-chip {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 5px 12px;
        border-radius: 999px;
        font-size: 12px;
        font-weight: 600;
        background: var(--bg-soft, #f9fbfc);
        border: 1px solid var(--border-soft, #e3e9ee);
        color: var(--text-secondary, #5a6b73);
    }

    .tree-legend .legend-chip i {
        font-size: 14px;
        line-height: 1;
    }

    /* ===== TOOLBAR ===== */
    .tree-toolbar {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 10px;
        margin-bottom: 18px;
    }

    .tree-toolbar .search-box {
        display: flex;
        align-items: stretch;
        background: #fff;
        border: 1px solid var(--border-soft, #e3e9ee);
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
        flex: 0 1 280px;
    }

    .tree-toolbar .search-box input {
        border: none;
        padding: 9px 14px;
        font-size: 13.5px;
        outline: none;
        flex: 1;
        background: transparent;
        color: var(--text-primary, #1a2b33);
    }

    .tree-toolbar .search-box input::placeholder {
        color: var(--text-muted, #a8b3ba);
    }

    .tree-toolbar .search-box button {
        border: none;
        background: var(--brand-gradient, linear-gradient(135deg, #003a4a 0%, #006b7a 100%));
        color: #fff;
        padding: 0 16px;
        cursor: pointer;
        transition: all 0.2s ease;
        display: flex;
        align-items: center;
    }

    .tree-toolbar .search-box button:hover {
        filter: brightness(1.1);
    }

    .tree-toolbar .search-box button i {
        font-size: 15px;
    }

    /* Botones de árbol (expandir/colapsar) */
    .tree-toolbar .tree-buttons {
        display: flex;
        gap: 6px;
    }

    .tree-toolbar .tree-buttons .btn-tree {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        width: 38px;
        height: 38px;
        border-radius: 10px;
        border: 1px solid var(--border-soft, #e3e9ee);
        background: #fff;
        color: var(--brand-primary, #00485a);
        cursor: pointer;
        transition: all 0.2s ease;
        text-decoration: none;
    }

    .tree-toolbar .tree-buttons .btn-tree:hover {
        background: var(--brand-primary, #00485a);
        color: #fff;
        transform: translateY(-2px);
        box-shadow: 0 6px 16px rgba(0, 72, 90, 0.25);
    }

    .tree-toolbar .tree-buttons .btn-tree i {
        font-size: 15px;
        line-height: 1;
    }

    /* ===== PANEL DEL ÁRBOL ===== */
    .tree-panel {
        background: #fff;
        border-radius: var(--radius-lg, 18px);
        box-shadow: var(--shadow-md, 0 8px 24px rgba(0, 72, 90, 0.10));
        border: 1px solid var(--border-soft, #e3e9ee);
        overflow: hidden;
        position: relative;
    }

    .tree-panel::before {
        content: "";
        position: absolute;
        top: 0; left: 0; right: 0;
        height: 5px;
        background: var(--brand-gradient, linear-gradient(135deg, #003a4a 0%, #006b7a 100%));
    }

    .tree-panel-header {
        padding: 18px 22px 14px;
        border-bottom: 1px solid var(--border-soft, #e3e9ee);
        display: flex;
        align-items: center;
        gap: 10px;
        flex-wrap: wrap;
    }

    .tree-panel-header h3 {
        margin: 0;
        font-size: 15px;
        font-weight: 700;
        letter-spacing: 0.02em;
        color: var(--brand-primary, #00485a);
        flex: 1;
        min-width: 180px;
    }

    .tree-panel-header .dot {
        width: 8px; height: 8px;
        border-radius: 50%;
        background: var(--brand-accent, #00a3a3);
        box-shadow: 0 0 0 4px rgba(0, 163, 163, 0.15);
    }

    .tree-panel-body {
        padding: 14px 18px 18px;
    }

    /* ===== AJUSTES VISUALES DE JSTREE ===== */
    .jstree-default .jstree-anchor {
        font-size: 13.5px;
        color: var(--text-primary, #1a2b33);
        padding: 4px 8px;
        border-radius: 6px;
        transition: background 0.15s ease;
    }

    .jstree-default .jstree-anchor:hover {
        background: rgba(0, 163, 163, 0.08);
        text-decoration: none;
    }

    .jstree-default .jstree-clicked {
        background: rgba(0, 163, 163, 0.15) !important;
        color: var(--brand-primary, #00485a) !important;
        font-weight: 600;
        box-shadow: none;
        border-radius: 6px;
    }

    .jstree-default .jstree-wholerow-clicked,
    .jstree-default .jstree-wholerow-hovered {
        background: rgba(0, 163, 163, 0.06);
    }

    .jstree-default .jstree-icon {
        font-size: 14px;
    }

    /* ===== RESPONSIVE ===== */
    @media (max-width: 768px) {
        .tree-toolbar {
            flex-direction: column;
            align-items: stretch;
        }
        .tree-toolbar .search-box { flex: 1 1 auto; }
        .tree-legend { justify-content: flex-start; }
        #tree { height: 380px; }
    }

    @media (prefers-reduced-motion: reduce) {
        * { transition: none !important; animation: none !important; }
    }

    </style>
</head>

<body>

<div class="tedein-page">

    <%-- ===== HERO ===== --%>
    <div class="tedein-hero">
        <div class="hero-icon" aria-hidden="true">
            <i class="bi bi-globe-americas"></i>
        </div>
        <div>
            <h1>División Política</h1>
            <p>Provincias, cantones, parroquias y comunidades del país</p>
        </div>
    </div>

    <%-- ===== TOOLBAR ===== --%>
    <div class="tree-toolbar">

        <g:link controller="inicio" action="parametros" class="btn-tedein btn-back">
            <i class="bi bi-arrow-left"></i>
            Parámetros
        </g:link>

    <%-- Buscador --%>
        <div class="search-box">
            <i class="bi bi-search search-icon"></i>
            <input type="text" id="searchArbol" placeholder="Buscar provincia, cantón, parroquia o comunidad..."
                   autocomplete="off" aria-label="Buscar en el árbol"/>
            <button type="button" id="btnClearArbol" class="btn-clear" title="Limpiar" aria-label="Limpiar">
                <i class="bi bi-x-lg"></i>
            </button>
        </div>

        <%-- Contador y navegación --%>
        <div id="searchNav" class="search-nav hidden">
            <span id="searchCount" class="search-count">0 resultados</span>
            <a href="#" class="btn-tree" id="btnPrevSearch" title="Anterior"><i class="bi bi-chevron-up"></i></a>
            <a href="#" class="btn-tree" id="btnNextSearch" title="Siguiente"><i class="bi bi-chevron-down"></i></a>
        </div>

        <div class="tree-buttons">
            <a href="#" class="btn-tree" id="btnCollapseAll" title="Cerrar todos los nodos">
                <i class="bi bi-dash-square"></i>
            </a>
            <a href="#" class="btn-tree" id="btnExpandAll" title="Abrir todos los nodos">
                <i class="bi bi-plus-square"></i>
            </a>
        </div>

        <div class="tree-legend">
            <span class="legend-chip"><i class="bi bi-geo-alt-fill" style="color:#2e7d5b"></i> Provincia</span>
            <span class="legend-chip"><i class="bi bi-geo-fill" style="color:#006b7a"></i> Cantón</span>
            <span class="legend-chip"><i class="bi bi-geo" style="color:#a23a3a"></i> Parroquia</span>
            <span class="legend-chip"><i class="bi bi-info-circle-fill" style="color:#b5750a"></i> Comunidad</span>
        </div>
    </div>

    <%-- ===== PANEL DEL ÁRBOL ===== --%>
    <div class="tree-panel">
        <div class="tree-panel-header">
            <span class="dot"></span>
            <h3>Árbol de División Geográfica</h3>
        </div>
        <div class="tree-panel-body">
            <div id="tree" class="hidden"></div>
            <div id="cargando" class="tedein-empty">
                <i class="bi bi-arrow-repeat bi-spin"></i>
                <p>Cargando árbol…</p>
            </div>
        </div>
    </div>

</div>

<script type="text/javascript">
    var searchRes = [];
    var posSearchShow = 0;
    var $treeContainer = $("#tree");
    var spinner = '<i class="fa fa-spinner fa-spin fa-2x"></i>';

    function createEditProvincia(id) {
        var title = id ? "Editar" : "Crear";
        var data = id ? {id : id} : {};
        $.ajax({
            type    : "POST",
            url     : "${createLink(controller: 'provincia', action:'form_ajax')}",
            data    : data,
            success : function (msg) {
                var b = bootbox.dialog({
                    id    : "dlgCreateEdit",
                    title : title + " Provincia",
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
                                return submitFormProvincia();
                            }
                        }
                    }
                });
                setTimeout(function () {
                    b.find(".form-control").first().focus()
                }, 500);
            }
        });
    }

    function createEditCanton(id, parentId) {
        var title = id ? "Editar" : "Crear";
        var data = id ? {id : id} : {};
        if (parentId) data.padre = parentId;
        $.ajax({
            type    : "POST",
            url     : "${createLink(controller: 'canton', action:'form_ajax')}",
            data    : data,
            success : function (msg) {
                var b = bootbox.dialog({
                    id    : "dlgCreateEditC",
                    title : title + " Cantón",
                    class : "modal-lg",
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
                                return submitFormCanton();
                            }
                        }
                    }
                });
                setTimeout(function () {
                    b.find(".form-control").first().focus()
                }, 500);
            }
        });
    }

    function createEditParroquia(id, parentId) {
        var title = id ? "Editar" : "Crear";
        var data = id ? {id : id} : {};
        if (parentId) data.padre = parentId;
        $.ajax({
            type    : "POST",
            url     : "${createLink(controller: 'parroquia', action:'form_ajax')}",
            data    : data,
            success : function (msg) {
                var b = bootbox.dialog({
                    id    : "dlgCreateEditP",
                    title : title + " Parroquia",
                    class : "modal-lg",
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
                                return submitFormParroquia();
                            }
                        }
                    }
                });
                setTimeout(function () {
                    b.find(".form-control").first().focus()
                }, 500);
            }
        });
    }

    function createEditComunidad(id, parentId) {
        var title = id ? "Editar" : "Crear";
        var data = id ? {id : id} : {};
        if (parentId) data.padre = parentId;
        $.ajax({
            type    : "POST",
            url     : "${createLink(controller: 'comunidad', action:'form_ajax')}",
            data    : data,
            success : function (msg) {
                var b = bootbox.dialog({
                    id    : "dlgCreateEditCo",
                    title : title + " Comunidad",
                    class : "modal-lg",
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
                                return submitFormComunidad();
                            }
                        }
                    }
                });
                setTimeout(function () {
                    b.find(".form-control").first().focus()
                }, 500);
            }
        });
    }

    // function submitFormProvincia() {
    //     var $form = $("#frmSave-provinciaInstance");
    //     var $btn = $("#dlgCreateEdit").find("#btnSave");
    //     if ($form.valid()) {
    //         var data = $form.serialize();
    //         $btn.replaceWith(spinner);
    //         var dialog = cargarLoader("Guardando...");
    //         $.ajax({
    //             type    : "POST",
    //             url     : $form.attr("action"),
    //             data    : data,
    //             success : function (msg) {
    //                 dialog.modal('hide');
    //                 var parts = msg.split("_");
    //                 if(parts[0] === 'ok'){
    //                     log(parts[1], "success");
    //                     setTimeout(function () {
    //                         location.reload();
    //                     }, 1000);
    //                 }else{
    //                     bootbox.alert('<i class="fa fa-exclamation-triangle text-danger fa-3x"></i> ' + '<strong style="font-size: 14px">' + parts[1] + '</strong>');
    //                     return false;
    //                 }
    //             }
    //         });
    //     } else {
    //         return false;
    //     }
    // }

    function submitFormCanton() {
        var $form = $("#frmSave-cantonInstance");
        if ($form.valid()) {
            $("#provincia").attr("disabled", false);
            var data = $form.serialize();
            var dialog = cargarLoader("Guardando...");
            $.ajax({
                type    : "POST",
                url     : $form.attr("action"),
                data    : data,
                success : function (msg) {
                    cerrarLoader(dialog);
                    var parts = msg.split("_");
                    if(parts[0] === 'ok'){
                        resultado(parts[1], "success");
                        setTimeout(function () {
                            location.reload();
                        }, 1000);
                    }else{
                        resultado(parts[1], "error");
                    }
                }
            });
            return false;
        } else {
            return false;
        }
    }

    function submitFormParroquia() {
        var $form = $("#frmSave-parroquiaInstance");
        var $btn = $("#dlgCreateEditP").find("#btnSave");
        if ($form.valid()) {
            $("#canton").attr("disabled", false);
            var data = $form.serialize();
            $btn.replaceWith(spinner);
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
                        }, 1000);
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

    function submitFormComunidad() {
        var $form = $("#frmSave-comunidadInstance");
        var $btn = $("#dlgCreateEditCo").find("#btnSave");
        if ($form.valid()) {
            $("#parroquia").attr("disabled", false);
            var data = $form.serialize();
            $btn.replaceWith(spinner);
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
                        }, 1000);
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

    function createContextMenu(node) {
        var nodeStrId = node.id;
        var $node = $("#" + nodeStrId);
        var nodeId = nodeStrId.split("_")[1];
        var nodeType = $node.data("jstree").type;
        var esRoot = nodeType === "root";
        var esPrincipal = nodeType === "principal";
        var esCanton    = nodeType.includes("canton");
        var esParroquia = nodeType.includes("parroquia");
        var esComunidad = nodeType.includes("comunidad");

        var items = {};

        var agregarCanton = {
            label  : "Agregar Cantón",
            icon   : "bi bi-geo-fill",
            action : function () { createEditCanton(null, nodeId); }
        };

        // var agregarCanton2 = {
        //     label  : "Agregar Cantón",
        //     icon   : "bi bi-geo-fill text-info",
        //     action : function () {
        //         createEditCanton(null, $node.parent().parent().children()[1].id.split("_")[1]);
        //     }
        // };

        var agregarParroquia = {
            label  : "Agregar Parroquia",
            icon   : "bi bi-geo text-danger",
            action : function () { createEditParroquia(null, nodeId); }
        };

        // var agregarParroquia2 = {
        //     label  : "Agregar Parroquia",
        //     icon   : "bi bi-geo text-danger",
        //     action : function () {
        //         createEditParroquia(null, $node.parent().parent().children()[1].id.split("_")[1]);
        //     }
        // };

        var agregarComunidad = {
            label  : "Agregar Comunidad",
            icon   : "bi bi-info-circle-fill text-warning",
            action : function () { createEditComunidad(null, nodeId); }
        };

        // var agregarComunidad2 = {
        //     label  : "Agregar Comunidad",
        //     icon   : "bi bi-info-circle-fill text-warning",
        //     action : function () {
        //         createEditComunidad(null, $node.parent().parent().children()[1].id.split("_")[1]);
        //     }
        // };

        // var editarProvincia = {
        //     label  : "Editar Provincia",
        //     icon   : "bi bi-pencil text-info",
        //     action : function () { createEditProvincia(nodeId); }
        // };

        var editarCanton = {
            label  : "Editar Cantón",
            icon   : "bi bi-pencil text-info",
            action : function () { createEditCanton(nodeId, null); }
        };

        var editarParroquia = {
            label  : "Editar Parroquia",
            icon   : "bi bi-pencil text-info",
            action : function () { createEditParroquia(nodeId, null); }
        };

        var editarComunidad = {
            label  : "Editar Comunidad",
            icon   : "bi bi-pencil text-info",
            action : function () { createEditComunidad(nodeId, null); }
        };

        %{--var verProvincia = {--}%
        %{--    label            : '<i class="bi bi-laptop-fill text-info"></i>' + "Ver datos de la provincia",--}%
        %{--    // icon             : "bi bi-laptop text-info",--}%
        %{--    // separator_before : true,--}%
        %{--    action           : function () {--}%
        %{--        $.ajax({--}%
        %{--            type    : "POST",--}%
        %{--            url     : "${createLink(controller: "provincia", action:'show_ajax')}",--}%
        %{--            data    : { id : nodeId },--}%
        %{--            success : function (msg) {--}%
        %{--                bootbox.dialog({--}%
        %{--                    title   : "Ver Provincia",--}%
        %{--                    message : msg,--}%
        %{--                    buttons : {--}%
        %{--                        ok : { label : "Aceptar", className : "btn-primary", callback : function () {} }--}%
        %{--                    }--}%
        %{--                });--}%
        %{--            }--}%
        %{--        });--}%
        %{--    }--}%
        %{--};--}%

        var verCanton = {
            label            : "Ver datos del cantón",
            icon             : "bi bi-laptop text-info",
            // separator_before : true,
            action           : function () {
                $.ajax({
                    type    : "POST",
                    url     : "${createLink(controller: "canton", action:'show_ajax')}",
                    data    : { id : nodeId },
                    success : function (msg) {
                        bootbox.dialog({
                            title   : "Ver Cantón",
                            message : msg,
                            buttons : {
                                ok : { label : "Aceptar", className : "btn-primary", callback : function () {} }
                            }
                        });
                    }
                });
            }
        };

        var verParroquia = {
            label            : "Ver datos de la parroquia",
            icon             : "bi bi-laptop text-info",
            // separator_before : true,
            action           : function () {
                $.ajax({
                    type    : "POST",
                    url     : "${createLink(controller: "parroquia", action:'show_ajax')}",
                    data    : { id : nodeId },
                    success : function (msg) {
                        bootbox.dialog({
                            title   : "Ver Parroquia",
                            message : msg,
                            buttons : {
                                ok : { label : "Aceptar", className : "btn-primary", callback : function () {} }
                            }
                        });
                    }
                });
            }
        };

        var verComunidad = {
            label            : "Ver datos de la comunidad",
            icon             : "bi bi-laptop text-info",
            // separator_before : true,
            action           : function () {
                $.ajax({
                    type    : "POST",
                    url     : "${createLink(controller: "comunidad", action:'show_ajax')}",
                    data    : { id : nodeId },
                    success : function (msg) {
                        bootbox.dialog({
                            title   : "Ver Comunidad",
                            message : msg,
                            buttons : {
                                ok : { label : "Aceptar", className : "btn-primary", callback : function () {} }
                            }
                        });
                    }
                });
            }
        };

        var borrarCanton = {
            label            : "Borrar Cantón",
            icon             : "bi bi-trash text-danger",
            // separator_before : true,
            action           : function () {
                bootbox.confirm({
                    title: "Borrar Cantón",
                    message: "Está seguro de borrar este cantón? Esta acción no puede deshacerse.",
                    buttons: {
                        cancel:  { label: '<i class="bi bi-x-lg"></i> Cancelar', className: 'btn-primary' },
                        confirm: { label: '<i class="bi bi-trash"></i> Borrar', className: 'btn-danger' }
                    },
                    callback: function (result) {
                        if(result){
                            var dialog = cargarLoader("Borrando...");
                            $.ajax({
                                type: 'POST',
                                url: '${createLink(controller: 'canton', action: 'borrarCanton_ajax')}',
                                data:{ id: nodeId },
                                success: function (msg) {
                                    dialog.modal('hide');
                                    if(msg === 'ok'){
                                        log("Cantón borrado correctamente","success");
                                        setTimeout(function () { location.reload(); }, 1000);
                                    }else{
                                        log("Error al borrar el canton", "error")
                                    }
                                }
                            });
                        }
                    }
                });
            }
        };

        var borrarParroquia = {
            label            : "Borrar Parroquia",
            icon             : "bi bi-trash text-danger",
            // separator_before : true,
            action           : function () {
                bootbox.confirm({
                    title: "Borrar Parroquia",
                    message: "Está seguro de borrar esta parroquia? Esta acción no puede deshacerse.",
                    buttons: {
                        cancel:  { label: '<i class="bi bi-x-lg"></i> Cancelar', className: 'btn-primary' },
                        confirm: { label: '<i class="bi bi-trash"></i> Borrar', className: 'btn-danger' }
                    },
                    callback: function (result) {
                        if(result){
                            var dialog = cargarLoader("Borrando...");
                            $.ajax({
                                type: 'POST',
                                url: '${createLink(controller: 'parroquia', action: 'borrarParroquia_ajax')}',
                                data:{ id: nodeId },
                                success: function (msg) {
                                    dialog.modal('hide');
                                    if(msg === 'ok'){
                                        log("Parroquia borrada correctamente","success");
                                        setTimeout(function () { location.reload(); }, 1000);
                                    }else{
                                        log("Error al borrar la parroquia", "error")
                                    }
                                }
                            });
                        }
                    }
                });
            }
        };

        var borrarComunidad = {
            label            : "Borrar comunidad",
            icon             : "bi bi-trash text-danger",
            // separator_before : true,
            action           : function () {
                bootbox.confirm({
                    title: "Borrar Comunidad",
                    message: "Está seguro de borrar esta comunidad? Esta acción no puede deshacerse.",
                    buttons: {
                        cancel:  { label: '<i class="bi bi-x-lg"></i> Cancelar', className: 'btn-primary' },
                        confirm: { label: '<i class="bi bi-trash"></i> Borrar', className: 'btn-danger' }
                    },
                    callback: function (result) {
                        if(result){
                            var dialog = cargarLoader("Borrando...");
                            $.ajax({
                                type: 'POST',
                                url: '${createLink(controller: 'comunidad', action: 'borrarComunidad_ajax')}',
                                data:{ id: nodeId },
                                success: function (msg) {
                                    dialog.modal('hide');
                                    var parts = msg.split("_")
                                    if(parts[0] === 'ok'){
                                        log(parts[1],"success");
                                        setTimeout(function () { location.reload(); }, 1000);
                                    }else{
                                        log(parts[1], "error")
                                    }
                                }
                            });
                        }
                    }
                });
            }
        };

        if (esRoot) {
            // items.agregarProvincia = agregarProvincia;
        } else if (esPrincipal) {
            items.agregarCanton = agregarCanton;
            // items.verProvincia = verProvincia;
            // items.editarProvincia = editarProvincia;
        } else if (esCanton) {
            // items.agregarCanton = agregarCanton2;
            items.agregarParroquia = agregarParroquia;
            items.verCanton = verCanton;
            items.editarCanton = editarCanton;
            items.borrarCanton = borrarCanton;
        } else if (esParroquia) {
            // items.agregarParroquia = agregarParroquia2;
            items.agregarComunidad = agregarComunidad;
            items.verParroquia = verParroquia;
            items.editarParroquia = editarParroquia;
            items.borrarParroquia = borrarParroquia;
        } else if (esComunidad) {
            // items.agregarComunidad = agregarComunidad2;
            items.verComunidad = verComunidad;
            items.editarComunidad = editarComunidad;
            items.borrarComunidad = borrarComunidad;
        }
        return items;
    }

    // Forzar que el menú contextual se renderice fuera del contenedor con scroll
    $(function () {
        $(document).on("contextmenu", "#tree .jstree-anchor", function (e) {
            setTimeout(function () {
                var $ctx = $(".vakata-context");
                if ($ctx.length && $ctx.parent()[0] !== document.body) {
                    var offset = $ctx.offset();
                    $ctx.appendTo("body").css({
                        top  : offset.top + "px",
                        left : offset.left + "px",
                        position : "absolute"
                    });
                }
            }, 10);
        });
    });

    function scrollToNode($scrollTo) {
        $treeContainer.jstree("deselect_all").jstree("select_node", $scrollTo).animate({
            scrollTop : $scrollTo.offset().top - $treeContainer.offset().top + $treeContainer.scrollTop() - 50
        });
    }

    function scrollToRoot() {
        var $scrollTo = $("#root");
        scrollToNode($scrollTo);
    }

    function scrollToSearchRes() {
        var $scrollTo = $(searchRes[posSearchShow]).parents("li").first();
        $("#spanSearchRes").text("Resultado " + (posSearchShow + 1) + " de " + searchRes.length);
        scrollToNode($scrollTo);
    }

    $(function () {

        $treeContainer.on("loaded.jstree", function () {
            $("#cargando").hide();
            $("#tree").removeClass("hidden");
        }).on("select_node.jstree", function (node, selected, event) {
        }).jstree({
            plugins     : ["types", "state", "contextmenu"],   // ← quité "search"
            core        : {
                multiple       : false,
                check_callback : true,
                themes         : {
                    variant : "small",
                    dots    : true,
                    stripes : true
                },
                data           : {
                    url   : '${createLink(controller: 'canton' , action:"loadTreePart_ajax")}',
                    data  : function (node) {
                        return {
                            id    : node.id,
                            sort  : "${params.sort?:'nombre'}",
                            order : "${params.order?:'asc'}"
                        };
                    }
                }
            },
            contextmenu : {
                show_at_node : false,
                items        : createContextMenu
            },
            state       : {
                key : "unidades",
                opened: false
            },
            types       : {
                root                : { icon : "bi bi-diagram-3 text-info" },
                principal           : { icon : "bi bi-geo-alt-fill text-success" },
                canton              : { icon : "bi bi-geo-fill text-info" },
                parroquia           : { icon : "bi bi-geo text-danger" },
                comunidad           : { icon : "bi bi-info-circle-fill text-warning" }
            }
        });


        $("#btnExpandAll").click(function () {
            $treeContainer.jstree("open_all");
            scrollToRoot();
            return false;
        });

        $("#btnCollapseAll").click(function () {
            $treeContainer.jstree("close_all");
            scrollToRoot();
            return false;
        });
    });


    /* ============================================================
       BUSCADOR DEL ÁRBOL — autocontenido
       ============================================================ */
    (function () {
        var $input        = $("#searchArbol");
        var $clear        = $("#btnClearArbol");
        var $nav          = $("#searchNav");
        var $count        = $("#searchCount");
        var $prev         = $("#btnPrevSearch");
        var $next         = $("#btnNextSearch");

        var searchTerm    = "";
        var matches       = [];
        var currentIndex  = -1;
        var debounceTimer = null;

        // Normalizar texto (minúsculas, sin acentos)
        function normalize(str) {
            return (str || "")
                .toString()
                .toLowerCase()
                .normalize("NFD")
                .replace(/[\u0300-\u036f]/g, "");
        }

        // Escapar HTML
        function escapeHtml(str) {
            return (str || "").replace(/[&<>"']/g, function (c) {
                return ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c];
            });
        }

        // Limpiar resaltados previos
        function clearHighlights() {
            $treeContainer.find("mark").each(function () {
                var $mark = $(this);
                $mark.replaceWith($mark.text());
            });
            $treeContainer.find(".search-current").removeClass("search-current");
            matches = [];
            currentIndex = -1;
        }

        // Limpiar estado del plugin search de jstree (por si quedó algo)
        function cleanupSearchState() {
            try { $treeContainer.jstree("clear_search"); } catch (e) {}
            $treeContainer.find(".jstree-search").removeClass("jstree-search");
        }

        // Resaltar coincidencia dentro de un anchor
        function highlightNode($anchor, term) {
            var text = $anchor.text();
            var normText = normalize(text);
            var normTerm = normalize(term);
            if (!normTerm) return false;

            var idx = normText.indexOf(normTerm);
            if (idx === -1) return false;

            var $label = $anchor.find(".label_arbol");
            if ($label.length === 0) $label = $anchor;

            // Limpiar mark previo dentro de este anchor
            $label.find("mark").each(function () {
                $(this).replaceWith($(this).text());
            });

            var originalText = $label.text();
            var before = originalText.substring(0, idx);
            var match  = originalText.substring(idx, idx + term.length);
            var after  = originalText.substring(idx + term.length);

            $label.html(
                escapeHtml(before) +
                "<mark>" + escapeHtml(match) + "</mark>" +
                escapeHtml(after)
            );
            return true;
        }

        // Abrir ancestros de un nodo
        function openAncestors($anchor) {
            var $li = $anchor.closest("li");
            if ($li.length === 0) return;
            var ancestors = $li.parents("li").get().reverse();
            ancestors.forEach(function (li) {
                try { $treeContainer.jstree("open_node", $(li)); } catch (e) {}
            });
            try {
                if ($li.hasClass("jstree-closed")) {
                    $treeContainer.jstree("open_node", $li);
                }
            } catch (e) {}
        }

        // Ir a una coincidencia
        function goToMatch(index) {
            if (matches.length === 0) return;
            if (index < 0) index = matches.length - 1;
            if (index >= matches.length) index = 0;

            currentIndex = index;
            $treeContainer.find(".search-current").removeClass("search-current");

            var $anchor = matches[index];
            $anchor.addClass("search-current");
            openAncestors($anchor);

            var $li = $anchor.closest("li");
            var $container = $treeContainer;
            var containerTop = $container.offset().top;
            var containerScrollTop = $container.scrollTop();
            var liTop = $li.offset().top;

            $container.animate({
                scrollTop: containerScrollTop + (liTop - containerTop) - 60
            }, 300);

            $count.text("Resultado " + (index + 1) + " de " + matches.length);
        }

        // Ejecutar búsqueda
        function runSearch(term) {
            searchTerm = (term || "").trim();
            clearHighlights();
            cleanupSearchState();

            if (!searchTerm) {
                $nav.addClass("hidden");
                $count.text("0 resultados");
                $clear.removeClass("visible");
                return;
            }

            $clear.addClass("visible");
            var normTerm = normalize(searchTerm);

            // Forzar apertura de todos los nodos para que se carguen los hijos
            $treeContainer.jstree("open_all");

            // Esperar a que jstree termine de cargar los nodos
            setTimeout(function () {

                // Lógica de búsqueda
                $treeContainer.find(".jstree-anchor").each(function () {
                    var $anchor = $(this);
                    var text = normalize($anchor.text());

                    if (text.indexOf(normTerm) !== -1) {
                        if (highlightNode($anchor, searchTerm)) {
                            matches.push($anchor);
                        }
                        openAncestors($anchor);
                    }
                });

                $nav.removeClass("hidden");
                if (matches.length === 0) {
                    $count.text("Sin resultados");
                    currentIndex = -1;
                    return;
                }

                $count.text("Resultado 1 de " + matches.length);
                currentIndex = 0;
                goToMatch(0);

            }, 300);
        }

        // Eventos
        $input.on("input", function () {
            clearTimeout(debounceTimer);
            var val = $(this).val();
            debounceTimer = setTimeout(function () {
                runSearch(val);
            }, 250);
        });

        $input.on("keydown", function (ev) {
            if (ev.keyCode === 13) {
                ev.preventDefault();
                clearTimeout(debounceTimer);
                runSearch($(this).val());
            }
            if (ev.keyCode === 27) {
                $(this).val("");
                runSearch("");
            }
        });

        $clear.on("click", function () {
            $input.val("").trigger("input");
            $input.focus();
        });

        $prev.on("click", function (e) {
            e.preventDefault();
            goToMatch(currentIndex - 1);
        });

        $next.on("click", function (e) {
            e.preventDefault();
            goToMatch(currentIndex + 1);
        });

        // Si el árbol termina de cargar y hay término, re-buscar
        $treeContainer.on("ready.jstree", function () {
            if (searchTerm) {
                setTimeout(function () { runSearch(searchTerm); }, 100);
            }
        });

    })();

</script>

</body>
</html>