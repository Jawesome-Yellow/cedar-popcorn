extends Node
## Locks the mouse to the game window so mouse movement turns the child.
## Esc frees the mouse; clicking the game grabs it again.
## (Autoload. Unreal equivalent: a small GameInstance subsystem.)

## True while a menu or the debug panel wants the mouse free.
var ui_open: bool = false
## Lets automated test runs use look input without grabbing the real mouse.
var allow_uncaptured_look: bool = false


func _ready() -> void:
	if not "--no-capture" in OS.get_cmdline_user_args():
		capture()


func capture() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func release() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


## Whether mouse movement should currently turn the view.
func is_look_active() -> bool:
	return Input.mouse_mode == Input.MOUSE_MODE_CAPTURED or allow_uncaptured_look


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("release_mouse"):
		release()
	elif event is InputEventMouseButton and event.pressed and not ui_open \
			and Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		capture()
