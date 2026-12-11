class Filosofo{
    const nombre 
    const actividades = []
    const honorificos = []
    var edad 
    var iluminacion 


    method agregarHonorifico(honorifico){
        if(!honorificos.contanis(honorifico)){
            honorificos.add(honorifico)
        }
    }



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
    method pasaUnDia(){
        self.envejecer(1)
        if(self.diasVivo()%365 == 0){
            self.aumentarIluminacion(10)
        }
    }
    method cumpleSesenta(){
        if(self.diasVivo() == 2900){
            self.agregarHonorifico("El Sabio")
        }
    }
}

object tomarVino{

    method hacer(filosofo){
        filosofo.aumentarIluminacion(10) 
        filosofo.agregarHonorifico("El Borracho")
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