extends Node

var jugador = {
	"nombre" : "Juan",
	"nivel" :5,
	"puntaje": 1250,
	"item": ["espada","posión","manzana"]
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(jugador["nombre"])
	
	#Agregar un elemento
	jugador["item"].append("Armadura")
	print(jugador["item"])
	
	#Eliminar ultimo elemento
	jugador["item"].pop_back()
	print(jugador["item"])
	
	#Eliminar el primer elemento con
	#.pop_front
	
	#Eliminar en una posición específica
	#.pop_at(n), donde n es la posicion
	
	#con jugador.erase)"nombre" eliminamos la llave de nombre
	#Con jugador.clear() Eliminamos todo el jugador, nos qued un diccionario vacio
	
	
	if "espada" in jugador["item"]:
		print("El jugadorportauna espada")
	else:
		print("El jugador no tiene porta una espada")
	
	
	pass # Replace with function body.
