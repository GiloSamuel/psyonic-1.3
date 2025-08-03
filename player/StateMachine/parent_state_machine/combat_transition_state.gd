extends State
class_name CombatTransitionState

signal combat_status_changed(_status: String)
@export var statemachine: state_machine
@export var status: String


func _enter() -> void:
	statemachine._initialize(statemachine.start_state)
	combat_status_changed.emit(status)


func _exit() -> void:
	statemachine._set_active(false)
