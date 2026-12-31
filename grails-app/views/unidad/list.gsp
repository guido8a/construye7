<!doctype html>
<html>
<head>
    <meta name="layout" content="main">
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Lista de Unidades</title>
</head>
<body>

<div class="tedein-page">

    <div class="tedein-hero">
        <div class="hero-icon" aria-hidden="true">
            <i class="bi bi-folder"></i>
        </div>
        <div>
            <h1>Unidades de Medida</h1>
            <p>Unidades para materiales, mano de obra y equipos</p>
        </div>
    </div>

    <%-- ===== TOOLBAR ===== --%>
    <div class="tedein-actions">
        <g:link class="btn-tedein btn-back" controller="inicio" action="parametros">
            <i class="bi bi-arrow-left"></i>
            Parámetros
        </g:link>
        <a href="#" class="btn-tedein btn-new">
            <i class="bi bi-plus-lg"></i>
            Nueva Unidad
        </a>
    </div>

    <%-- ===== PANEL / TABLA ===== --%>
    <div id="list-unidad" class="tedein-panel">
        <div class="tedein-panel-header">
            <span class="dot"></span>
            <h3>Lista de Unidades</h3>
            <span class="count-badge">${unidadInstanceList?.size() ?: 0} registros</span>
        </div>

        <div style="overflow-x: auto;">
            <div class="justify-content-center mb-3 mt-3" id="divUnidades">

            </div>
        </div>
    </div>
</div>

<script type="text/javascript">

    cargarTablaUnidades();

    function cargarTablaUnidades() {
        $.ajax({
            type: "POST",
            url: "${createLink(controller: 'unidad' ,action:'tabla_ajax')}",
            data: {
            },
            success: function (msg) {
                $("#divUnidades").html(msg)
            } //success
        }); //ajax
    }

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
                    title   : title + " Unidad",
                    message : msg,
                    buttons : {
                        cancelar : {
                            label     : "Cancelar",
                            className : "btn-primary",
                            callback  : function () {}
                        },
                        guardar  : {
                            id        : "btnSave",
                            label     : "<i class='bi bi-save-fill'></i> Guardar",
                            className : "btn-success",
                            callback  : function () {
                                return submitFormUnidad();
                            }
                        }
                    }
                });
            }
        });
    }

    function submitFormUnidad() {
        var $form = $("#frmUnidad");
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
                        cargarTablaUnidades();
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
            title   : "<i class='bi bi-trash-fill pull-left text-danger text-shadow'></i> Alerta",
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
                                    cargarTablaUnidades();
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
    });
</script>

</body>
</html>