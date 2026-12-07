class Noticia{
    const persona
    var importancia 
    var fechaDePublicacion
    const titulo 
    const desarrollo 


    method llevaPublicada(diaActual) = diaActual - fechaDePublicacion 

    method titulo() = titulo

    method esSensacionalista() =
    ["espectacular", "increíble", "grandioso"].any({ palabra => titulo.contains(palabra) })
    
    method noticiaCopada(diaActual) = 
    importancia >= 8 && self.llevaPublicada(diaActual) < 3

   method noticiaCorrecta() =
    titulo.split(" ").size() >= 2 &&
    desarrollo != ""
}


class Comun inherits Noticia{
    const linksNoticias = []

    method linksTotales() = linksNoticias.size()

    override method noticiaCopada(diaActual) =
        super(diaActual) && self.linksTotales() >= 2

}

class Chivo inherits Noticia{
    const producto
    const dinero

    override method noticiaCopada(diaActual) =
        super(diaActual) && dinero > 2000000
}

class Reportaje inherits Noticia{
    const personaEntrevistada

    override method noticiaCopada(diaActual) =
        super(diaActual) && personaEntrevistada.size() % 2 != 0 

    override method esSensacionalista()= super() && personaEntrevistada == "Dibu Martinez"
    
}

class Cobertura inherits Noticia{
    const noticiasRelacionadas = [] 


    override method noticiaCopada(diaActual) =
        super(diaActual) && 
        noticiasRelacionadas.all({noticia => noticia.noticiaCopada(diaActual)})
}

class Periodista{
    const fechaDeIngreso
    var preferencia
    const noticiasPublicadas = []


       method prefiere(noticia, diaActual) =
        preferencia.prefiere(noticia, diaActual)

        method publicar(noticia, diaActual){
            noticiasPublicadas.filter({ noticiaPublicada => noticiaPublicada.fechaDePublicacion() == diaActual && !self.prefiere(noticiaPublicada, diaActual)}).size() < 2
        }
}

object prefiereCopadas {
    method prefiere(noticia, diaActual) =
        noticia.noticiaCopada(diaActual)
}

object prefiereSensacionalista{
    method prefiere(noticia, diaActual)=
    noticia.esSensacionalista()
}

object vago {
    method prefiere(noticia, diaActual) =
        noticia.esChivo() ||
        noticia.cantidadPalabrasDesarrollo() < 100
}

object joseDeZer {
    method prefiere(noticia, diaActual) =
        noticia.titulo().startsWith("T")
}