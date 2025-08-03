extends State
class_name motion

signal velocity_updated(vel: Vector3)
signal animation_state_changed(state: String)
signal input_direction_changed(_input_dir: Vector2)

@export var on_enter_animation: String

var speed: float
var sprint_speed: float = speed * 2.75
var aim_speed: float = speed / 1.5
var jump_velocity: float
var jump_gravity: float
var fall_gravity: float


static var input_dir: Vector2 = Vector2.ZERO
static var direction: Vector3 = Vector3.ZERO
static var velocity: Vector3 = Vector3.ZERO

const PLAYER_MOVEMENT_STATS = preload("res://player/playerMovementStats.tres")


func _ready() -> void:
	velocity_updated.connect(owner.set_velocity_from_motion)
	speed = PLAYER_MOVEMENT_STATS.get_velocity(PLAYER_MOVEMENT_STATS.jump_distance,
	 PLAYER_MOVEMENT_STATS.time_to_jump_apex + PLAYER_MOVEMENT_STATS.time_to_land)
	sprint_speed = PLAYER_MOVEMENT_STATS.get_velocity(PLAYER_MOVEMENT_STATS.sprint_jump_distance,
	 PLAYER_MOVEMENT_STATS.time_to_jump_apex + PLAYER_MOVEMENT_STATS.time_to_land)
	aim_speed = PLAYER_MOVEMENT_STATS.get_velocity(PLAYER_MOVEMENT_STATS.aim_jump_distance,
	 PLAYER_MOVEMENT_STATS.time_to_jump_apex + PLAYER_MOVEMENT_STATS.time_to_land)
	jump_gravity = PLAYER_MOVEMENT_STATS.get_jump_gravity()
	fall_gravity = PLAYER_MOVEMENT_STATS.get_fall_gravity()
	jump_velocity = PLAYER_MOVEMENT_STATS.get_jump_velocity(jump_gravity)

func _enter()-> void:
	if on_enter_animation:
		animation_state_changed.emit(on_enter_animation)

func set_direction() -> void:
	input_dir = Input.get_vector("left", "right", "forward", "backward")
	direction = (owner.global_transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()


func calculate_velocity(_current_speed: float, _direction: Vector3, acceleration: float, delta:float) -> void:
	velocity.x = move_toward(velocity.x, _direction.x * speed, acceleration * delta)
	velocity.z = move_toward(velocity.z, _direction.z * speed, acceleration * delta)
	velocity_updated.emit(velocity)


func calculate_gravity(delta: float) -> void:
	if not owner.is_on_floor():
		if velocity.y > 0:
			velocity.y -= jump_gravity * delta
		else:
			velocity.y -= fall_gravity * delta


func on_floor() -> bool:
	return owner.is_on_floor()
