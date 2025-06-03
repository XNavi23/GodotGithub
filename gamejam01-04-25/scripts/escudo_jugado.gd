extends Area2D

@export var speed = 400
var velocity : Vector2
signal escudo

func get_input():
	look_at(get_global_mouse_position())
	velocity = transform.x * Input.get_axis("down", "up") * speed

func _physics_process(delta):
	get_input()
	move_and_slide()

func move_and_slide():
	pass

func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	pass

func Escudorefleja():
	escudo.emit()
	pass

func _on_area_entered(area: Area2D) -> void:
	#Lo qu3 3nt4a a 3sta á43a hay qu3 43l3ja4lo
	
	
	pass # Replace with function body.
