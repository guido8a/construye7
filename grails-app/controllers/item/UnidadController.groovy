package item

import grails.gorm.transactions.Transactional

class UnidadController {
    def list() {
        [unidadInstanceList: Unidad.list(params), unidadInstanceTotal: Unidad.count()]
    } //list

    def form_ajax() {
        def unidadInstance = new Unidad(params)
        if (params.id) {
            unidadInstance = Unidad.get(params.id)
            if (!unidadInstance) {
                flash.clase = "alert-error"
                flash.message = "No se encontró Unidad con id " + params.id
                redirect(action: "list")
                return
            } //no existe el objeto
        } //es edit
        return [unidadInstance: unidadInstance]
    } //form_ajax

    def tabla_ajax(){
        def unidades = Unidad.list().sort{it.descripcion}
        return [unidadInstanceList: unidades]
    }

    @Transactional
    def saveUnidad_ajax() {
        def unidad

        if(params.id){
            unidad = Unidad.get(params.id)
            if(!unidad){
                render "no_Error al guardar la unidad"
            }
        }else{
            unidad = new Unidad()
        }

        unidad.codigo = params.codigo
        unidad.descripcion = params.descripcion.toUpperCase();

        if(!unidad.save(flush:true)){
            println("error al guardar la unidad " + unidad.errors)
            render "no_Error al guardar la unidad"
        }else{
            render "ok_Unidad guardada correctamente"
        }
    } //save

    @Transactional
    def delete_ajax() {
        def unidadInstance = Unidad.get(params.id)
        if(!unidadInstance){
            render "no_Error al borrar la unidad"
        }else{
            try {
                unidadInstance.delete(flush: true)
                render "ok_Unidad borrada correctamente"
            }catch(e){
                println("error al borrar la unidad " + unidadInstance.errors + e)
                render "no_Error al borrar la unidad"
            }
        }
    } //delete
}
