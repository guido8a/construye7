package geografia

import grails.gorm.transactions.Transactional

class ComunidadController {

    static allowedMethods = [save: "POST", update: "POST", delete: "POST"]

    def form_ajax() {
//        println("params " + params)
        def comunidadInstance = new Comunidad(params)
        if (params.id) {
            comunidadInstance = Comunidad.get(params.id)
        } //es edit
        return [comunidadInstance: comunidadInstance, padre: params.padre ?: comunidadInstance?.parroquia?.id]
    } //form_ajax

    def show_ajax() {
        def comunidadInstance = Comunidad.get(params.id)
        [comunidadInstance: comunidadInstance]
    } //show

    @Transactional
    def save_ajax() {
        def comunidadInstance

        if(Comunidad.findAllByNumeroAndIdNotEqual(params.numero.trim(), params.id)){
            render "no_Ya existe una comunidad registrada con este número!"
            return
        }

        if (params.id) {
            comunidadInstance = Comunidad.get(params.id)
            if (!comunidadInstance) {
                render "no_No se encontró la comunidad"
                return
            }//no existe el objeto

            if(comunidadInstance?.id?.toInteger() == params.id.toInteger()){
                comunidadInstance.properties = params
            }else{
                render "no_Ya existe una comunidad registrada con este número"
                return
            }
        }//es edit
        else
        {
            comunidadInstance = new Comunidad(params)
        } //es create

        if (!comunidadInstance.save(flush: true)) {
            println("error al guardar la comunidad " + comunidadInstance.errors)
            render "no_Error al guardar la comunidad"
        }else{
            render "ok_Guardado correctamente"
        }
    } //save

    @Transactional
    def borrarComunidad_ajax() {
        def comunidadInstance = Comunidad.get(params.id)
        if (!comunidadInstance) {
            render "no_Error al borrar la comunidad"
            return
        }

        try {
            comunidadInstance.delete(flush: true)
            render "ok_Comunidad borrada correctamente"
        }
        catch (e) {
            println("Error al borrar la comunidad " + comunidadInstance?.errors)
            render "no_Error al borrar la comunidad"
        }
    } //delete
} //fin controller
