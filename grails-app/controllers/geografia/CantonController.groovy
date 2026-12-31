package geografia

import grails.gorm.transactions.Transactional

class CantonController {

    static allowedMethods = [save: "POST", update: "POST", delete: "POST"]

//    def loadTreePart = {
//        render(makeBasicTree(params.tipo, params.id))
//    }

//    def saveFromTree = {
//
//        switch (params.tipo) {
//
//            case "canton":
//
//                def cantonInstance
//                if (params.id) {
//                    cantonInstance = geografia.Canton.get(params.id)
//                    if (!cantonInstance) {
//                        flash.clase = "alert-error"
//                        flash.message = "No se encontró Canton con id " + params.id
//                        return
//                    }//no existe el objeto
//                    cantonInstance.properties = params
//                }//es edit
//                else {
//                    cantonInstance = new geografia.Canton(params)
//                } //es create
//                if (!cantonInstance.save(flush: true)) {
//                    flash.clase = "alert-error"
//                    def str = "<h4>No se pudo guardar Canton " + (cantonInstance.id ? cantonInstance.id : "") + "</h4>"
//
//                    str += "<ul>"
//                    cantonInstance.errors.allErrors.each { err ->
//                        def msg = err.defaultMessage
//                        err.arguments.eachWithIndex {  arg, i ->
//                            msg = msg.replaceAll("\\{" + i + "}", arg.toString())
//                        } ''
//                        str += "<li>" + msg + "</li>"
//                    }
//                    str += "</ul>"
//
//                    flash.message = str
//                    return
//                }
//
//                if (params.id) {
//                    flash.clase = "alert-success"
//                    flash.message = "Se ha actualizado correctamente Canton " + cantonInstance.nombre
//                } else {
//                    flash.clase = "alert-success"
//                    flash.message = "Se ha creado correctamente Canton " + cantonInstance.nombre
//                }
//                break;
//            case "parroquia":
//
//                def parroquiaInstance
//                if (params.id) {
//                    parroquiaInstance = geografia.Parroquia.get(params.id)
//                    if (!parroquiaInstance) {
//                        flash.clase = "alert-error"
////                        flash.message = "No se encontró Canton con id " + params.id
////                        redirect(action: 'list')
//                        return
//                    }//no existe el objeto
//                    parroquiaInstance.properties = params
//                }//es edit
//                else {
//                    parroquiaInstance = new geografia.Parroquia(params)
//                } //es create
//                if (!parroquiaInstance.save(flush: true)) {
//                    flash.clase = "alert-error"
//                    def str = "<h4>No se pudo guardar Parroquia " + (parroquiaInstance.id ? parroquiaInstance.id : "") + "</h4>"
//
//                    str += "<ul>"
//                    parroquiaInstance.errors.allErrors.each { err ->
//                        def msg = err.defaultMessage
//                        err.arguments.eachWithIndex {  arg, i ->
//                            msg = msg.replaceAll("\\{" + i + "}", arg.toString())
//                        }
//                        str += "<li>" + msg + "</li>"
//                    }
//                    str += "</ul>"
//
//                    flash.message = str
//                    render str
////                    redirect(action: 'list')
//
////                    loadTreePart()
//
//                    return
//                }
//
//                if (params.id) {
//                    flash.clase = "alert-success"
//                    flash.message = "Se ha actualizado correctamente parroquia " + parroquiaInstance.nombre
//
//                } else {
//                    flash.clase = "alert-success"
//                    flash.message = "Se ha creado correctamente Parroquia " + parroquiaInstance.nombre
//                }
//
//                break;
//
//            case "comunidad":
//
//                break;
//        }
//
//        render ("OK")
//    }

//    def deleteFromTree = {
//
//        switch (params.tipo) {
//
//            case "canton":
//                def canton = geografia.Canton.get(params.id)
//                def parroquias = geografia.Parroquia.findAllByCanton(canton)
//                def band = true
//                def p = [:]
//                p.actionName = "deleteFromTree: Canton"
//                p.controllerName = "Zona"
//                if (parroquias.size() != 0  ){
//
//                    render ("No se puede borrar el Cantón " + canton?.nombre)
//                }else {
//                    canton.delete(flush:  true)
//                    render ("OK")
//                }
//
//
//                break;
//            case "parroquia":
//
//                def parroquia = geografia.Parroquia.get(params.id)
//                def obra = Obra.findAllByParroquia(parroquia)
//                def comunidad = geografia.Comunidad.findAllByParroquia(parroquia)
//
//                params.actionName = "deleteFromTree: Parroquia"
//
//                if (comunidad.size() != 0 && obra.size() != 0 ){
//
//                    render("No se puede borrar la Parroquia " + parroquia.nombre)
//
//                } else {
//
//                    parroquia.delete(flush: true)
//                    render ("OK")
//                }
//                break;
//
//            case "comunidad":
//
//                def comunidad = geografia.Comunidad.get(params.id)
//
//                def obra = Obra.findAllByComunidad(comunidad)
//
//                params.actionName = "deleteFromTree: Comunidad"
//
//                comunidad.delete(flush:  true)
//                render ("OK")
//                break;
//        }
//    }

//    def editarCanton = {
//        def obj, crear
//        if (params.id) {
//            obj = geografia.Canton.get(params.id)
//            crear = false
//        } else {
//            obj = new geografia.Canton()
//            obj.provincia = geografia.Provincia.get(params.padre)
//            crear = true
//        }
//        return [cantonInstance: obj, tipo: params.tipo, crear: crear]
//    }
//    def editarParroquia = {
//        def obj, crear
//        if (params.id) {
//            obj = geografia.Parroquia.get(params.id)
//            crear = false
//        } else {
//            obj = new geografia.Parroquia()
//            obj.canton = geografia.Canton.get(params.padre)
//            crear = true
//        }
//        return [parroquiaInstance: obj, tipo: params.tipo, crear: crear]
//    }

//    def editarComunidad = {
//
//        def obj,crear
////        if (params.id){
////            obj =  Comunidad.get(params.id)
////            crear = false
////
////        }else {
////            obj = new Comunidad();
////            obj.parroquia = Parroquia.get(params.padre)
////            crear = true
////
////
////        }
//
//        return [comunidadInstance: obj, tipo: params.tipo, crear: crear]
//    }


//    def infoForTree = {
//        redirect(action: 'info' + (params.tipo).capitalize(), params: params)
//    }

//    def infoProvincia = {
//        def obj = geografia.Provincia.get(params.id)
//        return [provinciaInstance: obj]
//    }
//    def infoCanton = {
//        def obj = geografia.Canton.get(params.id)
//        return [cantonInstance: obj]
//    }
//    def infoParroquia = {
//        def obj = geografia.Parroquia.get(params.id)
//        return [parroquiaInstance: obj]
//    }
//
//    def infoComunidad = {
//        def obj = geografia.Comunidad.get(params.id)
//        return [comunidadInstance: obj]
//    }

    def arbol () {
    }

    def loadTreePart_ajax() {
        render(makeTreeNode(params))
    }

    def makeTreeNode(params) {
//        println "makeTreeNode.. $params"
        def id = params.id
        def tipo = ""
        def liId = ""
        def ico = ""

        if(id.contains("_")) {
            id = params.id.split("_")[1]
            tipo = params.id.split("_")[0]
        }

        if (!params.order) {
            params.order = "asc"
        }

        String tree = "", clase = "", rel = ""
        def padre
        def hijos = []

//        println "---> id: $id, tipo: $tipo, es #: ${id == '#'}"

        if (id == "#") {
            //root
//            def hh = Provincia.countByZonaIsNull()
            def hh = geografia.Provincia.count()
            if (hh > 0) {
                clase = "hasChildren jstree-closed"
            }
            tree = "<li id='root' class='root ${clase}' data-jstree='{\"type\":\"root\"}' data-level='0' >" +
                    "<a href='#' class='label_arbol'>División Geográfica</a>" +
                    "</li>"
        } else {
//            println "---- no es raiz... procesa: $tipo"

            if(id == 'root'){
                hijos = geografia.Provincia.findAll().sort{it.nombre}
                def data = ""
                ico = ", \"icon\":\"bi bi-geo-alt-fill text-success\""
                hijos.each { hijo ->
//                println "procesa ${hijo.nombre}"
                    clase = geografia.Canton.findByProvincia(hijo) ? "jstree-closed hasChildren" : "jstree-closed"
                    tree += "<li id='prov_" + hijo.id + "' class='" + clase + "' ${data} data-jstree='{\"type\":\"${"principal"}\" ${ico}}' >"
                    tree += "<a href='#' class='label_arbol'>" + hijo?.nombre + "</a>"
                    tree += "</li>"
                }
            }else{
                switch(tipo) {
                    case "prov":
                        hijos = geografia.Canton.findAllByProvincia(geografia.Provincia.get(id), [sort: params.sort])
                        liId = "cntn_"
                        ico = ", \"icon\":\"bi bi-geo-fill text-info\""
                        hijos.each { h ->
                            clase = geografia.Parroquia.findByCanton(h)? "jstree-closed hasChildren" : ""
                            tree += "<li id='" + liId + h.id + "' class='" + clase + "' data-jstree='{\"type\":\"${"canton"}\" ${ico}}'>"
                            tree += "<a href='#' class='label_arbol'>" + h.nombre + "</a>"
                            tree += "</li>"
                        }
                        break
                    case "cntn":
                        hijos = geografia.Parroquia.findAllByCanton(geografia.Canton.get(id), [sort: params.sort])
                        liId = "parr_"
                        ico = ", \"icon\":\"bi bi-geo text-danger\""
                        hijos.each { h ->
                            clase = geografia.Comunidad.findByParroquia(h)? "jstree-closed hasChildren" : ""
                            tree += "<li id='" + liId + h.id + "' class='" + clase + "' data-jstree='{\"type\":\"${"parroquia"}\" ${ico}}'>"
                            tree += "<a href='#' class='label_arbol'>" + h.nombre + "</a>"
                            tree += "</li>"
                        }
                        break
                    case "parr":
                        hijos = geografia.Comunidad.findAllByParroquia(geografia.Parroquia.get(id), [sort: params.sort])
                        liId = "cmnd_"
                        ico = ", \"icon\":\"bi bi-info-circle-fill text-warning\""
                        hijos.each { h ->
                            clase = ""
                            tree += "<li id='" + liId + h.id + "' class='" + clase + "' data-jstree='{\"type\":\"${"comunidad"}\" ${ico}}'>"
                            tree += "<a href='#' class='label_arbol'>" + h.nombre + "</a>"
                            tree += "</li>"
                        }
                        break
                }
            }
        }
//        println "arbol: $tree"
        return tree
    }


    def form_ajax() {
        def cantonInstance = new geografia.Canton(params)
        if (params.id) {
            cantonInstance = geografia.Canton.get(params.id)
        } //es edit
        return [cantonInstance: cantonInstance, padre: params.padre ?: cantonInstance?.provincia?.id]
    } //form_ajax

    @Transactional
    def save_ajax() {

        def cantonInstance

        if(geografia.Canton.findAllByNumeroAndIdNotEqual(params.numero.trim(), params.id)){
            render "no_Ya existe un cantón registrado con este número"
            return
        }

        if(params.id) {
            cantonInstance = geografia.Canton.get(params.id)
            if(!cantonInstance) {
                render "no_No se encontró el cantón"
                return
            }//no existe el objeto

            if(cantonInstance?.id?.toInteger() == params.id.toInteger()){
                cantonInstance.properties = params
            }else{
                render "no_Ya existe un cantón registrado con este número"
                return
            }
        }//es edit
        else {
            cantonInstance = new geografia.Canton(params)
        } //es create
        if (!cantonInstance.save(flush: true)) {
            render "no_Error al guardar el cantón"
        }else{
            render  "ok_Cantón guardado correctamente"
        }
    } //save

    def show_ajax() {
        def cantonInstance = geografia.Canton.get(params.id)
        [cantonInstance: cantonInstance]
    } //show

   @Transactional
    def borrarCanton_ajax () {
        def canton = geografia.Canton.get(params.id)

        try{
            canton.delete(flush: true)
            render "ok"
        }catch(e){
            println("error al borrar el canton " + e)
            render "no"
        }
    }

} //fin controller
