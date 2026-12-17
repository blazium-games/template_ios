extends Node2D

const Rules = preload("res://scripts/rules.gd")
const GOOD := Color(0.5, 0.88, 0.63)
const WARN := Color(1.0, 0.45, 0.5)
const ACCENT := Color(0.678, 0.255, 0.871)
var rules = Rules.new()
var mark_rest := 0.0

func _ready() -> void:
	var lens: Camera2D = get_node("SheetLens")
	lens.make_current()
	var mark: Control = get_node("PanelMark")
	rules.panel_top = mark.offset_top
	mark_rest = mark.position.x
	_show_top()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("leap"):
		_pull_under_notch()
		return
	if event.is_action_pressed("primary"):
		if rules.may_panel():
			_go("res://scenes/panel.tscn")
		else:
			_reject()

# Leap moves the whole panel up to y 0, under the Dynamic Island.
func _pull_under_notch() -> void:
	rules.panel_top = 0.0
	var mark: Control = get_node("PanelMark")
	var tween := create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(mark, "position:y", rules.panel_top, 0.35)
	_show_top()
	_play("TapSound")
	_tell("pulled")

func _reject() -> void:
	var mark: Control = get_node("PanelMark")
	var tween := create_tween()
	for step in [24.0, -18.0, 12.0, -6.0, 0.0]:
		tween.tween_property(mark, "position:x", mark_rest + step, 0.04)
	var guide := get_node_or_null("SafeGuide")
	if guide != null:
		guide.alarm()
	_play("RejectSound")
	_tell("rejected")

# Paints the sample panel border and status line from the live rule.
func _show_top() -> void:
	var clear: bool = rules.may_panel()
	var mark: Panel = get_node("PanelMark")
	var box: StyleBoxFlat = mark.get_theme_stylebox("panel").duplicate()
	box.border_color = ACCENT if clear else WARN
	mark.add_theme_stylebox_override("panel", box)
	var status: Label = get_node("PanelMark/Status")
	if clear:
		status.text = "top = %d  clear of the notch" % int(rules.panel_top)
	else:
		status.text = "top = %d  under the notch" % int(rules.panel_top)
	status.modulate = GOOD if clear else WARN

func _play(player: String) -> void:
	var sound := get_node_or_null(player)
	if sound != null:
		sound.play()

# The Welcome card is optional: delete it and the rules still work.
func _tell(kind: String) -> void:
	var welcome := get_node_or_null("Welcome")
	if welcome != null and welcome.has_method("react"):
		welcome.react(kind)

func _go(next_path: String) -> void:
	get_tree().change_scene_to_file(next_path)
