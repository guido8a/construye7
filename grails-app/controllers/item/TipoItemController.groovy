package item

import grails.gorm.transactions.Transactional

class TipoItemController {

    def list() {
        [tipoItemInstanceList: TipoItem.list(params), tipoItemInstanceTotal: TipoItem.count()]
    } //list

    def form_ajax() {
        def tipoItemInstance = new TipoItem(params)
        if (params.id) {
            tipoItemInstance = TipoItem.get(params.id)
        } //es edit
        return [tipoItemInstance: tipoItemInstance]
    } //form_ajax

    def show_ajax() {
        def tipoItemInstance = TipoItem.get(params.id)
        [tipoItemInstance: tipoItemInstance]
    } //show

    @Transactional
    def saveTipoItem_ajax() {

        def tipoItem

        if(params.id){
            tipoItem = TipoItem.get(params.id)
            if(!tipoItem){
                render "no_Error al guardar el tipo de item"
            }
        }else{
            tipoItem = new TipoItem()
        }

        tipoItem.codigo = params.codigo.toUpperCase();
        tipoItem.descripcion = params.descripcion.toUpperCase();

        if(!tipoItem.save(flush:true)){
            println("error al guardar el tipo de item " + tipoItem.errors)
            render "no_Error al guardar el tipo de item"
        }else{
            render "ok_Tipo de item guardado correctamente"
        }

    } //save

    @Transactional
    def delete_ajax() {
        def tipoItemInstance = TipoItem.get(params.id)
        if(!tipoItemInstance){
            render "no_Error al borrar el tipo de item"
        }else{
            try {
                tipoItemInstance.delete(flush: true)
                render "ok_Tipo de Item borrado correctamente"
            }catch(e){
                println("error al borrar el tipo de item " + tipoItemInstance.errors + e)
                render "no_Error al borrar el tipo de item"
            }
        }
    } //delete
} //fin controller
