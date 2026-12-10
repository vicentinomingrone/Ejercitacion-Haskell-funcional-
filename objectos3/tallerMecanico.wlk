class Vehiculo{
    const patente 
    var kilometraje
    var potencia 
    var fallasActuales = []

    method recorrer() 
    method desgasteTotal()
    method rendimiento()
    method vehiculoPotente() = self.rendimiento() > 180
}

class AutosAspirado inherits Vehiculo{
    const sistemaRetroalimentacion = false 
    var estadoMecanico = 1
    
    override method rendimiento() = potencia * estadoMecanico

    method disminuirEstado(){
        estadoMecanico -= self.desgasteTotal()
    }
}   

class AutosTurbo inherits AutosAspirado{
    var presionTurbo 

    override method rendimiento() = super() * (1 + presionTurbo * 0.2)

}

class AutosSuperCargado inherits AutosTurbo{
    const compresorMecanico 

    override method rendimiento() = super() * 1.3 
}

class Falla{
    


    method especialidad()
    method desgaste()
    method herramientaNecesaria()
    method costo()

    
}

class FugaAceite inherits Falla{
    const herramienta = ["llave"]



    override method especialidad() = "mecanicaMotor"
    override method herramientaNecesaria() = herramienta
    override method costo() = 80000
    override method desgaste() = 5 
}

class Refrigeracion inherits Falla{
    var sobreTemperatura

    override method costo() = 10000 * sobreTemperatura
    override method desgaste() = sobreTemperatura/2 
}

class FallaTrubo inherits Falla{
    const costoReparaTurbo

    override method costo() = costoReparaTurbo
    override method desgaste() = 10
}