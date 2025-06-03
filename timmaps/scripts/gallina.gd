extends CharacterBody2D
class_name  Player

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@onready var animated_player := AnimatedSprite2D

func _physics_process(delta: float) -> void:
	var directionX := Input.get_axis("ui_left", "iu_right")
	var directionY := Input.get_axis("ui_down", "iu_up") 
	
	var direction = Vector2(directionX, directionY)
	if direction :
		animated_player.play("walk")
		velocity = directionX.normalized()* SPEED
		if velocity.x != 0 :
			animated_player.flip_h= velocity.x > 0
		else
			animated_player.play("idle")
			velocity.x = move_toward(velocity.x, 0, SPEED)
			velocity.y = move_toward(velocity.y, 0, SPEED)
		
		
	
	move_and_slide()
