class_name FollowCamera
extends Node3D
## Third-person camera that stays behind the child with gentle lag and
## eases in when trees or walls block the view.
## (Unreal equivalent: SpringArm + Camera with lag enabled.)

## The child to follow.
@export var target: PlayerController
## Camera feel values (shared file: res://data/camera.tres).
@export var settings: CameraSettings
## Mouse and gamepad values (shared file: res://data/controls.tres).
@export var controls: ControlSettings

## Current distance from the child after collision, for the debug panel.
var current_distance: float:
	get:
		return _distance

@onready var _camera: Camera3D = $Camera3D

var _pitch: float = 0.0
var _yaw: float = 0.0
var _pivot: Vector3 = Vector3.ZERO
var _distance: float = 0.0
var _strolling: bool = false
var _probe := SphereShape3D.new()


func _ready() -> void:
	top_level = true
	_pitch = deg_to_rad(settings.default_pitch)
	_yaw = target.view_yaw
	_pivot = _pivot_goal()
	_distance = settings.distance
	_camera.fov = settings.fov
	target.stroll_changed.connect(func(value: bool) -> void: _strolling = value)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and MouseCapture.is_look_active():
		var direction: float = 1.0 if controls.invert_y else -1.0
		_pitch += direction * deg_to_rad(event.relative.y * controls.mouse_sensitivity)


func _process(delta: float) -> void:
	_update_pitch(delta)
	_update_pivot(delta)
	_yaw = lerp_angle(_yaw, target.view_yaw, _smooth(settings.turn_follow_speed, delta))

	var aim := Basis.from_euler(Vector3(_pitch, _yaw, 0.0))
	var arm: Vector3 = aim * Vector3(settings.shoulder_offset, 0.0, settings.distance)
	_update_distance(arm, delta)

	global_position = _pivot + arm.normalized() * _distance
	global_basis = aim
	_update_fov(delta)


func _update_pitch(delta: float) -> void:
	var stick: float = Input.get_action_raw_strength("look_down") - Input.get_action_raw_strength("look_up")
	var dz: float = controls.stick_deadzone
	var shaped: float = signf(stick) * pow(maxf(absf(stick) - dz, 0.0) / (1.0 - dz), controls.stick_curve)
	var direction: float = 1.0 if controls.invert_y else -1.0
	_pitch += direction * deg_to_rad(controls.stick_pitch_speed) * shaped * delta
	_pitch = clampf(_pitch, deg_to_rad(settings.pitch_min), deg_to_rad(settings.pitch_max))


# Horizontal and vertical lag are separate so bumps can be smoothed without making turns floaty.
func _update_pivot(delta: float) -> void:
	var goal: Vector3 = _pivot_goal()
	var h: float = _smooth(settings.follow_speed, delta)
	var v: float = _smooth(settings.vertical_follow_speed, delta)
	_pivot.x = lerpf(_pivot.x, goal.x, h)
	_pivot.z = lerpf(_pivot.z, goal.z, h)
	_pivot.y = lerpf(_pivot.y, goal.y, v)


# Sweeps a small sphere from the child's head toward the camera; if it hits something,
# the camera eases in (fast) and later eases back out (slow).
func _update_distance(arm: Vector3, delta: float) -> void:
	_probe.radius = settings.collision_radius
	var query := PhysicsShapeQueryParameters3D.new()
	query.shape = _probe
	query.transform = Transform3D(Basis.IDENTITY, _pivot)
	query.motion = arm
	query.exclude = [target.get_rid()]
	var result: PackedFloat32Array = get_world_3d().direct_space_state.cast_motion(query)
	var allowed: float = maxf(arm.length() * result[0], settings.min_distance)
	var speed: float = settings.pull_in_speed if allowed < _distance else settings.push_out_speed
	_distance = lerpf(_distance, allowed, _smooth(speed, delta))


func _update_fov(delta: float) -> void:
	var moving: bool = Vector2(target.velocity.x, target.velocity.z).length() > 0.5
	var goal: float = settings.fov + (settings.stroll_fov_boost if _strolling and moving else 0.0)
	_camera.fov = lerpf(_camera.fov, goal, _smooth(4.0, delta))


func _pivot_goal() -> Vector3:
	return target.get_global_transform_interpolated().origin + Vector3.UP * settings.pivot_height


# Frame-rate independent smoothing: higher speed = closer to the goal each frame.
func _smooth(speed: float, delta: float) -> float:
	return 1.0 - exp(-speed * delta)
