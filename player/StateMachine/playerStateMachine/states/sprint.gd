extends motion

signal sprint_started
signal sprint_ended



func _enter() -> void:
	sprint_started.emit()
	return super._enter()


func _state_input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		finished.emit("SprintJump")
	
	if event.is_action_released("sprint"):
		sprint_ended.emit()
		finished.emit("Run")
		
	if event.is_action_pressed("aim"):
		finished.emit("AimWalk")
		
	if event.is_action_released("aim"):
		sprint_started.emit()

func _update(delta: float) -> void:
	set_direction()
	calculate_velocity(sprint_speed, direction,PLAYER_MOVEMENT_STATS.acceleration, delta)
	
	if direction == Vector3.ZERO:
		sprint_ended.emit()
		finished.emit("Idle")
		
	input_direction_changed.emit(input_dir)
