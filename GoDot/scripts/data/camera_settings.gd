class_name CameraSettings
extends Resource
## The follow camera. Edit res://data/camera.tres, or live with the F1 panel.

@export_group("Framing")
## How far behind the child the camera sits.
@export_range(1.0, 10.0, 0.05, "suffix:m") var distance: float = 3.0
## Height of the point the camera aims at: about a 9-year-old's head.
@export_range(0.3, 2.5, 0.05, "suffix:m") var pivot_height: float = 1.15
## Slide the view sideways. 0 = centered behind; positive = over the right shoulder.
@export_range(-1.5, 1.5, 0.05, "suffix:m") var shoulder_offset: float = 0.0
## Field of view. Lower = flatter and more cinematic; higher = wider and faster-feeling.
@export_range(30.0, 100.0, 0.5, "suffix:°") var fov: float = 65.0
## Extra field of view while strolling, for a subtle sense of pace. 0 = off.
@export_range(0.0, 15.0, 0.5, "suffix:°") var stroll_fov_boost: float = 2.0

@export_group("Pitch")
## Up/down angle at the start. Negative looks down at the child.
@export_range(-60.0, 30.0, 0.5, "suffix:°") var default_pitch: float = -10.0
## How far down the player can look.
@export_range(-85.0, 0.0, 0.5, "suffix:°") var pitch_min: float = -50.0
## How far up the player can look (toward treetops).
@export_range(0.0, 60.0, 0.5, "suffix:°") var pitch_max: float = 25.0

@export_group("Lag")
## How tightly the camera follows forward/back and side to side. Higher = tighter; lower = floatier.
@export_range(1.0, 40.0, 0.5) var follow_speed: float = 10.0
## How tightly it follows up and down. Lower smooths out bumps in the ground.
@export_range(1.0, 40.0, 0.5) var vertical_follow_speed: float = 6.0
## How tightly the camera swings to stay behind when the child turns. Higher = locked on; lower = lazier.
@export_range(1.0, 40.0, 0.5) var turn_follow_speed: float = 18.0

@export_group("Collision")
## Cushion between the camera and trees/walls.
@export_range(0.05, 1.0, 0.01, "suffix:m") var collision_radius: float = 0.25
## How fast the camera moves in when something blocks the view. Keep high so it never clips through.
@export_range(1.0, 60.0, 0.5) var pull_in_speed: float = 18.0
## How fast it eases back out once the view is clear. Lower = gentler.
@export_range(0.5, 30.0, 0.5) var push_out_speed: float = 3.0
## Closest the camera is allowed to get to the child.
@export_range(0.2, 3.0, 0.05, "suffix:m") var min_distance: float = 0.6
