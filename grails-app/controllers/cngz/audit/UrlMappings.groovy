package cngz.audit

class UrlMappings {

    static mappings = {
        "/$namespace/$controller/$action?/$id?(.$format)?" {}
        "/$controller/$action?/$id?(.$format)?"{
            constraints {
                // apply constraints here
            }
        }

        "/"(redirect: '/login/login')
//        "/"(controller: "login", action:"/login")  //equivalente a lo anterior

        "500"(view:'/error')
        "404"(view:'/notFound')
    }
}
