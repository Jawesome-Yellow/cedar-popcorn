class_name PlayerController
extends CharacterBody3D
## The child. Walks relative to where they face; mouse / right stick turns them,
## so the camera always stays behind (Decision Log: control scheme A).
## (Unreal equivalent: a Character with its CharacterMovementComponent.)

## Fired when the player starts or stops holding Stroll (the camera uses it for a small FOV lift).
signal stroll_changed(is_strolling: bool)

## Movement feel values (shared file: res://data/player_movement.tres).
@export var movement: PlayerMovementSettings
## Mouse and gamepad turning values (shared file: res://data/controls.tres).
@export var controls: ControlSettings

## Which way the child faces, in radians. The camera reads this every frame.
var view_yaw: float:
	get:
		return _yaw

var _yaw: float = 0.0
var _target_yaw: float = 0.0
var _is_strolling: bool = false
var _gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")


func _ready() -> void:
	_yaw = rotation.y
	_target_yaw = _yaw


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and MouseCapture.is_look_active():
		_target_yaw -= deg_to_rad(event.relative.x * controls.mouse_sensitivity)


# Turning runs every rendered frame (not just physics ticks) so the view stays smooth on fast monitors.
func _process(delta: float) -> void:
	var stick: float = _shape_stick(
			Input.get_action_raw_strength("look_right") - Input.get_action_raw_strength("look_left"))
	_target_yaw -= deg_to_rad(controls.stick_turn_speed) * stick * delta
	if controls.turn_smoothing <= 0.0:
		_yaw = _target_yaw
	else:
		_yaw = lerpf(_yaw, _target_yaw, 1.0 - exp(-delta / controls.turn_smoothing))


func _physics_process(delta: float) -> void:
	rotation.y = _yaw
	_set_strolling(Input.is_action_pressed("stroll"))

	var input: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var pace: float = movement.stroll_speed if _is_strolling else movement.walk_speed
	var local := Vector3(input.x * movement.strafe_multiplier, 0.0, input.y)
	if input.y > 0.0:
		local.z *= movement.backward_multiplier
	var wish: Vector3 = Basis(Vector3.UP, _yaw) * local * pace

	var horizontal := Vector3(velocity.x, 0.0, velocity.z)
	var rate: float = movement.acceleration if input.length() > 0.01 else movement.deceleration
	horizontal = horizontal.move_toward(wish, rate * delta)
	velocity.x = horizontal.x
	velocity.z = horizontal.z

	if not is_on_floor():
		velocity.y -= _gravity * movement.gravity_multiplier * delta
	floor_max_angle = deg_to_rad(movement.max_slope_degrees)
	move_and_slide()


func _set_strolling(value: bool) -> void:
	if value != _is_strolling:
		_is_strolling = value
		stroll_changed.emit(value)


# Applies the deadzone and response curve so small stick movements give fine control.
func _shape_stick(value: float) -> float:
	var dz: float = controls.stick_deadzone
	var magnitude: float = maxf(absf(value) - dz, 0.0) / (1.0 - dz)
	return signf(value) * pow(magnitude, controls.stick_curve)
