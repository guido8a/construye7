<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title><g:layoutTitle default="Grails"/></title>
    <asset:link rel="icon" href="favicon.ico" type="image/x-ico"/>
    <asset:javascript src="application.js"/>
    <asset:stylesheet src="application.css"/>
    <g:layoutHead/>

    <style>

    /* ===== NAVBAR TEDEIN ===== */
    .tedein-navbar {
        background: linear-gradient(135deg, #003a4a 0%, #006b7a 100%);
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
        padding: 8px 0;
        z-index: 1030;
    }

    .tedein-navbar .navbar-nav .nav-link {
        color: rgba(255, 255, 255, 0.85) !important;
        font-weight: 500;
        font-size: 14px;
        padding: 8px 14px !important;
        border-radius: 8px;
        transition: all 0.2s ease;
    }

    .tedein-navbar .navbar-nav .nav-link:hover,
    .tedein-navbar .navbar-nav .nav-link:focus {
        color: #fff !important;
        background: rgba(255, 255, 255, 0.12);
    }

    .tedein-navbar .dropdown-menu {
        border: none;
        border-radius: 12px;
        box-shadow: 0 12px 32px rgba(0, 0, 0, 0.18);
        padding: 8px;
        margin-top: 8px;
    }

    .tedein-navbar .dropdown-item {
        border-radius: 8px;
        padding: 8px 14px;
        font-size: 14px;
        transition: all 0.15s ease;
    }

    .tedein-navbar .dropdown-item:hover {
        background: rgba(0, 163, 163, 0.12);
        color: #00485a;
    }

    /* Brand */
    .tedein-brand {
        display: flex;
        align-items: center;
        gap: 10px;
        text-decoration: none;
        padding: 0;
    }

    .tedein-logo {
        height: 38px;
        width: auto;
        display: block;
        filter: drop-shadow(0 2px 4px rgba(0, 0, 0, 0.2));
    }

    .tedein-brand-text {
        color: #fff;
        font-weight: 700;
        font-size: 16px;
        letter-spacing: 0.05em;
    }

    /* Usuario */
    .tedein-user {
        display: flex;
        align-items: center;
        gap: 6px;
    }

    .tedein-perfil {
        opacity: 0.75;
        font-weight: 400;
    }

    /* Toggler (móvil) */
    .tedein-navbar .navbar-toggler {
        border-color: rgba(255, 255, 255, 0.3);
    }

    .tedein-navbar .navbar-toggler-icon {
        background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 30 30'%3e%3cpath stroke='rgba%28255,255,255,0.9%29' stroke-linecap='round' stroke-miterlimit='10' stroke-width='2' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
    }

    /* Ajuste para que el contenido no quede tapado por el navbar sticky */
    body {
        padding-top: 0; /* sticky-top ya reserva su espacio */
    }

    /* En móvil, el menú colapsado necesita fondo sólido */
    @media (max-width: 991.98px) {
        .tedein-navbar .navbar-collapse {
            background: rgba(0, 58, 74, 0.98);
            border-radius: 12px;
            margin-top: 10px;
            padding: 12px;
        }
    }
    </style>
</head>

<body style="background-color: #d8d8df">

%{--    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">--}%
%{--    <link href="https://getbootstrap.com/docs/5.3/assets/css/docs.css" rel="stylesheet">--}%
%{--    <title>Bootstrap Example</title>--}%
%{--    <script defer src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>--}%
%{--    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.2.1/css/all.min.css">--}%
<mn:menu title="${g.layoutTitle(default: 'G7')}"/>


%{--<nav class="navbar navbar-expand-lg bg-body border-bottom shadow-sm">--}%
%{--    <div class="container-lg">--}%
%{--        <a class="navbar-brand d-flex align-items-center" href="${request.contextPath}/">--}%
%{--            <asset:image class="w-75" src="grails.svg" alt="Grails Logo"/>--}%
%{--        </a>--}%
%{--    </div>--}%
%{--</nav>--}%

<div class="bg-body-tertiary">
    <div class="container-lg py-4">
        <g:flashMessages />
        <g:layoutBody/>
    </div>
</div>

<div id="spinner" class="position-absolute top-0 end-0 p-1" style="display:none;">
    <div class="spinner-border spinner-border-sm" role="status">
        <span class="visually-hidden">Loading...</span>
    </div>
</div>
%{--<asset:javascript src="application.js"/>--}%

<style>
.modal-body {
    background-color: #e8e8e8;
}
</style>

<asset:javascript src="bootstrap.bundle.min.js"/>
<asset:javascript src="bootbox.all.min.js"/>
<asset:javascript src="application.js"/>

</body>
</html>
