extends Area2D

@export var speed:int
var velocity:Vector2
var screenindex = Vector2(480,720)
@onready var animation_player = $"AnimatedSprite2D"


signal pick
signal hurt
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	input_get()
	position += velocity * delta
	position.x = clamp(position.x,0,screenindex.x)
	position.y = clamp(position.y,0,screenindex.y)
	
	if velocity.length() >0:
		animation_player.play("run")
		if velocity.x !=0 :
			animation_player.flip_h = velocity.x < 0
	else:
		animation_player.play("idle")


func input_get():
	velocity = Vector2.ZERO
	if Input.is_action_pressed("ui_left"):
		velocity.x -= 1
	if Input.is_action_pressed("ui_right"):
		velocity.x += 1
	if Input.is_action_pressed("ui_up"):
		velocity.y -= 1
	if Input.is_action_pressed("ui_down"):
		velocity.y += 1
	if velocity.length()>0:
		velocity = velocity.normalized() * speed
	

func star():
	position = screenindex /2
	$AnimatedSprite2D.play("idle")
	set_process(true)

func died():
	animation_player.play("hurt")
	set_process(false)



func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("coins"):
		emit_signal("pick")
		area.pickup()
	if area.is_in_group("obstacles"):
		died()
	pass # Replace with function body.
