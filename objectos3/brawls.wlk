class Personaje{
    var copasGanadas

    method ganarCopas(cantidad){
        copasGanadas += cantidad 
    }

    method perderCopas(cantidad){
        copasGanadas -= cantidad 
    }

    method destreza()
    method tieneEstrategia()
    
    method copasGanadas() = copasGanadas 
    method participar(mision){
        if(mision.esSuperada(self)){
            self.ganarCopas(mision.copasJugadas())
        }else{
            self.perderCopas(mision.copasJugadas())
        }
    }
}

class Arquero inherits Personaje{
    const agilidad 
    const rango


    override method destreza() = agilidad * rango 
    override method tieneEstrategia() = rango > 100
}

class Guerrera inherits Personaje{
    const fuerza
    var tieneEstrategia = true 

    override method destreza() = fuerza * 1.5 
    override method tieneEstrategia() = tieneEstrategia
}

class Ballestero inherits Arquero{

    override method destreza() = super() * 2 
}

class MisionIndividual{
    const dificultad 

    method copasJugadas() = dificultad * 2 

    method realizar(personaje) {
        if(personaje.copasGandas() < 10){
            throw new Exception(message = "Misión no puede comenzar")
        }
    }

    method esSuperada(personaje) = 
        personaje.tieneEstrategia() || 
        personaje.destreza() > dificultad
}

class MisionEquipo{
    const participantes = []

    method totalParticipantes() = participantes.size()

    method copasJugadas() = 50 / self.totalParticipantes()  

    method realizar(personaje){
        if(participantes.filter({partipipante => partipipante.copasJugadas()}).sum() < 60){
            throw new Exception(message = "Misión no puede comenzar")
        }
    }
    method participantesConEstrategia() = 
        participantes.filter({participante => participante.tieneEstrategia()}).size()

    method esSuperada(personaje) = 
        self.participantesConEstrategia() > self.totalParticipantes() / 2 ||
        participantes.all({participante => participante.destreza() > 400})
}