<%@ page import="janus.Administracion" %>
<!doctype html>
<html>
<head>
    <meta name="layout" content="main">
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Lista de Administraciones</title>
</head>

<body>

<div class="tedein-page">

    <%-- ===== HERO ===== --%>
    <div class="tedein-hero">
        <div class="hero-icon" aria-hidden="true">
            <i class="bi bi-building"></i>
        </div>
        <div>
            <h1>Administraciones</h1>
            <p>Gestión de administraciones del sistema</p>
        </div>
    </div>

    <%-- ===== BARRA DE ACCIONES ===== --%>
    <div class="tedein-actions">
        <g:link class="btn-tedein btn-back" controller="inicio" action="parametros">
            <i class="bi bi-arrow-left"></i>
            Parámetros
        </g:link>
        <a href="#" class="btn-tedein btn-new">
            <i class="bi bi-plus-lg"></i>
            Nueva Administración
        </a>
    </div>

    <%-- ===== PANEL / TABLA ===== --%>
    <div id="list-administracion" class="tedein-panel">
        <div class="tedein-panel-header">
            <span class="dot"></span>
            <h3>Lista de Administraciones</h3>
            <span class="count-badge">${administracionInstanceList?.size() ?: 0} registros</span>
        </div>

        <div style="overflow-x: auto;">
            <table class="tedein-table">
                <thead>
                <tr>
                    <th>Nombre Prefecto</th>
                    <th>Descripción</th>
                    <th>Fecha Inicio</th>
                    <th>Fecha Fin</th>
                    <th style="text-align: right">Acciones</th>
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
                                <a class="btn-row-tedein btn-edit" href="#" title="Editar"
                                   data-id="${administracionInstance.id}">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <a class="btn-row-tedein btn-delete" href="#" title="Eliminar"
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
                                <p>No exiten registros.</p>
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
                            label     : "<i class='bi bi-save'></i> Guardar",
                            className : "btn-success",
                            callback  : function () {
                                return submitFormAdministracion();
                            }
                        }
                    }
                });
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
                    cerrarLoader(dialog);
                    var parts = msg.split("_");
                    if(parts[0] === 'ok'){
                        resultado(parts[1], 'success')
                        setTimeout(function () {
                            location.reload();
                        }, 1000);
                    }else{
                        resultado(parts[1], 'error')
                        return false;
                    }
                }
            });
            return false;
        } else {
            return false;
        }
    }

    function deleteRow(itemId) {
        bootbox.dialog({
            title   : "<i class='bi bi-trash-fill pull-left text-danger text-shadow'></i> Borrar administración",
            message : "<p> Está seguro que desea eliminar este registro?.</p>",
            buttons : {
                cancelar : {
                    label     : "Cancelar",
                    className : "btn-primary",
                    callback  : function () {}
                },
                eliminar : {
                    label     : "<i class='bi bi-trash'></i> Eliminar",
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