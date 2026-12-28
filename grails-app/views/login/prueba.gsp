<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Bootstrap Example</title>
    <!-- CSS -->
</head>
<body>
<!-- Example Code Start-->
<nav class="navbar navbar-expand-lg bg-body-tertiary">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">Navbar</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link active" aria-current="page" href="#">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#">Link</a>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                        Dropdown
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="#">Action</a></li>
                        <li><a class="dropdown-item" href="#">Another action</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="#">Something else here</a></li>
                    </ul>
                </li>
                <li class="nav-item">
                    <a class="nav-link disabled" aria-disabled="true">Disabled</a>
                </li>
            </ul>
            <form class="d-flex" role="search">
                <input class="form-control me-2" type="search" placeholder="Search" aria-label="Search">
                <button class="btn btn-outline-success" type="submit">Search</button>
            </form>
        </div>
    </div>
</nav>


<nav class="navbar navbar-expand-lg" style="background-color: #e8e8e8">
    <div class="container-fluid">
        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse" data-bs-target="#navbarMenu"
                aria-controls="navbarMenu" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <a class="navbar-brand navbar-logo" href="/inicio/index">
            <img src="/assets/apli/logo.png" style="float:left; height:40px">
        </a>

        <div class="collapse navbar-collapse" id="navbarMenu">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button"
                       data-bs-toggle="dropdown" aria-expanded="false">Inicio</a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="/inicio/inicio">Inicio</a></li>
                        <li><a class="dropdown-item" href="/descargas/manualAdmnDire">Manual Administración Directa</a></li>
                        <li><a class="dropdown-item" href="/descargas/manualAPU">Manual APU</a></li>
                        <li><a class="dropdown-item" href="/descargas/manualContratos">Manual Contratación</a></li>
                        <li><a class="dropdown-item" href="/descargas/manualEjec">Manual Ejecución</a></li>
                        <li><a class="dropdown-item" href="/descargas/manualFinanciero">Manual Financiero</a></li>
                        <li><a class="dropdown-item" href="/descargas/manualObras">Manual Obras</a></li>
                        <li><a class="dropdown-item" href="/descargas/manualOferentes">Manual Oferentes</a></li>
                        <li><a class="dropdown-item" href="/descargas/manualAdmnOfrt">Manual Oferentes GADLR</a></li>
                        <li><a class="dropdown-item" href="/descargas/manualRprt">Manual Reportes</a></li>
                    </ul>
                </li>

                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button"
                       data-bs-toggle="dropdown" aria-expanded="false">APU</a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="/mantenimientoItems/registro">1. Registro y Mant. de Items</a></li>
                        <li><a class="dropdown-item" href="/mantenimientoItems/precios">2. Registro y Mant. de Precios</a></li>
                        <li><a class="dropdown-item" href="/rubro/rubroPrincipal">3. Rubros</a></li>
                        <li><a class="dropdown-item" href="/grupo/arbol">4. Grupos de Rubros</a></li>
                        <li><a class="dropdown-item" href="/mantenimientoItems/vae">Registro y mant. del VAE</a></li>
                    </ul>
                </li>

                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button"
                       data-bs-toggle="dropdown" aria-expanded="false">Obras</a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="/descargas/especificaciones">Especificaciones Generales</a></li>
                        <li><a class="dropdown-item" href="/obra/registroObra">Registro de Obras</a></li>
                        <li><a class="dropdown-item" href="/reportes/index">Reportes</a></li>
                    </ul>
                </li>
            </ul>

            <ul class="navbar-nav ms-auto">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button"
                       data-bs-toggle="dropdown" aria-expanded="false">gochoa (APUS)</a>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="/persona/personal"><i class="fa fa-cogs"></i> Configuración</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="/login/logout"><i class="fa fa-power-off"></i> Salir</a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>
<!-- Example Code End -->
</body>
</html>