extends Node2D

# Draws the mock iPhone around the 1080x1920 layout. It is decoration only:
# the rule lives in scripts/rules.gd. Add it twice per scene:
# hardware = false under your UI (unsafe band, safe-area line, dot grid),
# hardware = true on top of it (Dynamic Island, clock, battery, corners,
# home indicator). Delete both nodes when you build your own screen.

const SIZE := Vector2(1080, 1920)
const NOTCH := 62.0
const ACCENT := Color(0.678, 0.255, 0.871)
const WARN := Color(1.0, 0.36, 0.42)
const CORNER := 96.0

@export var hardware := false

# 0..1, raised by alarm() when a panel is rejected under the notch.
var glare := 0.0
var font: Font

func _ready() -> void:
	font = load("res://assets/hub_theme.tres").default_font

func alarm() -> void:
	var tween := create_tween()
	tween.tween_method(_set_glare, 1.0, 0.0, 0.7)

func _set_glare(value: float) -> void:
	glare = value
	queue_redraw()

func _draw() -> void:
	if hardware:
		_draw_island()
		_draw_status()
		_draw_corners()
		draw_rect(Rect2(SIZE.x * 0.5 - 180, SIZE.y - 40, 360, 12), Color(1, 1, 1, 0.75))
	else:
		_draw_dots()
		_draw_band()

func _draw_dots() -> void:
	for y in range(160, int(SIZE.y) - 80, 72):
		for x in range(72, int(SIZE.x), 72):
			draw_circle(Vector2(x, y), 3.0, Color(1, 1, 1, 0.05))

# Amber stripes mark the unsafe band; a dashed line marks the safe-area top.
func _draw_band() -> void:
	var tint := Color(1.0, 0.7, 0.3, 0.22).lerp(Color(WARN, 0.55), glare)
	for x in range(-80, int(SIZE.x), 40):
		draw_line(Vector2(x, NOTCH), Vector2(x + NOTCH, 0), tint, 10.0)
	var line := ACCENT.lerp(WARN, glare)
	draw_dashed_line(Vector2(0, NOTCH), Vector2(SIZE.x, NOTCH), line, 6.0, 24.0)

func _draw_island() -> void:
	var rect := Rect2(SIZE.x * 0.5 - 150, 9, 300, 44)
	draw_rect(Rect2(rect.position + Vector2(22, 0), rect.size - Vector2(44, 0)), Color.BLACK)
	draw_circle(rect.position + Vector2(22, 22), 22, Color.BLACK)
	draw_circle(rect.end - Vector2(22, 22), 22, Color.BLACK)
	draw_circle(rect.end - Vector2(48, 22), 9, Color(0.12, 0.12, 0.2))

func _draw_status() -> void:
	draw_string(font, Vector2(120, 46), "9:41", HORIZONTAL_ALIGNMENT_LEFT, -1, 48, Color.WHITE)
	var at := Vector2(SIZE.x - 190, 20)
	for i in 4:
		var h := 8.0 + i * 6.0
		draw_rect(Rect2(at.x + i * 12, at.y + 26 - h, 8, h), Color.WHITE)
	draw_rect(Rect2(at.x + 64, at.y, 64, 28), Color(1, 1, 1, 0.8), false, 3.0)
	draw_rect(Rect2(at.x + 69, at.y + 5, 44, 18), Color.WHITE)
	draw_rect(Rect2(at.x + 130, at.y + 9, 5, 10), Color(1, 1, 1, 0.8))

# Black masks give the screen rounded glass corners.
func _draw_corners() -> void:
	for corner in [Vector2.ZERO, Vector2(SIZE.x, 0), Vector2(0, SIZE.y), SIZE]:
		var inward := Vector2(1 if corner.x == 0 else -1, 1 if corner.y == 0 else -1)
		var center: Vector2 = corner + inward * CORNER
		var points := PackedVector2Array([corner])
		var start := atan2(-inward.y, -inward.x)
		for i in range(-8, 9):
			var angle := start + i * PI / 32.0
			points.append(center + Vector2(cos(angle), sin(angle)) * CORNER)
		draw_colored_polygon(points, Color.BLACK)
