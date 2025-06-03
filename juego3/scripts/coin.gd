extends Area2D

@onready var animated_coin = $AnimatedSprite2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	animated_coin.play("default")
	pass

func pickup():
	queue_free()
	
