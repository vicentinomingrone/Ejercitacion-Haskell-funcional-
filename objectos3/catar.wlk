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
}

class Cheff {
    const caloriaCheff 
    

    method catarPlato(plato) {
        if(plato.esBonito() && plato.cantidadCalorias() <= caloriaCheff){
            return 10
        }
            return 0
        
    }
}

class Pastelero{
    const nivelDeDulzor

    method catarPlato(plato) { 
        return (5* plato.cantidadAzucar()/nivelDeDulzor).min(10) 
    }

}



class Souchef inherits Cheff{

    override method catarPlato(plato){
        if(plato.esBonito() && plato.cantidadCalorias() <= caloriaCheff){
            return 10
        }
        return (plato.cantidadCalorias()/100).min(6)
    }

}