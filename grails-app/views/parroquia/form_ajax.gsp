<g:form class="tedein-form" name="frmSave-parroquiaInstance" action="save_ajax">
    <g:hiddenField name="id" value="${parroquiaInstance?.id}"/>
    <div class="row">
        <div class="col-md-3">
            <div class="form-group ${hasErrors(bean: parroquiaInstance, field: 'codigo', 'error')}">
                <label for="codigo" class="form-label-tedein">
                    <i class="bi bi-hash"></i>
                    Código
                </label>
                <div class="input-wrapper">
                    <g:textField name="codigo" maxlength="6"
                                 class="form-control-tedein required number"
                                 placeholder="Ej: 1701"
                                 value="${parroquiaInstance?.codigo}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>

        <div class="col-md-9">
            <div class="form-group ${hasErrors(bean: parroquiaInstance, field: 'nombre', 'error')}">
                <label for="nombre" class="form-label-tedein">
                    <i class="bi bi-tag"></i>
                    Nombre
                </label>
                <div class="input-wrapper">
                    <g:textField name="nombre" maxlength="63"
                                 class="form-control-tedein required"
                                 placeholder="Ej: Belisario Quevedo"
                                 value="${parroquiaInstance?.nombre}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>
    </div>

    <div class="form-group ${hasErrors(bean: parroquiaInstance, field: 'canton', 'error')}">
        <label for="canton" class="form-label-tedein">
            <i class="bi bi-geo-fill"></i>
            Cantón
        </label>
        <div class="input-wrapper">
            <g:select id="canton" name="canton"
                      from="${geografia.Canton.list().sort{it.nombre}}"
                      optionKey="id" optionValue="nombre"
                      class="many-to-one form-control-tedein"
                      value="${parroquiaInstance?.canton?.id ?: geografia.Canton.get(padre)?.id}"/>
            <p class="help-block ui-helper-hidden"></p>
        </div>
    </div>

    <div class="row">
        <div class="col-md-6">
            <div class="form-group ${hasErrors(bean: parroquiaInstance, field: 'latitud', 'error')}">
                <label for="latitud" class="form-label-tedein">
                    <i class="bi bi-geo"></i>
                    Latitud
                </label>
                <div class="input-wrapper">
                    <g:textField name="latitud"
                                 class="form-control-tedein number"
                                 placeholder="-0.220164"
                                 value="${parroquiaInstance?.latitud}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>

        <div class="col-md-6">
            <div class="form-group ${hasErrors(bean: parroquiaInstance, field: 'longitud', 'error')}">
                <label for="longitud" class="form-label-tedein">
                    <i class="bi bi-geo"></i>
                    Longitud
                </label>
                <div class="input-wrapper">
                    <g:textField name="longitud"
                                 class="form-control-tedein number"
                                 placeholder="-78.512785"
                                 value="${parroquiaInstance?.longitud}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>
    </div>

</g:form>

<script type="text/javascript">
    var validator = $("#frmSave-parroquiaInstance").validate({
        errorClass     : "help-block",
        errorElement   : "span",
        errorPlacement : function (error, element) {
            if (element.parent().hasClass("input-group")) {
                error.insertAfter(element.parent());
            } else {
                error.insertAfter(element);
            }
            element.parents(".grupo").addClass('has-error');
            element.closest(".form-group").addClass('error');
        },
        success        : function (label, element) {
            label.parents(".grupo").removeClass('has-error');
            $(element).closest(".form-group").removeClass('error');
            label.remove();
        },
        highlight      : function (element) {
            $(element).addClass('is-invalid');
        },
        unhighlight    : function (element) {
            $(element).removeClass('is-invalid');
        }
    });

    $(".form-control-tedein").keydown(function (ev) {
        if (ev.keyCode === 13) {
            submitFormParroquia();
            return false;
        }
        return true;
    });

    $(document).on('keydown', '#codigo', function(ev) {
        if (!validarSoloNumeros(ev)) {
            ev.preventDefault();
            return false;
        }
    });

</script>

