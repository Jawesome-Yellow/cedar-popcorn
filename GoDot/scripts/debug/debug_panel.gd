extends CanvasLayer
## F1 live-tuning panel. Builds a slider for every value in the tuning files below,
## so new settings show up automatically. "Save" writes the current values back to the
## .tres files. Removed automatically from release builds.

## The tuning files shown in the panel, in order.
const TUNING_FILES: Array[String] = [
	"res://data/player_movement.tres",
	"res://data/camera.tres",
	"res://data/controls.tres",
]

var _panel: PanelContainer
var _stats: Label
var _status: Label
var _resources: Array[Resource] = []


func _ready() -> void:
	if not OS.is_debug_build():
		queue_free()
		return
	layer = 100
	for path in TUNING_FILES:
		_resources.append(load(path))
	_build_ui()
	_panel.visible = false


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_debug"):
		_panel.visible = not _panel.visible
		MouseCapture.ui_open = _panel.visible
		if _panel.visible:
			MouseCapture.release()
		else:
			MouseCapture.capture()
		get_viewport().set_input_as_handled()


func _process(_delta: float) -> void:
	if not _panel.visible:
		return
	var text := "FPS %d" % Engine.get_frames_per_second()
	var player := get_tree().get_first_node_in_group("player") as CharacterBody3D
	if player:
		text += "   speed %.2f m/s" % Vector2(player.velocity.x, player.velocity.z).length()
	var cam := get_tree().get_first_node_in_group("follow_camera")
	if cam:
		text += "   cam dist %.2f m" % cam.current_distance
	_stats.text = text


func _build_ui() -> void:
	_panel = PanelContainer.new()
	_panel.anchor_bottom = 1.0
	_panel.custom_minimum_size = Vector2(420, 0)
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.08, 0.09, 0.12, 0.88)
	style.set_content_margin_all(10)
	_panel.add_theme_stylebox_override("panel", style)
	add_child(_panel)

	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_panel.add_child(scroll)
	var list := VBoxContainer.new()
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(list)

	list.add_child(_label("TUNING  (F1 to close)", 18, Color(1.0, 0.85, 0.55)))
	_stats = _label("", 13, Color(0.7, 0.8, 0.9))
	list.add_child(_stats)

	var buttons := HBoxContainer.new()
	var save := Button.new()
	save.text = "Save to .tres files"
	save.pressed.connect(_save_all)
	buttons.add_child(save)
	_status = _label("", 13, Color(0.6, 0.9, 0.6))
	buttons.add_child(_status)
	list.add_child(buttons)

	for res in _resources:
		list.add_child(HSeparator.new())
		list.add_child(_label(res.resource_path.get_file().get_basename().capitalize(), 16, Color(1, 1, 1)))
		_add_rows(list, res)


func _add_rows(list: VBoxContainer, res: Resource) -> void:
	for prop in res.get_property_list():
		if prop.usage & PROPERTY_USAGE_GROUP and prop.name != "Resource":
			list.add_child(_label(prop.name, 13, Color(0.6, 0.65, 0.75)))
			continue
		if prop.usage & (PROPERTY_USAGE_GROUP | PROPERTY_USAGE_CATEGORY):
			continue
		if not (prop.usage & PROPERTY_USAGE_SCRIPT_VARIABLE and prop.usage & PROPERTY_USAGE_EDITOR):
			continue
		if prop.type == TYPE_FLOAT and prop.hint == PROPERTY_HINT_RANGE:
			list.add_child(_slider_row(res, prop))
		elif prop.type == TYPE_BOOL:
			var check := CheckBox.new()
			check.text = prop.name.capitalize()
			check.button_pressed = res.get(prop.name)
			check.toggled.connect(func(on: bool) -> void: res.set(prop.name, on))
			list.add_child(check)


func _slider_row(res: Resource, prop: Dictionary) -> Control:
	var parts: PackedStringArray = prop.hint_string.split(",")
	var suffix := ""
	for part in parts:
		if part.begins_with("suffix:"):
			suffix = " " + part.trim_prefix("suffix:")
	var row := HBoxContainer.new()
	var name_label := _label(prop.name.capitalize(), 13, Color(0.9, 0.9, 0.9))
	name_label.custom_minimum_size.x = 170
	row.add_child(name_label)
	var slider := HSlider.new()
	slider.min_value = parts[0].to_float()
	slider.max_value = parts[1].to_float()
	slider.step = parts[2].to_float() if parts.size() > 2 and parts[2].is_valid_float() else 0.01
	slider.value = res.get(prop.name)
	slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	slider.custom_minimum_size.x = 140
	row.add_child(slider)
	var value_label := _label("", 13, Color(1, 0.9, 0.7))
	value_label.custom_minimum_size.x = 90
	row.add_child(value_label)
	var show := func(v: float) -> void: value_label.text = ("%.2f" % v) + suffix
	show.call(slider.value)
	slider.value_changed.connect(func(v: float) -> void:
		res.set(prop.name, v)
		show.call(v))
	return row


func _save_all() -> void:
	var failed := 0
	for res in _resources:
		if ResourceSaver.save(res, res.resource_path) != OK:
			failed += 1
	_status.text = "  Saved." if failed == 0 else "  %d file(s) failed to save." % failed


func _label(text: String, size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	return label
