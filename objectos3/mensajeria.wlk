class Mensaje{
    const usuarioEnvio
    var tipo
    
    method pesoDelMensaje() = 5 + tipo.pesoDelContenido() * 1.3
}

class Texto{
    const mensaje

    method pesoDelContenido() = mensaje.size() * 1 
} 

class Audio{
    const duracion

    method pesoDelContenido() = duracion * 1.2
}

class Imagen{
    const alto 
    const ancho 
    var comprencion 

    method pixeles() = alto * ancho
    method pesoDelContenido() = comprencion.pixelesEnviados(self.pixeles()) * 2

}

object compresionOriginal {

    method pixelesEnviados(pixeles) = pixeles
}

class CompresionVariable {
    const porcentaje

    method pixelesEnviados(pixeles) =
        pixeles * porcentaje / 100
}

object compresionMaxima {

    method pixelesEnviados(pixeles) =
        pixeles.min(10000)
}


class Gif inherits Imagen {
    const cantidadDeCuadros

    override method pesoDelContenido() =
        super() * cantidadDeCuadros
}

class Contacto{
    const usuarioEnvia

    method quienEnvia() = usuarioEnvia

    method pesoDelContenido() = 3

}

class Usuario{
    var memoria

    method tieneMemoriaSuficiente()
}
class Chat {
    const participantes = []
    const mensajes = []

    method espacioQueOcupa() = mensajes.sum({mensaje => mensaje.pesoDelMensaje()})
    
    method perteneceAlChat(usuario) = participantes.contains(usuario)
    method enviarMensaje() 
}

class ChatPremium inherits Chat{

}


