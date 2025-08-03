extends CharacterBody3D


func set_velocity_from_motion(vel: Vector3) -> void:
	velocity = vel


func _physics_process(_delta: float) -> void:
	move_and_slide()


func _on_input_direction_changed(_input_dir: Vector2) -> void:
	pass # Replace with function body.
