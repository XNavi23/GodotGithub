extends CharacterBody2D
class_name  Player

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@onready var animation_player := $AnimatedSprite2D
@onready var movement := $MovementComponent as MovementComponent

func _ready() -> void:
	movement.setup(self)
