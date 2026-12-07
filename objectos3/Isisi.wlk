class Empleado {
    const habilidades = []
    var salud  
    const subordinados = []

    method completarMision(mision)
    method resolverMision()
    method saludCritica()


    method esJefe() = subordinados.size() != 0 

   method recibirDanio(cantidad){
    salud -= cantidad
}

    method puedeUsarHabilidad(habilidad) =
    !self.empleadoIncapacitado() &&
    (
        habilidades.contains(habilidad) ||
        subordinados.any({
            subordinado => subordinado.puedeUsarHabilidad(habilidad)
        })
    )

        method cumplirMision(mision){
            mision.habilidades().all({habilidad => self.puedeUsarHabilidad(habilidad)})
        }

    method empleadoIncapacitado() = salud < self.saludCritica()
}

class Espias inherits Empleado{
    const saludCritica = 15     

    override method saludCritica() = saludCritica
    
    override method completarMision(mision){
    mision.habilidades().filter({habilidad => !habilidades.contains(habilidad)})
    .forEach({habilidad => habilidades.add(habilidad) })
}
}

class Oficinista inherits Empleado{
    var estrellas = 0 

    method sobrevive() =  salud > 0 

    override method completarMision(mision){
        if(self.sobrevive()){
            estrellas += 1
        }
    }
    override method saludCritica() = 40 - 5 * estrellas
}

class mision{
    const habilidades = []
    const peligrosidad 

    method danio() = peligrosidad
    method habilidades() = habilidades
}

class Equipo{
    var integrantes = []

    method resolverMision()

    method puedeUsarHabilidad(habilidad)=  
    integrantes.any({
        integrante => integrante.puedeUsarHabilidad(habilidad)
    })
    


    method cumplirMision(mision){
        mision.habilidades().all({habilidad => self.puedeUsarHabilidad(habilidad)})
        }
}
