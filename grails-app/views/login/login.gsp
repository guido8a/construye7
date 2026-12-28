<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <meta name="layout" content="login">
    <title>Login</title>
    <style type="text/css">
    .titl {
        font-family: 'open sans condensed';
        font-weight: bold;
        text-shadow: -2px 2px 1px rgba(0, 0, 0, 0.25);
    }
    .logo img {
        margin-top: 40px;
    }
    </style>
</head>

<body>

<div style="text-align: center; margin-top: 22px; min-height: 700px; background-color: #d8d8df" class="well">
    <div class="centrado">
        <h1 class="titl" style="font-size: 32px;">${empr?.empresa}</h1>
        <h1 class="titl" style="font-size: 24px;">${raw(empr?.nombre)}</h1>
        <h1 class="titl" style="font-size: 24px; color: #904040">Sistema Mejorado - Producción</h1>

        <div class="dialog ui-corner-all logo">
            <div>
%{--                <img src="${resource(dir: 'images/apli', file: 'portada.jpeg')}"/>--}%
                <asset:image src="apli/portada.jpeg" width="40%" height="40%"/>
            </div>

            <div style="width: 100%; height: 40px; float: left; margin-bottom: 30px; text-align: center">
                <!-- Botón que abre el modal (Bootstrap 5) -->
                <button type="button" class="btn btn-primary" style="width: 120px; margin-top: 20px"
                        data-bs-toggle="modal" data-bs-target="#modal-ingreso">
                    <i class="icon-off"></i> Ingresar
                </button>
            </div>

            <div style="text-align: center; color: #004060; margin-top: 90px;">
                Desarrollado por: TEDEIN S.A. Versión ${message(code: 'version', default: '1.1.0x')}
            </div>
        </div>
    </div>
</div>

<!-- Modal de ingreso (Bootstrap 5) -->
<div class="modal fade" id="modal-ingreso" tabindex="-1" aria-labelledby="modalIngresoLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalIngresoLabel">Ingreso al Sistema</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
            </div>

            <div class="modal-body">
                <p class="text-info">
                    Favor ingrese al sistema con la misma contraseña que usa para ingresar al SAD-WEB
                </p>

                <g:form name="frmLogin" controller="login" action="authenticate" class="form-horizontal">
                    <div class="mb-3">
                        <label class="form-label" for="login">Usuario</label>
                        <input name="username" id="login" type="text" class="form-control required"
                               placeholder="Usuario" required autofocus>
                    </div>

                    <div class="mb-3">
                        <label class="form-label" for="pass">Contraseña</label>
                        <input name="password" id="pass" type="password" class="form-control required"
                               placeholder="Contraseña" required>
                    </div>

                    <div class="d-grid">
                        <button type="submit" class="btn btn-primary btn-lg">
                            <i class="fa fa-lock"></i> Validar
                        </button>
                    </div>
                </g:form>
            </div>
        </div>
    </div>
</div>

<!-- Cargar el JS de la aplicación al final del body -->
<asset:javascript src="application.js"/>

<script type="text/javascript">
    // Si hay un mensaje flash (login fallido), reabrir el modal automáticamente
    <g:if test="${flash.message}">
    document.addEventListener('DOMContentLoaded', function () {
        const modalEl = document.getElementById('modal-ingreso');
        const modal = bootstrap.Modal.getOrCreateInstance(modalEl);
        modal.show();
    });
    </g:if>
</script>

</body>
</html>