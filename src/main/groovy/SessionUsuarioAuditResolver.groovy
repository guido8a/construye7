import grails.plugin.springsecurity.SpringSecurityService
import grails.plugins.orm.auditable.resolvers.DefaultAuditRequestResolver
import org.grails.web.servlet.mvc.GrailsWebRequest
import grails.plugins.orm.auditable.resolvers.DefaultAuditRequestResolver

/** audit sin SpringSecurity
//class SessionUsuarioAuditResolver extends DefaultAuditRequestResolver {
//    @Override
//    String getCurrentActor() {
//        GrailsWebRequest request = GrailsWebRequest.lookup()
//        def usuario = request?.session?.getAttribute('usuario')
//        return usuario ? usuario.toString() : super.getCurrentActor()
//    }
//}

/** audit con SpringSecurity **/
class SessionUsuarioAuditResolver extends DefaultAuditRequestResolver {

    SpringSecurityService springSecurityService

    @Override
    String getCurrentActor() {
        // Obtener el nombre de usuario actual desde Spring Security
        def principal = springSecurityService?.principal
        if (principal) {
            return principal.username ?: super.getCurrentActor()
        }
        return super.getCurrentActor()
    }
}