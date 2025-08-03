extends motion

signal aim_entered
signal aim_exited


func _enter() -> void:
	aim_entered.emit()
	return super._enter()


func _state_input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		finished.emit("Jump")
		
	if event.is_action_pressed("sprint"):
		aim_exited.emit()
		finished.emit("Sprint")
		
	if event.is_action_released("aim"):
		aim_exited.emit()
		if Input.is_action_pressed("sprint"):
			finished.emit("Sprint")
		else:
			finished.emit("Run")


func _update(delta: float) -> void:
	set_direction()
	calculate_velocity(aim_speed, direction,PLAYER_MOVEMENT_STATS.acceleration, delta)
	
	if direction == Vector3.ZERO:
		finished.emit("AimIdle")
		
	if !on_floor():
		aim_exited.emit()
		finished.emit("Fall")
		
	input_direction_changed.emit(input_dir)
