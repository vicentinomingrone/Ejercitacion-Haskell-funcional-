class Filosofo{
    const nombre 
    const actividades = []
    const honorificos = []
    var edad 
    var iluminacion 


    method agregarHonorifico(honorifico){
        if(!honorificos.contains(honorifico)){
            honorificos.add(honorifico)
        }
    }

    method presentarse()= honorificos.join(", ") + ", " + nombre


    method estaCorrecto() = iluminacion > 1000

    method disminuirIluminacion(cantidad){
        iluminacion -= cantidad
    }
    method aumentarIluminacion(cantidad){
        iluminacion += cantidad
    }
    method rejuvenecer(cantidad){
        edad -= cantidad
    }
    method envejecer(cantidad){
        edad += cantidad
    }
    method nivelDeIluminacion() = iluminacion
    method diasVivo() = edad
    method cumpleAnios(){
        if(self.diasVivo()%365 == 0){
            self.aumentarIluminacion(10)
        }
    }
    method cumpleSesenta(){
        if(self.diasVivo() == 21900){
            self.agregarHonorifico("El Sabio")
        }
    }

    method vivirUnDia(){
    actividades.forEach({actividad => actividad.hacer(self)})
    self.envejecer(1)
    self.cumpleAnios()
    self.cumpleSesenta()
}
}

object tomarVino{

    method hacer(filosofo){
        filosofo.disminuirIluminacion(10)
        filosofo.agregarHonorifico("el borracho")
    }
}

class JuntarseAgora {
    const otroFilosofo 

    method hacer(filosofo){
        filosofo.aumentarIluminacion(otroFilosofo.nivelDeIluminacion()/10)
    }
}

class AdmirarElPaisaje{
    method hacer(filosfo){}
}

class MeditarBajoCascada{
    var metrosCascada 

    method hacer(filosfo){
        filosfo.aumentarIluminacion(metrosCascada * 10 )
    }
}

class Deporte{
    var deporte

    method hacer(filosofo){
        filosofo.rejuvenecer(deporte.dias())
    }
}

object futbol{

    method dias() = 1 
}

class Polo{
    method dias() = 2
}

class WaterPolo inherits Polo{
    override method dias() = super() * 2 
}

class Discucion{
    const argumentos = []


}


class Argumento{
    const descripcion
    const naturaleza

    method esEnriquecedor() = naturaleza.esEnriquecedor(descripcion)
}

object estoica {
    method esEnriquecedor(descripcion) = true
}

object moralista {

    method plabrasDescripcion(descripcion) = descripcion.words().size() 

    method esEnriquecedor(descripcion) = self.plabrasDescripcion(descripcion) >= 10 

}

object esceptica {
    method esEnriquecedor(descripcion) =
        descripcion.endsWith("?")
}

object cinica{

    method esEnriquecedor(descripcion)= 0.randomUpTo(100) < 30 

}

class ArgumentoCombiando{
    const naturalezas = []

    method esEnriquecedor(descripcion) = naturalezas.all({naturaleza => naturaleza.esEnriquecedor(descripcion)}) 
}
