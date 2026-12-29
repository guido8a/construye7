%{--<style type="text/css">--}%
%{--/* ===== FORMULARIO TEDEIN ===== */--}%
%{--.tedein-form {--}%
%{--    padding: 8px 4px 4px;--}%
%{--}--}%

%{--.tedein-form .form-group {--}%
%{--    margin-bottom: 18px;--}%
%{--}--}%

%{--.tedein-form .form-label-tedein {--}%
%{--    display: flex;--}%
%{--    align-items: center;--}%
%{--    gap: 6px;--}%
%{--    font-size: 12px;--}%
%{--    font-weight: 700;--}%
%{--    letter-spacing: 0.06em;--}%
%{--    text-transform: uppercase;--}%
%{--    color: var(--brand-primary, #00485a);--}%
%{--    margin-bottom: 6px;--}%
%{--}--}%

%{--.tedein-form .form-label-tedein i {--}%
%{--    font-size: 14px;--}%
%{--    line-height: 1;--}%
%{--    color: var(--brand-accent, #00a3a3);--}%
%{--}--}%

%{--.tedein-form .form-control-tedein {--}%
%{--    border-radius: 10px;--}%
%{--    border: 1px solid #d5dde2;--}%
%{--    padding: 11px 14px;--}%
%{--    font-size: 14px;--}%
%{--    transition: all 0.2s ease;--}%
%{--    background: #fff;--}%
%{--    box-shadow: none;--}%
%{--}--}%

%{--.tedein-form .form-control-tedein:focus {--}%
%{--    border-color: var(--brand-accent, #00a3a3);--}%
%{--    box-shadow: 0 0 0 3px rgba(0, 163, 163, 0.18);--}%
%{--    outline: none;--}%
%{--}--}%

%{--.tedein-form .form-control-tedein::placeholder {--}%
%{--    color: #a8b3ba;--}%
%{--    font-size: 13px;--}%
%{--}--}%

%{--.tedein-form .form-row-tedein {--}%
%{--    display: grid;--}%
%{--    grid-template-columns: 1fr 1fr;--}%
%{--    gap: 14px;--}%
%{--}--}%

%{--.tedein-form .form-row-tedein .form-group {--}%
%{--    margin-bottom: 0;--}%
%{--}--}%

%{--/* Errores de validación */--}%
%{--.tedein-form .help-block {--}%
%{--    display: block;--}%
%{--    margin-top: 4px;--}%
%{--    font-size: 12px;--}%
%{--    color: #c0392b;--}%
%{--    font-weight: 600;--}%
%{--}--}%

%{--.tedein-form .form-group.error .form-control-tedein,--}%
%{--.tedein-form .has-error .form-control-tedein {--}%
%{--    border-color: #c0392b;--}%
%{--    box-shadow: 0 0 0 3px rgba(192, 57, 43, 0.12);--}%
%{--}--}%

%{--.tedein-form .form-group.error .form-label-tedein,--}%
%{--.tedein-form .has-error .form-label-tedein {--}%
%{--    color: #c0392b;--}%
%{--}--}%

%{--/* Bootstrap 3 datetimepicker adaptado al look */--}%
%{--.bootstrap-datetimepicker-widget {--}%
%{--    border-radius: 12px;--}%
%{--    box-shadow: 0 12px 32px rgba(0, 0, 0, 0.18);--}%
%{--    border: none;--}%
%{--    padding: 8px;--}%
%{--}--}%

%{--.bootstrap-datetimepicker-widget table td.active,--}%
%{--.bootstrap-datetimepicker-widget table td.active:hover {--}%
%{--    background: var(--brand-gradient, linear-gradient(135deg, #003a4a 0%, #006b7a 100%));--}%
%{--    border-radius: 6px;--}%
%{--}--}%

%{--/* Responsive: en móvil, fechas apiladas */--}%
%{--@media (max-width: 576px) {--}%
%{--    .tedein-form .form-row-tedein {--}%
%{--        grid-template-columns: 1fr;--}%
%{--    }--}%
%{--    .tedein-form .form-row-tedein .form-group {--}%
%{--        margin-bottom: 18px;--}%
%{--    }--}%
%{--}--}%
%{--</style>--}%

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
