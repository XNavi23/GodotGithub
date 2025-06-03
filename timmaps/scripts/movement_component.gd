extends Node
class_name MovementComponent

@export var SPEED : int = 100
var chararter : CharacterBody2D

func setup(chararterBody : CharacterBody2D):
	chararter = chararterBody
	pass

func move(input_vector: Vector2):
	chararter.velocity= input_vector.normalized() * SPEED
	chararter.move_and_slide()

func stop():
	chararter.velocity = Vector2.ZERO
