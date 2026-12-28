import seguridad.Prms

class MenuTagLib {
    static namespace = "mn"
    def dbConnectionService

    def menu = { attrs ->
        println("attrs " + attrs)

        def txt = ""
        def inicio = "${createLink(controller:'login', action: 'login')}"
        def items = [:]
        def usuario, perfil, dpto
        def cn = dbConnectionService.getConnection()
        def sql = ""

        if (session.usuario) {
            usuario = session.usuario
            perfil = session.perfil
            dpto = session.departamento
        }

//        println "Genera menu"

        def strItems = ""
        if (!attrs.title) {
            attrs.title = "Monitor"
        }
        attrs.title = attrs.title.toUpperCase()

        if (usuario && perfil) {
            sql = "select accn.accn__id, tpac__id, accnnmbr, accndscr, ctrlnmbr, mdlonmbr " +
                    "from prms, accn, ctrl, mdlo " +
                    "where prfl__id = ${perfil.id} and accn.accn__id = prms.accn__id and " +
                    "ctrl.ctrl__id = accn.ctrl__id and ctrlnmbr != 'No Asignado' and " +
                    "mdlo.mdlo__id = accn.mdlo__id and tpac__id = 1 " +
                    "order by mdloordn, accndscr"
//            println "sqlMenu: $sql"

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

        items.each { item ->
            strItems += '<li class="nav-item dropdown">'
            strItems += '<a href="#" class="nav-link dropdown-toggle" role="button" ' +
                    'data-bs-toggle="dropdown" aria-expanded="false">' + item.key + '</a>'
            strItems += '<ul class="dropdown-menu">'

            (item.value.size() / 2).toInteger().times {
                strItems += '<li><a class="dropdown-item" href="' +
                        item.value[it * 2 + 1] + '">' + item.value[it * 2] + '</a></li>'
            }
            strItems += '</ul>'
            strItems += '</li>'
        }

        def logoUrl = asset.assetPath(src: 'apli/logo.png')
//        println "logoUrl: $logoUrl"
//        def html = "<nav class=\"navbar navbar-default navbar-fixed-top navbar-inverse\" role=\"navigation\">"
        def html = "<nav class=\"navbar navbar-expand-lg\" style=\"background-color: #e8e8e8\">"

        html += "<div class=\"container-fluid\">"

        // Brand and toggle get grouped for better mobile display
//        html += '<div class="navbar-header">'
        html += '<button class="navbar-toggler" type="button"\n' +
                'data-bs-toggle="collapse" data-bs-target="#navbarMenu"\n' +
                'aria-controls="navbarMenu" aria-expanded="false" aria-label="Toggle navigation">'
        html += '<span class="navbar-toggler-icon"></span>'
        html += '</button>'
        html += '<a class="navbar-brand navbar-logo" href="' + g.createLink(controller: 'inicio', action: 'index') +
              '"> <img src="/assets/apli/logo.png" style="float:left; height:40px">' + '</a>'
//        println "--> ${html.size()}"
        // Collect the nav links, forms, and other content for toggling
        html += '<div class="collapse navbar-collapse" id="navbarMenu">'
        html += '<ul class="navbar-nav me-auto mb-2 mb-lg-0">'
        html += strItems
        html += '</ul>'

        if(usuario) {
            html += '<ul class="navbar-nav ms-auto">'
            html += '<li class="nav-item dropdown">'
            html += '<a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">' +
                    usuario?.login + ' (' + session?.perfil + ')' + '</a>'
            html += '<ul class="dropdown-menu dropdown-menu-end">'
            html += '<li><a  class="dropdown-item" href="' + g.createLink(controller: 'persona', action: 'personal') +
                    '"><i class="bi bi-lock"></i> Configuración</a></li>'
            html += '<li class="divider"></li>'
            html += '<li><a  class="dropdown-item" href="' + g.createLink(controller: 'login', action: 'logout') +
                    '"><i class="bi bi-power"></i> Salir</a></li>'
        } else {
            html += "<p class='text-info pull-right' style='font-size: 14px; margin-top: 20px'> " +
                    "<a href='http://www.tedein.com.ec\'>Auspiciado y Desarrollado por <strong>Tedein S.A.</strong></a></p>"
        }
        html += '</ul>'
        html += '</li>'
        html += '</ul>'

        html += '</div><!-- /.navbar-collapse -->'

        html += "</div>"

        html += "</nav>"
//        println "menu: $html"
        out << html
    }

}
