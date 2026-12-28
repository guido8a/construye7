import grails.gorm.transactions.Transactional
import grails.plugin.springsecurity.userdetails.GrailsUser
import grails.plugin.springsecurity.userdetails.GrailsUserDetailsService
import grails.plugin.springsecurity.userdetails.NoStackUsernameNotFoundException
import org.springframework.security.core.authority.SimpleGrantedAuthority
import org.springframework.security.core.userdetails.UserDetails
import org.springframework.security.core.userdetails.UsernameNotFoundException
import seguridad.Persona
import seguridad.Sesn
import seguridad.Prfl

class PersonaUserDetailsService implements GrailsUserDetailsService {

    @Override
    UserDetails loadUserByUsername(String username, boolean loadRoles) throws UsernameNotFoundException {
        return loadUserByUsername(username)
    }

    @Override
    @Transactional(readOnly = true)
    UserDetails loadUserByUsername(String login) throws UsernameNotFoundException {
        Persona persona = Persona.findByLoginAndActivo(login, 1)
        println "persona ==> ${persona.password}"
        if (!persona) {
            throw new NoStackUsernameNotFoundException()
        }

        // Obtener todos los perfiles de esta persona
        def perfiles = Sesn.findAllByUsuario(persona)*.perfil
        println "perfiles ==> ${perfiles}"

        // Convertir Perfil a GrantedAuthority
        def authorities = perfiles.collect { perfil ->
            println "rol: ${perfil.nombre.toUpperCase()}"
            new SimpleGrantedAuthority("ROLE_${perfil.nombre.toUpperCase()}")
        }

        // Construir GrailsUser, pasando id, username, password, enabled y authorities
        return new GrailsUser(
                persona.login,          // username
                persona.password,       // password (debe ser un valor cifrado)
                persona.activo == 1,    // enabled
                true,                   // accountNonExpired
                true,                   // credentialsNonExpired
                true,                   // accountNonLocked
                authorities,            // authorities
                persona.id as Object              // id
        )
    }
}