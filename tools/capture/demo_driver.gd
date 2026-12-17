extends Node

# Plays the iOS loop by itself for the README preview.
# Run: blazium --path . res://tools/capture/capture.tscn
# It opens the real opener, then feeds actions on a fixed frame schedule:
# leap pulls the panel under the notch, primary is rejected, the opener
# reloads, then primary (a left click) opens scenes/panel.tscn.
# Each step prints what the rules said, so a stdout run doubles as a check.
# Opening this scene in the editor does nothing until you press Play.

const OPENER := "res://scenes/opener.tscn"
const PANEL := "res://scenes/panel.tscn"
const STEPS := [
	[3, "open", ""],
	[45, "caption", "Opener: the panel sits clear of the notch"],
	[90, "halt", ""],
	[92, "caption", "Escape pauses: primary waits"],
	[100, "primary", ""],
	[110, "check", OPENER],
	[120, "halt", ""],
	[122, "caption", "Resumed"],
	[150, "leap", ""],
	[155, "caption", "Leap pulls the panel under the notch"],
	[200, "primary", ""],
	[205, "caption", "Primary is rejected: top under 62"],
	[210, "check", OPENER],
	[260, "reload", ""],
	[265, "caption", "Back clear of the notch"],
	[310, "click", ""],
	[320, "check", PANEL],
	[322, "caption", "Primary opens scenes/panel.tscn"],
	[440, "done", ""],
]

var frame := 0
var step := 0
var failed := 0
var caption: Label
var where: Label

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_boot.call_deferred()

# Moves to the root so the scene change does not free the driver.
# DEMO_NO_CAPTIONS=1 hides the caption bar for clean header frames.
func _boot() -> void:
	reparent(get_tree().root)
	var layer := CanvasLayer.new()
	layer.layer = 30
	layer.visible = OS.get_environment("DEMO_NO_CAPTIONS") != "1"
	add_child(layer)
	var bar := PanelContainer.new()
	bar.theme = load("res://assets/hub_theme.tres")
	bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bar.position = Vector2(48, 1600)
	bar.custom_minimum_size = Vector2(984, 0)
	layer.add_child(bar)
	var rows := VBoxContainer.new()
	rows.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bar.add_child(rows)
	caption = Label.new()
	caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	caption.autowrap_mode = TextServer.AUTOWRAP_WORD
	caption.add_theme_font_size_override("font_size", 56)
	rows.add_child(caption)
	where = Label.new()
	where.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	where.add_theme_font_size_override("font_size", 32)
	where.add_theme_color_override("font_color", Color(0.678, 0.255, 0.871))
	rows.add_child(where)

func _process(_delta: float) -> void:
	frame += 1
	while step < STEPS.size() and STEPS[step][0] <= frame:
		_run(STEPS[step][1], STEPS[step][2])
		step += 1
	var scene := get_tree().current_scene
	if where and scene:
		where.text = scene.scene_file_path

func _run(kind: String, arg: String) -> void:
	match kind:
		"open":
			get_tree().change_scene_to_file(OPENER)
		"caption":
			caption.text = arg
		"halt", "leap", "primary":
			_tap(kind)
			print("demo: %s at frame %d, top=%s" % [kind, frame, _top()])
		"click":
			var click := InputEventMouseButton.new()
			click.button_index = MOUSE_BUTTON_LEFT
			click.position = Vector2(540, 240)
			click.pressed = true
			Input.parse_input_event(click)
			var up := click.duplicate()
			up.pressed = false
			Input.parse_input_event(up)
			print("demo: click at frame %d, top=%s" % [frame, _top()])
		"reload":
			get_tree().reload_current_scene()
			print("demo: reload opener")
		"check":
			var scene := get_tree().current_scene
			var have: String = scene.scene_file_path if scene else "none"
			var ok: bool = have == arg
			if not ok:
				failed += 1
			print("demo: expect %s, have %s -> %s" % [arg, have, "ok" if ok else "FAIL"])
		"done":
			print("demo done: fail=%d" % failed)
			get_tree().quit(failed)

func _tap(action: String) -> void:
	var press := InputEventAction.new()
	press.action = action
	press.pressed = true
	Input.parse_input_event(press)
	var lift := InputEventAction.new()
	lift.action = action
	lift.pressed = false
	Input.parse_input_event(lift)

func _top() -> String:
	var scene := get_tree().current_scene
	if scene and "rules" in scene:
		return str(scene.rules.panel_top)
	return "-"
