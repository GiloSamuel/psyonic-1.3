extends motion




func _state_input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		finished.emit("Jump")
		
	if event.is_action_pressed("sprint"):
		finished.emit("Sprint")
		
	if event.is_action_pressed("aim"):
		finished.emit("AimWalk")


func _update(delta: float) -> void:
	set_direction()
	calculate_velocity(speed, direction, PLAYER_MOVEMENT_STATS.acceleration, delta)
	
	if direction == Vector3.ZERO:
		finished.emit("Idle")
		
	if !on_floor():
		finished.emit("Fall")
		
	input_direction_changed.emit(input_dir)
