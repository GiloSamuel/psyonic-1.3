extends motion

@export var floor_ray_cast: RayCast3D

signal aim_entered
signal aim_exited

func _enter() -> void:
	aim_entered.emit()
	return super._enter()


func _state_input(event: InputEvent) -> void:	
	if event.is_action_released("aim"):
		aim_exited.emit()
		# When aim is released while falling, go back to the regular Fall state
		finished.emit("Fall") 
		# You might also want to handle jump or other inputs here if they interact with aim-fall


func _update(delta: float) -> void:
	set_direction()
	calculate_gravity(delta)
	calculate_velocity(aim_speed, direction,PLAYER_MOVEMENT_STATS.acceleration, delta)
	
	# Only transition when landing
	if on_floor():
		aim_exited.emit() # Signal that aiming is ending (can also be handled by the new state's _enter)
		
		# Check if player is still holding 'aim' when landing
		if Input.is_action_pressed("aim"):
			if direction == Vector3.ZERO:
				finished.emit("AimIdle") # Landed still holding aim, no movement
			else:
				finished.emit("AimWalk") # Landed still holding aim, moving
		else:
			# If 'aim' was released just as they landed, or before landing
			if direction == Vector3.ZERO:
				finished.emit("Idle") # Landed without aim, no movement
			else:
				finished.emit("Run") # Or "Walk", depending on your default non-aim movement state
				
		input_direction_changed.emit(input_dir)
