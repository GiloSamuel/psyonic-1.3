extends state_machine

@export var AnimatedModel: CharacterModel


func _ready() -> void:
	for child in get_children():
		child.combat_status_changed.connect(AnimatedModel.on_combat_status_changed)
		
	return super._ready()
		
		
