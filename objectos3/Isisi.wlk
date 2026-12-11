class Empleado{
    const habilidades = []
    var salud 
    var rol 
    const subordinados = []
    
    
    method cambioRol(nuevoRol) {
        rol = nuevoRol
    }

    method esJefe() = subordinados.size() > 0

    method aprenderHabilidad(habilidad){
        habilidades.add(habilidad)
    }
    method recibirDaño(cantidad){
        salud -= cantidad
    }
    method sobrevivir() = salud > 0 
    
    method completarMision(mision) =
    rol.completarMision(self, mision)

    method empleadoIncapacitado() = salud < self.saludCritica()
    
    method puedeCumplirMision(mision)= mision.habilidades().all({habilidad => self.puedeUsarHabilidad(habilidad)})
    
    method saludCritica()

    method puedeUsarHabilidad(habilidad) = !self.empleadoIncapacitado() && habilidades.contains(habilidad) || 
    subordinados.any({subordinado  => subordinado.puedeUsarHabilidad(habilidad)})

    method cumplirMision(mision) {
    if(self.puedeCumplirMision(mision)){
        self.recibirDaño(mision.daño())

        if(self.sobrevivir()){
            self.completarMision(mision)
        }
    }
}
}

class Espias{
    const habilidades = []

    method saludCritica() = 15 
    method tieneHabilidad(habilidad) =
    habilidades.contains(habilidad)

    method completarMision(empleado, mision){
        mision.habilidades().filter({habilidad => !empleado.tieneHabilidad(habilidad)}).forEach({habilidad => empleado.aprenderHabilidad(habilidad)})
    }
}

class Oficinista {
    var estrellas = 0

    method sumarEstrella(cantidad){
        estrellas += cantidad
    }

    method totalEstrellas() = estrellas

    method saludCritica() =
        40 - 5 * self.totalEstrellas()

    method completarMision(empleado, mision){
        self.sumarEstrella(1)

        if(self.totalEstrellas() >= 3){
            empleado.cambioRol(new Espias())
        }
    }
}


class Equipo {
    const integrantes = []

    method puedeUsarHabilidad(habilidad) =
        integrantes.any({integrante => integrante.puedeUsarHabilidad(habilidad)})

    method puedeCumplirMision(mision) =
        mision.habilidades().all({habilidad => self.puedeUsarHabilidad(habilidad)
        })

    method cumplirMision(mision){
        if(self.puedeCumplirMision(mision)){
            integrantes.forEach({integrante => integrante.recibirDaño(mision.daño()/3)})
            integrantes.filter({integrante => integrante.sobrevivir()}).forEach({integrante =>integrante.completarMision(mision)})
        }
    }
}

class Mision {
    const property habilidades = []
    const peligrosidad

    method daño() = peligrosidad
}