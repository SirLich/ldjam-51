extends Control

@onready var bar : HBoxContainer = %TimerBar
@onready var timer : Timer = %Timer
@onready var choice : HBoxContainer =  %ChoiceBox

var timer_block = preload("res://scenes/hud/timer_block.tscn")

var timer_value : int

# The time count (can be changed, starts at 10)
var time_count = 10

func _ready():
	choice.hide()
	timer.start()
	refresh_bar()

# Capture the Mouse!
func _input(event):
	if GameState.is_choice_active():
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			if event is InputEventMouseMotion:
				if event.relative.x > 0:
					%ChoiceBox/Choice.set_selected(true)
					%ChoiceBox/Choice2.set_selected(false)
				else:
					%ChoiceBox/Choice.set_selected(false)
					%ChoiceBox/Choice2.set_selected(true)
					
		if event.is_action_released("shoot"):
			confirm_choice()
					
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
func refresh_bar():
	timer_value = time_count
	for child in bar.get_children():
		child.queue_free()
	for i in range(time_count):
		bar.add_child(timer_block.instantiate())
	
func trigger_choice():
	choice.show()
	timer.stop()
	GameState.set_slow(true)
	
func confirm_choice():
	choice.hide()
	refresh_bar()
	timer.start()
	GameState.set_slow(false)
	
func _on_timer_timeout():
	timer_value = timer_value - 1
	if timer_value == -1:
		trigger_choice()
	else:
		$AudioStreamPlayer.play()
		var children = bar.get_children()
		children.reverse()
		children[0].queue_free()

