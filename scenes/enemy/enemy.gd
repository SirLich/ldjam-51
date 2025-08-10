extends CharacterBody3D

@onready var nav_agent : NavigationAgent3D = $NavigationAgent3d
@onready var explode_timer : Timer = $ExplodeTimer
@onready var dead_enemy = preload("res://scenes/enemy/dead_enemy.tscn")
@export var speed : float = 3
@export var health = 100

func update_target_location(location : Vector3):
	nav_agent.set_target_position(location)

func _physics_process(delta):
	var current_location = global_transform.origin
	var next_location = nav_agent.get_next_path_position()
	var new_velocity = (next_location - current_location).normalized() * speed * GameState.get_game_speed()
	
	velocity = velocity.move_toward(new_velocity, 0.25)
	move_and_slide()

func _on_explode_area_body_entered(body: Node3D):
	if body.is_in_group('player'):
		start_exploding()

func _on_explode_area_body_exited(body):
	if body.is_in_group('player'):
		stop_exploding()
	
func start_exploding():
	print("Starting to Explode!")
	explode_timer.start()
	
func stop_exploding():
	print("Stopping to Explode!")
	explode_timer.stop()
	
func _on_explode_timer_timeout():
	kill()
	
func damage(n):
	health = health - n
	if health < 0:
		kill()
	
func kill():
	var enm = dead_enemy.instantiate()
	enm.global_transform = global_transform
	get_parent().add_child(enm)
	queue_free()
	
