extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction_x := Input.get_axis("ui_left", "ui_right")
	var direction_y := Input.get_axis("ui_up","ui_down")
	var direction: Vector2 = Vector2(direction_x,direccion_y)
	if direction:
		velocity = direction.normalized() * delta
		#velocity.x = direction * SPEED
	else:
		velocity = direction_x.normalized() * delta
		velocity = direction_y.normalized() * delta

	move_and_slide()
