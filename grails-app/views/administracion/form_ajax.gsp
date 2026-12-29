
<g:form class="form-horizontal tedein-form" name="frmAdministracion" action="saveAdministracion_ajax">
    <g:hiddenField name="id" value="${administracionInstance?.id}"/>

    <div class="form-group ${hasErrors(bean: administracionInstance, field: 'nombrePrefecto', 'error')}">
        <label for="nombrePrefecto" class="form-label-tedein">
            <i class="bi bi-person-badge"></i>
            Nombre prefecto
        </label>
        <div class="input-wrapper">
            <g:textField name="nombrePrefecto" maxlength="63"
                         class="form-control form-control-tedein required"
                         placeholder="Ej: Juan Pérez"
                         value="${administracionInstance?.nombrePrefecto}"/>
            <p class="help-block ui-helper-hidden"></p>
        </div>
    </div>

    <div class="form-group ${hasErrors(bean: administracionInstance, field: 'descripcion', 'error')}">
        <label for="descripcion" class="form-label-tedein">
            <i class="bi bi-card-text"></i>
            Descripción
        </label>
        <div class="input-wrapper">
            <g:textField name="descripcion" maxlength="63"
                         class="form-control form-control-tedein required"
                         placeholder="Ej: Administración 2024-2028"
                         value="${administracionInstance?.descripcion}"/>
            <p class="help-block ui-helper-hidden"></p>
        </div>
    </div>

    <div class="form-row-tedein">
        <div class="form-group ${hasErrors(bean: administracionInstance, field: 'fechaInicio', 'error')}">
            <label for="fechaInicio" class="form-label-tedein">
                <i class="bi bi-calendar-event"></i>
                Fecha inicio
            </label>
            <div class="input-wrapper">
                <input type="date"
                       name="fechaInicio"
                       id="fechaInicio"
                       class="form-control"
                       value="${administracionInstance?.fechaInicio ? administracionInstance.fechaInicio.toLocalDateTime().toLocalDate().format(java.time.format.DateTimeFormatter.ofPattern('yyyy-MM-dd')) : ''}"
                />
            </div>
        </div>

        <div class="form-group ${hasErrors(bean: administracionInstance, field: 'fechaFin', 'error')}">
            <label for="fechaFin" class="form-label-tedein">
                <i class="bi bi-calendar-check"></i>
                Fecha fin
            </label>
            <div class="input-wrapper">
                <input type="date"
                       name="fechaFin"
                       id="fechaFin"
                       class="form-control"
                       value="${administracionInstance?.fechaFin ? administracionInstance.fechaFin.toLocalDateTime().toLocalDate().format(java.time.format.DateTimeFormatter.ofPattern('yyyy-MM-dd')) : ''}"
                />
            </div>
        </div>
    </div>

</g:form>

<script type="text/javascript">

    var validator = $("#frmAdministracion").validate({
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

    $(".form-control").keydown(function (ev) {
        if (ev.keyCode === 13) {
            submitFormAdministracion();
            return false;
        }
        return true;
    });
</script>
