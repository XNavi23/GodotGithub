extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@onready var player_name: Object = $Label
@onready var player_body: Object = $"."
@onready var game_over_text: Object=$Label
var player_body_path: NodePath="../root/character_body_2d/Jugador"



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
	#if is_on_floor():
	#player_name.text = "Juan en el piso"
	#else 
	#player_name.text = "Juan está cayendo"

	


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == player_body:
		queue_free()
	pass # Replace with function body.


func _on_tampa_body_entered(body: Node2D) -> void:
	if body == player_body:
		queue_free()
	pass # Replace with function body.


func _on_tampa_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body == player_body:
		queue_free()
	pass # Replace with function body.
