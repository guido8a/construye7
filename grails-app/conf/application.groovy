

// Added by the Audit-Logging plugin:
grails.plugin.springsecurity.failureHandler.defaultFailureUrl = '/login/login'
grails.plugin.springsecurity.auth.loginFormUrl = '/login/login'  //va a login y no a auth
grails.plugin.springsecurity.successHandler.alwaysUseDefault = true
grails.plugin.springsecurity.successHandler.defaultTargetUrl = '/login/perfiles'
grails.plugin.auditLog.auditDomainClassName = 'audit.Audit'
grails.plugin.springsecurity.successHandler.defaultTargetUrl = '/login/perfiles'
grails.plugin.springsecurity.logout.postOnly = false  //false = Get también puede cerrar la session
grails.plugin.springsecurity.rejectIfNoRule = true //con false acepta cualquier usuario incluso no logeado
grails.plugin.springsecurity.authority.nameField = 'nombre'

grails {
    plugin {
        auditLog {
            verbose = true
            failOnError = true  // ← Clave: si falla la escritura de auditoría, lanza una excepción en lugar de fallar silenciosamente
        }
    }
}

// application.groovy

grails.plugin.springsecurity.userLookup.userDomainClassName = 'seguridad.Persona'
grails.plugin.springsecurity.userLookup.authorityJoinClassName = 'seguridad.Sesion'
grails.plugin.springsecurity.authority.className = 'seguridad.Perfil'

grails.plugin.springsecurity.controllerAnnotations.staticRules = [
        [pattern: '/',              access: ['permitAll']],
        [pattern: '/error',         access: ['permitAll']],
        [pattern: '/index',         access: ['permitAll']],
        [pattern: '/index.gsp',     access: ['permitAll']],
        [pattern: '/assets/**',     access: ['permitAll']],
        [pattern: '/**/js/**',      access: ['permitAll']],
        [pattern: '/**/css/**',     access: ['permitAll']],
        [pattern: '/**/images/**',  access: ['permitAll']],
        [pattern: '/**/favicon.ico', access: ['permitAll']],
        [pattern: '/login/**',      access: ['permitAll']],
        [pattern: '/logout/**',     access: ['permitAll']],


//        [pattern: '/inicio/**', access: ['ROLE_USUARIO', 'ROLE_ADMIN', 'ROLE_APUS']]  //ok
        [pattern: '/anio/**', access: ['ROLE_ADMIN', 'ROLE_APUS']],  //ok
        [pattern: '/inicio/**', access: ['IS_AUTHENTICATED_FULLY']],
        [pattern: '/administracion/**', access: ['ROLE_ADMINISTRADOR DE SOFTWARE']],
        [pattern: '/canton/**', access: ['ROLE_ADMINISTRADOR DE SOFTWARE']],
        [pattern: '/parroquia/**', access: ['ROLE_ADMINISTRADOR DE SOFTWARE']],
        [pattern: '/comunidad/**', access: ['ROLE_ADMINISTRADOR DE SOFTWARE']],
        [pattern: '/tipoItem/**', access: ['ROLE_ADMINISTRADOR DE SOFTWARE']],
        [pattern: '/unidad/**', access: ['ROLE_ADMINISTRADOR DE SOFTWARE']],
        [pattern: '/grupo/**', access: ['ROLE_ADMINISTRADOR DE SOFTWARE']],
//        "cualquier rol que no esté vacío"
//        [pattern: '/inicio/**', access: ["authentication.authenticated"]]

//        si el usuario tiene al menos una autoridad
//        [pattern: '/inicio/**', access: ["authentication.authorities.size() > 0"]]
]