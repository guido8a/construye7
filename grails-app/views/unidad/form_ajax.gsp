<g:form class="tedein-form" name="frmUnidad" action="saveUnidad_ajax">
    <g:hiddenField name="id" value="${unidadInstance?.id}"/>

    <div class="row">
        <div class="col-md-3">
            <div class="form-group ${hasErrors(bean: unidadInstance, field: 'codigo', 'error')}">
                <label for="codigo" class="form-label-tedein">
                    <i class="bi bi-hash"></i>
                    Código
                </label>
                <div class="input-wrapper">
                    <g:textField name="codigo" maxlength="5"
                                 class="form-control-tedein required"
                                 placeholder="Ej: M2"
                                 value="${unidadInstance?.codigo}"
                                 />
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>

        <div class="col-md-9">
            <div class="form-group ${hasErrors(bean: unidadInstance, field: 'descripcion', 'error')}">
                <label for="descripcion" class="form-label-tedein">
                    <i class="bi bi-card-text"></i>
                    Descripción
                </label>
                <div class="input-wrapper">
                    <g:textField name="descripcion" maxlength="31"
                                 class="form-control-tedein allCaps required"
                                 placeholder="Ej: METRO CUADRADO"
                                 value="${unidadInstance?.descripcion}"/>
                    <p class="help-block ui-helper-hidden"></p>
                </div>
            </div>
        </div>
    </div>

</g:form>

<script type="text/javascript">
    var validator = $("#frmUnidad").validate({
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
            submitFormUnidad();
            return false;
        }
        return true;
    });
</script>

%{--<g:form class="form-horizontal" name="frmUnidad" action="saveUnidad_ajax">--}%
%{--    <g:hiddenField name="id" value="${unidadInstance?.id}"/>--}%

%{--    <div class="form-group ${hasErrors(bean: unidadInstance, field: 'codigo', 'error')} ">--}%
%{--        <span class="grupo">--}%
%{--            <label for="codigo" class="col-md-3 control-label text-info">--}%
%{--                Código--}%
%{--            </label>--}%
%{--            <span class="col-md-2">--}%
%{--                <g:textField name="codigo" maxlength="5" class="form-control required" value="${unidadInstance?.codigo}" readonly="${unidadInstance?.id ? true : false}"/>--}%
%{--                <p class="help-block ui-helper-hidden"></p>--}%
%{--            </span>--}%
%{--        </span>--}%
%{--    </div>--}%
%{--    <div class="form-group ${hasErrors(bean: unidadInstance, field: 'descripcion', 'error')} ">--}%
%{--        <span class="grupo">--}%
%{--            <label for="descripcion" class="col-md-3 control-label text-info">--}%
%{--                Descripción--}%
%{--            </label>--}%
%{--            <span class="col-md-6">--}%
%{--                <g:textField name="descripcion" maxlength="31" class="form-control allCaps required" value="${unidadInstance?.descripcion}"/>--}%
%{--                <p class="help-block ui-helper-hidden"></p>--}%
%{--            </span>--}%
%{--        </span>--}%
%{--    </div>--}%
%{--</g:form>--}%

%{--<script type="text/javascript">--}%
%{--    var validator = $("#frmUnidad").validate({--}%
%{--        errorClass     : "help-block",--}%
%{--        errorPlacement : function (error, element) {--}%
%{--            if (element.parent().hasClass("input-group")) {--}%
%{--                error.insertAfter(element.parent());--}%
%{--            } else {--}%
%{--                error.insertAfter(element);--}%
%{--            }--}%
%{--            element.parents(".grupo").addClass('has-error');--}%
%{--        },--}%
%{--        success        : function (label) {--}%
%{--            label.parents(".grupo").removeClass('has-error');--}%
%{--        }--}%
%{--    });--}%
%{--    $(".form-control").keydown(function (ev) {--}%
%{--        if (ev.keyCode === 13) {--}%
%{--            submitFormUnidad();--}%
%{--            return false;--}%
%{--        }--}%
%{--        return true;--}%
%{--    });--}%
%{--</script>--}%
