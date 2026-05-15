object knightRider {
    method peso () = 500
    method peligrosidad () = 10
}

object bumblebee {
    var esAuto = true
    method convertirEnAuto () {
        esAuto = true
    }
    method convertirEnRobot () {
        esAuto = false
    }
    method peso () = 800
    method peligrosidad () {
        if (esAuto) {
            return 15
        }
        else {
            return 30
        }
}
}

object paqueteDeLadrillos {
    var cantidad = 1
    method agregarCantidad (nuevaCantidad) {
        cantidad = nuevaCantidad
    }
    method peso () = cantidad * ladrillo.peso()
    method peligrosidad () = 2
}

object ladrillo {
    method peso () = 2
}

object arenaAGranel {
    var peso = 1
    method otroPeso (pesoDiferente) {
        peso = pesoDiferente
    }
    method peso () = peso
    method peligrosidad () = 1
}

object bateriaAntiaerea {
    var estaConMisiles = true
    method noEstaConMisiles() {
      estaConMisiles = false
    }
    method peso () {
        if(estaConMisiles) {
            return 300
        }
        else {
            return 200
        }
    }
    method peligrosidad () {
        if(estaConMisiles) {
            return 100
        }
        else {
            return 0
        }
    }
}

const cosas = [knightRider,bumblebee,paqueteDeLadrillos,arenaAGranel,bateriaAntiaerea]

object contenedorPortuario {
    method peso () {
       return cosas.sum({c => c.peso()}) + 100
    }
    method peligrosidad () {
    }
}