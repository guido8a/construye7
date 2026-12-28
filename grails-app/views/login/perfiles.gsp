<%@ page contentType="text/html;charset=UTF-8" %>
<html>
    <head>
%{--        <link href="${resource(dir: 'bootstrap-3.1.1/css', file: 'bootstrap-theme-spacelab.css')}" rel="stylesheet">--}%

        <meta name="layout" content="login">
        <title>Perfil</title>
        <style type="text/css">
        .ventana {
            width: 300px;
            background-color: #d8d8df;
            border: 1px solid #999;
            border-radius: 6px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
            overflow: hidden;
            padding: 30px;
        }
        </style>
    </head>

    <body>

    <div style="text-align: center; margin-top: 50px; height: ${(flash.message) ? '650' : '580'}px; background-color: #d8d8df" class="well">

        <elm:flashMessage tipo="${flash.tipo}" icon="${flash.icon}"
                          clase="${flash.clase}">${flash.message}</elm:flashMessage>

        <h3>Seleccione su perfil de trabajo</h3>
        <div style="margin-top: 40px">
%{--            <i class="fa fa-4x fa-users text-success"></i>--}%
            <i class="bi bi-people text-success" style="font-size: 4rem;"></i>
        </div>

        <div style="text-align: center; width: 100%; margin-left: 38%; margin-top: 5%">
            <elm:flashMessage tipo="${flash.tipo}" icon="${flash.icon}" clase="${flash.clase}">${flash.message}</elm:flashMessage>

            <g:form name="frmLogin" controller="login" action="savePer" class="form-signin well ventana" role="form">
                <h3 class="text-center">Perfil</h3>
                <g:select name="prfl" class="form-select" from="${perfilesUsr}" optionKey="id" optionValue="perfil"/>
                <div class="divBtn" style="margin-top: 40px">
                    <a href="#" class="btn btn-primary btn-lg btn-block btn-login" id="btnPerfiles" style="width: 140px; margin: auto">
                        <i class="fa fa-lock"></i> Entrar
                    </a>
                </div>
            </g:form>
        </div>
    </div>


    <script type="text/javascript">
        $(function () {
            var $frm = $("#frmLogin");

            // Validación con jQuery Validate (si está cargado)
            if ($.fn.validate) {
                $frm.validate();
            }

            function doLogin() {
                if ($.fn.validate ? $frm.valid() : true) {
                    // cargarLoader("Cargando...");
                    $("#btnPerfiles").replaceWith($("#cargando"));
                    $frm.submit();
                }
            }

            $("#btnPerfiles").click(function (e) {
                e.preventDefault();
                doLogin();
            });

            $("input").keyup(function (ev) {
                if (ev.keyCode === 13) {
                    e.preventDefault();  // evita doble submit si hay button submit
                    doLogin();
                }
            });
        });
    </script>

    </body>
</html>