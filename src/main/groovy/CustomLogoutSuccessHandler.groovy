import grails.plugin.springsecurity.SpringSecurityService
import org.springframework.security.core.Authentication
import org.springframework.security.web.authentication.logout.LogoutSuccessHandler
import org.springframework.security.web.authentication.logout.SimpleUrlLogoutSuccessHandler
import jakarta.servlet.http.HttpServletRequest
import jakarta.servlet.http.HttpServletResponse

class CustomLogoutSuccessHandler extends SimpleUrlLogoutSuccessHandler {

    @Override
    void onLogoutSuccess(HttpServletRequest request, HttpServletResponse response, Authentication authentication) {
        def session = request.getSession(false)
        if (session) {
            def activo = SesionActiva.findByIdSesion(session.id)
            if (activo) {
                activo.fechaFin = new Date()
                activo.activo = 'N'
                activo.save(flush: true)
            }
        }
        super.onLogoutSuccess(request, response, authentication)
    }
}