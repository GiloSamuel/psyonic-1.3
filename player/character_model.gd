extends Node3D
class_name CharacterModel

@export var animation_tree: AnimationTree
@export var armature: Node3D
@export var turn_rate: float = 0.1

var current_mouse_rotation: Vector2
var input_dir: Vector2

enum CombatStatus {ARMED,UNARMED}
var current_combat_status: CombatStatus = CombatStatus.UNARMED

func on_state_machine_animation_state_changed(state: String) -> void:
	#animation_tree["parameters/unarmed/transition_request"] = state
	#animation_tree["parameters/armed/transition_request"] = state
	match current_combat_status:
		CombatStatus.UNARMED:
			animation_tree["parameters/unarmed/transition_request"] = state
		CombatStatus.ARMED:
			animation_tree["parameters/armed/transition_request"] = state


func on_combat_status_changed(status: String) -> void:
	match status:
		"unarmed":
			current_combat_status = CombatStatus.UNARMED
		"armed":
			current_combat_status = CombatStatus.ARMED 
	animation_tree["parameters/combat_transition/transition_request"] = status


func _on_cam_holder_mouse_rotated(_rotation: Vector2) -> void:
	current_mouse_rotation = _rotation
	
	#transform.basis = Basis()
	#rotate_object_local(Vector3(0,1,0), current_mouse_rotation.x)
	
func on_input_direction_changed(_input_direction: Vector2) -> void:
	input_dir = input_dir.lerp(_input_direction, turn_rate)
	match current_combat_status:
		CombatStatus.UNARMED:
			animation_tree["parameters/Walk_Blend/blend_position"] = input_dir
			animation_tree["parameters/Run_Blend/blend_position"] = input_dir
			animation_tree["parameters/Sprint_Blend/blend_position"] = input_dir
		CombatStatus.ARMED:
			animation_tree["parameters/Walk_blend_armed/blend_position"] = input_dir
			animation_tree["parameters/Run_Blend_armed/blend_position"] = input_dir
			animation_tree["parameters/Sprint_Blend_armed/blend_position"] = input_dir
	#rotate_armature(input_dir, current_mouse_rotation.x)


func rotate_armature(angle: Vector2 = Vector2.ZERO, _offset: float = 0) -> void:
	var new_angle: float = atan2(angle.x, angle.y) - _offset
	armature.basis = Basis()
	armature.rotate_object_local(Vector3(0,1,0), new_angle)
