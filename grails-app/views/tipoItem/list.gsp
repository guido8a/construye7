<!doctype html>
<html>
<head>
    <meta name="layout" content="main">
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Lista de Tipos de Item</title>
</head>
<body>

<div class="tedein-page">

    <div class="tedein-hero">
        <div class="hero-icon" aria-hidden="true">
            <i class="bi bi-box-seam"></i>
        </div>
        <div>
            <h1>Tipos de Ítem</h1>
            <p>Clasificación de ítems y rubros del sistema</p>
        </div>
    </div>

    <%-- ===== TOOLBAR ===== --%>
    <div class="tedein-actions">
        <g:link class="btn-tedein btn-back" controller="inicio" action="parametros">
            <i class="bi bi-arrow-left"></i>
            Parámetros
        </g:link>
        <a href="#" class="btn-tedein btn-new btn-new-tipoItem">
            <i class="bi bi-plus-lg"></i>
            Nuevo Tipo de Item
        </a>
    </div>

    <%-- ===== PANEL / TABLA ===== --%>
    <div id="list-tipoItem" class="tedein-panel">
        <div class="tedein-panel-header">
            <span class="dot"></span>
            <h3>Lista de Tipos de Ítem</h3>
            <span class="count-badge">${tipoItemInstanceList?.size() ?: 0} registros</span>
        </div>

        <div style="overflow-x: auto;">
            <table class="tedein-table">
                <thead>
                <tr>
                    <th style="width: 120px;">Código</th>
                    <th>Descripción</th>
                    <th style="width: 130px; text-align: right;">Acciones</th>
                </tr>
                </thead>
                <tbody>
                <g:if test="${tipoItemInstanceList}">
                    <g:each in="${tipoItemInstanceList}" status="i" var="tipoItemInstance">
                        <tr>
                            <td class="td-name" data-label="Código">
                                ${tipoItemInstance?.codigo}
                            </td>
                            <td class="td-desc" data-label="Descripción">
                                ${tipoItemInstance?.descripcion}
                            </td>
                            <td class="td-actions" data-label="Acciones">
                                <a class="btn-row-tedein btn-edit" href="#" title="Editar"
                                   data-id="${tipoItemInstance.id}">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <a class="btn-row-tedein btn-delete" href="#" title="Eliminar"
                                   data-id="${tipoItemInstance.id}">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </td>
                        </tr>
                    </g:each>
                </g:if>
                <g:else>
                    <tr>
                        <td colspan="3">
                            <div class="tedein-empty">
                                <i class="bi bi-inbox"></i>
                                <p>No hay tipos de ítem registrados.</p>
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
                    title   : title + " Tipo de item",
                    message : msg,
                    buttons : {
                        cancelar : {
                            label     : "Cancelar",
                            className : "btn-primary",
                            callback  : function () {}
                        },
                        guardar  : {
                            id        : "btnSave",
                            label     : "<i class='bi bi-save'></i> Guardar",
                            className : "btn-success",
                            callback  : function () {
                                return submitFormTipoItem();
                            }
                        }
                    }
                });
            }
        });
    }

    function submitFormTipoItem() {
        var $form = $("#frmTipoItem");
        if ($form.valid()) {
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
                        }, 800);
                    }else{
                        resultado(parts[1], "error");
                    }
                }
            });
        } else {
            return false;
        }
    }

    function deleteRow(itemId) {
        bootbox.dialog({
            title   : "<i class='bi bi-trash-fill pull-left text-danger text-shadow'></i>" + "Alerta",
            message : "<p style='font-weight: bold'> Está seguro que desea eliminar este registro?</p>",
            buttons : {
                cancelar : {
                    label     : "Cancelar",
                    className : "btn-primary",
                    callback  : function () {}
                },
                eliminar : {
                    label     : "<i class='bi bi-trash-fill'></i> Eliminar",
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
                              cerrarLoader(v);
                                var parts = msg.split("_");
                                if(parts[0] === 'ok'){
                                    resultado(parts[1],"success");
                                    setTimeout(function () {
                                        location.reload()
                                    }, 800);
                                }else{
                                    resultado(parts[1],"error")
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

        $(".btn-delete").click(function () {
            var id = $(this).data("id");
            deleteRow(id);
        });

    });

</script>

</body>
</html>
