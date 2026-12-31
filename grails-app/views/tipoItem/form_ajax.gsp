<g:form class="tedein-form" name="frmTipoItem" action="saveTipoItem_ajax">
    <g:hiddenField name="id" value="${tipoItemInstance?.id}"/>

    <div class="row">
        <div class="col-md-3">
            <div class="form-group ${hasErrors(bean: tipoItemInstance, field: 'codigo', 'error')}">
                <label for="codigo" class="form-label-tedein">
                    <i class="bi bi-hash"></i>
                    Código
                </label>
                <div class="input-wrapper">
                    <g:textField name="codigo" maxlength="1"
                                 class="form-control-tedein allCaps required"
                                 placeholder="Ej: I"
                                 value="${tipoItemInstance?.codigo}"
                                    />
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>

        <div class="col-md-9">
            <div class="form-group ${hasErrors(bean: tipoItemInstance, field: 'descripcion', 'error')}">
                <label for="descripcion" class="form-label-tedein">
                    <i class="bi bi-card-text"></i>
                    Descripción
                </label>
                <div class="input-wrapper">
                    <g:textField name="descripcion" maxlength="20"
                                 class="form-control-tedein allCaps required"
                                 placeholder="Ej: ÍTEM"
                                 value="${tipoItemInstance?.descripcion}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>
    </div>

</g:form>

<script type="text/javascript">
    var validator = $("#frmTipoItem").validate({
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
            submitFormTipoItem();
            return false;
        }
        return true;
    });
</script>
