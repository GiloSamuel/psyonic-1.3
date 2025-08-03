extends motion

@export var floor_ray_cast: RayCast3D


func _state_input(event: InputEvent) -> void:
	if event.is_action_pressed("aim"):
		finished.emit("AimFall")


func _update(delta: float) -> void:
	set_direction() # Allow player to control horizontal movement while falling
	calculate_gravity(delta)
	calculate_velocity(speed, direction,PLAYER_MOVEMENT_STATS.in_air_acceleration, delta)
	
	if on_floor():
		if Input.is_action_pressed("aim"):
			finished.emit("AimIdle") # Or "AimWalk" if moving
		elif direction != Vector3.ZERO:
			finished.emit("Run")
		else:
			finished.emit("Idle")
			
	input_direction_changed.emit(input_dir)
