extends Node2D

# The follow-on screen. It slides its card in, plays the confirm tone, and
# leaves the rest to you: build your next screen here.

func _ready() -> void:
	var lens: Camera2D = get_node("SheetLens")
	lens.make_current()
	var card: Control = get_node("ClearPanel")
	card.modulate.a = 0.0
	card.pivot_offset = card.size * 0.5
	card.scale = Vector2(0.94, 0.94)
	var tween := create_tween().set_parallel().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(card, "modulate:a", 1.0, 0.3)
	tween.tween_property(card, "scale", Vector2.ONE, 0.4)
	get_node("ConfirmSound").play()
