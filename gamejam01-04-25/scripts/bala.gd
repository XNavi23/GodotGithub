extends Area2D

var velocidad =20
var tiempo_vida = 5 # segundos
var t = 0

func _process(delta):
	t += delta
	if t >= tiempo_vida:
		queue_free()
		
func _physics_process(delta):
	translate(Vector2(0,-velocidad * delta))
	pass


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
