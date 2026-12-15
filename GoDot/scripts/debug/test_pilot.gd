extends Node
## Lets Claude drive the game from the command line to check changes:
##   Godot --path GoDot -- --no-capture --walk=2 --stroll --turn=1 --shot=C:/path/shot.png
## Does nothing in normal play. Removed from release builds.

var _args: Dictionary = {}


func _ready() -> void:
	if not OS.is_debug_build():
		queue_free()
		return
	for arg in OS.get_cmdline_user_args():
		var pair: PackedStringArray = arg.trim_prefix("--").split("=", true, 1)
		_args[pair[0]] = pair[1] if pair.size() > 1 else "true"
	if _args.has("walk") or _args.has("shot") or _args.has("turn"):
		MouseCapture.allow_uncaptured_look = true
		_run.call_deferred()


func _run() -> void:
	await get_tree().create_timer(float(_args.get("wait", "0.5"))).timeout
	var player := get_tree().get_first_node_in_group("player") as Node3D
	var start: Vector3 = player.global_position if player else Vector3.ZERO
	print("[pilot] start ", start)

	var turn: float = float(_args.get("turn", "0"))
	if turn > 0.0:
		Input.action_press("look_right", 1.0)
		await get_tree().create_timer(turn).timeout
		Input.action_release("look_right")

	var walk: float = float(_args.get("walk", "0"))
	if walk > 0.0:
		if _args.has("stroll"):
			Input.action_press("stroll")
		Input.action_press("move_forward")
		await get_tree().create_timer(walk).timeout
		Input.action_release("move_forward")
		Input.action_release("stroll")

	if _args.has("panel"):
		var open := InputEventAction.new()
		open.action = "toggle_debug"
		open.pressed = true
		Input.parse_input_event(open)

	await get_tree().create_timer(float(_args.get("settle", "1.0"))).timeout
	if player:
		var moved: Vector3 = player.global_position - start
		print("[pilot] end ", player.global_position, "  moved %.2f m" % Vector2(moved.x, moved.z).length())
	if _args.has("shot"):
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png(_args["shot"])
		print("[pilot] screenshot ", _args["shot"])
	get_tree().quit()
