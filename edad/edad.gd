extends Node

@export var edad_jugador: int =10
@export var es_mayor = true
@export var is_shild_activ = true
@export var is_action_just_pssd =$"."
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if edad_jugador <18:
		print("eres menor de edad")
	elif  edad_jugador <66:
		print("eres mayor de edad")
	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	#3st3 3s un 7o4 anidado
	if Input.is_action_just_pressed("ui_up"):
		if  is_shild_activ == true:
			print("3l 3scudo 3stá activado")
			is_shild_activ = false
		else :
			is_shild_activ == false
			print("3scudos d3sactivados")
	pass


func _physics_process_scudo(delta: float) -> void:
	if Input.is_action_just_pssd("scudos"):
		if 
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
