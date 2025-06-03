extends Node
#PLAYER
@onready var player: Player = self.owner
 
enum STATE{
	IDLE,
	WALK,
	DASH,
	ATACK,
	HURT
}

var current_state : STATE = STATE.IDLE

func _physics_process(delta: float)-> void:
	match current_state:
		STATE.IDLE:
			player.movement.stop()
			player.animation_player.play("idle")
			
			if Input.is_action_pressed("ui_left") or Input.is_action_pressed("ui_right") or Input.is_action_pressed("ui_up") or Input.is_action_pressed("ui_down"):
				current_state = STATE.WALK
		STATE.WALK:
			var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
			player.movement.move(input_direction)
			player.velocity = input_direction * player.SPEED
			player.animation_player.play("walk")
			if player.velocity.x != 0 :
				player.animation_player.flip_h = player.velocity.x > 0
			if not Input.is_action_pressed("ui_left") and not Input.is_action_pressed("ui_right") and not Input.is_action_pressed("ui_up") and not Input.is_action_pressed("ui_down"):
				current_state = STATE.IDLE
	player.move_and_slide()
