extends Node
#ENEMY
@onready var enemy: Enemy = self.owner
 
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
			enemy.movement.stop()
			enemy.animation.play("idle")
			if enemy.player != null:
				current_state = STATE.WALK
		STATE.WALK:
			var direction = enemy.player.global_position - enemy.global_position
			var distancia = enemy.global_position.distance_to(enemy.global_position)
			if distancia>100:
				enemy.movement.move(direction)
			if enemy.player == null:
				current_state = STATE.IDLE
	enemy.move_and_slide()
