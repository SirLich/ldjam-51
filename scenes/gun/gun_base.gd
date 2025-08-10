extends Node3D

@export var gunshot_sound : AudioStreamWAV
@export var damage = 10

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

# Capture the Mouse!
func _unhandled_input(event):
	if GameState.is_choice_active():
		return
		
	if event.is_action_pressed("shoot"):
		# Play Sound
		$SoundManager.play()
		
		var camera = %Camera
		
		if not camera:
			return
			
		var from = camera.project_ray_origin(event.position)
		var to = from + camera.project_ray_normal(event.position) * 50
		
		var space_state = get_world_3d().direct_space_state
		
		var query_params =  PhysicsRayQueryParameters3D.new()
		query_params.from = from
		query_params.to = to
		
		var result = space_state.intersect_ray(query_params)
		
		if result and result.collider and result.collider.is_in_group("enemies"):
			result.collider.damage(damage)
