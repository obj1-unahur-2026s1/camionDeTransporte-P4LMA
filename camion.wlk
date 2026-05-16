import cosas.*
object camion {
    var cosas = [bumblebee, knightRider]
    method tara() = 1000
    const pesoMax = 2500
    method pesoTotal() = self.tara() +  cosas.sum({c => c.peso()})
    method cargar(cosa) {cosas.add(cosa)} 
    method descargar(cosa) {cosas.remove(cosa)}
    method pesoCargaEsPar() = cosas.all({c => c.peso().even()})
    method cargaQuePesa(unValor) = cosas.any({c => c.peso() == unValor})
    method primeraCargaConPeligro(unValor) = cosas.find({c => c.peligrosidad() == unValor})
    method cargaPeligroMayorA(unValor) = cosas.filter({{c => c.peligrosidad() > unValor}})
    method cargasQueSuperanA(unaCarga)
    method estaExcedido() = self.pesoTotal() > pesoMax
    method puedeCircular(nivel) =  




}