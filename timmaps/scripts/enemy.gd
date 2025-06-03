extends CharacterBody2D
class_name  Enemy

const SPEED = 300.0
@onready var animation := $AnimatedSprite2D
@onready var movement := $MovementComponent as MovementComponent
@onready var sensor : Area2D = $Sensor
var player : CollisionObject2D

func _ready() -> void:
	movement.setup(self)


func _on_sensor_body_entered(body: Node2D) -> void:
	player = body


func _on_sensor_body_exited(body: Node2D) -> void:
	player = null
