import seguridad.Prms

class MenuTagLib {
    static namespace = "mn"
    def dbConnectionService

    def menu = { attrs ->
        def txt = ""
        def inicio = "${createLink(controller:'login', action: 'login')}"
        def items = [:]
        def usuario, perfil, dpto
        def cn = dbConnectionService.getConnection()
        def sql = ""

        if (session.usuario) {
            usuario = session.usuario
            perfil  = session.perfil
            dpto    = session.departamento
        }

        def strItems = ""
        if (!attrs.title) attrs.title = "Monitor"
        attrs.title = attrs.title.toUpperCase()

        if (usuario && perfil) {
            sql = "select accn.accn__id, tpac__id, accnnmbr, accndscr, ctrlnmbr, mdlonmbr " +
                    "from prms, accn, ctrl, mdlo " +
                    "where prfl__id = ${perfil.id} and accn.accn__id = prms.accn__id and " +
                    "ctrl.ctrl__id = accn.ctrl__id and ctrlnmbr != 'No Asignado' and " +
                    "mdlo.mdlo__id = accn.mdlo__id and tpac__id = 1 " +
                    "order by mdloordn, accndscr"

            cn.eachRow(sql.toString()) { d ->
                if (!items[d.mdlonmbr]) {
                    items.put(d.mdlonmbr, [d.accndscr, g.createLink(controller: d.ctrlnmbr, action: d.accnnmbr)])
                } else {
                    items[d.mdlonmbr].add(d.accndscr)
                    items[d.mdlonmbr].add(g.createLink(controller: d.ctrlnmbr, action: d.accnnmbr))
                }
            }
        } else {
            items = ["Inicio": ["Abandonar el Sistema", inicio]]
        }

        // ---- Construcción de items de menú ----
        items.each { item ->
            strItems += '<li class="nav-item dropdown">'
            strItems += '<a href="#" class="nav-link dropdown-toggle" role="button" ' +
                    'data-bs-toggle="dropdown" aria-expanded="false">' + item.key + '</a>'
            strItems += '<ul class="dropdown-menu">'
            (item.value.size() / 2).toInteger().times {
                strItems += '<li><a class="dropdown-item" href="' +
                        item.value[it * 2 + 1] + '">' + item.value[it * 2] + '</a></li>'
            }
            strItems += '</ul></li>'
        }

        // ---- Logo (usar assetPath, no URL hardcodeada) ----
        def logoUrl = asset.assetPath(src: 'apli/logo.png')
        def homeUrl = g.createLink(controller: 'inicio', action: 'index')

        // ---- HTML del navbar ----
        def html = ""
        html += '<nav class="navbar navbar-expand-lg navbar-dark tedein-navbar sticky-top" role="navigation">'
        html +=   '<div class="container-fluid">'

        // Toggler
        html +=     '<button class="navbar-toggler" type="button" data-bs-toggle="collapse" ' +
                'data-bs-target="#navbarMenu" aria-controls="navbarMenu" ' +
                'aria-expanded="false" aria-label="Toggle navigation">' +
                '<span class="navbar-toggler-icon"></span></button>'

        // Brand
        html +=     '<a class="navbar-brand tedein-brand" href="' + homeUrl + '">' +
                '<img src="' + logoUrl + '" alt="Logo" class="tedein-logo"/>' +
                '<span class="tedein-brand-text">' + attrs.title + '</span>' +
                '</a>'

        // Collapse
        html +=     '<div class="collapse navbar-collapse" id="navbarMenu">'
        html +=       '<ul class="navbar-nav me-auto mb-2 mb-lg-0">'
        html +=         strItems
        html +=       '</ul>'

        if (usuario) {
            html +=     '<ul class="navbar-nav ms-auto">'
            html +=       '<li class="nav-item dropdown">'
            html +=         '<a href="#" class="nav-link dropdown-toggle tedein-user" ' +
                    'data-bs-toggle="dropdown" aria-expanded="false">' +
                    '<i class="bi bi-person-circle"></i> ' +
                    usuario?.login + ' <small class="tedein-perfil">(' + session?.perfil + ')</small>' +
                    '</a>'
            html +=         '<ul class="dropdown-menu dropdown-menu-end">'
            html +=           '<li><a class="dropdown-item" href="' +
                    g.createLink(controller: 'persona', action: 'personal') + '">' +
                    '<i class="bi bi-gear"></i> Configuración</a></li>'
            html +=           '<li><hr class="dropdown-divider"></li>'
            html +=           '<li><a class="dropdown-item text-danger" href="' +
                    g.createLink(controller: 'login', action: 'logout') + '">' +
                    '<i class="bi bi-power"></i> Salir</a></li>'
            html +=         '</ul>'
            html +=       '</li>'
            html +=     '</ul>'
        } else {
            html +=     '<ul class="navbar-nav ms-auto">'
            html +=       '<li class="nav-item">' +
                    '<a class="nav-link" href="http://www.tedein.com.ec" target="_blank">' +
                    'Auspiciado por <strong>Tedein S.A.</strong></a></li>'
            html +=     '</ul>'
        }

        html +=     '</div>' // collapse
        html +=   '</div>'   // container-fluid
        html += '</nav>'

        out << html
    }
}