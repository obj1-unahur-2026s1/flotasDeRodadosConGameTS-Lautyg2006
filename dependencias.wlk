
class Dependencia{

    const cantEmpleados
    const flotaRodados = []
    const pedidos = []

    method agregarRodado(unRodado) {
        flotaRodados.add(unRodado)
    }

    method quitarRodado(unRodado) {
        flotaRodados.remove(unRodado)
    }

    method pesoTotal() {
        flotaRodados.sum({r => r.peso()})
    }

    method estaBienEquipada() {
        flotaRodados.size() >= 3 and flotaRodados.all({r => r.velocidadMaxima() > 100})
    }

    method capacidadTotalEnColor(color){
        self.rodadosDeColor(color).sum({r => r.capacidad()})
    }

    method rodadosDeColor(color) = flotaRodados.filter({r => r.color()})

    method colorDelRodadoMasRapido() = flotaRodados.max({r => r.velocidadMaxima()}).color()

    method capacidadFaltante() = cantEmpleados - self.capacidadTotalDeFlota()

    method capacidadTotalDeFlota() = flotaRodados.sum({r => r.capacidad()})

    method esGrande() = cantEmpleados >= 40 and flotaRodados.size() >= 5

    method agregarPedido(pedido){
        pedidos.add(pedido)
    }

    method quitarPedido(pedido){
        pedidos.remove(pedido)
    }

    method totalDePasajerosEnPedidos() = pedidos.sum({p => p.cantidadDePasajeros()})

    method pedidosQueNoPuedeSerSatisfechos() = pedidos.filter({p => self.ningunAutoPuedeSatisfacer(p)})
    method ningunAutoPuedeSatisfacer(pedido){
        flotaRodados.all({r => pedido.puedeSerSatisfechoConAuto(r)})
    }
    method todosLosPedidosTienenIncompatible(color) = pedidos.all({p => p.coloresIncompatibles().contains(color)})

    method relajarTodosLosPedidos() {pedidos.forEach({ p => p.relajar()})}



}