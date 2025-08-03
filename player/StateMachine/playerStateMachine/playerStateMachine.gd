extends state_machine

@export var player_movement_stats: MovementStats
@export var character_model: CharacterModel


func _ready() -> void:
	for child: motion in get_children():
		child.animation_state_changed.connect(character_model.on_state_machine_animation_state_changed)
		
		child.input_direction_changed.connect(character_model.on_input_direction_changed)
		
		
	_create_state_map()
	_set_active(false)
