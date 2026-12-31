<%@ page import="geografia.Parroquia" %>
<g:form class="tedein-form" name="frmSave-comunidadInstance" action="save_ajax">
    <g:hiddenField name="id" value="${comunidadInstance?.id}"/>

    <div class="row">
        <div class="col-md-4">
            <div class="form-group ${hasErrors(bean: comunidadInstance, field: 'numero', 'error')}">
                <label for="numero" class="form-label-tedein">
                    <i class="bi bi-hash"></i>
                    Número
                </label>
                <div class="input-wrapper">
                    <g:textField name="numero" maxlength="8"
                                 class="form-control-tedein required"
                                 placeholder="Ej: 001"
                                 value="${comunidadInstance?.numero}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>
        <div class="col-md-8">
            <div class="form-group ${hasErrors(bean: comunidadInstance, field: 'nombre', 'error')}">
                <label for="nombre" class="form-label-tedein">
                    <i class="bi bi-tag"></i>
                    Nombre
                </label>
                <div class="input-wrapper">
                    <g:textField name="nombre" maxlength="63"
                                 class="form-control-tedein allCaps required"
                                 placeholder="Ej: SAN JOSÉ DE CHALTURA"
                                 value="${comunidadInstance?.nombre}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col-md-12">
            <div class="form-group ${hasErrors(bean: comunidadInstance, field: 'parroquia', 'error')}">
                <label for="parroquia" class="form-label-tedein">
                    <i class="bi bi-geo"></i>
                    Parroquia
                </label>
                <div class="input-wrapper">
                    <g:select id="parroquia" name="parroquia"
                              from="${geografia.Parroquia.list().sort{it.nombre}}"
                              optionKey="id"
                              class="many-to-one form-control-tedein"
                              value="${comunidadInstance?.parroquia?.id ?: Parroquia.get(padre)?.id}"
                              />
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col-md-6">
            <div class="form-group ${hasErrors(bean: comunidadInstance, field: 'latitud', 'error')}">
                <label for="latitud" class="form-label-tedein">
                    <i class="bi bi-geo"></i>
                    Latitud
                </label>
                <div class="input-wrapper">
                    <g:textField name="latitud"
                                 class="form-control-tedein number"
                                 placeholder="-0.220164"
                                 value="${comunidadInstance?.latitud}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>

        <div class="col-md-6">
            <div class="form-group ${hasErrors(bean: comunidadInstance, field: 'longitud', 'error')}">
                <label for="longitud" class="form-label-tedein">
                    <i class="bi bi-geo"></i>
                    Longitud
                </label>
                <div class="input-wrapper">
                    <g:textField name="longitud"
                                 class="form-control-tedein number"
                                 placeholder="-78.512785"
                                 value="${comunidadInstance?.longitud}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>
    </div>

</g:form>

<script type="text/javascript">
    var validator = $("#frmSave-comunidadInstance").validate({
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
            submitFormComunidad();
            return false;
        }
        return true;
    });

    $(document).on('keydown', '#numero', function(ev) {
        if (!validarSoloNumeros(ev)) {
            ev.preventDefault();
            return false;
        }
    });


</script>

