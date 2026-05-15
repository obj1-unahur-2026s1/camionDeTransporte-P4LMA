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
    method peso() = cantLadrillos * 2
    method peligrosidad() = 2
    method agregarLadrillo(cant) = cantLadrillos + cant
    method cantLadrillos() = cantLadrillos 
}
object arenaGranel {
    var peso = 0
    method peligrosidad() = 1 
    method peso() = peso 
  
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
    method peso() = 100 + cosas.sum({c => c.peso()}) 
    method peligrosidad() = if (cosas.isEmpty()) 0 else cosas.max({c => c.peligrosidad()})
}
object residuosRadioactivos {
    var peso = 100
    method peligrosidad() = 200  
    method peso() = peso 
}
object embalajeSeguridad {
    var contenido = paqueteLadrillos
    method peso() = contenido.peso()
    method contenido() = contenido
    method peligrosidad() = contenido.peligrosidad() / 2 
    
}