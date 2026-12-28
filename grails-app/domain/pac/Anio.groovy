package pac

import grails.plugins.orm.auditable.Auditable
//import grails.plugins.orm.auditable.Stampable

class Anio implements Auditable {

    String anio
    int estado=0
    static auditable = true
    static mapping = {
        table 'anio'
        cache usage: 'read-write', include: 'non-lazy'
        id column: 'anio__id', generator: 'identity'
        version false
        columns {
            anio column: 'anioanio'
            estado column: 'anioetdo'
        }
    }
    static constraints = {
        anio(nullable: true,blank: true,size: 1..4)
    }

    String toString() {
        anio
    }
}

