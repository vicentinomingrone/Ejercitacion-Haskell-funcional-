class Plato{
  
    
    method cantidadCalorias() = 3 * self.cantidadAzucar() + 100
    
    method esBonito()
    method cantidadAzucar()
}

class Entrada inherits Plato {
    
    override method esBonito() = true
    override method cantidadAzucar() = 0
}

class Principal inherits Plato {
    const  bonito 
    const azucar
    
    override method esBonito() = bonito
    override method cantidadAzucar() = azucar
}

class Postre inherits Plato {
    const colores
   
    override method esBonito() = colores > 3
    override method cantidadAzucar() = 120
}

class Cocinero{
    var especialidad

    method cambioRol(nuevaEspecialidad){
        especialidad = nuevaEspecialidad
    }

    method catarPlato(plato) = especialidad.catarPlato(plato)

    method cocinar() = especialidad.cocinar()
    method presenta()

    method participar(torneo) {
    torneo.recibirPlato(self, self.cocinar())
}
}

class Cheff {
    const caloriaCheff 
    

    method catarPlato(plato) {
        if(plato.esBonito() && plato.cantidadCalorias() <= caloriaCheff){
            return 10
        }
            return 0
        
    }
    method cocinar()= new Principal (bonito = true, azucar = 50)
}

class Pastelero{
    const nivelDeDulzor

    method catarPlato(plato) { 
        return (5* plato.cantidadAzucar()/nivelDeDulzor).min(10) 
    }

    method nivelDeDulzorDeseado() = nivelDeDulzor/50 
    method cocinar()= new Postre (colores = self.nivelDeDulzorDeseado())

}



class Souchef inherits Cheff{

    override method catarPlato(plato){
        if(plato.esBonito() && plato.cantidadCalorias() <= caloriaCheff){
            return 10
        }
        return (plato.cantidadCalorias()/100).min(6)
    }

    method cocinar()= new Entrada()


}

class Torneo {
    const catadores = []
    const participaciones = []

    method agregarCatador(catador) {
        catadores.add(catador)
    }

    method recibirPlato(cocinero, plato) {
        participaciones.add(
            new Participacion(cocinero = cocinero, plato = plato)
        )
    }
}

