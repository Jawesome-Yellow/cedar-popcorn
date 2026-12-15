class_name PlayerMovementSettings
extends Resource
## How the child moves. Edit res://data/player_movement.tres in the Inspector,
## or live while playing with the F1 panel.

@export_group("Speed")
## Normal walking pace. Roughly a 9-year-old's easy walk (games usually run a bit faster than life).
@export_range(0.5, 6.0, 0.05, "suffix:m/s") var walk_speed: float = 2.0
## Pace while holding Stroll. Brisk, never a run.
@export_range(0.5, 8.0, 0.05, "suffix:m/s") var stroll_speed: float = 3.0
## Walking backwards, as a fraction of the current pace.
@export_range(0.2, 1.0, 0.05) var backward_multiplier: float = 0.6
## Side-stepping, as a fraction of the current pace.
@export_range(0.2, 1.0, 0.05) var strafe_multiplier: float = 0.75

@export_group("Responsiveness")
## How quickly the child gets up to speed. Higher = snappier start; lower = gentler.
@export_range(0.5, 40.0, 0.5, "suffix:m/s²") var acceleration: float = 8.0
## How quickly the child stops after letting go. Higher = stops sooner; lower = glides.
@export_range(0.5, 40.0, 0.5, "suffix:m/s²") var deceleration: float = 10.0

@export_group("Ground")
## Steepest slope the child can walk up.
@export_range(10.0, 60.0, 1.0, "suffix:°") var max_slope_degrees: float = 40.0
## Gravity strength (1 = normal). Higher keeps feet planted going over bumps and downhill.
@export_range(0.5, 4.0, 0.1) var gravity_multiplier: float = 2.0
