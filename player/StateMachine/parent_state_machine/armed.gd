extends CombatTransitionState


func _state_input(event: InputEvent) -> void:
	if event.is_action_pressed("holster"):
		finished.emit("Unarmed")
