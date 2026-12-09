import objetos2.hss.*
class Filosofo{
    const nombre 
    var edad
    var iluminacion 
    const actividades = []
    const honorificos = []

    
    method agregarHonorifico(honorifico) {
        if(!honorificos.contains(honorifico)){  
        honorificos.add(honorifico)
        }
    }

    method presentarse() = nombre ++ ", " ++ honorificos.join(", ")

    method estaCorrecto() = self.iluminacion() > 1000

    method iluminacion() = iluminacion
    
    method realizarActividad() = actividades.hacer(self)
    method aumentarIluminacion(cantidad){
        iluminacion += cantidad
    }
    method disminuirIluminacion(cantidad) {
        iluminacion -= cantidad
    }


    method cumplirAnio(){self.aumentarIluminacion(10)}
   

    method envejecer(cantidad){
        edad += cantidad
    }
    method rejuvenecerDias(cantidad){
        edad -= cantidad
    } 

    method pasarUnDia(){
        actividades.forEach({actividad => actividad.hacer(self)}) 
        self.envejecer(1)
        if(edad % 365 == 0){
            self.cumplirAnio()
        }if(edad== 21900){
            self.agregarHonorifico("El Sabio")
        }
    }
}

object tomarVino{
    method hacer(filosofo) {
        filosofo.disminuirIluminacion(10) 
        filosofo.agregarHonorifico("El Borracho")}
}

class JuntarseAgora{
    const otroFilosofo 
    
    method nivelDeIluminacion() = otroFilosofo.iluminacion()

    method hacer(filosofo){
        filosofo.aumentarIluminacion(self.nivelDeIluminacion()/10)
    }
}

class AdmirarElPaisaje{
    method hacer(filosofo)
}

class MeditarBajoCascada{
    var metrosDeCascada

    method hacer(filosofo)= filosofo.aumentarIluminacion(10*metrosDeCascada)
}

class PracticarDeporte{
    var deporte

    method hacer(filosofo) = filosofo.rejuvenecerDias(deporte.cantidad())
}

object futbol{

    method cantidad() = 1
}

object polo{

    method cantidad() = 2
}

object waterPolo{

    method cantidad() = 2* polo.cantidad()
}


class Argumento{
    var naturaleza 
    var descripcion

    method esEnriquecedor() = 
        naturaleza.esEnriquecedor(descripcion)
}

object estoica{
    method esEnriquecedor(descripcion) = true
}

class Moralista {
    method esEnriquecedor(descripcion) = 
        descripcion.words().size() >= 10 
}

class Eseptica{
    method esEnriquecedor(descripcion) = 
        descripcion.endsWith("?")
}

class Cinica{
    method esEnriquecedor(descripcion) = 
        1.randomUpTo(100) <= 30 
}

class NaturalezasCombinadas{
    const naturalezas = []

    method esEnriquecedor(descripcion) = 
        naturalezas.all({
            naturaleza => naturaleza.esEnriquecedor(descripcion)
        })
}

class Partido {
    const filosofo
    const argumentos = []

    method filosofo() = filosofo
    method argumentos() = argumentos
}

class Discusion {
    const partido1
    const partido2

    method argumentosTotales() =
        partido1.argumentos() ++ partido2.argumentos()

    method cantidadArgumentos() =
        self.argumentosTotales().size()

    method cantidadEnriquecedores() =
        self.argumentosTotales()
            .filter({ argumento => argumento.esEnriquecedor() })
            .size()

    method alMenosLaMitadSonEnriquecedores() =
        self.cantidadEnriquecedores() >= self.cantidadArgumentos() / 2

    method esBuena() =
        self.alMenosLaMitadSonEnriquecedores() &&
        partido1.filosofo().estaCorrecto() &&
        partido2.filosofo().estaCorrecto()
}