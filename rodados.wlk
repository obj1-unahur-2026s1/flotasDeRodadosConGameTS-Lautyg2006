class ChevroletCorsa{
//Clase de objetos

  const property color

  method capacidad() = 4

  method peso() = 1300

  method velocidadMaxima() = 150
}

class RenaultKwid{
//Clase de objetos

const property tieneTanque

method capacidad() = if (tieneTanque) 4 else 3

method peso() = if (tieneTanque) 1350 else 1200

method velocidadMaxima() = if (tieneTanque) 110 else 120

method color() = "azul"





}

//interiores

object comodo{
  method capacidad() = 5
  method peso() = 700

}

object popular{
  method capacidad() = 12
  method peso() = 1000
}

//motores

object pulenta{
  method peso() = 800

  method velocidadMaxima() = 130
}

object baraton{
  method peso() = 500

  method velocidadMaxima() = 80
}

object trafic{
//obj independiente

var interior = comodo
var motor = pulenta

method cambiarInterior(nuevoInterior){
  interior = nuevoInterior
}

method cambiarMotor(nuevoMotor){
  motor = nuevoMotor
}

method capacidad() = interior.capacidad()

method peso() = motor.peso() + interior.peso()

method velocidadMaxima() = motor.velocidadMaxima()

method color() = "Blanco"
}

class AutoEspecial{
//variables

const property color
const property velocidadMaxima
const property peso
const property capacidad

}

// colores
object rojo{}

object beige {}

object azul {}

object verde {}