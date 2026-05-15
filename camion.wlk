import cosas.*
object camion {
    var carga = [bumblebee, knightRider]
    const tara = 1000
    const pesoMax = 2500
    method pesoTotal() = tara +  carga.sum({c => c.peso()})
    method cargar(cosa) {carga.add(cosa)} 
    method descargar(cosa) {carga.remove(cosa)}
    method pesoCargaEsPar() = carga.all({c => c.peso().even()})
    method cargaQuePesa(unValor) = carga.any({c => c.peso() == unValor})
}