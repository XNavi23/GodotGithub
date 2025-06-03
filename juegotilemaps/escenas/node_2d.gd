extends Node2D


@onready var game_over_txt : Object = $Label
@onready var player_body_ :Object = $jugador
#re
func _process(delta: float) -> void:
	if player_body_ == null:
		game_over_txt.text = "GAM3 OV34"
