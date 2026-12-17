extends PanelContainer

# The welcome card on the opener: explains the notch rule and the next step,
# and answers each rule result with a coloured notice. Delete the Welcome
# node when you start building; the presenter checks for it first.

const GOOD := Color(0.5, 0.88, 0.63)
const WARN := Color(1.0, 0.45, 0.5)

@onready var notice: Label = $Rows/Notice

func _ready() -> void:
	modulate.a = 0.0
	position.y += 40
	var tween := create_tween().set_parallel().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "modulate:a", 1.0, 0.5)
	tween.tween_property(self, "position:y", position.y - 40, 0.5)

# Called by the presenter: "pulled" after Space, "rejected" for F/tap under the notch.
func react(kind: String) -> void:
	match kind:
		"pulled":
			_say("The panel now starts at 0, under the island. Try F or tap.", WARN)
		"rejected":
			_say("Rejected: notch_clear(0) is false. The panel stays shut.", WARN)

func _say(text: String, tint: Color) -> void:
	notice.text = text
	notice.modulate = tint
	notice.modulate.a = 0.0
	notice.pivot_offset = notice.size * 0.5
	notice.scale = Vector2(1.05, 1.05)
	var tween := create_tween().set_parallel()
	tween.tween_property(notice, "modulate:a", 1.0, 0.15)
	tween.tween_property(notice, "scale", Vector2.ONE, 0.25).set_trans(Tween.TRANS_BACK)
