object knightRider {
    method peso() = 500 
    method peligrosidad() = 10 
    
}
object bumblebee {
    var estaTransformadoEnRobot = false

    method peso() = 800 
    method peligrosidad() = if (estaTransformadoEnRobot) 30 else 15
    method transformarseEnAuto()  { estaTransformadoEnRobot = false }
    method transformarseEnRobot() { estaTransformadoEnRobot = true  }
}
object paqueteLadrillos {
    var cantLadrillos = 6
    const peso = cantLadrillos * 2
    method peligrosidad() = 2 
}
object arenaGranel {
    var peso = 0
    method peligrosidad() = 1 
  
}
object bateriaAntiaerea {
    var tieneMisiles = true
    method peso() = if (tieneMisiles) 300 else 200
    method peligrosidad() = if (tieneMisiles) 100 else 0   
}
object contenedorPortuario {
    const cosas = []
    method agregarCosa(unaCosa) { cosas.add(unaCosa) }
	method removerCosa(unaCosa) { cosas.remove(unaCosa) }
    
}