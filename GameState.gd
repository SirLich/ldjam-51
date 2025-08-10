extends Node

var NORMAL_SPEED = 1
var SLOW_SPEED = 0.1

var _game_speed = NORMAL_SPEED

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func is_choice_active():
	return _game_speed != NORMAL_SPEED
	
func get_game_speed():
	return _game_speed
	
func set_slow(slow : bool):
	if slow:
		_game_speed = SLOW_SPEED
	else:
		_game_speed = NORMAL_SPEED
