<%@ page import="geografia.Provincia" %>

<%@ page import="geografia.Provincia" %>

<g:form class="tedein-form" name="frmSave-cantonInstance" action="save_ajax">
    <g:hiddenField name="id" value="${cantonInstance?.id}"/>
    <div class="row">
        <div class="col-md-3">
            <div class="form-group ${hasErrors(bean: cantonInstance, field: 'numero', 'error')}">
                <label for="numero" class="form-label-tedein">
                    <i class="bi bi-hash"></i> Número
                </label>

                <div class="input-wrapper">
                    <g:textField name="numero" maxlength="4"
                                 class="form-control-tedein numeroV required number"
                                 placeholder="Ej: 01"
                                 value="${cantonInstance?.numero}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>

        <div class="col-md-9">
            <div class="form-group ${hasErrors(bean: cantonInstance, field: 'nombre', 'error')}">
                <label for="nombre" class="form-label-tedein">
                    <i class="bi bi-tag"></i> Nombre
                </label>

                <div class="input-wrapper">
                    <g:textField name="nombre" maxlength="63"
                                 class="form-control-tedein required"
                                 placeholder="Ej: Quito"
                                 value="${cantonInstance?.nombre}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col-md-6">
            <div class="form-group  ${hasErrors(bean: cantonInstance, field: 'provincia', 'error')}">
                <label for="provincia" class="form-label-tedein">
                    <i class="bi bi-geo-alt-fill"></i> Provincia
                </label>
                <div class="input-wrapper">
                    <g:select id="provincia" name="provincia"
                              from="${geografia.Provincia.list()}"
                              optionKey="id" optionValue="nombre"
                              class="many-to-one form-control-tedein"
                              value="${cantonInstance?.provincia?.id ?: geografia.Provincia.get(padre)?.id}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col-md-6">
            <div class="form-group ${hasErrors(bean: cantonInstance, field: 'latitud', 'error')}">
                <label for="latitud" class="form-label-tedein">
                    <i class="bi bi-geo"></i> Latitud
                </label>

                <div class="input-wrapper">
                    <g:textField name="latitud"
                                 class="form-control-tedein number"
                                 placeholder="-0.220164"
                                 value="${cantonInstance?.latitud}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>

        <div class="col-md-6">
            <div class="form-group ${hasErrors(bean: cantonInstance, field: 'longitud', 'error')}">
                <label for="longitud" class="form-label-tedein">
                    <i class="bi bi-geo"></i> Longitud
                </label>

                <div class="input-wrapper">
                    <g:textField name="longitud"
                                 class="form-control-tedein number"
                                 placeholder="-78.512785"
                                 value="${cantonInstance?.longitud}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>
    </div>

</g:form>
<script type="text/javascript">
    var validator = $("#frmSave-cantonInstance").validate({
        errorClass: "help-block",
        errorElement: "span",
        errorPlacement: function (error, element) {
            if (element.parent().hasClass("input-group")) {
                error.insertAfter(element.parent());
            } else {
                error.insertAfter(element);
            }
            element.parents(".grupo").addClass('has-error');
            element.closest(".form-group").addClass('error');
        },
        success: function (label, element) {
            label.parents(".grupo").removeClass('has-error');
            $(element).closest(".form-group").removeClass('error');
            label.remove();
        },
        highlight: function (element) {
            $(element).addClass('is-invalid');
        },
        unhighlight: function (element) {
            $(element).removeClass('is-invalid');
        }
    });

    $(".form-control-tedein").keydown(function (ev) {
        if (ev.keyCode === 13) {
            submitForm();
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

