class_name ControlSettings
extends Resource
## How mouse and gamepad turning feel. Edit res://data/controls.tres,
## or live with the F1 panel.

@export_group("Mouse")
## How far the view turns per bit of mouse movement.
@export_range(0.01, 1.0, 0.01, "suffix:°/px") var mouse_sensitivity: float = 0.09

@export_group("Gamepad")
## Turning speed with the right stick pushed all the way.
@export_range(30.0, 360.0, 5.0, "suffix:°/s") var stick_turn_speed: float = 105.0
## Up/down look speed with the right stick pushed all the way.
@export_range(30.0, 360.0, 5.0, "suffix:°/s") var stick_pitch_speed: float = 70.0
## Stick response. 1 = straight line; 2 = gentle near the center for fine control.
@export_range(1.0, 3.0, 0.1) var stick_curve: float = 1.8
## Ignore small stick movement, so a worn stick doesn't drift.
@export_range(0.0, 0.5, 0.01) var stick_deadzone: float = 0.15

@export_group("General")
## Flip up/down look.
@export var invert_y: bool = false
## Softens turning so it never feels twitchy. 0 = raw input; higher = smoother but slightly delayed.
@export_range(0.0, 0.3, 0.005, "suffix:s") var turn_smoothing: float = 0.04
