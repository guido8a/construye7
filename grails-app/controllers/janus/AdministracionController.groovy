package janus

import grails.gorm.transactions.Transactional
import java.text.SimpleDateFormat

class AdministracionController {

    static allowedMethods = [save: "POST", update: "POST", delete: "POST"]

    def list() {
        def administraciones = Administracion.list().sort{it.fechaInicio}
        [administracionInstanceList: administraciones, administracionInstanceTotal: Administracion.count()]
    } //list

    def form_ajax() {
        def administracionInstance
        if (params.id) {
            administracionInstance = Administracion.get(params.id)
        }else{
            administracionInstance = new Administracion(params)
        } //es edit
        return [administracionInstance: administracionInstance]
    } //form_ajax

    @Transactional
    def saveAdministracion_ajax() {

        def administracion

        def sdf = new SimpleDateFormat("yyyy-MM-dd")
        def fechaInicio = params.fechaInicio ? sdf.parse(params.fechaInicio) : null
        def fechaFin = params.fechaFin ? sdf.parse(params.fechaFin) : null

        if(params.fechaInicio >= params.fechaFin){
            render "no_La Fecha de Inicio debe ser menor a la Fecha Fin"
            return
        }

        if(params.id){
            administracion = Administracion.get(params.id)
            if(!administracion){
                render "no_El registro no existe"
            }
        }else{
            administracion = new Administracion()
        }

        administracion.fechaInicio = fechaInicio
        administracion.fechaFin = fechaFin
        administracion.descripcion = params.descripcion
        administracion.nombrePrefecto = params.nombrePrefecto

        if(!administracion.save(flush:true)){
            println("error al guardar la administracion " + administracion.errors)
            render "no_Error al guardar los datos de administración"
        }else{
            render "ok_Administración guardada correctamente"
        }
    } //save

    @Transactional
    def delete_ajax() {
        def administracionInstance = Administracion.get(params.id)
        if(!administracionInstance){
            render "no_Error al borrar el registro"
        }else{
            try {
                administracionInstance.delete(flush: true)
                render "ok_Registro borrado correctamente"
            }catch(e){
                println("error al borrar el registro de administracion " + administracionInstance.errors)
                render "no_Error al borrar el registro"
            }
        }
    } //delete

} //fin controller
